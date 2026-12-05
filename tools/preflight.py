#!/usr/bin/env python3
# Checks for the mistakes that broke past releases, before anything is posted.
# Run it after building; release.sh runs it too.
#
#   python3 tools/preflight.py [--dylib packages/Lead.dylib] [--release release]
#
# Fails (exit 1) on:
#   - global class enumeration in the dylib (objc_getClassList/objc_copyClassList).
#     2.0.4 crashed at launch on Telegram 13.5 on iOS 15/16 because of it.
#   - waits that can deadlock the main thread at launch: notification observers on
#     the main queue, DispatchQueue.main.sync, semaphores, waitUntilDone:YES.
#     2.0.4 hung on a black screen because of a mainQueue observer.
#   - a deployment target above iOS 14, or a link to a library outside the system.
#   - release/ out of step: built before the last source commit, an IPA or deb
#     carrying a different dylib than release/Lead.dylib, or Lead linked twice / not
#     at all. --release none skips this.
# Warns when a class Lead looks up by name isn't in a client's binaries (a Telegram
# update renamed it, so that feature quietly does nothing in that client).
#
# What it can't do: run the clients. Every IPA still needs a cold launch on a real
# device, and anything touching launch on an old iOS (15/16) needs a tester on one.
import argparse, glob, hashlib, io, os, re, subprocess, sys, tarfile, zipfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
from inject_ipa import linked_dylibs, slices  # noqa: E402

MIN_IOS = (14, 0)
BANNED_IMPORTS = {
    '_objc_getClassList': 'realizes every class in the process; crashes Telegram 13.5 on iOS 15/16',
    '_objc_copyClassList': 'realizes every class in the process; crashes Telegram 13.5 on iOS 15/16',
}
# (pattern, why). Matched against source with comments removed.
SOURCE_RULES = [
    (r'addObserverForName:[^;]*?queue:\s*\[NSOperationQueue\s+mainQueue\]',
     'observer on the main queue: a post from another thread waits for main and can deadlock at launch; use queue:nil and hop to main'),
    (r'addObserver\(forName:[^)]*?queue:\s*(\.main|OperationQueue\.main)',
     'observer on the main queue: a post from another thread waits for main and can deadlock at launch'),
    (r'DispatchQueue\.main\.sync|dispatch_sync\(\s*dispatch_get_main_queue\(\)',
     'synchronous hop to main: deadlocks if main is waiting on this thread'),
    (r'dispatch_semaphore_wait|DispatchSemaphore|DispatchGroup\(\)\.wait|\bgroup\.wait\(',
     'blocking wait: freezes or deadlocks if it runs on main or a queue main waits on'),
    (r'waitUntilDone:\s*YES|waitUntilFinished',
     'blocking wait on another thread or queue'),
    (r'\bflock\s*\(|\busleep\s*\(|\bsleep\s*\(|Thread\.sleep',
     'blocking the thread'),
]
SOURCE_EXTENSIONS = ('.m', '.mm', '.xm', '.x', '.c', '.swift')
# Classes that come from iOS, not from the client.
SYSTEM_CLASSES = {'CKContainer', 'INPreferences'}
CLASS_PATTERNS = [
    r'objc_getClass\("([^"]+)"\)', r'objc_lookUpClass\("([^"]+)"\)',
    r'NSClassFromString\(@"([^"]+)"\)', r'%c\(([A-Za-z0-9_.]+)\)', r'"(_TtC[0-9A-Za-z_]+)"',
]

errors, warnings = [], []


def fail(message):
    errors.append(message)


def warn(message):
    warnings.append(message)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def strip_comments(text):
    text = re.sub(r'/\*.*?\*/', lambda m: '\n' * m.group(0).count('\n'), text, flags=re.S)
    return re.sub(r'//[^\n]*', '', text)


def source_files():
    for folder, _, files in os.walk(os.path.join(ROOT, 'Sources')):
        if 'api_sources' in folder:
            continue
        for name in files:
            if name.endswith(SOURCE_EXTENSIONS):
                yield os.path.join(folder, name)


def check_sources():
    for path in source_files():
        text = strip_comments(open(path, encoding='utf-8', errors='replace').read())
        for pattern, why in SOURCE_RULES:
            for match in re.finditer(pattern, text, flags=re.S):
                line = text.count('\n', 0, match.start()) + 1
                fail('%s:%d: %s' % (os.path.relpath(path, ROOT), line, why))


def check_dylib(dylib):
    if not os.path.isfile(dylib):
        fail('%s not found; build first (make package FINALPACKAGE=1)' % dylib)
        return
    imports = subprocess.run(['nm', '-u', dylib], capture_output=True, text=True).stdout.split()
    for symbol, why in BANNED_IMPORTS.items():
        if symbol in imports:
            fail('Lead.dylib imports %s: %s' % (symbol, why))

    load = subprocess.run(['otool', '-l', dylib], capture_output=True, text=True).stdout
    for version in re.findall(r'minos (\d+)\.(\d+)', load):
        if tuple(map(int, version)) > MIN_IOS:
            fail('Lead.dylib needs iOS %s.%s; it must load on iOS %d.%d' % (version + MIN_IOS))

    libs = subprocess.run(['otool', '-L', dylib], capture_output=True, text=True).stdout.splitlines()[1:]
    own = None
    for line in libs:
        path = line.strip().split(' (')[0]
        if path.endswith(':'):
            continue  # "(for architecture ...):" headers of a fat binary
        if own is None or path == own:
            own = own or path  # the first entry is the dylib's own install name
            continue
        if not (path.startswith('/usr/lib/') or path.startswith('/System/')):
            fail('Lead.dylib links %s, which isn\'t on every device' % path)


def lookup_names():
    names = set()
    for path in source_files():
        text = strip_comments(open(path, encoding='utf-8', errors='replace').read())
        for pattern in CLASS_PATTERNS:
            names.update(re.findall(pattern, text))
    return sorted(names - SYSTEM_CLASSES)


def swift_mangled(name):
    """Module.Class -> _TtC6Module5Class (the ObjC name of a top-level Swift class)."""
    parts = name.split('.')
    if len(parts) != 2:
        return None
    return '_TtC' + ''.join('%d%s' % (len(p), p) for p in parts)


def app_binaries(ipa):
    """{name: bytes} for the main executable and every framework binary in the IPA."""
    result = {}
    with zipfile.ZipFile(ipa) as archive:
        for entry in archive.namelist():
            parts = entry.split('/')
            if len(parts) == 3 and parts[0] == 'Payload' and parts[1].endswith('.app') and parts[2] == parts[1][:-4]:
                result[parts[2]] = archive.read(entry)
            elif (len(parts) == 5 and parts[2] == 'Frameworks' and parts[3].endswith('.framework')
                  and parts[4] == parts[3][:-10]):
                result[parts[4]] = archive.read(entry)
    return result


def check_release(release, names):
    dylib_path = os.path.join(release, 'Lead.dylib')
    ipas = sorted(glob.glob(os.path.join(release, '*.ipa')))
    if not os.path.isfile(dylib_path):
        return
    # Builds aren't byte-identical, so release/ is checked by date: it must be newer
    # than the last commit that changed the sources.
    last_change = subprocess.run(['git', '-C', ROOT, 'log', '-1', '--format=%ct', '--', 'Sources', 'Makefile'],
                                 capture_output=True, text=True).stdout.strip()
    if last_change and os.path.getmtime(dylib_path) < int(last_change):
        fail('release/Lead.dylib is older than the last source commit; rebuild release/ first')
    expected = sha(open(dylib_path, 'rb').read())
    own_bytes = open(dylib_path, 'rb').read()
    names = [n for n in names if n.encode() not in own_bytes]  # Lead's own classes

    for deb in sorted(glob.glob(os.path.join(release, '*_debs', '*.deb'))):
        tar = subprocess.run(['dpkg-deb', '--fsys-tarfile', deb], capture_output=True).stdout
        with tarfile.open(fileobj=io.BytesIO(tar)) as archive:
            members = [m for m in archive.getmembers() if m.name.endswith('/Lead.dylib')]
            if len(members) != 1:
                fail('%s: expected one Lead.dylib, found %d' % (os.path.basename(deb), len(members)))
            elif sha(archive.extractfile(members[0]).read()) != expected:
                fail('%s carries a different Lead.dylib than release/Lead.dylib' % os.path.basename(deb))

    for zip_path in sorted(glob.glob(os.path.join(release, '*_debs.zip'))):
        folder = zip_path[:-4]
        with zipfile.ZipFile(zip_path) as archive:
            for entry in archive.namelist():
                if entry.endswith('.deb'):
                    local = os.path.join(os.path.dirname(zip_path), entry)
                    if not os.path.isfile(local) or sha(archive.read(entry)) != sha(open(local, 'rb').read()):
                        fail('%s: %s differs from %s' % (os.path.basename(zip_path), entry, os.path.basename(folder)))

    for ipa in ipas:
        label = os.path.basename(ipa)
        with zipfile.ZipFile(ipa) as archive:
            entries = archive.namelist()
            inside = [e for e in entries if re.match(r'Payload/[^/]+\.app/Frameworks/Lead\.dylib$', e)]
            if len(inside) != 1:
                fail('%s: no Payload/*.app/Frameworks/Lead.dylib' % label)
            elif sha(archive.read(inside[0])) != expected:
                fail('%s carries a different Lead.dylib than release/Lead.dylib' % label)
            # Every executable that links Lead must link it exactly once per slice.
            for entry in entries:
                parts = entry.split('/')
                is_app = len(parts) == 3 and parts[1].endswith('.app') and parts[2] == parts[1][:-4]
                is_ext = (len(parts) == 5 and parts[2] == 'PlugIns' and parts[3].endswith('.appex')
                          and parts[4] == parts[3][:-6])
                if not (is_app or is_ext):
                    continue
                data = archive.read(entry)
                count = sum(1 for n in linked_dylibs(data) if n.lower().endswith('/lead.dylib'))
                per_slice = count / max(1, len(slices(data)))
                if is_app and per_slice != 1:
                    fail('%s: the app links Lead %g times' % (label, per_slice))
                elif is_ext and per_slice > 1:
                    fail('%s: %s links Lead %g times' % (label, parts[3], per_slice))

        binaries = app_binaries(ipa)
        missing = []
        for name in names:
            candidates = [name.encode()]
            mangled = swift_mangled(name)
            if mangled:
                candidates.append(mangled.encode())
            if not any(c in data for data in binaries.values() for c in candidates):
                missing.append(name)
        if missing:
            warn('%s: classes Lead looks up are missing: %s' % (label, ', '.join(missing)))


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--dylib', default=os.path.join(ROOT, 'packages', 'Lead.dylib'))
    parser.add_argument('--release', default=os.path.join(ROOT, 'release'))
    args = parser.parse_args()

    check_sources()
    check_dylib(args.dylib)
    if args.release != 'none' and os.path.isdir(args.release):
        check_release(args.release, lookup_names())

    for message in warnings:
        print('warning: ' + message)
    for message in errors:
        print('error: ' + message)
    if errors:
        print('\npreflight failed: %d problem(s)' % len(errors))
        sys.exit(1)
    print('\npreflight passed. Still needed: a cold launch of every IPA on a real device, '
          'and a tester on iOS 15/16 for anything that runs at launch.')


if __name__ == '__main__':
    main()
