# Green 37 — session handover (2026-12-21)

## Outcome and boundaries

**Research target:** prove or refute Green's fixed-$k$ lower bound for $m(N,k)$. This handover records established literature and a next research obligation; it claims no new theorem. Do not edit the canonical Lean file or change its acceptance status.

The short version is:

- The best established fixed-$k$ upper construction verified here is Green–Ruzsa's quadratic-residue/primorial construction, giving
  $$m(N,k)\ll_k N^{1-c_+/\log\log k}$$
  for fixed sufficiently large $k$, with $c_+>0$ absolute.
- Its deficit $c_+/\log\log k$ already tends to $0$. **The open gap is therefore on the lower-bound side:** the best general lower transport verified here supplies only a fixed positive exponent, not $1-o_k(1)$.
- Later fixed-$N$ recurrences and 2026 applications reuse or complement this construction; they do not improve the fixed-$k$ bound.

## Exact Lean declaration

Pinned upstream source: [`FormalConjectures/GreensOpenProblems/37.lean`, commit `2b2948b71928c7ed08fd6f32622d83f8379fc77b`, lines 95–104](https://github.com/google-deepmind/formal-conjectures/blob/2b2948b71928c7ed08fd6f32622d83f8379fc77b/FormalConjectures/GreensOpenProblems/37.lean#L95-L104).

```lean
@[category research open, AMS 5 11]
theorem green_37_lower_bound :
    ∃ c : ℕ → ℝ, Tendsto c atTop (nhds 0) ∧
      ∀ k, 0 < k → (fun N : ℕ ↦ (N : ℝ) ^ (1 - c k)) =O[atTop] fun N ↦ (m N k : ℝ) := by
  sorry
```

The definitions at lines 38–44 are

```lean
def IsAPCover (A : Set ℕ) (N k : ℕ) : Prop :=
  ∀ d, 1 ≤ d ∧ d ≤ N → Set.ContainsAP A k d

noncomputable def m (N k : ℕ) : ℕ :=
  sInf { m | ∃ A : Finset ℕ, A.card = m ∧ IsAPCover (A : Set ℕ) N k }
```

Thus, mathematically,
$$m(N,k)=\min\left\{|A|: A\subset\mathbb Z\text{ finite, and for every }d\in\{1,\dots,N\}\ \exists a_d\ \{a_d+jd:0\le j<k\}\subset A\right\}.$$
Restricting to $\mathbb N$ in Lean is equivalent by translating each finite set. The required conclusion is a sequence $c_k\to0$ and, for each fixed $k>0$, constants $C_k,N_k$ with
$$N^{1-c_k}\le C_km(N,k)\qquad(N\ge N_k).$$
The `sorry` marks an open declaration, not a proof or an axiom-free result. The separate declaration `m_le_mul_add_one` proves only the elementary upper bound $m(N,k)\le kN+1$.

## Best established upper construction: Green–Ruzsa, Theorem 1.2 and §5

Primary source: Green–Ruzsa, [*On the arithmetic Kakeya conjecture of Katz and Tao*](https://arxiv.org/abs/1712.02108), Theorem 1.2 and §5 (journal version: Period. Math. Hungar. 78 (2019), 135–151, DOI `10.1007/s10998-018-0270-z`). Later 2026 papers checked here still use this as a black box; no verified improvement to the fixed-$k$ bound was found. This is **best verified**, not a claim that an exhaustive forward-citation audit has ruled out every later improvement.

For fixed sufficiently large $k$, there is an absolute $c_+>0$ such that
$$\boxed{m(N,k)\ll_k N^{1-c_+/\log\log k}.}$$
Equivalently, Theorem 1.2 states
$$\lim_{N\to\infty}\frac{\log m(N,k)}{\log N}\le 1-\frac{c_+}{\log\log k}.$$

### The actual set

Let $r=\lceil10\log k\rceil$ (natural logarithm), let $3=p_1<\cdots<p_r$ be the first $r$ odd primes, and set
$$Q=\prod_{i=1}^rp_i=k^{O(\log\log k)}.$$
For $1\le d<Q$, let $x_d\in\{1,\dots,Q\}$ be the unique solution of $x_d\equiv d^2\pmod Q$. Define
$$S=\bigcup_{d=1}^{Q-1}\{x_d+jd:0\le j<k\}.$$
Then $S$ contains a $k$-AP of every difference $1,\dots,Q-1$. For each fixed layer $j$ and prime $p_i$,
$$x_d+jd\equiv\left(d+\frac j2\right)^2-\frac{j^2}{4}\pmod{p_i},$$
so only at most $(p_i+1)/2$ residue classes occur. Counting the $k$ layers and integer lifts in $(0,kQ]$ gives
$$|S|\le k^2 2^{-r}Q\prod_{i=1}^r\left(1+\frac1{p_i}\right)=R_kQ,\qquad R_k:=k^22^{-r}\prod_{i=1}^r(1+1/p_i).$$
Since $\prod_i(1+1/p_i)=O(\log r)$ and $r=\lceil10\log k\rceil$, we have $R_k=k^{-\Theta(1)}$ as $k\to\infty$; the precise numerical power of $k$ is immaterial. Because $Q=k^{O(\log\log k)}$, this yields, after choosing an absolute $c_+>0$ sufficiently small,
$$|S|\le Q^{1-c_+/\log\log k}.$$
Now tensor in base $Q$:
$$A_n=\left\{\sum_{i=0}^{n-1}s_iQ^i:s_i\in S\right\}.$$
It contains a $k$-AP for every difference with base-$Q$ digits in $\{0,\dots,Q-1\}$, hence for every $d<Q^n$, and
$$|A_n|\le|S|^n\le(Q^n)^{1-c_+/\log\log k}.$$
For arbitrary $N$, choose the least $n$ with $Q^n>N$. Then $Q^n\le QN$, yielding the displayed $\ll_k$ bound. This is a genuine fixed-$k$, $N\to\infty$ construction, not a finite-$N$ experiment.

**Small-fixed-$k$ refinement.** The clean $1-c_+/\log\log k$ display is for sufficiently large $k$, but the same proof also gives a sublinear exponent for every fixed $k\ge2$. Put
$$R_k=k^22^{-r}\prod_{i=1}^r(1+1/p_i),\qquad \alpha_k=1+\frac{\log R_k}{\log Q}.$$
Then $R_k\le k^2(2/3)^r<1$, so $\alpha_k<1$, and the arbitrary-$N$ padding gives
$$m(N,k)\le(QN)^{\alpha_k}.$$
This is the appropriate statement for small fixed $k$; the large-$k$ analysis is what yields the simple $1-c_+/\log\log k$ exponent.

## Lower bounds and the exact gap

### Elementary unconditional bounds

For every feasible $A$ and $k\ge2$, the selected progressions give $(k-1)N$ distinct ordered consecutive pairs $(x,y)\in A^2$ with $x<y$: each pair determines its own $d=y-x$. Hence
$$\binom{|A|}{2}\ge(k-1)N,$$
so
$$m(N,k)\ge\frac{1+\sqrt{1+8(k-1)N}}2.$$
In particular $m(N,2)$ is exactly the difference-basis/sparse-ruler problem and is $\Theta(\sqrt N)$; the small-$k$ behaviour is not the conjecture's obstruction.

### Best general large-$k$ lower transport verified here

Let $\alpha=1.675130870566\ldots$ be the largest root of
$$\alpha^3-4\alpha+2=0,\qquad \frac1\alpha=0.596968283237\ldots.$$
Katz–Tao's projection theorem (primary source: [*New bounds for Kakeya problems*](https://arxiv.org/abs/math/0102135), §4) gives $SD(\alpha)$. Tao's 2025 survey [arXiv:2511.15135](https://arxiv.org/abs/2511.15135) still records $\alpha$ as the best unrestricted exponent.

Green–Ruzsa explicitly records the entropy form with $\varepsilon_0=\alpha-1$. Its transport in §2 therefore gives a finite slope-dependent $k_0$ such that
$$\boxed{m(N,k)\ge N^{1/\alpha}\quad\text{for all }N\text{ and all }k\ge k_0.}$$
This is a sourced deduction, not a newly claimed theorem. To see the quantifiers, Green–Ruzsa chooses $Q,M$ and sets $k_0=2MQ$. If $A$ contains a $k_0$-AP for every $d\le N$, choose one progression per $d$ and define the random variables $X,Y$ as in §2. Then $X-Y$ is uniform on $N$ values, while each $X+r_jY$ takes values in a dilation of $A$. Therefore
$$\log N\le(1+\varepsilon_0)\log|A|=\alpha\log|A|.$$
Monotonicity in $k$ extends the inequality to every $k\ge k_0$. No claim is made that this exact transport covers every small fixed $k$. If one instead starts from the $SD(\alpha)$ convention carrying an arbitrary $\eta>0$ loss, the same argument gives exponent $1/(\alpha+\eta)$; Green–Ruzsa's stated entropy input is what permits the displayed endpoint.

For large $k$, the verified bracket is consequently
$$N^{1/\alpha}\le m(N,k)\ll_k N^{1-c_+/\log\log k},$$
after also passing the Green–Ruzsa construction threshold.

### Where the gap sits

The conjecture requires a lower bound with exponent $1-c_k$ and $c_k\to0$. The construction already has upper deficit $c_+/\log\log k\to0$, so improving its constant or finding another construction with a similarly vanishing deficit cannot settle the conjecture. The missing theorem is a **matching lower bound whose deficit tends to zero**. The Katz–Tao transport leaves a fixed exponent $1/\alpha$ rather than $1-o_k(1)$.

More precisely, put $\beta_k=\liminf_{N\to\infty}\log m(N,k)/\log N$ (so no existence issue arises). Green–Ruzsa gives $\beta_k\le1-c_+/\log\log k$. Therefore every sequence $c_k$ that genuinely satisfies the conjectured lower bound must obey
$$c_k\ge1-\beta_k\ge\frac{c_+}{\log\log k}$$
for sufficiently large $k$. Thus the construction rules out any faster decay rate for a valid $c_k$; it does not contradict the conjecture. A natural exact target is a lower bound with $c_k\asymp1/\log\log k$, though the conjecture asks only for $c_k\to0$.

## Results not to conflate with the target

- Yi Yu, [Zenodo 24767741](https://doi.org/10.5281/zenodo.24767741) (3 Dec 2026), fixes $N$ and varies $k$. With $L=\operatorname{lcm}(1,\dots,N)$ and $S=\sum_{r\bmod L}\max\{d\le N:d\mid r\}$, it claims
  $$0\le\frac{kS}{L}-m(N,k)<\min\{L,B_N\},\qquad B_N=\exp(CN/\log(2N)),$$
  and $m(N,k+L)=m(N,k)+S$ for $k\ge\max\{L-1,\min\{L^2,B_N\}\}$. The paper explicitly says its error is too large for fixed $k$ and growing $N$. It is AI-reviewed, not Lean-formalized, and has no human peer review. Do not cite it as an improvement to Green–Ruzsa's fixed-$k$ upper bound.
- [arXiv:2608.24866](https://arxiv.org/abs/2608.24866) uses the Green–Ruzsa set for linear-hashing lower bounds; [arXiv:2610.18859](https://arxiv.org/abs/2610.18859) uses it for Szemerédi with random differences. These are applications, not better bounds for $m(N,k)$.
- The random-differences threshold literature is not a lower bound for $m(N,k)$ and must not be substituted for the Katz–Tao projection transport. In particular, Yu's related-work paragraph attributes the Briët–Gopi/Christ/Frantzikinakis–Lesigne–Wierdl bounds to Problem 37, but Green's primary list places them under **Problem 10** (random restricted differences in Szemerédi's theorem), not Problem 37. Do not import that paragraph as a lower bound for $m(N,k)$.
- Small exact computations of $m(N,k)$ do not address the fixed-$k$ asymptotic quantifiers.

## First concrete next step for a new session

**Work on the lower-bound inequality, not another upper construction.**

1. Inputs: Green–Ruzsa §2 (Conjecture 2 $\Rightarrow$ Conjecture 1) and Katz–Tao §4.
2. For an arbitrary AP cover $A$, reproduce the random-variable transport with the slope set and all $k$-dependence explicit. Recover the known inequality $\log N\le\alpha\log|A|$ as a control.
3. Attempt a two-scale/tensor version in which slope certificates may vary with scale. Write the total loss as a single explicit $E_k$ in
   $$\log N\le E_k\log|A|+O_k(1),$$
   and check whether the losses telescope to $E_k=1+o_k(1)$ rather than remaining at $\alpha$.
4. Deliver either a valid strengthened inequality or a precise obstruction showing why the attempted series of losses does not telescope. Have this argument independently checked before any Lean work.

Stop after that inequality chain is established or rejected. Do not begin with finite searches, a new Lean proof, or another fixed-$N$ recurrence.

## Exact working state and evidence map

- Local checkout: branch `main`, HEAD `34d9e91d29fc68f0e6ac4b782b27b48ed936e4c1`. This is the person's fork snapshot, not the upstream commit used for the pinned declaration.
- `FormalConjectures/GreensOpenProblems/37.lean` is unmodified and has SHA-256 `e1c00591fae8d2aaf70fa5e18289f9af69a0524d4a9b63a19c68dc8953223e9f`, byte-identical to the downloaded pinned upstream file. No Lean build was run for this handover; the declaration was checked at source level.
- Existing unrelated dirty/untracked work must be preserved. Do not clean, reset, commit, or relocate it.
- Primary-source copies from the preceding audit are under `.ultramath/smxxk2pb9/m6/sources/`, especially `green-ruzsa-1712.02108.pdf`, `green-ruzsa-1712.02108.txt`, `green-open-problems.pdf`, and `yu-green37-2026.pdf`.
- Accepted reports from this handover's verification pass are `.ultramath/smxxlf3f4/m1/handover.md`, `.ultramath/smxxlf3f4/m2/handover.md`, `.ultramath/smxxlf3f4/m3/green-problem37.md`, and `.ultramath/smxxlf3f4/m4/handover.md`.
- Green's open-problems PDF says “Most recent update: December 2025”; the webpage labels the file “updated Jan 2026,” and its metadata is 2026-01-30. These are different dates, not a contradiction.
- No shell background jobs were started for this handover. Verification swarm `smxxlf3f4` is closed with four accepted scoped literature/consistency reports. Its administrative “solved” status does **not** mean Green 37 was solved.
