#!/usr/bin/env bash
set -euo pipefail

printf 'SOURCE_HASH_CHECKS\n'
printf '%s  %s\n' \
  '817ac420b0e5147228640f9343c98d8296a1d14159cc513ef3954a6b1ca12000' 'source/evertse-2011-linforms.pdf' \
  'ed606b6ccfe3601c44276456535a017b656f36c05d362a1dd7c1479b2ac2e0cb' 'source/matveev-2000-russian.pdf' \
  'd748329861c69604fdda04a15f743d7b48f04a009a33a12df6a68c941ea32c72' 'source/r3-synthesis.md' \
  | sha256sum -c -

printf '\nEVERTSE_THEOREM_1_7_EXTRACT\n'
pdftotext -f 3 -l 3 -layout source/evertse-2011-linforms.pdf - \
  | sed -n '/Theorem 1.7/,/Corollary 1.8/p'

printf '\nEVERTSE_RAW_CONSTANT_EXTRACT (numerator 1, denominator 2, factor e)\n'
pdftotext -f 3 -l 3 -raw source/evertse-2011-linforms.pdf - \
  | sed -n '/Theorem 1.7/,/To illustrate/p' \
  | tail -32

printf '\nMATVEEV_PRIMARY_COROLLARY_2_3_EXTRACT (OCR text of retained original)\n'
pdftotext -layout source/matveev-2000-russian.pdf - \
  | sed -n '/С Л Е Д С Т В И Е 2.3/,+12p'
