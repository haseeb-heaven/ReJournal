# ReJournal (Rattle port)

**A quiet, local-first journal for the desktop — Rattle macOS ARM64 version.**

[![Version](https://img.shields.io/badge/version-0.2.0-blue.svg)](https://github.com/haseeb-heaven/ReJournal/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Rattle](https://img.shields.io/badge/Rattle-macOS%20ARM64-orange)

This branch (`rattle-ejournal`) ports the ReJournal to Rattle on macOS ARM64 (Apple Silicon) using a Rattle `main.rt` entry plus a small native Cocoa shim (`gui_shim.m`) linked via `unsafe extern "C"`. The Rust/egui + SQLite reference app remains on the [`develop`](https://github.com/haseeb-heaven/ReJournal/tree/develop) branch.

## Screenshots (real Rattle GUI run)

| Rattle GUI | Rattle run |
| --- | --- |
| <img src="re-journal-rattle/screenshots/re-journal-rattle-gui.png" width="1200"> | <img src="re-journal-rattle/screenshots/re-journal-rattle-run.png" width="1200"> |

## Ported editor features

- **Two-pane layout** — entry list on the left, editor on the right
- **Entry list** — select/open entries from the journal list
- **Edit** — title, body, and tags fields
- **Status** — ready/editing status shown in the header
- **Native macOS GUI** — Rattle-built binary with Cocoa window shim (`gui_shim.m`)

## Benchmarks (real macOS ARM64 runs, 2026-12-24)

Measured on macOS ARM64 (Apple Silicon). GUI idle RSS/CPU sampled with `ps` (5 samples over ~5s, 2.5s settle). Sizes from the real built binaries.

| Metric | Rust (egui) | Blood (pkg/ui) | Rattle (native GUI) |
| --- | ---: | ---: | ---: |
| Binary size | 13M (14,150,864 B) | 2.8M (2,975,275 B) | 246K (251,824 B) |
| GUI idle RSS (avg, 5 samples) | 97.1 MB | 81.3 MB | 106.4 MB |
| GUI idle CPU (samples) | 0.0-14.2% | 1.2-1.3% | 2.5-4.3% |
| `--version` startup (`/usr/bin/time -l`) | 0.01s, 2.2M peak footprint, 49.2M instructions | n/a (GUI app) | n/a (GUI app) |
| Smoke test (Rust) | `SMOKE_OK entries=1` (0.04s, 3.0M peak footprint) | n/a | n/a |

## Storage note

This Rattle GUI port keeps entries in memory for the running session. The original Rust ReJournal on `develop` stores data locally in SQLite and supports JSON backup import/export.

## Source

- [`re-journal-rattle/main.rt`](re-journal-rattle/main.rt) — Rattle app source (entry data + GUI launch via extern C)
- [`re-journal-rattle/gui_shim.m`](re-journal-rattle/gui_shim.m) — native macOS Cocoa shim used by the Rattle app
- [`re-journal-rattle/build-macos.sh`](re-journal-rattle/build-macos.sh) — build helper
- [`re-journal-rattle/screenshots/`](re-journal-rattle/screenshots/) — screenshots from the real Rattle GUI run

## Build / run (macOS ARM64)

Requires `rattle-mac` installed (`~/.rattle-mac`) and Xcode Command Line Tools.

```sh
# from this branch root
bash re-journal-rattle/build-macos.sh /tmp/re-journal-rattle-gui
/tmp/re-journal-rattle-gui
```

## Rust reference

The original cross-platform Rust/egui + SQLite implementation, tests, and release workflow are on the [`develop`](https://github.com/haseeb-heaven/ReJournal/tree/develop) branch.

## License

MIT. See [LICENSE](LICENSE).
