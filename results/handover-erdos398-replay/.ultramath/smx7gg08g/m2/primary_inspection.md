# Read-only comparison with primary `smx7fgh1w`

After completing `boundary_analysis.md` and running `boundary_checks.py`, I inspected (but did not edit or execute files in) `.ultramath/smx7fgh1w/`.

* Primary `m1/proof.md` proves the stronger prime-power cutoff `n<2000` using the `a=8` divisor estimate, then reports an exact square search over `1≤n≤1999`. I rechecked its displayed rearrangement and rational bound `195786801/100000<2000`; they are consistent. Its positive filtered hit is `(4,5)`, and the other two Brocard hits fail the prime-power side condition.
* Primary `m2/report.md` retains `r=omega(y)=1` instead of enlarging to `l=2`, proves `n≤sqrt(2)e^2 5^4<6532`, and reports an exact search over `1≤n≤6531`. This is also consistent and stronger than my conservative repair using `n≥2` and `l=2`.
* Both primary reports identify the same false printed comparison `4e^2 9^8<10^9`; neither depends on that false comparison for its own finite bound. Their stronger classifications do not conflict with my result or with the rejected `l=3` estimator extrapolation.

At inspection time, `sha256sum -c m1/SHA256SUMS.txt` (run in primary `m1`) reported `proof.md`, `verify.py`, `verification-output.json`, `run.log`, and `naciri-A71.txt` all `OK`. The analogous check in primary `m2` reported `report.md`, `verify.py`, `verification-output.json`, and the source PDF all `OK`. The live primary hashes were also printed to the command output. This establishes artifact identity/completion consistency at that time, **not independent replay of either exhaustive search**. No primary script was run, no primary file was changed, and no canonical project status was changed.
