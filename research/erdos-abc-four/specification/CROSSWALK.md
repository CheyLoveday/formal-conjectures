# What the Lean statements say

The [paper PDF](../paper/Factorials.pdf) and the [selected declarations](selection.json) agree on the four main conclusions. The [witness file](../candidate/check/Boundaries.lean) restates the two classical abc types and each of the 13 downstream types. It checks the protected definitions and radical identities by reflexivity. Each witness uses the corresponding exported theorem.

## 393 · Least span

The [catalogue definition](https://github.com/google-deepmind/formal-conjectures/blob/1888ddd409b7063999cf825847611f92f786f481/FormalConjectures/ErdosProblems/393.lean) takes the infimum over positive widths. A finite set of naturals contains both endpoints, its product is $n!$, and its interior can have gaps. Zero cannot occur in that set. The infimum of the empty set of natural numbers is zero.

All six exports here are in the namespace `Erdos393`.

| Declaration | Meaning |
| --- | --- |
| [`sharp_span`](../candidate/Four/SharpSpan.lean) | For each real $\delta>0$, eventually $n-(1+\delta)\log_2 n\le f(n)$. The denominator of the real logarithm ratio is $\log 2$. |
| [`f_le_sub_two`](../candidate/Four/Conclusion.lean) | $f(n)\le n-2$ for $n\ge3$. The threshold matters at $n=2$. |
| [`span_asymptotic`](../candidate/JSP324/Direct/Span.lean) | $f(n)/n\to1$ over natural indices. |
| `erdos_393` | $f(n)\to\infty$. |
| `finite_level` | Every fixed natural value occurs only finitely many times. |
| `not_infinitely_often_one` | The **negation** of the proposed infinitude at width one. The positive catalogue question has no proof here. |

The paper bounds the product of the radicals by splitting at $n/\sqrt{t}$. The Lean proof starts later in that argument. Liu's [polynomial bound](../candidate/JSP324/Direct/Count.lean) gives $b\le n^4$ and his deficit estimate gives $n-f(n)\le8\lfloor\log_2n\rfloor+8$. The [sieve](../candidate/Four/Sieve.lean) chooses $q$ with $2(k+1)\varphi(q)\le q$ before taking $n$ large. For each $p\mid q$, at most $\lfloor\log_2 b\rfloor$ omitted integers are multiples of $p$. The coprime omissions occupy at most $(\lfloor n/q\rfloor+1)\varphi(q)$ places. Consequently $kn\le(k+1)t$ eventually.

The formal cancellation uses the interval length $D+1$ with $D=f(n)$. It gives $(n-D-1)!\mid\binom{b}{D+1}$. Legendre's binary digit formula and the endpoint bound then give, for each fixed natural $k$ and all sufficiently large $n$,

$$
k(n-f(n))\le(k+3)\lfloor\log_2 n\rfloor.
$$

Choosing $k>3/\delta$ gives the real inequality. No matching asymptotic equality for the deficit is asserted.

## 373 · Products of factorials

[`Erdos373.erdos_373`](../candidate/Four/Factorial.lean) proves finiteness of [the set `Erdos373.S`](../candidate/Erdos373Abc/Basic.lean). As in the [catalogue](https://github.com/google-deepmind/formal-conjectures/blob/1888ddd409b7063999cf825847611f92f786f481/FormalConjectures/ErdosProblems/373.lean), elements are pairs of a natural number and a list. The list is nonincreasing, repetitions are allowed, all entries exceed one, and the first is strictly less than the truncated difference $n-1$. The empty list has default head zero. Its product would force $n\le1$, contradicting the head condition.

Section 4 uses exponent two and a split at $n^{1/12}$. The [formal inequalities](../candidate/Erdos373Abc/Analysis.lean) use exponent $3/2$ and split at $n^{1/20}$. The port uses a Chebyshev bound for the prime count and a [prime number theorem argument](../candidate/PrimeAsymptotics/Short.lean) for the prime close to $n$. The [last step](../candidate/Erdos373Abc/Main.lean) bounds the length using $2^k\le n!$. No maximum solution or two-factor classification is claimed.

## 977 · The factorial variant

[`Erdos977.factorial_leading` and `Erdos977.erdos_977.variants.factorial`](../candidate/Four/Factorial.lean) respectively give the eventual inequalities for every $\delta>0$ and the [catalogue limit](https://github.com/google-deepmind/formal-conjectures/blob/1888ddd409b7063999cf825847611f92f786f481/FormalConjectures/ErdosProblems/977.lean). The former are equivalent to the lower limit being at least one, including the possibility of an infinite lower limit. Real division by $n\log n$ is only needed eventually. `Nat.maxPrimeFac` comes from pinned Mathlib.

The proof uses $P^+(n!+1)>n$ and bounds the support of $n!(n!+1)$ by all primes up to $P^+(n!+1)$. The paper also treats signed shifts, polynomial windows, the entire $r$-full part, the sharp exponent $1-1/r$ for general low-radical centres, and squares within $\sqrt{n!}$ of every factorial for $n\ge2$. These extensions have ordinary proofs. Section 8 gives the separate $2^n-1$ conclusion by direct application of Stewart's published theorem.

## 935 · All three primary statements

[`Erdos367.B`](../candidate/MarkPort/Erdos935.lean) retains a complete prime power whenever its exponent is at least the threshold, as in [367](https://github.com/google-deepmind/formal-conjectures/blob/1888ddd409b7063999cf825847611f92f786f481/FormalConjectures/ErdosProblems/367.lean). All statements use the entire inclusive interval. As in [935](https://github.com/google-deepmind/formal-conjectures/blob/1888ddd409b7063999cf825847611f92f786f481/FormalConjectures/ErdosProblems/935.lean), the width is fixed before the asymptotic assertion.

| Declaration | Meaning |
| --- | --- |
| [`Erdos935.erdos_935.parts.i`](../candidate/Four/Conclusion.lean) | Every $\varepsilon>0$ and $\ell\ge1$ give an eventual strict upper bound $n^{2+\varepsilon}$. |
| [`Erdos935.erdos_935.parts.ii`](../candidate/Four/Pell.lean) | For each $\ell\ge2$ and every real $C$, the powerful part exceeds $Cn^2$ frequently at infinity. |
| [`Erdos935.erdos_935.parts.iii`](../candidate/Four/Conclusion.lean) | For $\ell\ge2$ division by $n^{\ell+1}$ gives a limit of zero. Take $\varepsilon=1/2$ in part i. |
| [`Four.Pell.witness`](../candidate/Four/Pell.lean) | For each $t\ge0$ and $\ell\ge2$ there is $n>0$ with $n+2\ge5^{t+2}$ and powerful part strictly greater than $5^{t+2}n^2$. |

The witness starts at the second lift. It uses [divisibility and a product inequality](../candidate/MarkPort/Erdos367Abc.lean), allowing prime factors to overlap. The lower-bound module imports no OpenAI module and uses no abc hypothesis. The comparison with $\log n$ in equation (10) is an additional ordinary argument. The [upper-bound module](../candidate/MarkPort/Erdos935All.lean) indexes its polynomials by $k=\ell-1$. The [bridge](../candidate/MarkPort/OpenAIAbcBridge.lean) supplies the constants from the classical theorem.

## Classical input and verification

The factorial subsequence in §3, the bounded census in §4 and the extensions in §§5–7 have no additional selected declarations. Section 6 computes the leading term of the cancellation polynomial. Section 7 gives the exact power of five in the Pell lift and the limsup at width one. See the [16 December results](../verification/CLOSURE.md).

The [classical abc source](../candidate/OAI/NumberTheory/ABC/Main.lean) provides both the finite-exception and constant formulations. In the article $q=1+\varepsilon$ and enlarging the constant gives the weak inequality. The theorem types use the classical input through checked proof terms in the development sources. Direct assurance for both inputs and their consumers is tracked in the [formal abc record](../verification/formal-abc/README.md).
