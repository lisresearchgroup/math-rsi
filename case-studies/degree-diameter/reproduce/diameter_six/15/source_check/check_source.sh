#!/usr/bin/env bash
# Recompute the source distance certificate in a writable scratch directory.
set -eu
if [ "$#" != 2 ]; then
    echo "usage: bash check_source.sh SOURCE.txt NEW_OUTPUT_DIRECTORY" >&2
    exit 2
fi
source_graph=$(realpath "$1")
code=$(cd "$(dirname "$0")" && pwd)
mkdir "$2"
cd "$2"
for unit in profile_structure verify_core verify_tail enumerate_cross verify_residual; do
    c++ -std=c++20 -O3 -march=native "$code/$unit.cpp" -o "$unit"
done
./profile_structure "$source_graph" > PROFILE.log
./verify_core H11.core.i32 0 16384 > H11_000000_016384.log
./verify_core H11.core.i32 16384 177156 > H11_016384_177156.log
./verify_tail TAIL.core.i32 > TAIL.log
./enumerate_cross > CROSS_ENUM.log
./verify_residual "$source_graph" TAIL_RESIDUAL.i32 TAIL_WITNESSES.i32 > TAIL_RESIDUAL.log
for first in 0 297528 595056; do
    past=$((first+297528))
    ./verify_residual "$source_graph" CROSS_RESIDUAL.i32 "CROSS_WITNESSES_${first}_${past}.i32" "$first" "$past" > "CROSS_${first}_${past}.log"
done
python3 "$code/summarize.py"
