# ReJournal (Rattle port)

**A quiet, local-first journal for the desktop — Rattle macOS ARM64 version.**

[![Version](https://img.shields.io/badge/version-0.2.0-blue.svg)](https://github.com/haseeb-heaven/ReJournal/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Rattle](https://img.shields.io/badge/Rattle-macOS%20ARM64-orange)

This branch (`rattle-ejournal`) ports the e-journal to Rattle on macOS ARM64 (Apple Silicon) using a Rattle `main.rt` entry plus a small native Cocoa shim (`gui_shim.m`) linked via `unsafe extern "C"`. The Rust/egui + SQLite reference app remains on the [`develop`](https://github.com/haseeb-heaven/ReJournal/tree/develop) branch.

## Screenshots (real Rattle GUI run)

| Rattle GUI | Rattle run |
| --- | --- |
| <img src="rattle-journal/screenshots/rattle-journal-gui.png" width="800"> | <img src="rattle-journal/screenshots/rattle-journal-run.png" width="800"> |

## Ported editor features

- **Two-pane layout** — entry list on the left, editor on the right
- **Entry list** — select/open entries from the journal list
- **Edit** — title, body, and tags fields
- **Status** — ready/editing status shown in the header

## Storage note

This Rattle GUI port keeps entries in memory for the running session. The original Rust e-journal on `develop` stores data locally in SQLite and supports JSON backup import/export.

## Source

- [`rattle-journal/main.rt`](rattle-journal/main.rt) — Rattle app source (entry data + GUI launch via extern C)
- [`rattle-journal/gui_shim.m`](rattle-journal/gui_shim.m) — native macOS Cocoa shim used by the Rattle app
- [`rattle-journal/build-macos.sh`](rattle-journal/build-macos.sh) — build helper
- [`rattle-journal/screenshots/`](rattle-journal/screenshots/) — screenshots from the real Rattle GUI run

## Build / run (macOS ARM64)

Requires `rattle-mac` installed (`~/.rattle-mac`) and Xcode Command Line Tools.

```sh
# from this branch root
bash rattle-journal/build-macos.sh /tmp/rattle-journal-gui
/tmp/rattle-journal-gui
```

## Rust reference

The original cross-platform Rust/egui + SQLite implementation, tests, and release workflow are on the [`develop`](https://github.com/haseeb-heaven/ReJournal/tree/develop) branch.

## License

MIT. See [LICENSE](LICENSE).
