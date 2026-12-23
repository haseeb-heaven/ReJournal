# E-Journal (Blood port)

**A quiet, local-first journal for the desktop — Blood GUI version.**

[![Version](https://img.shields.io/badge/version-0.1.0-blue.svg)](https://github.com/haseeb-heaven/e-journal/releases)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Blood](https://img.shields.io/badge/Blood-pkg%2Fui-red)

This branch (`blood-ejournal`) ports the e-journal editor to [Blood](https://github.com/anomalyco/blood) using Blood's first-party native GUI package (`pkg/ui`, `ui.run` + `WindowHost`). The Rust/egui + SQLite reference app remains on the [`develop`](https://github.com/haseeb-heaven/e-journal/tree/develop) branch.

## Screenshots (Blood GUI, real run)

| Editor | Settings (theme working) |
| --- | --- |
| ![Blood E-Journal editor](blood-journal/screenshots/blood-journal-editor.png) | ![Blood E-Journal settings](blood-journal/screenshots/blood-journal-settings.png) |

Captured from the real Blood GUI app running on macOS (native `pkg/ui` window).

## Ported editor features

- **Two-pane layout** — entry list on the left, editor on the right
- **Entry list** — select/open entries from the journal list
- **Search** — case-insensitive search across title, body, and tags
- **Tag filter** — filter entries by tag text, with clear-filters action
- **New entry** — create a fresh draft
- **Edit** — title, body, and tags fields
- **Dirty state** — unsaved-changes indicator
- **Save** — save edits to the selected entry
- **Save as new** — keep the current draft as a new entry
- **Duplicate** — duplicate the selected entry
- **Revert** — restore the selected entry's last saved content
- **Delete with confirmation** — explicit confirm/cancel before deleting
- **Word count** — live word count for the body
- **Timestamps** — created/updated metadata shown in the editor
- **Settings view** — working theme selection (Warm/Dark/Slate/Forest)

## Storage note

This Blood GUI port keeps entries in memory for the running session (session-local editor state). The original Rust e-journal on `develop` stores data locally in SQLite and supports JSON backup import/export.

## Source

- [`blood-journal/main.blood`](blood-journal/main.blood) — Blood GUI app (`namespace bj`, entry `bj.main`)
- [`blood-journal/package.blood`](blood-journal/package.blood) — Blood package manifest
- [`blood-journal/screenshots/`](blood-journal/screenshots/) — screenshots captured from the running Blood GUI

## Build / run (Blood)

```sh
# from a Blood workspace containing this package
blood check pkg/bj-gui
blood build --dev bj.main -o /tmp/blood-ejournal
/tmp/blood-ejournal
```

## Rust reference

The original cross-platform Rust/egui + SQLite implementation, tests, and release workflow are on the [`develop`](https://github.com/haseeb-heaven/e-journal/tree/develop) branch.

## License

MIT. See [LICENSE](LICENSE).
