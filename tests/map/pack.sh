#!/bin/bash
# Usage: pack.sh "<Team Fortress 2 folder>" [map.bsp]
set -e
cd "$(dirname "$0")"
"$1/bin/x64/bspzip.exe" -game "$(cygpath -w "$PWD/mod")" -repack -compress "${2:-arena_bosstest.bsp}"
