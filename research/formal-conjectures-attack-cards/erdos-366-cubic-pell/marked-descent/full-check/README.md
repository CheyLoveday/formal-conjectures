# Two longer checks of the complementary cubic

Both runs finished after the [short calculation](../round2/argument.md) was frozen. These additional results are separate from that packet. They do not rely on the pure cubic unit tests. Two different enumerations agree on the same 565 cube-free $c\le10000$ after the elementary restrictions. Both calculations use PARI/GP 2.17.3 and its [certified Thue mode](https://pari.math.u-bordeaux.fr/dochtml/html/Polynomials_and_power_series.html#thueinit). This is independence of the reductions and code, with a shared solver.

* The [direct calculation](../round2/complement.py) runs on $6h^3-23c^2Y^3=1$. All 565 signed lists are empty. The [receipt](direct.json) records the selected coefficients, the partition hash and the only nonempty lists, from the two changed-coefficient controls.
* The [monic calculation](monic.gp) sets $X=6h$, $828c^2=s^3D$ with $D$ cube-free, and $Z=sY$. It solves $X^3-DZ^3=36$. The [only raw root](monic.jsonl) in the original panel is $(18,1)$ at $c=49$, $s=7$, $D=5796$. It fails $36\mid X$ as well as $s\mid Z$. The changed-coefficient control retains $(36,1)$. The sequential calculation agreed byte for byte with the separate pieces of the monic enumeration. Only the sequential solver and output are retained here.
* The [checker](check_monic.py) recomputes local coverage and the inverse checks. The [comparison](verify.py) also checks the direct partition, the subset of 54, the inverse controls and the exceptional row. [Agreement and hashes](agreement.json)

From this directory, run the first command to check the retained results. The second reruns both long solves and checks their exact outputs. Each solve can take tens of minutes.

~~~sh
python3 -B verify.py | cmp - agreement.json
python3 -B verify.py --solve | cmp - agreement.json
~~~
