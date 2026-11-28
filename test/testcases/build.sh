#!/bin/bash

set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
ROOT=$(cd "$SCRIPT_DIR/../.." && pwd)
export PATH="$ROOT/compiler/bin:$PATH"
export GPR_PROJECT_PATH="$ROOT${GPR_PROJECT_PATH:+:$GPR_PROJECT_PATH}"

cd "$SCRIPT_DIR"

find */src -name '*.proto' -printf '%h\n' | sort -u | cut -d/ -f1 | while read -r i; do
	make -C "$i" 2>&1 | tee "$i/compile.log"
done
