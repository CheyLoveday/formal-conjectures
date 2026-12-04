# Erdős 398 R4 — SHADOW adversarial mathematical countercontrol (m1)

## Outcome

No uniform fixed-$k$/fixed-$r$ cofactor cover, no global upper bound on $n$, and no solution of Brocard's problem is established here. The strongest selected primary result survives with a narrower scope: m5 proves, modulo the explicitly named classical inputs, a uniform asymptotic bound on the Pell index attached to each actual solution and transports it to the original consecutive coprimes. It does not bound $K(x\pm1)$, $\omega(x\pm1)$, or $n$.

Before reading any primary artifact, I independently derived a general CRT countercontrol defeating every fixed-$(k,r)$ local-data coverage shortcut and an exact near-square-root all-subsets control. Those were saved and hashed first in `SHA256SUMS.precheck`; their phase-one details and derivations are in `independent_precheck.md`. No file under `.ultramath/smx7qu942/` was inspected until after that save and a board posting of the result.

## 1. Independent work completed before primary inspection

### 1.1 Common-witness setup

For an actual solution $n!+1=x^2$, $n\ge4$, put $a=(x-1)/2$ and $b=(x+1)/2$. Direct substitution gives

$$b-a=1,\qquad \gcd(a,b)=1,\qquad ab=n!/4.$$

Conversely these equations reconstruct $x=a+b$. With $s=v_2(n!)$ and $n!/2^s=\prod_jp_j^{e_j}$, each full odd block $q_j=p_j^{e_j}$ lies wholly on one of $x-1,x+1$, and

$$\{v_2(x-1),v_2(x+1)\}=\{1,s-1\}.$$

For every odd-block subset product $S$, with $T=(n!/2^s)/S$, the relaxed cofactors are $A=2S$, $B=2^{s-1}T$. They have $AB=n!$ and $\gcd(A,B)=2$; an actual solution is recovered exactly when $|A-B|=2$. Equivalently $S$ and $2^{s-2}T$ are coprime and must differ by one. This preserves one original witness and does not promote prime-wise or high-2-adic signs to both signs.

### 1.2 Exact general local countercontrols

**General family.** For every $n\ge4$, $N=n!$, and $y=N/2+1$,

$$q_j\mid y-1\ (j\text{ odd}),\quad v_2(y-1)=s-1,\quad v_2(y+1)=1,$$
$$\frac{y^2-1}{N}=N/4+1>1.$$

Thus all odd-block conditions, exact V2, and $N\mid y^2-1$ hold, but the exact product fails. At $n=4$, $y=13$ gives cofactors $12,14$ and $y^2-1=7\cdot24$. This is a general local-arithmetic countermodel, not a Diophantine counterexample.

**Every fixed $(k,r)$ fails on local data alone.** Independently I proved: for every $k\ge2$, $r\ge1$, and all sufficiently large $n$, there is odd $y>N$ with the same full odd-block conditions and exact V2, $N\mid y^2-1$, but

$$K(y-\varepsilon)\ge k,\qquad\omega(y-\varepsilon)>r
\quad\text{for both }\varepsilon\in\{+1,-1\},\qquad y^2-1>N.$$

Choose $2r+2$ odd primes $p\le n/k$, so $v_p(N)\ge\lfloor n/p\rfloor\ge k$, and split them into two sets of size $r+1$. Use CRT modulo $N$ with $y\equiv1+2^{s-1}\pmod{2^s}$, block signs $+1$ for one set and $-1$ for the other, and arbitrary signs for all remaining odd blocks. If $y_0$ is the least residue, take $y=y_0+N$. The two selected prime groups force both complexity lower bounds; $y>N$ forces product inequality. The construction meets every hypothesis of the named local-block/V2/product-divisibility bridge. It deliberately does not meet $y^2-1=N$, so it does not refute coverage on actual solutions.

The exact instantiation at $n=12$ is

$$y=939714049,\quad y-1=2^9 3^5\cdot7\cdot13\cdot83,\quad
 y+1=2\cdot5^2\cdot11\cdot1708571,$$
$$(K,\omega)(y-1)=(9,5),\quad(K,\omega)(y+1)=(2,4),\quad
 (y^2-1)/12!=1843548109.$$

### 1.3 Exact near-square-root divisor control

At $n=50$, exact enumeration of all $2^{14}=16384$ odd-block subsets and exact cross-multiplication found cofactors

$$\ell=2^{46}11^4 17^2 19^2 23^2\cdot37\cdot41\cdot43\cdot47,$$
$$h=2\cdot3^{22}5^{12}7^8 13^3\cdot29\cdot31,$$
$$\ell h=50!,\quad \ell\le\sqrt{50!}\le h,\quad h/\ell<1001/1000,$$
$$h-\ell=139971882023513858593060777262>2,$$
$$(K,\omega)(\ell)=(46,9),\qquad(K,\omega)(h)=(22,7).$$

This preserves exact product, full block allocation, coprimality after halving, and 0.1%-relative balance, while failing only the consecutive/difference condition. It is a finite relaxed-divisor control, not an asymptotic family or an actual-solution counterexample.

### 1.4 Phase-one execution and hashes

`python3 independent_precheck.py` exited 0 with empty stderr. It checked the general $N/2+1$ family for all $4\le n\le30$, the $n=12$ CRT witness, all $16384$ subset candidates at $n=50$, positive controls $(4,5),(5,11),(7,71)$, and negative control $(6,5)$. Exact integers only were used. The retained pre-primary manifest reports:

| File | SHA-256 |
|---|---|
| `independent_precheck.md` | `d809e6bfa2d090bc677eb80743f31adf96a303855e1dadc2208637244abca9ad` |
| `independent_precheck.py` | `15a33f34d693afd363f7206e84d65dc0d670c2f02ec5f5fa6b7f3f88050b0b1c` |
| `independent_precheck.stdout` | `a5b8413211c7316b9c6ea80f158777d2c93d1fe146efedba48fd24bdff47894a` |
| `independent_precheck.stderr` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `independent_precheck.exitcode` | `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa` |

## 2. Main selected primary: m5 Pell/kernel derivation

### 2.1 Exact selected bytes and provenance

The selected original files are in `.ultramath/smx7qu942/m5/`; byte-identical snapshots are retained in `primary_snapshot_m5/`.

| Original basename | SHA-256 |
|---|---|
| `route-e-pell.md` | `a02a1f5694c3cf89f0ddf6cb62d1d1b9a35f0d08b350728ef560d0a274440426` |
| `pell_control.py` | `6dc3e790d14e5bb5a5645036c6629a89901b52eeb8b8e5c3fe2008bd4c2f0ae7` |
| `pell-control.stdout` | `1f1d685228212781d41d5979fab17099e92f7c77e4b9902b45f465edc890f3b1` |
| `pell-control.stderr` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `pell-control.exitcode` | `9a271f2a916b0b6ee6cecb2426f0b3206ef074578be55d9bc94f6f3fe3ab86aa` |

I selected Theorem 2 because it is a global derivation on actual solutions rather than another fixed-branch search or a relaxed countermodel. No primary self-assessment was used as evidence.

**Live-primary drift after selection.** The hashes above bind the review to the retained snapshot bytes, not to an assumption that active primary directories stayed unchanged. Final verification found that m3's live script/stdout changed, m4's originally reviewed files were removed/replaced by their owner, and m5's live note acquired SHA-256 `57d0801eaf450b3729195a31cd7884b89c54cc927367abe86feda04388be5008`. I inspected the entire one-line m5 diff: in Theorem 1 it replaces the parenthetical $p^2>n$ argument by $p^2\ge2p>n$, which is correct and leaves Theorem 2 and the source-map finding unchanged. The later m3/m4 files were not silently substituted for the reviewed snapshots. Exact drift output is retained in `live_primary_drift.stdout` and `live_m5_route.diff`.

### 2.2 Source map and checked proof

Write uniquely $n!=D_n y^2$ with $D_n$ squarefree. On an actual solution, $x^2-D_ny^2=1$. Standard Pell theory gives $x+y\sqrt{D_n}=\eta^j$ where $\eta=u+v\sqrt{D_n}$ is the fundamental positive solution.

The squarefree-kernel proof was checked in full. For fixed odd $K$ and $n>(K+1)^2$, primes above $n/(K+1)$ are above $\sqrt n$, so their factorial valuations are $\lfloor n/p\rfloor$. The exact intervals

$$n/(k+1)<p\le n/k\quad\Longleftrightarrow\quad\lfloor n/p\rfloor=k$$

partition the high-prime contribution. With $\theta(z)=\sum_{p\le z}\log p$ and remainder $R_{n,K}$,

$$\log D_n=\sum_{\substack{k\le K\\k\ \mathrm{odd}}}
 (\theta(n/k)-\theta(n/(k+1)))+R_{n,K},\qquad
 0\le R_{n,K}\le\theta(n/(K+1)).$$

The PNT is applied at each fixed $n/k,n/(k+1)$, first letting $n\to\infty$ and then $K\to\infty$. Since the alternating sum tends to $\log2$, this proves $\log D_n=n\log2+o(n)$; the order of limits and remainder are handled correctly.

Next $v\ge1$ implies $u>\sqrt{D_n}$ and $\eta>2u-1>2\sqrt{D_n}-1$, hence uniformly

$$\log\eta\ge\frac12\log D_n+O(1)=\frac{\log2}{2}n+o(n).$$

On the other hand,

$$j\log\eta=\log(\sqrt{n!+1}+\sqrt{n!})
 =\frac12\log n!+O(1)\le\frac12n\log n+O(1).$$

Therefore, uniformly over actual solutions,

$$j\le(1/\log2+o(1))\log n,$$

and there is an absolute $N_0$ such that $j\le2\log n$ for every solution with $n>N_0$. This is not a solution-dependent parameter choice: $D_n,\eta$ are determined by $n$, and $j$ is attached to the same original solution.

The transport is exact:

$$a=\frac{x-1}{2}=\frac{\eta^j+\eta^{-j}-2}{4},\qquad
 b=\frac{x+1}{2}=\frac{\eta^j+\eta^{-j}+2}{4},$$

so $b-a=1$, $\gcd(a,b)=1$, and $ab=n!/4$ remain intact. No cofactor sign is introduced or strengthened.

The separate primitive-divisor theorem is also algebraically transported correctly. For $j>12$, a primitive $p$ with $p\nmid4D_nv^2$ divides $y/v$ but not $D_n$, making $v_p(n!)=2v_p(y)$ even. Then $2p\le n$ and $p\equiv\pm1\pmod j$ imply $j\le n/2+1$; $j\le12$ handles the other branch. The bad-reduction $D=5,j=5$ example validly blocks removal of the discriminant guard.

### 2.3 Confirmed scope and gaps

* **Remediable source gap:** the note's dependency list does not explicitly state or cite the general Pell existence theorem used for every nonsquare $D_n>1$; it sketches only the power-parametrization argument after a fundamental solution is available. The correct missing premise is: for every nonsquare $D>0$, a positive fundamental solution exists and every positive solution is $\eta^j$. Under the original solution hypothesis, $D_n=1$ would give $x^2-y^2=1$ with $y>0$, impossible, so $D_n>1$ needs no Bertrand import. This omission is not a detected mathematical falsity, but the Pell theorem should be added to the source map.
* **Classical inputs remain external:** the PNT and Carmichael's theorem were not reproved or formally checked. The cited Luca–Najman exposition, Section 2 of <https://arxiv.org/html/1005.1533>, was independently read and does contain the Pell power form and the $j>12$ primitive-divisor congruence used here. Its finite algorithmic classifications were not imported.
* **No target closure:** Theorem 2 gives no lower bound on $j$ beyond $j\ge1$, so it does not contradict the upper index estimate. It gives no bound on $n$ or uniform fixed-$k/r$ coverage. A sufficient additional statement for this route would be an eventual $j\ge A\log n$ with $A>1/\log2$ for every actual large-$n$ solution; none is supplied or established.
* **Qualification boundary:** whether the exact $(a,b)$ parametrization plus uniform $j$-asymptotic meets the brief's phrase "new global Archimedean bound" is left to the lead. It is not an upper bound on $n$ and is not presented here as Brocard finiteness.

## 3. Checks actually run on the primary artifacts

### 3.1 Main m5 replay and independent arithmetic

The snapshot of `pell_control.py` was rerun. It exited 0 in 2.16 seconds, stderr was empty, and `diff` against the frozen primary stdout was empty. This includes its exact square scan $1\le n\le6531$, known Pell indices, j=13,14 primitive-divisor controls, kernels for $4\le n\le50$, and the bad-reduction model. Log-ratio tables are floating diagnostics only and no asymptotic is inferred from them.

My separate standard-library `audit_primary_m5.py` exited 0 with empty stderr and independently checked:

* $D_ny^2=n!$ for all $4\le n\le50$ (47 values);
* all 280 exact fixed-$K$ prime-interval/remainder decompositions with $4\le n\le100$ and odd $K$ satisfying $n>(K+1)^2$;
* the three known factorial-kernel/Pell witnesses, with fundamental units independently found by least positive second component;
* the exact $a,b$ identities on those hits and the $D=5,j=5$ discriminant countercontrol.

These checks do not compute the PNT, general Pell existence, Carmichael's theorem, or any asymptotic claim.

### 3.2 Additional completed primary controls reviewed

* **m3 Wilson sieve:** original script SHA-256 `bf1a45206e51129302724f02774723afa440c75d6327b17e11c73cb46239a8df`. Snapshot replay exited 0 with byte-identical stdout. Independently, I derived $(d-1)!\,n!\equiv(-1)^d\pmod{n+d}$ and reran the full sieve using $\chi_p(A/F)$ instead of m3's $\chi_p(FA)$. Domain: every $1\le n\le10000$, $1\le d\le200$. Result: 9997 valid rejection certificates, survivors $[4,5,7]$ checked as exact squares, witness kinds 8767 nonresidue and 1230 degenerate, maximum least-witness $d=135$ at $n=7372$. This is a finite theorem only. No fixed $d$-budget for arbitrarily large $n$ is proved; the $n=5039,D=5$ all-composite control was also independently checked.
* **m4 modular all-subsets filter:** original script SHA-256 `4c545ca82c7cb67e1d49edb0c060fc9454ee464753885889f336a5e0be6c6a84`. Snapshot replay exited 0 in 6.71 seconds and all non-timing output matched. My independent checker covered every $4\le n\le150$, directly enumerating subsets through $n=50$ and using a separately written residue join thereafter. It recovered exactly $(4,5),(5,11),(7,71)$. It also checked the $n=15$ collision $125\equiv637\pmod{512}$. The collision refutes naïve injectivity, but not m4's necessary filter, which retains all colliding masks and tests exact differences. No exclusion beyond $n=150$ follows.

I also read m6's scoped coverage/countermodel note and m2's budget control while selecting the strongest artifact; their own limits were not treated as primary proof. No primary candidate establishes the full Round-4 target.

## 4. Residual obligation and status

The first remaining obligation on the original population is unchanged: prove, with solution-independent constants, that every sufficiently large actual solution has one sign with fixed bounded $K$ or $\omega$, or provide a genuinely stronger global Archimedean conclusion sufficient for the requested lane. Finite searches and relaxed local/divisor models do not pay this obligation. The Pell-index asymptotic is a valid scoped partial derivation subject to its classical premises, not a uniform cofactor cover or finiteness proof.

No Lean file was authored or compiled. No primary, campaign, controller, canonical statement, ledger, review, admission, or release file was edited. No agents were launched. The lead retains qualification and ingestion authority. Final artifact hashes, including replays and independent checkers, are in `SHA256SUMS.final`.
