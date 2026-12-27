# A reverse-fiber obstruction to repair (A)

## Outcome

Repair (A) has a necessary precursor that is not implied by the refined cuts. Put

\[
X=P_u(A),\qquad b_u=H(X\mid Y),\qquad a_y=H(A\mid Y),
\]

with entropies normalized by `log M`. Then `b_u=h+q-x_v-y+o(1)` and

\[
b_r:=H(P_r(A)\mid Y)\ge a_y-b_u+o(1)
             =2h-x_s-q+o(1)
\]

for every `r != u`. Consequently, if (A) holds on any one available generic slope, then necessarily

\[
\boxed{\quad b_u\ge (1-1/h)a_y+o(1)\quad}
\qquad\Longleftrightarrow\qquad
\boxed{\quad b_u\ge (h-1)(2h-x_s-q)+o(1).\quad}
\]

More strongly, if `b_u=o(1)` and `a_y` stays bounded below, then `b_r=a_y+o(1)` for **every** `r != u`, so the requested bound `b_r<=a_y/h+o(1)` is impossible for fixed `h>1`. At the exact finite level, `H(X|Y)=0` implies `H(P_r(A)|Y)=H(A|Y)` for every `r != u`.

This is a new conditional falsification of (A), not a falsification of Davis's theorem. A separate exact scalar point shows that the refined two-cut system allows the obstructing regime and that the old cap `b_hat` is tight there. Section 5 also realizes the same local profile by an explicit graph chain with distinct directions and the correct conditional-independence law. That family deliberately violates outer extremality and does not model global available-`q` maximization, so no full extremal-sequence counterexample is claimed.

## 1. Accepted inputs and quantifiers

Use the accepted chain law from Sections 1--2 of `strict.md`: directions are unique on a graph, `A,B,C` have the stated marginal and conditional-independence laws, and two projections at distinct parameters determine a line. Put `D=d(C)` and `V=P_v(B)`. Also use the accepted identities

\[
H(A,B,C)=3h-x_s-x_v+o(1),\qquad
H(X,D)=h+q-x_v+o(1).
\]

The latter follows from `H(D)=h+o(1)` and `H(X|D)=H(X|V)=q-x_v+o(1)`. Write `J=3h-x_s-x_v`. All asymptotic statements are on the same selected maximizing subsequence as the refined cuts. No saturation at `h=alpha` is assumed.

For the information-theoretic lemma below, `r` need only satisfy `r != u`; availability and height are needed only when comparing with repair (A). All entropy identities used in the proof hold exactly for each finite chain, before normalizing and taking subsequential limits.

## 2. Exact reverse-fiber lemma

Let `c != 0` and `Y=X+cD`. The following recoveries hold.

* From `(A,Y)` one recovers `D`, then `C` by direction uniqueness, then `B` by the two distinct joining parameters. Hence
  `H(A,Y)=H(A,D)=H(A,B,C)`.
* From `(X,Y)` one recovers `D`. Conversely `(X,D)` determines `Y`. Thus
  `H(X,Y)=H(X,D)`, and `X` and `D` determine one another after conditioning on `Y`.
* For `r != u`, `(P_r(A),X)` determines `A`. Therefore, after conditioning on `(P_r(A),Y)`, the variables `A` and `X` determine one another.

Define the finite-entropy quantities (suppressing the sequence index)

\[
a=H(A\mid Y),\qquad b_u=H(X\mid Y),\qquad
w_r=H(A\mid P_r(A),Y),\qquad b_r=H(P_r(A)\mid Y).
\]

Then the chain rule and the recoveries give the exact identities

\[
\begin{aligned}
a&=H(A,B,C)-H(Y),\\
b_u&=H(X,D)-H(Y),\\
k&:=H(A\mid X,D)=H(A,B,C)-H(X,D)=a-b_u,\\
w_r&=H(X\mid P_r(A),Y)\qquad(r\ne u),\\
a&=b_r+w_r.
\end{aligned}
\]

Conditioning on `P_r(A)` cannot increase the entropy of `X`, so

\[
0\le w_r=H(X\mid P_r(A),Y)\le H(X\mid Y)=b_u.
\]

It follows exactly that

\[
a-b_u=k\le b_r=a-w_r\le a.
\]

In the source's normalized asymptotic notation,

\[
a_y=b_u+k+o(1),\qquad
b_u=h+q-x_v-y+o(1),\qquad
k=2h-x_s-q+o(1),
\]

and hence `b_r>=a_y-b_u+o(1)=k+o(1)` uniformly in `r != u` (the inequality itself needs no moving-parameter choice).

The same recovery argument also gives, for `r` outside `{s,u}`,

\[
w_r=H(B\mid P_r(A),Y)=H(C\mid P_r(A),Y)
   =H(D\mid P_r(A),Y).
\]

Indeed, `B` and `P_r(A)` recover `A` using the joining projection at `s`; `C,Y` recover `X`, and `(P_r(A),X)` recover `A`. The reverse directions follow from `(A,Y)`. This identifies the missing quantity as an actual reverse fiber of every line in the chain, not merely a scalar deficit.

## 3. Quantitative no-go for (A)

Repair (A) asks, uniformly for available `r` outside `F cup {s,u}` in the smaller-height range,

\[
b_r\le a_y/h+o(1).
\]

Since `b_r=a_y-w_r+o(1)`, this is exactly the uniform reverse-fiber lower bound

\[
w_r\ge (1-1/h)a_y+o(1).                 \tag{R}
\]

But `w_r<=b_u+o(1)`. Therefore (A) implies the privileged-projection inequality

\[
b_u\ge (1-1/h)a_y+o(1).                 \tag{N}
\]

Equivalently, using `a_y=b_u+k+o(1)`,

\[
b_u\ge (h-1)k+o(1),
\qquad\text{or}\qquad
k\le a_y/h+o(1).
\]

There is also a fixed-margin version. If for some `eta>0`

\[
b_u\le (1-1/h)a_y-eta+o(1),
\]

then every generic `r` has

\[
b_r=a_y-w_r\ge a_y-b_u+o(1)
   \ge a_y/h+eta+o(1),
\]

so (A) fails by a fixed exponent `eta`. In particular:

* if `b_u=o(1)` and `liminf a_y>0`, then `w_r=o(1)` and `b_r=a_y+o(1)`, contradicting (A) for every fixed `h>1`;
* at a single finite law with `H(X|Y)=0`, one has exactly `w_r=0` and `b_r=H(A|Y)` for every `r != u`.

Thus any proof of (A) must first exclude the low-`b_u` regime (or prove `a_y=o(1)`). Proving (N) is only a necessary precursor; it is not asserted to imply (R).

## 4. A matched scalar point in the refined cuts

This section is **scalar only**. It tests the refined cut algebra and the reverse-fiber inequalities, not graph realization.

Take

\[
h=\frac32,\quad q=2,\quad \rho=0,\quad
x_s=\frac12,\quad x_u=x_v=1,\quad y=\frac52.
\]

Then `F(h)=-5/8`, `z_hat=z_0=2`, and direct substitution gives

\[
L=\frac32,\qquad U=3,\qquad L<y<U.
\]

The refined residual is

\[
F(h)+(h-1)(1-x_s)=-\frac58+\frac14=-\frac38<0,
\]

which also equals `(h-1)^2(L-U)`. Furthermore

\[
J=3,\qquad a_y=J-y=\frac12,\qquad
b_hat=b_0=1+z_hat-y=\frac12,
\]

whereas

\[
k=2h-x_s-q=\frac12,\qquad
b_u=h+q-x_v-y=0,\qquad
\frac{a_y}{h}=\frac13.
\]

Thus `b_u=0` and `a_y=k>0`. The reverse-fiber lemma forces `b_r=a_y=1/2` in this regime, while (A) would require `b_r<=1/3`. The old cap allows exactly `b_r<=b_hat=1/2`, so it cannot exclude this profile. The usual subextremality is also present: `h*b_hat-a_y=1/4>0`.

As additional consistency checks, `q<=x_u+x_v`, `a_y<=h`, `k>=0`, and

\[
k=h-\max(x_u,x_v)=\frac12.
\]

The necessary new upper cut for (A) would be

\[
y\le h+q-x_v-(h-1)k+o(1).
\]

Here the right side is `5/2-1/4=9/4`, strictly below the chosen `y=5/2`, while the old upper cut permits all `y<=3`.

The scalar point does **not** verify the extremal-sequence premise (3), the full conditional entropy inequality (2), the moving-`q` supremum, or growing-height uniformity. It is not a counterexample to Davis. It proves only that those premises, rather than the retained scalar cuts and elementary recovery maps, must supply the exclusion of the low-`b_u` regime if repair (A) is to survive.

## 5. Restricted graph-chain realization of the same profile

The scalar profile is not merely an abstract entropy assignment: it can be realized with actual lines and the full `A,B,C` sampling rule, although not with the global extremal-sequence premises.

For an integer `N>=2`, put `M=N^2` and

\[
\mathcal U_N=\{0,\dots,N-1\},\qquad
\mathcal V_N=\{4^i:0\le i<N^2\}.
\]

Work in `Z^2` and define the graph

\[
G_N=\{g(U,V):U\in\mathcal U_N,V\in\mathcal V_N\},
\qquad g(U,V)=((U,0),(-U,V)).
\]

Its `N^3` directions `(-U,V)` are distinct. Take `s=0`, `u=v=1`, and `c=2`. Choose independent uniform `U,S in U_N` and `R,V in V_N`, and set

\[
A=g(U,R),\qquad B=g(U,V),\qquad C=g(S,V).
\]

Then `A,B` join at `0`, `B,C` join at `1`, and `A,C` are independent given `B`; all three marginals are uniform on `G_N`. Direct computation gives

\[
X=P_1(A)=(0,R),\qquad D=d(C)=(-S,V),\qquad
Y=X+2D=(-2S,R+2V).
\]

The map `(R,V) -> R+2V` is injective on `V_N^2`: the coefficients `1,2,3` are all less than `4`, so base-`4` digits rule out carries and force equality of the two exponents and coefficients. Hence `Y` determines `(S,R,V)`, and therefore determines `(X,D)`. Since `U` remains free and uniform,

\[
H(X\mid Y)=0,\qquad H(A\mid Y)=\log N.
\]

Moreover, for **every** rational `r != 1`,

\[
P_r(A)=((1-r)U,rR).
\]

Together `(P_r(A),Y)` recover `U,R,S,V`, hence the whole chain. Consequently

\[
H(A\mid P_r(A),Y)=0,\qquad
H(P_r(A)\mid Y)=\log N.
\]

Normalizing by `log M=2log N`, this is exactly

\[
h=\frac32,\quad x_s=\frac12,\quad x_u=x_v=1,\quad
Q(s;1,1)=2,\quad y=\frac52,\quad
a_y=k=b_r=\frac12,\quad b_u=0,
\]

for every `r != 1`. The target in (A) would instead be `a_y/h=1/3`. Also, for any `lambda`,

\[
Z=P_0(B)+\lambda d(C)=(U-\lambda S,\lambda V)
\]

has at most `N*N*N^2=N^4` values, so its normalized entropy is at most `2=z_hat`. Thus the old scalar cap is respected as well.

This family is **not** a counterexample under all retained Davis premises. In particular,

\[
P_2(g(U,V))=(-U,2V)
\]

is injective on `G_N`, so `|P_2(G_N)|=N^3>M=N^2`, violating the outer projection cap (3) at generic slopes. Also, as an unrestricted-chain comparison, `Q(0;2,2)=H(A,B)` has exponent `5/2`, strictly larger than the chosen value `2`. Since slope `2` is precisely not available under (3), this is not a computation of the source's available-parameter supremum; rather, the example does not model that global maximizing hypothesis at all. The full entropy inequality (2), available-`q` maximization, and growing-height uniformity are not claimed. The construction therefore locates the missing bridge at the global extremal/maximizing hypotheses, not at direction uniqueness, chain sampling, or the elementary recovery identities.

## 6. Downstream implication and first remaining obligation

For repair (B), the low-`b_u` case has an exact structural signature: the conditional graph is nearly projection-injective in entropy, since

\[
b_r=a_y-w_r,\qquad 0\le w_r\le b_u.
\]

After adding finitely many reverse-information typicality requirements to the Cartesian-power selection, the corresponding projection-fiber exponents are at most `w_r+o(1)<=b_u+o(1)`. This may be useful provenance for a subextremal structure theorem, but no prescribed-parameter sumset bound or interpolation inequality is proved here.

**First remaining obligation for (A):** prove from the full extremal-chain premises, uniformly on the required moving subsequence, that

\[
H(P_u(A)\mid Y)\ge (1-1/h)H(A\mid Y)+o(1),
\]

or else bypass the low-`b_u` case with a genuine subextremal structure theorem. The remaining obligation after that precursor is exactly the uniform reverse-fiber estimate (R).

No stronger finite graph exponent, no family `beta_j -> 1`, and no solution of Green 37 is claimed.

## 7. Runnable controls

`reverse_fiber_controls.py` uses SymPy for the exact scalar identities and exhaustive enumeration of the graph chains for `N=2,3`. It checks marginal uniformity, joining and conditional-independence structure, direction uniqueness, injectivity of `Y`, all displayed entropy exponents, reverse recovery at several slopes, the first-cut support cap, and the two explicit global-premise failures. Run:

```bash
python3 reverse_fiber_controls.py
```

The successful output is recorded in `controls.out` and ends with `ALL CONTROLS PASS`. These finite enumerations are controls, not universal proofs; the general `N` argument above supplies the proof of the restricted family.
