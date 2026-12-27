#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
g++ -O3 -std=c++17 -shared -fPIC ingleton_elimination.cpp -o ingleton_elimination.so
python3 -B controls.py
