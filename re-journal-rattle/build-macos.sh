#!/usr/bin/env bash
set -euo pipefail

# Builds the Rattle ReJournal GUI on macOS Apple Silicon using rattle-mac + rattle-mpe.
# Requires: rattle-mac installed (~/.rattle-mac) and Xcode Command Line Tools.

RATTLE_MAC_HOME="${RATTLE_MAC_HOME:-$HOME/.rattle-mac}"
RATTLE_BIN="${RATTLE_BIN:-$RATTLE_MAC_HOME/bin/rattle}"
TOOLCHAIN="${RATTLE_MAC_HOME}/toolchain"
SHIM_DIR="${RATTLE_MAC_HOME}/shim"
OUT="${1:-/tmp/re-journal-rattle-gui}"
WORK="${OUT}.build"
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
NAME="ejournal_rattle_gui"

mkdir -p "$WORK"
"$RATTLE_BIN" interface --library-crates core,os,access,heap,global,alloc,std --crate-name "$NAME" --target aarch64-macos \
  --output "$WORK/$NAME.rti" --codegen-output "$WORK/$NAME.rtc" \
  --interface "$TOOLCHAIN/core/core.interface" --interface "$TOOLCHAIN/os/os.interface" --interface "$TOOLCHAIN/access/access.interface" --interface "$TOOLCHAIN/heap/heap.interface" --interface "$TOOLCHAIN/global/global.interface" --interface "$TOOLCHAIN/alloc/alloc.interface" --interface "$TOOLCHAIN/std/std.interface" \
  --codegen-interface "$TOOLCHAIN/core/core.codegen-interface" --codegen-interface "$TOOLCHAIN/os/os.codegen-interface" --codegen-interface "$TOOLCHAIN/access/access.codegen-interface" --codegen-interface "$TOOLCHAIN/heap/heap.codegen-interface" --codegen-interface "$TOOLCHAIN/global/global.codegen-interface" --codegen-interface "$TOOLCHAIN/alloc/alloc.codegen-interface" --codegen-interface "$TOOLCHAIN/std/std.codegen-interface" \
  "$SRC_DIR/main.rt"
"$RATTLE_BIN" object --library-crates core,os,access,heap,global,alloc,std --crate-name "$NAME" --target aarch64-macos --baseline \
  --output "$WORK/$NAME.object" \
  --interface "$TOOLCHAIN/core/core.interface" --interface "$TOOLCHAIN/os/os.interface" --interface "$TOOLCHAIN/access/access.interface" --interface "$TOOLCHAIN/heap/heap.interface" --interface "$TOOLCHAIN/global/global.interface" --interface "$TOOLCHAIN/alloc/alloc.interface" --interface "$TOOLCHAIN/std/std.interface" \
  --codegen-interface "$TOOLCHAIN/core/core.codegen-interface" --codegen-interface "$TOOLCHAIN/os/os.codegen-interface" --codegen-interface "$TOOLCHAIN/access/access.codegen-interface" --codegen-interface "$TOOLCHAIN/heap/heap.codegen-interface" --codegen-interface "$TOOLCHAIN/global/global.codegen-interface" --codegen-interface "$TOOLCHAIN/alloc/alloc.codegen-interface" --codegen-interface "$TOOLCHAIN/std/std.codegen-interface" \
  "$SRC_DIR/main.rt"
"$RATTLE_BIN" link --library-crates core,os,access,heap,global,alloc,std --crate-name "$NAME" --target aarch64-macos --unproved \
  --output "$WORK/$NAME.linked.o" \
  "$TOOLCHAIN/core/core.object" "$TOOLCHAIN/os/os.object" "$TOOLCHAIN/access/access.object" "$TOOLCHAIN/heap/heap.object" "$TOOLCHAIN/global/global.object" "$TOOLCHAIN/alloc/alloc.object" "$TOOLCHAIN/std/std.object" "$WORK/$NAME.object"
xcrun cc -arch arm64 "$WORK/$NAME.linked.o" "$SHIM_DIR/shim.o" "$SHIM_DIR/threads.o" "$SRC_DIR/gui_shim.m" -fobjc-arc -framework Cocoa -o "$OUT"
echo "Built $OUT"
