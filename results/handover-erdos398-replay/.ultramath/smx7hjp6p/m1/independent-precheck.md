# Independent pre-primary countercontrol

This note was derived and its checker was executed before opening any primary
`smx7hieol` artifact. It uses only the R1/R2 source files named in the round-03
brief. It is not a qualification, admission, or solution of Brocard's problem.

## Countercontrol 1: existential restriction is not a both-sign restriction

For a fixed parameter $k\ge2$, R2 m2 assumes $K(x-\varepsilon)<k$ for **some**
$\varepsilon\in\{1,-1\}$; similarly for $\omega(x-\varepsilon)\le r$. Replacing
“some” by “both” changes the antecedent and is false even on genuine solutions:

* $(n,x)=(5,11)$: $x-1=10$ is squarefree ($K=1$), but $x+1=12=2^2\cdot3$
  has $K=2$. Thus squarefreeness holds for some sign, not both.
* $(n,x)=(4,5)$: $x-1=4=2^2$ has $\omega=1$, while $x+1=6$ has $\omega=2$.
  The prime-power branch holds for some sign, not both.
* $(n,x)=(7,71)$: $\omega(70)=3$ and $\omega(72)=2$, so $\omega\le2$ holds for
  some sign, not both.

The script factors these exact integers independently and evaluates both the
existential and universal predicates. It also performs its own recurring-
factorial/`isqrt` search over every $1\le n\le6531$: the square hits are exactly
$(4,5),(5,11),(7,71)$; the some-sign squarefree hits are all three and the
some-sign prime-power hit is only $(4,5)$. This is finite coverage only.

## Countercontrol 2: complement is not a 2-adic switching operation

For fixed $n\ge4$, put $V=v_2(n!)$ and let $O=n!/2^V$. In R2 m1's notation, a
subset gives odd coprime factors $S,T$ with $ST=O$ and
$$A=2S,\qquad B=2^{V-1}T.$$
Because $S,T$ are odd, **for every subset**
$$v_2(A)=1,\qquad v_2(B)=V-1.$$
Complementation sends $(S,T)$ to $(T,S)$ and hence $(A,B)$ to
$(A^c,B^c)=(2T,2^{V-1}S)$. Therefore
$$v_2(A^c)=1,\qquad v_2(B^c)=V-1.$$
So complementation preserves, rather than switches, which coefficient has
valuation $1$; it also need not preserve $|A-B|=2$. At the actual solution
$(n,x)=(4,5)$, $V=3,O=3,S=3$ gives $(A,B)=(6,4)$, difference $2$, whereas its
complement $S^c=1$ gives $(2,12)$, difference $10$, with valuations still
$(1,2)$. Controls at $(5,11)$ and $(7,71)$ respectively give original/complement
differences $2/14$ and $2/262$, with unchanged valuations $(1,2)$ and $(1,3)$.

This refutes only the isolated assertion that complementing a given solution's
odd-prime subset switches its 2-adic presentation. It does **not** refute the
all-subsets characterization: the independent checker exhausts all 2,890 subset
candidates for $4\le n\le29$, reconstructs exactly the square-hit $x$ values in
that range, and verifies every reconstruction against $x^2=n!+1$.

## Composite-modulus control

At $(7,71)$ the odd part of $7!$ is $315$. Componentwise signs are mixed:
$71\equiv-1\pmod9$ and $71\equiv+1\pmod5$. Consequently $71\equiv11\pmod{15}$,
neither $1$ nor $14\equiv-1\pmod{15}$, although $15\mid315$. Componentwise
existential signs must not become one uniform sign modulo an arbitrary
composite divisor.

## Execution and scope

`independent_control.py` (standard library, no member imports) was run as

```bash
PYTHONDONTWRITEBYTECODE=1 python3 independent_control.py > independent_control.json 2> independent_control.stderr
```

Exit code: `0`; stderr empty. Output status `PASS`. At creation its SHA-256 was
`3d53619f1f7522a1d58db7c39608cb5973d45c30cd0c29ab55b056a94398d8d1`; output
SHA-256 was `946383c1186ff1537c7c0748a129763d1d214441bc8ebcf69349212c921cb1da`.

No claim is made for $n>6531$, for subsets beyond $n=29$, or for a uniform
fixed-$r$/fixed-$k$ cofactor cover. R1 remains partial mathematical evidence and
`NOT_INGESTED`; R2 m2's qualification remains confined to its scoped card.
Weak ABC is not used, and the canonical theorem with `sorry` was not edited.
