# re-journal-rattle

Rattle GUI port for ReJournal on the `rattle-ejournal` branch.

This uses the macOS ARM64 Rattle toolchains:

- **rattle-mac** (https://github.com/saadfikri/rattle-mac) — macOS Apple Silicon wrapper/install flow and precompiled stdlib/toolchain layout.
- **rattle-mpe** (https://github.com/punnerud/rattle-mpe) — native Rattle compiler release used for Apple Silicon (`rattle-native-aarch64-macos-2026-12-19` / MPE releases).

The app is written in Rattle (`main.rt`) and built as a native macOS ARM64 GUI binary. The Rattle code calls a small native Cocoa shim (`gui_shim.m`) through `unsafe extern "C"` for the macOS window/widgets (Rattle currently has no built-in GUI package like Blood's `pkg/ui`).

## Screenshot (real Rattle GUI run)

![Rattle ReJournal GUI](screenshots/re-journal-rattle-gui.png)

## Source

- `main.rt` — Rattle app source (entry data + GUI launch via extern C).
- `gui_shim.m` — native macOS Cocoa shim used by the Rattle app (window/list/editor fields).
- `build-macos.sh` — build helper.

## Build & run (macOS ARM64)

```sh
# Install rattle-mac (compiler + precompiled stdlib + shim)
curl -fsSL https://raw.githubusercontent.com/saadfikri/rattle-mac/main/install.sh | bash

# Build (manual link shown for GUI shim)
R=/Users/you/.rattle-mac/bin/rattle
T=/Users/you/.rattle-mac/toolchain
WORK=/tmp/rattle-gui.build
mkdir -p "$WORK"
$R interface --library-crates core,os,access,heap,global,alloc,std --crate-name ejournal_rattle_gui --target aarch64-macos --output $WORK/app.rti --codegen-output $WORK/app.rtc \
  --interface $T/core/core.interface --interface $T/os/os.interface --interface $T/access/access.interface --interface $T/heap/heap.interface --interface $T/global/global.interface --interface $T/alloc/alloc.interface --interface $T/std/std.interface \
  --codegen-interface $T/core/core.codegen-interface --codegen-interface $T/os/os.codegen-interface --codegen-interface $T/access/access.codegen-interface --codegen-interface $T/heap/heap.codegen-interface --codegen-interface $T/global/global.codegen-interface --codegen-interface $T/alloc/alloc.codegen-interface --codegen-interface $T/std/std.codegen-interface \
  re-journal-rattle/main.rt
$R object --library-crates core,os,access,heap,global,alloc,std --crate-name ejournal_rattle_gui --target aarch64-macos --baseline --output $WORK/app.object \
  --interface $T/core/core.interface --interface $T/os/os.interface --interface $T/access/access.interface --interface $T/heap/heap.interface --interface $T/global/global.interface --interface $T/alloc/alloc.interface --interface $T/std/std.interface \
  --codegen-interface $T/core/core.codegen-interface --codegen-interface $T/os/os.codegen-interface --codegen-interface $T/access/access.codegen-interface --codegen-interface $T/heap/heap.codegen-interface --codegen-interface $T/global/global.codegen-interface --codegen-interface $T/alloc/alloc.codegen-interface --codegen-interface $T/std/std.codegen-interface \
  re-journal-rattle/main.rt
$R link --library-crates core,os,access,heap,global,alloc,std --crate-name ejournal_rattle_gui --target aarch64-macos --unproved --output $WORK/app.linked.o \
  $T/core/core.object $T/os/os.object $T/access/access.object $T/heap/heap.object $T/global/global.object $T/alloc/alloc.object $T/std/std.object $WORK/app.object
clang -arch arm64 $WORK/app.linked.o ~/.rattle-mac/shim/shim.o ~/.rattle-mac/shim/threads.o re-journal-rattle/gui_shim.m -framework Cocoa -o /tmp/re-journal-rattle-gui
/tmp/re-journal-rattle-gui
```
