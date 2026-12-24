#!/usr/bin/env bash
set -euo pipefail

# Builds the ReJournal desktop app (Rust + egui, RattleCraft design tokens)
# for macOS Apple Silicon. Requires Rust (1.99.1 recommended) and Xcode
# Command Line Tools.

OUT="${1:-/tmp/re-journal-rattle-gui}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TOOLCHAIN="${RUST_TOOLCHAIN:-1.99.1}"

cd "$ROOT"

if command -v rustup >/dev/null 2>&1 && rustup toolchain list | grep -q "^${TOOLCHAIN}"; then
  CARGO=(cargo "+${TOOLCHAIN}")
else
  CARGO=(cargo)
fi

env -u CARGO_TARGET_AARCH64_APPLE_DARWIN_RUNNER "${CARGO[@]}" build --release --locked
cp "$ROOT/target/release/re-journal" "$OUT"
chmod +x "$OUT"
echo "Built $OUT"
