#!/bin/sh
# Run from .ultramath/smx9ff8n0/m3. Optional X performs the full bounded search after controls.
set -eu
g++ -O3 -march=native -std=c++17 -fopenmp -Wall -Wextra -o search_r4_128 search_r4_128.cpp
g++ -O3 -march=native -std=c++17 -fopenmp -Wall -Wextra -o dump_generated dump_generated.cpp
python3 validate_generator.py
python3 pair_count_audit.py
if [ "$#" -gt 0 ]; then
    exec ./search_r4_128 4 "$1" "${2:-4}"
fi
