# ReJournal (Rattle desktop branch)

**A quiet, local-first journal for the desktop — Rust + egui with the RattleCraft design system.**

[![Version](https://img.shields.io/badge/version-0.2.0-blue.svg)](https://github.com/haseeb-heaven/ReJournal/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Rust](https://img.shields.io/badge/Rust-egui%200.37-orange)
![macOS](https://img.shields.io/badge/macOS-ARM64-black)

This branch (`rattle-ejournal`) is the native macOS ARM64 desktop build of
ReJournal. The UI uses the real Rust **egui/eframe** library, styled
with the neutral-gray tokens and palettes from
[RattleCraft](https://github.com/codejunkie99/rattlecraft) (no Cocoa shim).

## Screenshot

<img src="re-journal-rattle/screenshots/re-journal-rattle-gui.png" width="100%">

## Features

- **Two-pane layout** — 288 px entry dock and editor stage
- **RattleCraft design system** — Dark, Medium, Gray, Light palettes; stage /
  chrome / panel / raised / control surfaces; single accent; light-on-dark
  primary buttons; bundled Inter and JetBrains Mono fonts
- **Entry list** — search, tag filter, context menu (open, new, duplicate,
  copy text, delete)
- **Editor** — validated title, body, and tags with unsaved-change tracking,
  conflict detection, save as new, revert, and delete confirmation
- **SQLite persistence** — schema v3 database with settings, revision tokens,
  and transactional writes
- **Backup** — strict JSON export and transactional import with conflict checks
- **Settings** — theme, text size, startup behavior, database path, backup
  controls, about, and shortcut reference
- **Welcome screen, Entry/Settings tabs, notices, modals, keyboard shortcuts**
  (⌘N, ⌘S, ⌘F)
- **Tests** — unit tests, UI render tests for every palette, and CLI e2e tests

## Build / run (macOS ARM64)

Requires Rust (1.99.1 recommended) and Xcode Command Line Tools.

```sh
# from this branch root
bash re-journal-rattle/build-macos.sh /tmp/re-journal-rattle-gui
/tmp/re-journal-rattle-gui
```

Or with Cargo directly:

```sh
env -u CARGO_TARGET_AARCH64_APPLE_DARWIN_RUNNER cargo test --locked
cargo build --release --locked
./target/release/re-journal
```

## Source

- [`src/design.rs`](src/design.rs) — RattleCraft colors, palettes, type scale, sizes
- [`src/ui.rs`](src/ui.rs) — egui interface, modals, shortcuts, settings
- [`src/main.rs`](src/main.rs) — startup, CLI modes, database path
- [`src/model.rs`](src/model.rs), [`src/storage.rs`](src/storage.rs), [`src/backup.rs`](src/backup.rs) — validation, SQLite schema v3, JSON backups
- [`assets/fonts/`](assets/fonts/) — bundled Inter and JetBrains Mono (OFL)
- [`re-journal-rattle/`](re-journal-rattle/) — branch notes, build helper, screenshots

## License

MIT. See [LICENSE](LICENSE). Bundled fonts are licensed under the SIL Open
Font License (see `assets/fonts/OFL-*.txt`).
