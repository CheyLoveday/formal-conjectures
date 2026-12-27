# Subextremal prescribed-parameter structure: a sufficient bridge and a graph obstruction

## Status

This note does **not** prove (A), does not prove Davis's mechanism below the cubic, and does not give a new finite graph exponent. It proves two things.

1. Inner extremality is not used in the combinatorial proof of source (10) once the dense-relation input is stated at the actual graph exponent. A hereditary, full-exponent dense-relation property DR(g) is sufficient for subextremal (10), for the original lifting, and for the six-evaluation inequality, with no loss in the exponents.
2. The cardinality, projection, and conditional-fiber bounds alone do not imply that property or its (10) conclusion. An explicit finite graph construction gives a full-exponent selection obstruction on a nonempty below-cubic parameter range.

Thus the exact missing bridge for this repair is transport of DR(g), or a quantitatively defective version with losses inside the budget below, from the conditional provenance of E. The construction is a counterexample only to the stated graph-only inference, not to Davis's theorem or to the full joint-distribution hypotheses.

## 1. The subextremal dense-relation lemma

Work on a sequence of graphs and scales M tending to infinity, with subsequences and Cartesian powers allowed as in Sections 1--3 of `strict.md`. All errors below are uniform for a fixed finite list of coefficients and parameters. Write D=d(G).

**Definition DR(g).** A graph sequence with |G|=M^(g+o(1)) has DR(g) if, after every full-exponent restriction and the permitted subsequences/powers, the following operation remains available. For any fixed finite coefficient list and bounded exceptions, there are an admissible t, a set V contained in P_t(G), an exponent v in [0,g] (which may depend on the operation), and a relation Gamma contained in d(G) x V such that

- |V|=M^(v+o(1));
- every x in V has M^(g-v+o(1)) preimages in G under P_t;
- every x in V has M^(g+o(1)) neighbors in Gamma;
- for every listed nonzero lambda, {d+lambda x:(d,x) in Gamma} has size at most M^(g+o(1)).

Full exponent always means the same logarithmic exponent, not positive density. The two successive applications needed below are part of the definition; a relation for the initial graph alone is not enough.

**Lemma 1 (subextremal (10)).** If DR(g) holds, then for every prescribed small w, including an exceptional parameter, there are a subsequence/power and a full-exponent subgraph G' such that

  |sum_{j=0}^4 w^j P_w(G')| <= M^(g+o(1)).       (S_g)

**Proof.** This is the source's popular-shift argument with h replaced by g throughout. For completeness, here is where each exponent is used.

Call K popular when every k in K has M^(g+o(1)) representations as a difference in D, uniformly. Choose a maximizing popular family, of exponent kappa in [0,g]. Cauchy--Schwarz and the four-walk BSG argument give, after shrinking K without changing its exponent,

  |K-K| <= M^(kappa+o(1)).

The set D_* of directions having at least half the average number of shifts from K back into D still has exponent g, and each member has M^(kappa+o(1)) such shifts.

If each translation t in T_0 takes M^(g+o(1)) elements of D into a set S of size M^(g+o(1)), then the average pairwise intersection of the sets (t+D) intersect S has exponent g. Fixing one translation and taking differences shows that |T_0|<=M^(kappa+o(1)), by maximality of kappa. This uses both dense-relation bounds: degree g and restricted-sum size g.

Consequently, if each member of L_i translates M^(g+o(1)) elements of D_* into such an S_i, the source's count of pairs (d,k) gives |L_i-K|<=M^(kappa+o(1)). Petridis's argument, applied to the union of the fixed finite list of L_i, gives

  |L_1+...+L_m| <= M^(kappa+o(1)) <= M^(g+o(1))  (P_g)

for each fixed m. No comparison of g with a global graph exponent occurs in any of these steps.

Now apply DR(g) once with coefficients w^j, retain all lines over its vertex set, and apply DR(g) again with the source's coefficients w^j(w-t)/(t'-w). The preimage and vertex exponents in each application add as v+(g-v)=g, so both restrictions retain full exponent g. All directions remain in the original D_*. The identity

  P_w=(t'-w)/(t'-t) (P_t+(w-t)/(t'-w)P_t')

and (P_g), applied to the two lists together, prove (S_g). Cartesian powers preserve all normalized exponents. ∎

**Remark.** At g=h and v=1, DR(g) is exactly the dense-relation output of source (6). Lemma 1 therefore isolates the portion that really requires repair; BSG and Petridis do not require a=bh.

## 2. Exact downstream consequence

Assume the source's conditional construction (12), with outer scale B_0, size exponent a, available projection cap b, and the stated P_u fiber bounds. Also assume x_u=1, as in the saturated branch. Put N=B_0^b and g=a/b; it is **not** assumed that g=h.

If the conditional graph E, including its full-exponent restrictions and the powers used in the proof, satisfies DR(g) at scale N, Lemma 1 with w=u gives E' of size B_0^(a+o(1)) and

  |sum_{j=0}^4 u^j P_u(E')| <= B_0^(a+o(1)).

Let U=P_u(E'). The conditional P_u-fiber upper bound B_0^(a-1+o(1)) gives |U|>=B_0^(1+o(1)); the outer projection bound gives the reverse exponent. Lifting to **all** outer lines projecting into U, with at least B_0^(h-1+o(1)) lines over each point, therefore restores an outer graph of size B_0^(h+o(1)) and the source's (11), with the same a. In particular, the outer height bound, exceptions, and uniform o(1) conventions are unchanged. Six such lossless applications, followed by the source's injective six-evaluation map on G^5, give

  5h <= 6a+o(1), and hence 5h<=6a in the exponent limit.       (I)

No identity a=bh is used. If additionally a=2h-2, (I) says h>=12/7, which is impossible below alpha. Thus DR(g) would completely remove the second cubic use in this particular lifting mechanism.

### Loss budget for a defective repair

More generally, suppose that after all six selection steps the final graph has size exponent at least h-eta and each of the six output sumsets has exponent at most a+delta. The same injective map gives

  5(h-eta) <= 6(a+delta).

For a=2h-2, a contradiction is obtained exactly when

  5 eta + 6 delta < 12-7h.                                  (Budget)

For a single inner step that loses b*epsilon in retained outer size and b*delta_0 in output, and if no further accumulation occurs, one may take eta=b*epsilon and delta=b*delta_0. In repeated defective steps the accumulated losses must be used; they cannot be reset to zero. Lemma 1 is the lossless case eta=delta=0.

## 3. A graph realization obstructing the graph-only inference

The following construction matches the graph cardinality, available inner-projection, and P_u-fiber hypotheses, but not the outer fourth line of (12), the joint law (A,Y), or source (6). For a>1 it also need not satisfy the stronger unconditional outer cap |P_r(E)|<=n inherited from an ambient G^m; at a=1 it satisfies that stronger cap as well. These omissions are explicit: the construction proves that provenance hypotheses are indispensable for a general graph-only proof of Lemma 1's conclusion, but it is not a counterexample to the full source setup.

Fix real a,b with 1<=a<=b and an integer u>=2. Put

  W=1+u+u^2+u^3+u^4,  B=W+1,
  U_n={B^i:0<=i<n}.

Choose K_n=n^(a-1+o(1)) an integer. For 0<=i<n and 0<=k<K_n, choose the distinct positive directions d_{i,k}=1+i+nk and the lines

  ell_{i,k}=(B^i-u d_{i,k}, d_{i,k}).

Let E_n be this graph. It has nK_n=n^(a+o(1)) lines, P_u(ell_{i,k})=B^i, and every P_u fiber has exactly K_n lines. For every parameter t, trivially |P_t(E_n)|<=|E_n|. At scale M=n^b and with g=a/b<=1, this gives

  |E_n|=M^(g+o(1)),   |P_t(E_n)|<=M^(g+o(1))<=M^(1+o(1)),

uniformly in t, while the P_u-fiber size is M^((a-1)/b+o(1)). Thus u may be made exceptional and every other available projection satisfies the cap.

Take any full-exponent subgraph E' and write U'=P_u(E'). Since each fiber has at most K_n lines,

  |U'| >= |E'|/K_n = n^(1-o(1)).

**Base-digit injection.** For U_n as above,

  |sum_{j=0}^4 u^j U'|=|U'|^5.                               (J)

Indeed, for a tuple (i_0,...,i_4), let c_r be the sum of u^j over those j with i_j=r. Then 0<=c_r<=W<B and

  sum_j u^j B^(i_j)=sum_r c_r B^r.

Uniqueness of base-B digits recovers every c_r. The subset sums of 1,u,...,u^4 are distinct because u^k>sum_{j<k}u^j for every k and integer u>=2. Hence the digits recover the sets {j:i_j=r}, and therefore the whole ordered tuple. This proves (J). The same argument works coordinatewise on U_n^m, for arbitrary (not necessarily rectangular) subsets, so the obstruction persists under every Cartesian power.

Consequently every full-exponent E' has

  |sum_{j=0}^4 u^j P_u(E')| = n^(5-o(1))
                            = M^(5/b-o(1)),

whereas (S_g) requires at most M^(a/b+o(1))=n^(a+o(1)). Since a<5, this is impossible. So the conclusion of subextremal (10) cannot be derived from these graph and fiber bounds alone, even with an arbitrary full-exponent subgraph and all the freedom of subsequences and powers.

## 4. Where the obstruction meets the below-cubic parameters

In the independently saturated branch discussed in the bottleneck,

  a=2h-2,   b=h(2-h)/(h-1),   hb-a=-F(h)/(h-1)>0

for 1<h<alpha. The hypotheses 1<=a<=b of the construction hold precisely, in this range, when

  h>=3/2 and 3h^2-6h+2<=0.

The second inequality, for h>1, is h<=h_*:=1+1/sqrt(3)=1.577350269.... Thus the explicit graph obstruction applies throughout

  3/2 <= h <= h_* < alpha,

where g=a/b<=1 and the fiber is genuinely subextremal. At h=3/2, for example, (a,b,g)=(1,3/2,2/3): every full-exponent selection has fifth-sum exponent 5-o(1) at the outer scale, not the required exponent a=1. This endpoint also has every projection of size at most n, so even the stronger ambient projection cap is not the feature that rescues a graph-only argument there.

For h>h_* this particular construction has g>1 and no longer meets the available-projection cap; it gives no information near alpha. Nor does it realize the outer extremal graph or the chain variables (D,X,Y). It is therefore a matched counterexample to the proposed **general subextremal graph lemma**, not a scalar or graph counterexample to the full Davis setup.

## 5. First remaining obligation

Prove that the actual conditional fibers inherit DR(a/b) from the joint variables and reverse-recovery maps, uniformly under all required powers, restrictions, available heights, and the six outer selections; or prove a defective version whose total losses satisfy (Budget). Section 3 shows why an argument using only (12)'s size, projection, and fiber bounds cannot do this. Without that transport step, Lemma 1 is conditional and yields no improvement of Green 37.

The executable `controls.py` checks the scalar parameter range, the net interpolation algebra, and the base-digit injection on every subset of a small finite example. Those are controls, not substitutes for the universal proofs above.
