# The unique minimum-volume cuboid of a given cube surface

**For every integer $n\ge1$, exactly one integer-sided cuboid up to permutation minimizes volume among those of surface $6n^2$.** Write $S=3n^2$ and $M=S+1$. Its sorted sides and volume are

| Condition | Sides | Minimum volume |
|---|---|---|
| $n$ odd | $(1,1,(S-1)/2)$ | $(S-1)/2$ |
| $n$ even, $M$ composite, $p$ its least prime factor | $(1,p-1,M/p-1)$ | $(p-1)(M/p-1)$ |
| $n$ even, $M$ prime | $(2,2,S/4-1)$ | $S-4$ |

Huber conjectured that the lexicographically smallest cuboid attains the minimum in A375786. The trureturing project already proved that comparison and singled out uniqueness and a least-divisor formula as unresolved extensions. The proof below gives both. Its inequalities also recover the original comparison. [Huber's statement](https://github.com/oeis/oeisdata/blob/5a2bbe4e2ce4b3305cd79b97086d1bf308a33fb7/seq/A375/A375786.seq) · [Previous comparison theorem and its stated scope](https://www.trureturing.org/research/oeis-a375786-cuboid-minimum-volume-huber/)

**1. Compare first edges.** For sorted sides $x\le y\le z$, write $V=xyz$ and $S=xy+xz+yz$. Since $(y-x)(z-x)\ge0$, we have $2yz\ge S-x^2$, with equality precisely when $x=y$. Also $S\ge3x^2$. For $x\ge3$ this gives $V\ge x(S-x^2)/2\ge xS/3\ge S$. For $x=2$ it gives $V\ge S-4$, with equality exactly when $y=2$.

For $x=1$ we have $V=S-(y+z)$. If $n\ge2$, then $S\ge12$ and $y+z>4$ since $y+z\le4$ would imply $yz\le4$ and $S\le8$. Thus **every** feasible first-edge-one cuboid beats all those with first edge at least two. At $n=1$ the only cuboid is $(1,1,1)$.

**2. Distinguish all first-edge-one cuboids.** Their equation is $M=(y+1)(z+1)$. They exist precisely when $M$ is composite. Write $u=y+1$ with $2\le u\le\sqrt M$ and $u\mid M$. Then $V=M+1-u-M/u$. If $u<v\le\sqrt M$, the difference

$$
(u+M/u)-(v+M/v)=(v-u)\frac{M-uv}{uv}>0
$$

is strict, including when $v=\sqrt M$. Hence the smallest eligible $u$, the least prime divisor of $M$, gives the unique minimum. The second side determines the third. For odd $n$ the least prime is two, including $n=1$.

**3. Finish the prime case.** If $M$ is prime then $n$ must be even, as odd $n$ gives an even $M\ge4$. Consequently $S/4-1$ is an integer at least two. The cuboid $(2,2,S/4-1)$ realizes the lower bound $S-4$. Equality for $x=2$ forces $y=2$ and the surface equation determines $z$. Every $x\ge3$ gives a larger volume. These cases exhaust the possible minima.

For example the unique minimizers at $n=1,2,3,4,6$ are $(1,1,1)$, $(2,2,2)$, $(1,1,13)$, $(1,6,6)$ and $(2,2,26)$. The case $n=4$ tests a perfect square $M=49$. Direct counting through $n=200$ agreed on the sorted sides and on uniqueness. The minimum-volume formula also matched all 10,000 entries of Huber's table, SHA-256 `d9f73b50a25a00fcecf0a877f066eeffa4a0460391618406fe77ed7e95ede8d8`. [Direct checker](check_minimum.py) · [OEIS table](https://oeis.org/A375786/b375786.txt)

One further question now has an exact arithmetic formulation. The minimizing cuboid has smallest side two infinitely often if and only if $12m^2+1$ is prime for infinitely many positive integers $m$. This follows by substituting $n=2m$ in the prime case. The formula provides this equivalence and leaves the infinitude of prime values open.

## Lean statement and replay

The Lean module imports Mathlib. `CuboidMinimum.cuboids` enumerates positive sorted triples in the inclusive box with side bound $3n^2$ and exactly the required surface. The theorem `mem_cuboids` proves this finite definition equivalent to the unbounded arithmetic predicate. The declarations `minimizer_strict`, `odd_minimizer`, `unique_minimum` and `minimum_volume` give the explicit sides, the simplified odd case, uniqueness among all members, and the volume formula. [Lean file](CuboidMinimum.lean)

With the local Lean 4.35.0 / Mathlib replay prepared, run from the repository root

```sh
mkdir -p .scratch/idoneal-followons
export LEAN_PATH="$PWD/.scratch/idoneal-followons:$(cat .scratch/euler-idoneal-replay/resolved-lean-path.txt)"
"$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean" --root=research/idoneal/follow-ons/oeis -o .scratch/idoneal-followons/CuboidMinimum.olean research/idoneal/follow-ons/oeis/CuboidMinimum.lean
"$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin/leanchecker" -v CuboidMinimum
```

The scratch import path selects the prepared Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679`. In a fresh project at that revision, use its Lake environment to supply the same imports.

On 2 December 2026 the file at SHA-256 `a878b5b4b7757232f12e4d991c40f07f0240788bb99aba4ddd174707e3a835eb` compiled, and `leanchecker -v CuboidMinimum` replayed the module with exit code zero. All four named declarations reported only `propext`, `Classical.choice` and `Quot.sound`.
