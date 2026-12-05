<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-dark.svg">
  <img src="assets/banner-light.svg" width="100%" alt="Lead — the quiet power tweak for Telegram on iOS">
</picture>

<p align="center">
  <img src="https://img.shields.io/badge/version-2.0.4-111111?style=for-the-badge&labelColor=000000" alt="Version 2.0.4">
  <img src="https://img.shields.io/badge/Telegram-13.5-229ED9?style=for-the-badge&logo=telegram&logoColor=white&labelColor=1a1a1a" alt="Telegram 13.5">
  <img src="https://img.shields.io/badge/iOS-14%2B-555555?style=for-the-badge&logo=apple&logoColor=white&labelColor=1a1a1a" alt="iOS 14+">
  <img src="https://img.shields.io/badge/jailbreak%20%C2%B7%20sideload-supported-2ea043?style=for-the-badge&labelColor=1a1a1a" alt="Jailbreak and sideload">
</p>

<p align="center">
  <a href="https://t.me/leadgramm"><img src="https://img.shields.io/badge/Join%20the%20channel-t.me%2Fleadgramm-229ED9?style=flat-square&logo=telegram&logoColor=white" alt="Telegram channel"></a>
  <a href="https://github.com/w3ltyyy/lead/stargazers"><img src="https://img.shields.io/github/stars/w3ltyyy/lead?style=flat-square&color=f5c518&logo=github" alt="Stars"></a>
  <a href="https://github.com/w3ltyyy/lead/commits/main"><img src="https://img.shields.io/github/last-commit/w3ltyyy/lead?style=flat-square&color=8b949e" alt="Last commit"></a>
</p>

<p align="center">
  <a href="#-a-quick-look">Screenshots</a> &nbsp;•&nbsp;
  <a href="#-features">Features</a> &nbsp;•&nbsp;
  <a href="#-installation">Installation</a> &nbsp;•&nbsp;
  <a href="#-compatibility">Compatibility</a> &nbsp;•&nbsp;
  <a href="#-how-it-works">How it works</a> &nbsp;•&nbsp;
  <a href="#-building-from-source">Build</a>
</p>

> [!TIP]
> **Open the menu:** Telegram → **Settings** → long-press **Ask a Question**.

<br>

## 📸 A quick look

<table align="center">
  <tr>
    <td align="center" width="34%"><img src="Screenshots/menu.jpg" alt="Lead menu"></td>
    <td align="center" width="66%"><img src="Screenshots/edit-history.jpg" alt="Edit history"></td>
  </tr>
  <tr>
    <td align="center"><sub><b>One quiet menu</b> — everything grouped, with search</sub></td>
    <td align="center"><sub><b>Edit history</b> — every version, changes highlighted</sub></td>
  </tr>
  <tr>
    <td align="center" colspan="2"><img src="Screenshots/chat-marks.jpg" width="72%" alt="Deleted and edited marks"></td>
  </tr>
  <tr>
    <td align="center" colspan="2"><sub><b>🗑 deleted</b> and <b>✏️ edited</b> marks right in the chat — tap them for details</sub></td>
  </tr>
</table>

<br>

## ✨ Features

<table>
  <tr>
    <td valign="top" width="50%">

### 👻 Ghost Mode
- **Stay invisible** — no online status, no read receipts for messages and stories
- **Hide activity** — typing, recording, uploading and every other status, each on its own switch
- **Read on reply** — chats stay unread until you answer
- **Keep voice unplayed** — listen without marking as played
- **Exceptions** — switch ghost mode off for a chat or supergroup from its profile

</td>
    <td valign="top" width="50%">

### 💬 Messages
- **Anti-Revoke** — deleted messages stay, marked with 🗑 and the exact time; choose private chats, groups or channels and exclude single chats
- **Cleared chats** — when someone clears the chat for both sides, the messages stay with you
- **Edit history** — ✏️ on edited messages, every version with a diff
- **Message log** — all deleted & edited messages in one place
- **Deletion notice** — a Dynamic Island–style banner when someone deletes a message: tap opens the chat, swipe up hides it
- **Profile changes log** — names, usernames and photos
- **Anti self-destruct** & **anti auto-delete**, **hide the disappearing label**
- **Forward without author** · **no screenshot alerts**

</td>
  </tr>
  <tr>
    <td valign="top">

### 🔓 Content & Stories
- **Save restricted media** — forward, copy and save from protected channels, groups and chats
- **No ads** and **no proxy sponsor channel**
- **App Store–restricted chats** become visible
- **Show 18+ content** — the account setting Telegram hides on iOS
- **Save deleted stories**, **unlock story saving**, **hide stories**

</td>
    <td valign="top">

### 🧰 Media, Calls & Extras
- **Send audio as voice**
- **Confirm calls** — no accidental dialing
- **Fake location** — any point on the map
- **`#` on profiles** — ID and estimated sign-up year
- **Custom device name** in Active Sessions · **fake Stars balance** (visual only)
- **Update check** — a card in the menu when a new Lead is out
- **Settings sync** between clients on one phone, **export / import**
- **Compatibility check** — what of Lead works in your client
- 11 languages, search, **diagnostics log** for bug reports

</td>
  </tr>
</table>

<br>

## 📦 Installation

### 📲 Sideload — no jailbreak

Ready-made IPAs of Telegram, Swiftgram, Turrit and Nagram are posted in the [channel](https://t.me/leadgramm).

> [!IMPORTANT]
> Lead is **already inside** the IPA — sign it as usual and **don't add the dylib again**.
> The **sideload fix is built in**, so a separate “sideload fixer” dylib isn't needed.

> [!NOTE]
> Notifications with message text and settings shared between clients work when your signing supports **App Groups**.

**Injecting Lead yourself** — take `Lead.dylib` from [Releases](https://github.com/w3ltyyy/lead/releases/latest) and a decrypted IPA. The script puts it into the app *and* its notification extension (and Swiftgram's share extension):

```bash
python3 tools/inject_ipa.py Telegram.ipa -o Telegram-Lead.ipa --dylib Lead.dylib
```

Then sign the result as usual, without adding the dylib again.

### 🔓 Jailbreak

Get the `.deb` for your jailbreak — **rootful**, **rootless** or **RootHide** — from [Releases](https://github.com/w3ltyyy/lead/releases/latest) or the [channel](https://t.me/leadgramm), install it with your package manager, then restart Telegram.

<br>

## 🧩 Compatibility

| | App | Status |
|:-:|---|---|
| ✅ | **Telegram 13.5** | Everything works |
| ✅ | **Swiftgram 13.5** | Everything works |
| ✅ | **Turrit 1.6.2** | Everything works |
| ⚠️ | **Nagram 13.2.1** | Same API as the others, not fully tested yet |

Older builds work too, as long as they're on Telegram API layer 232 or newer (Telegram 13.1.1 and later).

> [!WARNING]
> Telegram 13.5 turns on its **Rust MTProto** engine by default; Lead keeps the classic engine so its network features keep working. If they ever stop, Lead's menu says so, and **Compatibility Check** shows why.

<br>

## 🧠 How it works

Lead sits between Telegram and the network. It reads what the server sends, adjusts it, and hands it back, so Telegram itself does the rest — no private Swift hooks, which is why it works without a jailbreak.

```mermaid
flowchart LR
    S(["☁️ Telegram servers"]) <--> M["MtProtoKit"]
    M <--> L{{"⚡ Lead"}}
    L --> T["📱 Telegram app"]
    L -. "keeps deleted messages<br/>unlocks protected content<br/>records edits" .-> T
    N["🔔 Notification extension"] -->|shared App Group| D[("💾 Account data")]
    T --> D
```

<br>

## 🛠 Building from source

<details>
<summary><b>Build the tweak</b></summary>
<br>

Requires [Theos](https://theos.dev).

```bash
make package FINALPACKAGE=1
```

Everything lands in `packages/`: `Lead.dylib` for sideloading and three debs — `iphoneos-arm` (rootful), `iphoneos-arm64` (rootless) and `iphoneos-arm64e` (RootHide).

</details>

<details>
<summary><b>Update for a new Telegram version</b></summary>
<br>

A daily workflow (`.github/workflows/api-update.yml`) watches Telegram-iOS releases and opens a pull request with the regenerated API and a build. By hand:

```bash
python3 tools/update_api.py --check
python3 tools/update_api.py --apply release-13.6
```

It downloads `swift_scheme.tl` for that tag (not `schema.json`, which lags behind), keeps the previous layer for forks that update later, and regenerates `Sources/tgapi/api_sources` with `tools/gen_api.py`. For a fork, `tools/extract_schema.py` recovers the schema straight from its app bundle.

</details>

<details>
<summary><b>Publish a release</b></summary>
<br>

Bump the version in `layout/DEBIAN/control` and `kLeadTweakVersion`, write `changelogs/<version>.md` (`## ru` and `## en` sections — the in-app update card shows them), commit and push, then:

```bash
tools/release.sh
```

It builds from the pushed commit and attaches `Lead.dylib` and the three debs to a GitHub release. IPAs aren't published here.

Before posting anything, run the preflight check. It fails on the mistakes that broke past releases (scanning every class at launch, main-queue observers and other waits that can hang launch, a stale or mismatched `release/`) and warns when a client lacks a class Lead hooks. `release.sh` runs it too:

```bash
python3 tools/preflight.py
```

It can't launch the clients: every IPA still needs a cold start on a real device, and launch changes need a tester on iOS 15/16.

</details>

<br>

## ❤️ Support

Lead is free. If you'd like to support development, open **Lead → Support** in the app for donation wallets:

<p>
  <img src="https://img.shields.io/badge/TON-0098EA?style=flat-square&logo=ton&logoColor=white" alt="TON">
  <img src="https://img.shields.io/badge/BTC-F7931A?style=flat-square&logo=bitcoin&logoColor=white" alt="Bitcoin">
  <img src="https://img.shields.io/badge/ETH-3C3C3D?style=flat-square&logo=ethereum&logoColor=white" alt="Ethereum">
  <img src="https://img.shields.io/badge/SOL-9945FF?style=flat-square&logo=solana&logoColor=white" alt="Solana">
  <img src="https://img.shields.io/badge/USDT-26A17B?style=flat-square&logo=tether&logoColor=white" alt="Tether">
</p>

<details>
<summary><b>⚠️ Disclaimer</b></summary>
<br>

Lead is an **independent modification** of the Telegram app. It is **not affiliated with, authorized or endorsed by Telegram Messenger LLP** or any of its affiliates. It is made for personal and educational use — use it at your own risk; the author takes no responsibility for any consequences of using it.

</details>

### 🙏 Acknowledgements
- **chocolate fluffy** — for the core code this project grew from
- [Rus-IP](https://github.com/Rus-IP) — deleted-message scopes and exclusions, read-state, notification and share extension fixes
- [Huseyin-Korkmaz](https://github.com/Huseyin-Korkmaz) — Turkish translation
- A fork of [Aj3radi/TGExtra](https://github.com/Aj3radi/TGExtra)

<br>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/footer-dark.svg">
  <img src="assets/footer-light.svg" width="100%" alt="Lead">
</picture>
