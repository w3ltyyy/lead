#!/usr/bin/env python3
# Moves Lead's built-in Telegram API (Sources/tgapi/api_sources) to a newer
# Telegram-iOS release. .github/workflows/api-update.yml runs it every day and opens a
# pull request when Telegram publishes a new release tag; it also works by hand:
#
#   python3 tools/update_api.py --check              # prints the newest release tag
#   python3 tools/update_api.py --apply release-13.6 [--report report.md]
#
# What it does for --apply:
#   1. downloads swift_scheme.tl and the layer number (Serialization.currentLayer) of
#      that tag from GitHub, plus the schemas of the legacy layers;
#   2. when the layer went up, keeps the previous release as a legacy layer, because
#      Turrit, Swiftgram and Nagram follow Telegram weeks later and the server answers
#      each client in its own layer (see gen_api.py --legacy);
#   3. runs gen_api.py, sets kLeadApiLayerMax in Constants.h and records the new state
#      in tools/api_state.json;
#   4. writes a markdown report: layers, and which constructors were added, removed or
#      changed among the types Lead parses.
#
# Building is not its job: the workflow builds afterwards and puts the result in the PR.
import json, os, re, subprocess, sys, tempfile, urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
STATE = os.path.join(ROOT, 'tools', 'api_state.json')
SOURCES = os.path.join(ROOT, 'Sources', 'tgapi', 'api_sources')
CONSTANTS = os.path.join(ROOT, 'Sources', 'tgapi', 'Constants.h')
REPO = 'https://github.com/TelegramMessenger/Telegram-iOS.git'
RAW = 'https://raw.githubusercontent.com/TelegramMessenger/Telegram-iOS/%s/%s'
SCHEME_PATH = 'submodules/TelegramApi/swift_scheme.tl'
# Where Serialization.currentLayer() has lived; the first that exists wins.
LAYER_PATHS = ['submodules/TelegramCore/Sources/State/Serialization.swift',
               'submodules/TelegramCore/Sources/Network/Serialization.swift']
MAX_LEGACY_TAGS = 3


def version_key(tag):
    return [int(x) for x in re.findall(r'\d+', tag)]


def latest_tag():
    out = subprocess.run(['git', 'ls-remote', '--tags', '--refs', REPO, 'release-*'],
                         check=True, capture_output=True, text=True).stdout
    tags = [line.split('refs/tags/')[1] for line in out.splitlines() if 'refs/tags/' in line]
    tags = [t for t in tags if re.fullmatch(r'release-\d+(\.\d+)*', t)]
    return max(tags, key=version_key)


def fetch(tag, path):
    with urllib.request.urlopen(RAW % (tag, path), timeout=60) as r:
        return r.read().decode()


def fetch_layer(tag):
    for path in LAYER_PATHS:
        try:
            text = fetch(tag, path)
        except Exception:
            continue
        m = re.search(r'func currentLayer\(\)\s*->\s*UInt\s*\{\s*return\s+(\d+)', text)
        if m:
            return int(m.group(1))
    raise SystemExit('currentLayer() not found for %s; Telegram moved Serialization.swift — add the new path to LAYER_PATHS' % tag)


def registry():
    # id -> "Type.constructor" for everything the slim API registers (what Lead parses).
    text = open(os.path.join(SOURCES, 'Api0.swift')).read()
    return {k: '%s.%s' % (t, c) for k, t, c in re.findall(r'dict\[(-?\w+)\] = \{ return Api\.([\w.]+)\.parse_(\w+)\(\$0\) \}', text)}


def apply(tag, report_path):
    state = json.load(open(STATE))
    old_tag, old_layer = state['tag'], state['layer']
    layer = fetch_layer(tag)
    legacy = list(state['legacy'])
    if layer > old_layer and old_tag not in legacy:
        legacy.insert(0, old_tag)
    tags = [l for l in legacy if not l.endswith('.json')][:MAX_LEGACY_TAGS]
    legacy = [l for l in legacy if l.endswith('.json') or l in tags]

    before = registry()
    work = tempfile.mkdtemp()
    scheme = os.path.join(work, 'current.tl')
    open(scheme, 'w').write(fetch(tag, SCHEME_PATH))
    args = [sys.executable, os.path.join(ROOT, 'tools', 'gen_api.py'), scheme, SOURCES]
    for entry in legacy:
        if entry.endswith('.json'):
            path = os.path.join(ROOT, entry)
        else:
            path = os.path.join(work, entry + '.tl')
            open(path, 'w').write(fetch(entry, SCHEME_PATH))
        args += ['--legacy', path]
    print(subprocess.run(args, check=True, capture_output=True, text=True).stdout.strip())
    after = registry()

    constants = open(CONSTANTS).read()
    constants = re.sub(r'(#define kLeadApiLayerMax )\d+', r'\g<1>%d' % layer, constants)
    open(CONSTANTS, 'w').write(constants)
    state.update(tag=tag, layer=layer, legacy=legacy)
    open(STATE, 'w').write(json.dumps(state, indent=2) + '\n')

    added = sorted(set(after) - set(before), key=lambda k: after[k])
    removed = sorted(set(before) - set(after), key=lambda k: before[k])
    names_before = {}
    for k, v in before.items():
        names_before.setdefault(v, set()).add(k)
    changed = sorted({after[k] for k in added if after[k] in names_before})
    new = sorted({after[k] for k in added} - set(changed))
    gone = sorted({before[k] for k in removed} - set(after.values()))

    lines = ['Telegram-iOS `%s` → `%s`, layer %d → %d.' % (old_tag, tag, old_layer, layer), '']
    if layer > old_layer:
        lines.append('Clients still on layer %d keep working: `%s` stays as a legacy layer.' % (old_layer, old_tag))
    lines.append('Legacy layers: %s.' % ', '.join('`%s`' % l for l in legacy))
    lines.append('')
    if not (added or removed):
        lines.append('Nothing Lead parses changed; only the version moved.')
    def section(title, names):
        # Long lists fold away in the pull request.
        items = ['- `%s`' % n for n in names]
        if len(names) > 8:
            return ['<details><summary>%s (%d)</summary>' % (title, len(names)), ''] + items + ['', '</details>', '']
        return ['**%s**' % title, ''] + items + ['']
    if changed:
        lines += section('Changed layout: old ids still parse; check TLParser if it should read new fields', changed)
    if new:
        lines += section('New constructors', new)
    if gone:
        lines += section('Gone: TLParser code that matches them no longer fires', gone)
    report = '\n'.join(lines).rstrip() + '\n'
    if report_path:
        open(report_path, 'w').write(report)
    print(report)


def main():
    argv = sys.argv[1:]
    if argv[:1] == ['--check']:
        state = json.load(open(STATE))
        tag = argv[1] if len(argv) > 1 and argv[1] else latest_tag()
        # A tag asked for by hand is applied even when it isn't newer (re-runs, fixes).
        newer = tag != state['tag'] if len(argv) > 1 and argv[1] else version_key(tag) > version_key(state['tag'])
        print('tag=%s' % tag)
        print('new=%s' % ('true' if newer else 'false'))
    elif argv[:1] == ['--apply'] and len(argv) >= 2:
        report = argv[argv.index('--report') + 1] if '--report' in argv else None
        apply(argv[1], report)
    else:
        raise SystemExit('usage: update_api.py --check [tag] | --apply <tag> [--report file]')


if __name__ == '__main__':
    main()
