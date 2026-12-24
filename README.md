# E-Journal

**A quiet, local-first journal for the desktop.**

[![Version](https://img.shields.io/badge/version-0.2.0-blue.svg)](CHANGELOG.md)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Rust](https://img.shields.io/badge/Rust-2021-orange?logo=rust)
![Platforms](https://img.shields.io/badge/platforms-macOS%20%7C%20Windows%20%7C%20Linux-blue)

E-Journal is a private, single-user desktop journal built in Rust with
[egui](https://github.com/emilk/egui) and SQLite. It opens like a notebook:
your entries on the left, a calm writing surface on the right. No account, no
cloud, and no background synchronization.

<img src="docs/screenshots/journal-warm.png" width="1200">

## Highlights

- **Focused two-pane layout** — browse, search, and write without leaving the window.
- **Four themes** — Warm, Dark, Slate, and Forest, with a persistent choice.
- **Comfortable settings** — text size, startup behavior, backup controls, and an About panel.
- **Local SQLite storage** — versioned schema, parameterized SQL, and transactional writes.
- **Search and tags** — search titles and body text, then narrow the list by tag.
  Tags are comma-separated; write `\,` inside a tag to keep a literal comma.
- **Safe editing** — unsaved-change prompts when switching entries or closing the window.
- **Right-click entry actions** — open, create, duplicate, copy text, or delete any
  entry from its context menu in the list.
- **Confirmed deletes** — destructive actions require an explicit confirmation.
- **JSON backup and restore** — validated before import and applied in a single transaction.
- **Visible failures** — save, database, and backup errors are reported in the UI instead of being swallowed.
- **Tested end to end** — unit tests plus process-level E2E tests that run the real binary.

## Screenshots

| Warm theme | Dark theme |
| --- | --- |
| <img src="docs/screenshots/journal-warm.png" width="1200"> | <img src="docs/screenshots/journal-dark.png" width="1200"> |

| Settings and About | Forest welcome screen |
| --- | --- |
| <img src="docs/screenshots/journal-settings.png" width="1200"> | <img src="docs/screenshots/journal-welcome.png" width="1200"> |

| New entry in the Slate theme |
| --- |
| <img src="docs/screenshots/journal-new-entry.png" width="1200"> |

The screenshots were captured from the running desktop application.

## Rust vs Blood vs Rattle (real macOS ARM64 runs)

Measured on macOS ARM64 (Apple Silicon) on 2026-12-24 using the real built binaries below. All three are release builds (`cargo build --release`; Blood `blood build --release`). GUI idle RSS/CPU was sampled with `ps` after launch (5 samples over ~5s, 2.5s settle, fresh per-app HOME). Startup/version and smoke timing use `/usr/bin/time -l` (median of 5 runs).

| Metric (real run) | Rust (egui, `develop`) | Blood (pkg/ui, `blood-ejournal`) | Rattle (Rust/egui + RattleCraft, `rattle-ejournal`) |
| --- | --- | --- | --- |
| Binary | `re-journal` (Rust/egui release build) | `re-journal-blood` (Blood 0.0.20 release build) | `re-journal` (`ReJournal 0.2.0`, Rust/egui + RattleCraft release build) |
| Binary size | 13.9M (14,539,344 bytes) | 1.3M (1,337,605 bytes) | 15.3M (16,091,648 bytes) |
| GUI idle RSS (`ps`, 5 samples) | 101.1 MB avg (102,960-104,752 KB) | 82.6 MB avg (84,240-85,296 KB) | 101.8 MB avg (104,160-104,336 KB) |
| GUI idle CPU (`ps`, 5 samples) | 0.0-0.1% (avg 0.02%) | 0.8-0.9% (avg 0.88%) | 0.0% (all 5 samples) |
| Startup/version (`/usr/bin/time -l`) | `--version`: ~0.01s real, 7.4M max RSS, 2.2M peak footprint, 44.6M instructions, 20.3M cycles | GUI app (no `--version` flag) | `--version`: ~0.01s real, 7.4M max RSS, 2.2M peak footprint, 45.2M instructions, 17.7M cycles |
| Smoke test (`--smoke-test`) | `SMOKE_OK entries=1 version=0.2.0` (0.01s real, 3.2M peak footprint, 86.4M instructions) | n/a (in-memory GUI port) | `SMOKE_OK entries=1 version=0.2.0` (0.02s real, 3.2M peak footprint, 86.1M instructions) |
| Storage/model | SQLite + JSON backup/import (full Rust app) | In-memory session state (Blood GUI port) | SQLite + JSON backup/import (full Rust app) |
| Toolchain | Rust + egui/eframe | Blood 0.0.20 (`pkg/ui`) | Rust + egui/eframe + RattleCraft tokens and bundled Inter/JetBrains Mono fonts |

Notes: the Rattle branch is the full Rust/egui app restyled with the RattleCraft neutral-gray design system (Dark/Medium/Gray/Light palettes, single accent, light-on-dark primary buttons) and bundled fonts; it has full parity with `develop`. Blood remains an in-memory GUI port. Screenshots below are real runs.

### Rust (egui)

<img src="docs/screenshots/journal-warm.png" width="100%">

### Blood (pkg/ui)

<img src="docs/screenshots/blood-journal-settings.png" width="100%">

### Rattle (Rust/egui + RattleCraft)

<img src="docs/screenshots/rattle-journal-gui.png" width="100%">

## Versioning and changelog

E-Journal follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
The current release is **0.2.0**; the application version is shown in the
window, in `--version`, and in **Settings → About**.

Release history lives in [CHANGELOG.md](CHANGELOG.md).

## Platform support

E-Journal is a native cross-platform application. The same Rust codebase runs on:

- **macOS**
- **Windows**
- **Linux**
- **The web**, as a WebAssembly build (see [Web build](#web-build))

**Verification:** this release was built, tested, and manually exercised on
macOS (Apple Silicon) with Rust stable. The screenshots above were captured
from the running macOS build. Windows and Linux are supported targets through
the same `eframe`/`egui` and bundled-SQLite stack.

### Prerequisites

- A current stable Rust toolchain (`rustup` recommended).
- macOS: Xcode Command Line Tools.
- Windows: the MSVC Rust toolchain and Visual Studio C++ build tools.
- Linux: a working X11 or Wayland session, a GPU driver, and the usual
  windowing development packages (for Debian/Ubuntu: `build-essential`,
  `pkg-config`, `libxkbcommon-dev`, `libwayland-dev`, `libx11-dev`, and
  `libxcb1-dev`).

## Download

Prebuilt **0.2.0** binaries are attached to the
[latest release](https://github.com/haseeb-heaven/ReJournal/releases/latest):

| Platform | Download |
| --- | --- |
| macOS (Apple Silicon) | `re-journal-macos-arm64.zip` |
| macOS (Intel) | `re-journal-macos-x86_64.zip` |
| Windows x86_64 | `re-journal-windows-x86_64.zip` |
| Linux x86_64 | `re-journal-linux-x86_64.zip` |

Each archive includes the application, README, and MIT license. Release
checksums are published as `SHA256SUMS.txt`. The macOS builds are not
code-signed; use right-click → **Open** if Gatekeeper blocks the first launch.

## Build and run

From the repository root:

```sh
cargo run --release
```

For a debug build:

```sh
cargo build
./target/debug/re-journal
```

The application creates its database automatically on first launch.

## Web build

The same interface also runs in a browser through WebAssembly. The web build
keeps entries in this browser's `localStorage`, so it stays local to the
machine and needs no server-side component.

### Prerequisites

```sh
rustup target add wasm32-unknown-unknown
cargo install --locked trunk
```

### Run it locally

```sh
trunk serve --open
```

`trunk` builds the `wasm32-unknown-unknown` target, generates the
`wasm-bindgen` bindings, and serves the result on <http://127.0.0.1:8080>.
For a static bundle:

```sh
trunk build --release
```

The bundle is written to `dist/` and can be hosted on any static file server.

The web build is configured by `Trunk.toml` and built from `src/web.rs`; the
`native` Cargo feature is disabled so the SQLite, file-dialog, and other
desktop dependencies are left out.

**Verification:** the web build was built and exercised in Chrome on macOS —
entries were created, saved, and reloaded from browser storage.

## Where your journal lives

The desktop build stores its SQLite database in the operating system's per-user
application data directory:

| Platform | Database path |
| --- | --- |
| macOS | `~/Library/Application Support/com.HaseebHeaven.E-Journal/e-journal.sqlite3` |
| Windows | `%APPDATA%\HaseebHeaven\E-Journal\data\e-journal.sqlite3` |
| Linux | `${XDG_DATA_HOME:-~/.local/share}/e-journal/e-journal.sqlite3` |

The exact path is shown in **Settings → Your data**. If you used the earlier
Journal build, E-Journal opens that existing database in place when no
E-Journal database exists yet, so upgrading keeps your entries. If both
databases exist, the E-Journal database is used and the old files are left
untouched.

## Backups

- **Export** writes a complete, versioned JSON snapshot to a file you choose.
- **Import** validates the entire file before touching the database and parses
  it as a stream instead of loading a second full copy into memory. A valid
  backup replaces the current journal inside one SQLite transaction, so a
  failure leaves the existing data intact.
- Backups are ordinary files under your control. This app does not synchronize
  them anywhere.

Journal data is stored **unencrypted** in a local SQLite database, and backups
are plain JSON. Use your operating system's disk encryption and store backups
in a location you trust.

## Settings

Open **Settings** from the sidebar or the tab bar to configure:

- **Theme** — Warm, Dark, Slate, or Forest.
- **Text size** — Small, Default, or Large; applies to the whole interface.
- **Startup** — open the most recent entry automatically, or start on the welcome screen.
- **Your data** — view the database path and run backup/restore.
- **About** — version, platform support, and license.
- **Keyboard shortcuts** — a quick reference.

Preferences are stored alongside the journal and survive restarts.

### Keyboard shortcuts

| Action | Shortcut |
| --- | --- |
| New entry | `Cmd/Ctrl+N` |
| Save entry | `Cmd/Ctrl+S` |
| Focus search | `Cmd/Ctrl+F` |

### Command line

```text
Usage: e-journal [OPTIONS]

  -h, --help        Show help
  -V, --version     Show the application version
      --smoke-test  Run the end-to-end smoke test
```

The smoke test requires a disposable directory:

```sh
E_JOURNAL_SMOKE_DIR=/tmp/e-journal-smoke ./target/release/e-journal --smoke-test
```

It exercises database creation, CRUD, settings, backup export, delete,
transactional restore, and reopening the database without opening a window.

## Architecture

```text
src/
├── main.rs      CLI modes, startup, database location, native eframe lifecycle
├── model.rs     Entry types, validation, tag normalization, search matching
├── storage.rs   SQLite schema/migrations, CRUD, queries, settings
├── backup.rs    Versioned JSON backup validation and transactional restore
├── smoke.rs     Headless end-to-end workflow used by the E2E suite
└── ui.rs        App state, themes, entry list/editor, settings, feedback

tests/
└── cli_e2e.rs   Process-level E2E tests driven by assert_cmd
```

Design boundaries:

- Widgets never contain SQL; all database access goes through `storage`.
- Backup import validates every entry before changing stored data.
- Domain validation lives in `model`, and database writes use parameterized SQL.
- Destructive operations use transactions or explicit confirmation.
- The UI reports storage and backup failures instead of discarding edits silently.

## Validation

Run the full local check suite:

```sh
cargo fmt --check
cargo test
cargo clippy --all-targets --all-features -- -D warnings
cargo build
cargo build --release
```

The suite currently includes **78 unit tests** and **7 process-level E2E
tests** (`assert_cmd`) covering:

- entry validation, tag normalization, search, filters, and CLI parsing;
- schema initialization and migration, CRUD, revisions, timestamps, settings,
  permission hardening, and transactional restore;
- backup round-trips, malformed files, unsupported versions, duplicate ids, and
  unsafe restored ids;
- UI rendering in every theme, the welcome screen, new entries, modal states,
  stale saves, delete conflicts, and draft preservation;
- running the real binary for `--version`, `--help`, `--smoke-test`, and the
  complete create/update/export/delete/import/reopen workflow.

The web build is checked separately, because it compiles a different subset of
the crate:

```sh
cargo clippy --target wasm32-unknown-unknown --no-default-features -- -D warnings
trunk build --release
```

Code is reviewed with OpenQodex before release pushes.

## Branches

| Branch | Purpose |
| --- | --- |
| `master` | Stable, release-ready code |
| `develop` | Active integration branch |
| `feature` | Feature work |

## License

Released under the [MIT License](LICENSE).

Copyright © 2026 Haseeb Mir.
