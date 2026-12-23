#!/usr/bin/env bash
set -euo pipefail

# Builds the Rattle E-Journal port on macOS Apple Silicon using rattle-mac.
# Requires: https://github.com/saadfikri/rattle-mac installed (provides ~/.rattle-mac toolchain)
# Compiler: https://github.com/punnerud/rattle-mpe (native aarch64-macos release)

RATTLE_MAC_HOME="${RATTLE_MAC_HOME:-$HOME/.rattle-mac}"
if [ ! -x "$RATTLE_MAC_HOME/bin/rattle-mac" ]; then
  echo "rattle-mac not found. Install: curl -fsSL https://raw.githubusercontent.com/saadfikri/rattle-mac/main/install.sh | bash" >&2
  exit 1
fi

"$RATTLE_MAC_HOME/bin/rattle-mac" build "$(dirname "$0")/main.rt" -o "${1:-/tmp/rattle-journal}"
echo "Built ${1:-/tmp/rattle-journal}"
