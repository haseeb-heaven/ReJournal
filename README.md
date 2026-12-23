# E-Journal (Blood port)

**A quiet, local-first journal for the desktop — Blood GUI version.**

[![Version](https://img.shields.io/badge/version-0.1.0-blue.svg)](CHANGELOG.md)
[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE)
![Blood](https://img.shields.io/badge/Blood-pkg%2Fui-red)
![Platform](https://img.shields.io/badge/platform-macOS%20(native%20GUI)-blue)

This branch (`blood-ejournal`) ports the e-journal editor to [Blood](https://github.com/anomalyco/blood) using Blood's first-party native GUI package (`pkg/ui`, `ui.run` + `WindowHost`). The Rust/egui + SQLite reference app remains on the [`develop`](https://github.com/haseeb-heaven/e-journal/tree/develop) branch.

![E-Journal running in Blood](blood-journal/screenshots/blood-journal.png)

## Screenshot

Captured from the real Blood GUI app running on macOS (native `pkg/ui` window). This is the Blood build's own screenshot (not a Rust/egui screenshot).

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
- **Settings view** — in-app settings/info panel

## Storage note

This Blood GUI port keeps entries in memory for the running session (session-local editor state). The original Rust e-journal on `develop` stores data locally in SQLite and supports JSON backup import/export.

## Source

- [`blood-journal/main.blood`](blood-journal/main.blood) — Blood GUI app (`namespace bj`, entry `bj.main`)
- [`blood-journal/package.blood`](blood-journal/package.blood) — Blood package manifest
- [`blood-journal/screenshots/blood-journal.png`](blood-journal/screenshots/blood-journal.png) — screenshot captured from the running Blood GUI

## Build / run (Blood)

### Prerequisites

- [Blood](https://github.com/anomalyco/blood) toolchain (built/verified with Blood 0.0.19)
- macOS with Xcode Command Line Tools (for native GUI build/link)

This package depends on Blood's `ui` and `ui.tokens`. Check/build it inside a Blood workspace that includes `pkg/ui`.

```sh
# from a Blood workspace containing this package
blood check pkg/bj-gui
blood build --dev bj.main -o /tmp/blood-ejournal
/tmp/blood-ejournal
```

Adjust the package path/name to where you place this package in your Blood workspace.

## Rust reference

The original cross-platform Rust/egui + SQLite implementation, tests, and release workflow are on the [`develop`](https://github.com/haseeb-heaven/e-journal/tree/develop) branch.

## License

MIT. See [LICENSE](LICENSE).
