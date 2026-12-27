# Round-08 verification record

All commands ran locally from the project root unless a member working directory is named. No dependencies were installed and no canonical file was edited.

## Primary controls

The following fresh outputs matched the corresponding member outputs byte-for-byte:

- m1 `controls.py`; `py_compile` also passed.
- m3 `controls.py`; `py_compile` also passed.
- m4 `controls.py` on all 46,656 legal walks; `py_compile` also passed.
- m5 `controls.py`; `py_compile` also passed.
- m6 `controls.py`; exact scalar and shift controls.

The m3 output contains the localized `direct f>=1/3` prose covered by `issues/02-m3-sharp-ss-polarity/README.md`. A passing script does not repair that quantifier. The shadow independently identified the same issue, and the lead erratum controls accepted scope.

## m2 exact certificate

Lead command:

```bash
python3 .ultramath/smy0d8lw2/m2/certificate.py > research/green-37/round-08-legal-support/verification/m2-certificate-replay.out 2> research/green-37/round-08-legal-support/verification/m2-certificate-replay.err
```

The background-job interface returned `invalid_input`, so the complete replay was run in the foreground. It exited 0 in 248.763 seconds with empty stderr. All substantive lines match `certificate.out`; only `elapsed_seconds` differs (supplied 251.444, lead 248.763). The shadow independently recorded all checks passing in 250.196 seconds.

Independent checks also established:

- the primary MMRV formula and the Zhang–Yeung order-2 identity on all 166,824 grouped instances;
- inclusion-exclusion grouped counts `[166824; 317520, 332640, 181440, 40320, 0]`;
- product-copy counts `[43680, 255024, 863040]` and two-copy MMRV counts `[131040, 480480]`;
- singleton `X`/`Z` determinacy exclusions for the U-direct conditional-Ingleton cases;
- rejection of a deliberately invalid `H(empty)!=0` certificate.

An initial auxiliary identity implementation confused conditional mutual information with the interaction term and was discarded. The corrected independent identity check passed on the complete grouped domain. No failed implementation is used as mathematical evidence.

## Shadow and monitor

Shadow `checks.py` replayed `checks.out` byte-identically. All 12 entries in `primary-reviewed.sha256` verified from the shadow member working directory. Its final m2 and corrected m4 logs pass.

The monitor's `monitor-manifest.sha256` verified all four listed files. All 23 JSON captures parsed; the latest contains 8 transcript sources and 55 artifact records. The monitor nevertheless submitted no report and is not accepted.

## Not run / unchanged

- No repository-wide test suite or asymptotic graph computation was run.
- No Lean formalization of the below-cubic target was produced.
- No SnakeMath normalization, dry-run, application, journal write, admission, release or owner acceptance occurred.
- No commit, push or canonical status change was made.

Canonical SHA-256 remains `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f`, with `sorry` still present.
