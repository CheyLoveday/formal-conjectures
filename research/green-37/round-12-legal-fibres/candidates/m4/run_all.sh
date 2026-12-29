#!/bin/sh
set -eu
python3 verify_graphs.py > out/verify_graphs.out 2> out/verify_graphs.err
python3 verify_chain.py  > out/verify_chain.out  2> out/verify_chain.err
test ! -s out/verify_graphs.err
test ! -s out/verify_chain.err
echo "all exact checks passed"
