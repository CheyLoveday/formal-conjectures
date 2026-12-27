# Full-recovery erratum verification

Original R8-M2 defect: `H(WY)=13` versus `H(ZWY)=15`, so $(W,Y)\to Z$ fails. Restoring that map makes `YW` and `VYW` nonclosed; the reclosed script removes them and preserves the remaining table.

Lead command:

```bash
python3 research/green-37/round-08-legal-support/candidates/m2/certificate_reclosed.py > research/green-37/round-08-legal-support/candidates/m2/certificate_reclosed.out 2> research/green-37/round-08-legal-support/candidates/m2/certificate_reclosed.err
```

Result: all 2,822,086 checks passed in 282.135 seconds with empty stderr. After removing the `elapsed_seconds` line, output is byte-identical to the original scoped output. This validates only the reclosed entropy assignment, not a probability law or full-premise counterexample.
