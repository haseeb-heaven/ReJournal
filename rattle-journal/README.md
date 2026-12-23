# rattle-journal

Rattle port artifact for E-Journal on the `rattle-ejournal` branch.

This uses the macOS ARM64 Rattle toolchains:

- **rattle-mac** (https://github.com/saadfikri/rattle-mac) — macOS Apple Silicon wrapper/install flow and precompiled stdlib/toolchain layout.
- **rattle-mpe** (https://github.com/punnerud/rattle-mpe) — native Rattle compiler release used for Apple Silicon (`rattle-native-aarch64-macos-2026-12-19` / MPE releases).

Rattle is a research-preview Rust-like systems language. The full egui GUI from the Rust app is not available in Rattle's macOS toolchain, so this branch carries a real, buildable/runnable Rattle macOS ARM64 program that models the E-Journal entries.

## Source

- `main.rt` — Rattle program (prints the E-Journal sample entries).

## Build & run (macOS ARM64)

```sh
# 1) Install rattle-mac (installs compiler + precompiled stdlib + shim)
curl -fsSL https://raw.githubusercontent.com/saadfikri/rattle-mac/main/install.sh | bash
export PATH="$HOME/.rattle-mac/bin:$PATH"

# 2) Build
rattle-mac build rattle-journal/main.rt -o /tmp/rattle-journal

# 3) Run
/tmp/rattle-journal
```

## Verified run (macOS ARM64)

Built with `rattle-mac` wrapper + `rattle-mpe` native compiler (`rattle-aarch64-macos-2026-12-19`) and rattle-mac precompiled stdlib toolchain.

```text
$ /tmp/rattle-journal-bin
E-Journal (Rattle) - local-first journal
----------------------------------------
Entries:
  1. Coffee with coding [life, coding]
     I like coding and games tools while sipping coffee.
  2. Night owl [night, dev]
     Worked late on the journal editor.
  3. Reading list [books]
     Books and tea.

Selected: Coffee with coding
Status: Ready (Rattle macOS ARM64 build)
Toolchains: rattle-mac + rattle-mpe (macOS ARM64)
```
