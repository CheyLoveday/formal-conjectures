# Full-recovery erratum verification

Original m4/m5 defect: `30H(WY)=70` versus `30H(ZWY)=75`, so $(W,Y)\to Z$ fails. A naive one-value patch to 75 was tested and rejected by a Shannon CMI assertion, so the full recovery closure had to be repaired.

The reclosed scripts add both maps and remove `YW`, `VYW`, `YWE`, `YS`, `VYS`, `YSE`, which become nonclosed. They retain 51 closed classes. m5 additionally preserves the original tangent-label mapping, since tangent labels and recovered coordinates are not interchangeable.

Results:

- m4: all 209,843 checks pass; output is byte-identical to the original scoped output.
- m5: all 419,686 endpoint checks and maximal-step controls pass; output is byte-identical to the original scoped output.
- Both scripts pass `py_compile`.

These are entropy assignments only, not graph realizations, genuine legal posteriors or Green-37 counterexamples.
