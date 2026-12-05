# Independent transfer and norm controls

Status: derived before inspecting any artifact under `smx9hxdu7`. The only task
context read was the round-03 brief. All computations in the companion log use
exact integers/fractions and complete factorization. A later self-review caught
and corrected the missing square guard below; the superseded text/script and
original hashes are preserved with suffix `pre-square-correction`.

Throughout, `powerful` means 2-full: every prime occurring has exponent at
least 2; `4-full` means every prime occurring has exponent at least 4. The
integer 1 satisfies both conditions vacuously. Write `v_p` for the p-adic
valuation.

## 1. Two elementary valuation lemmas

For a nonzero integer n,

    n^2 is 4-full  <=>  n is powerful.

Indeed, if k=v_p(n)>0 then v_p(n^2)=2k, and 2k>=4 iff k>=2. In particular,
`E^2` being 4-full does **not** say that E is 4-full: E=36 gives
E^2=2^4 3^4. A 4-full positive integer need **not** be a square: 32=2^5 is
4-full and nonsquare. In particular, 4-fullness of 4ab never by itself
licenses the notation E=2*sqrt(ab) with integer E; an explicit square guard is
required.

If x,y are coprime integers, then

    gcd(xy,x^2+y^2)=1.

A prime dividing x and x^2+y^2 must divide y, and conversely with x,y
interchanged. Consequently no valuations from different factors x, y and
x^2+y^2 may be combined to reach exponent 4.

## 2. Exact Pythagorean transfer, with all guards

### Seed to triple

Assume

* 0<a<b, gcd(a,b)=1, and a,b have opposite parity;
* 4ab is 4-full **and ab is a perfect square**;
* c=a+b and d=b-a are powerful.

Because gcd(a,b)=1, square ab is equivalent to both a,b separately being
squares. Choose e>0 by e^2=4ab (now guaranteed by the explicit square guard).
Then

    d^2+e^2=(b-a)^2+4ab=(a+b)^2=c^2.

Here c,d are odd and e is even. Also gcd(c,d)=1: gcd(c,d) divides
2a and 2b, hence divides 2, and it is odd. The Pythagorean equation now
shows gcd(d,e)=1. Thus (d,e,c) is a primitive Pythagorean triple, with
d,c powerful and e^2 4-full. Its odd leg is d.

### Triple to seed

Conversely, suppose nonzero integers D,E,C satisfy

* C>|D|, E is nonzero, and D^2+E^2=C^2;
* gcd(D,E)=1 (primitive);
* D and C are powerful and E^2 is 4-full;
* D is odd and E is even.

Replace D,E by their absolute values if necessary; this changes none of the
hypotheses. Then C,D are odd and

    a=(C-D)/2,  b=(C+D)/2

are integers, with 0<a<b. Exactly one of a,b is even: otherwise C=a+b
would be even. Their sum and difference are C,D, and

    4ab=C^2-D^2=E^2.

Also ab=(E/2)^2 is automatically a square. Any common divisor of a,b divides
C,D, while gcd(C,D)=1 follows from primitivity and the equation; hence
gcd(a,b)=1. Therefore all corrected seed hypotheses hold, with c=C,d=D,e=E.

Signs matter only as follows. C must be positive and C>|D| for positivity.
Replacing D by -D interchanges the two recovered summands; the ordered
0<a<b convention uses |D|. Replacing E by -E changes nothing.

### The necessary swap/parity observation

The designation `D odd, E even` is essential for the displayed halving map.
Merely saying `E^2 is 4-full` does not force E to be even (E=9 is an
example). However, under the other primitive-triple hypotheses, the two legs
can be relabelled when necessary. If D is even and E is odd, then E is
powerful by the valuation lemma and D^2 is 4-full because D is powerful.
Thus `(D',E',C')=(E,D,C)` has exactly the same arithmetic hypotheses and now
has odd first leg. So, for unordered legs, the transfer is equivalent to a
primitive Pythagorean triple whose three side lengths are powerful. It is
not valid to halve using an even difference leg.

Primitive here means pairwise coprime; for a nonzero Pythagorean triple,
gcd(D,E)=1 already implies gcd(D,C)=gcd(E,C)=1.

### Standard parameters and the exact target upgrades

For the positive primitive triple with odd D and even E, there are unique
s>t>0, gcd(s,t)=1, s,t of opposite parity, such that

    D=s^2-t^2,  E=2st,  C=s^2+t^2.

The recovered seed is therefore exactly

    a=t^2, b=s^2, c=s^2+t^2, d=s^2-t^2.

The seed condition `4ab is 4-full` is exactly `2st` powerful. The odd one
of s,t has all prime exponents at least 2, so its square is automatically
4-full. The even square need not be 4-full at 2. Consequently a seed gives
the original target iff additionally

* c=C is 4-full (not merely powerful), and
* the even member of s,t is divisible by 4, equivalently the even one of
  a=t^2,b=s^2 has 2-adic valuation at least 4.

The condition d=D powerful is an extra sufficient structural restriction of
this transfer; an arbitrary solution of the original a,b,a+b problem need
not have b-a powerful. The square-ab guard is a second restriction on the
integer-Pythagorean subroute. Raw pairs d^2+4ab=c^2 with nonsquare ab need a
separate treatment and are not covered by the primitive-triple equivalence.
Thus none of this is a global reformulation of the original problem.

## 3. Quartic identity and exact coprimality/valuation split

Polynomial expansion gives

    (X+Y)^4=(X-Y)^4+8XY(X^2+Y^2).

For integers X>Y>0 put

    A=(X-Y)^4, B=8XY(X^2+Y^2), C=(X+Y)^4.

Then A+B=C, A,C are positive 4-full, and B>0. The exact coprimality test is

    gcd(A,B)=1  <=>  gcd(X,Y)=1 and X,Y have opposite parity.

Proof: a common prime of A,B divides X-Y. Coprimality of X,Y rules out the
factors X,Y of B. If an odd prime divides X-Y and X^2+Y^2, then X=Y mod p
and 2X^2=0 mod p, forcing p|X,Y, a contradiction. Opposite parity makes A
odd and hence excludes p=2. Conversely, a common divisor of X,Y divides
both A,B; if X,Y are both odd then 2 divides both A,B. Under gcd(A,B)=1,
A=B is impossible: coprimality would force A=B=1, whereas X>Y>0 implies
X>=2 and B>=8*2*1*(4+1)=80. Thus distinctness is automatic, though an
executable guard should remain.

Assume gcd(X,Y)=1 and opposite parity. Since XY and X^2+Y^2 are coprime and
the latter is odd:

* for odd p, v_p(B)=v_p(X)+v_p(Y)+v_p(X^2+Y^2), and at most one of these
  three summands is nonzero;
* if e=v_2(XY)>=1, then v_2(B)=3+e>=4 automatically.

Hence B is 4-full iff X^2+Y^2 is 4-full and the odd parts of X and Y are
4-full. The 8 supplies exactly the missing three 2-adic valuations; it
cannot repair any odd prime of exponent 1,2,3 in X,Y or X^2+Y^2.

If, much more strongly, X+iY=(u+iv)^4 (up to the necessary signs/interchange
of real and imaginary parts), then

    X^2+Y^2=(u^2+v^2)^4

and the last factor of B is controlled. This alone says nothing about the
odd parts of X or Y. A fourth-power Gaussian-norm specialization is
therefore only a one-factor reduction, not a proof that B is 4-full.

## 4. Exact adverse controls

1. Two-leg near miss in the original target: a=2^4, b=3^4, so a,b are
   coprime, distinct and 4-full, but a+b=97 has valuation 1 at 97. Also
   4ab=(72)^2=2^6 3^4 is 4-full, while d=65=5*13 and c=97 are not powerful.
   The primitive triple (65,72,97) verifies the algebraic map but fails the
   powerful-side hypotheses.

2. Fourth-norm dropped-factor case: (2+i)^4=-7+24i. Interchange and take
   absolute values to obtain X=24,Y=7. Then X^2+Y^2=5^4 and

       A=17^4, B=840000=2^6*3*5^4*7, C=31^4, A+B=C.

   Here gcd(A,B)=1, A!=B, and A,C are 4-full, but B fails at 3 and 7.
   Dropping the factors 8XY, or citing only the norm (u^2+v^2)^4, would
   incorrectly admit this near miss.

3. Parity failure: X=3,Y=1 gives A=2^4 and B=240=2^4*3*5, so A,B share the
   prime 2 even though the polynomial identity holds. This demonstrates that
   a valuation-only check cannot replace the gcd guard.

4. Missing-square failure: a=32=2^5, b=81=3^4 are coprime and of opposite
   parity, and 4ab=2^7*3^4 is 4-full but nonsquare. Also d=49=7^2 is
   powerful and d^2+4ab=113^2. There is no integer E with E^2=4ab, so this
   exact display is not an integer primitive Pythagorean representation.
   Here c=113 is prime and hence fails the separate powerful-c hypothesis;
   the example is used only to refute the inference "4-full => square", not
   as a complete corrected-seed counterexample.

The companion script recomputes every displayed identity/factorization and
uses Fraction to verify integrality of the inverse transfer maps.
