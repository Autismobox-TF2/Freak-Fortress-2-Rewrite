#!/bin/bash
# Usage, in Git Bash on Windows: compile.sh "<Team Fortress 2 folder>" [extra vrad options]
# Afterwards, run buildcubemaps in the game (HDR on), then pack.sh, which makes the file small.
set -e
cd "$(dirname "$0")"
T="$1"; shift
B="$T/bin/x64"; N=arena_bosstest
python build.py
python gameinfo.py "$(cygpath -m "$T")"
cp -r content/* mod/
G="$(cygpath -w "$PWD/mod")"
"$B/vbsp.exe" -game "$G" $N
"$B/vvis.exe" -game "$G" $N
"$B/vrad.exe" -game "$G" -both -StaticPropLighting "$@" $N
(cd content && find . -type f | sed 's|^\./||') | while read -r f; do echo "$f"; cygpath -w "$PWD/content/$f"; done > files.txt
"$B/bspzip.exe" -game "$G" -addlist $N.bsp files.txt $N.bsp
