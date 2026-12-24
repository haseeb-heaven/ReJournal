# re-journal-rattle

ReJournal desktop app for the `rattle-ejournal` branch.

The interface is built with the real Rust **egui/eframe** UI library (no
hand-written Cocoa shim), styled with the neutral-gray design system and
tokens from [RattleCraft](https://github.com/codejunkie99/rattlecraft):

- Palettes: Dark, Medium, Gray, Light
- Surfaces: stage, chrome, panel, raised, control
- One accent for selection, focus, and switches; the main button is
  light-on-dark (or dark-on-light), never the accent
- Inter typography at 12/11/13/15 px, 24 px fields, 28 px buttons, 32 px tabs,
  288 px dock, 5/6/9/12 px corner radii

It has full parity with the Rust app: SQLite schema v3 storage, settings,
revision conflict handling, search/filter/tags, welcome screen, Entry/Settings
tabs, notices, modals, context menu, keyboard shortcuts (⌘N, ⌘S, ⌘F), and
strict JSON backup export/import.

## Screenshot

![ReJournal Rattle desktop app](screenshots/re-journal-rattle-gui.png)

## Source

- [`src/main.rs`](../src/main.rs) — app startup, CLI modes, database path.
- [`src/ui.rs`](../src/ui.rs) — egui interface and parity behavior.
- [`src/design.rs`](../src/design.rs) — RattleCraft tokens and palettes.
- [`assets/fonts/`](../assets/fonts/) — bundled Inter and JetBrains Mono fonts.
- `build-macos.sh` — macOS ARM64 release build helper.

## Build & run (macOS ARM64)

Requires Rust (1.99.1 recommended) and Xcode Command Line Tools.

```sh
bash re-journal-rattle/build-macos.sh /tmp/re-journal-rattle-gui
/tmp/re-journal-rattle-gui
```

Or run directly from the repository root:

```sh
cargo test --locked
cargo build --release --locked
./target/release/re-journal
```
