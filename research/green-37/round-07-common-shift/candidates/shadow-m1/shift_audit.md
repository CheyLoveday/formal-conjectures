# Independent shift-calculus audit (before primary-artifact review)

## Issue G37-SIGN-A (corrected sign required)

The source brief's displayed formula
`d(A_t)=d(A)-t/(r-s)` is inconsistent with its own (correct) affine-projection
formula. It must be

\[
 d(A_t)=d(A)+\frac{t}{r-s}.
\]

This is a substantive source issue, although the particular invariant
`P_u(A_t)+c d(C_t)=Y` does not involve `d(A)` and therefore cannot by itself
detect that typo.

## Derivation

Assume the distinct projection parameters needed below, in particular
`r != s` and `r != u`, and `c != 0`, so that
`lambda=c(r-s)/(r-u)` is defined and nonzero. Affine-line projections obey
the two-point interpolation identity

\[
 P_\ell(A)=\frac{\ell-s}{r-s}P_r(A)
           +\frac{r-\ell}{r-s}P_s(A).
\]

Initially `P_s(A)=P_s(B)=xi_0` and `P_r(A)=Z_r`. A competing walk has
`P_s(B_t)=xi_0+t`; the first-line incidence gives `P_s(A_t)=xi_0+t`, while
the fixed observation gives `P_r(A_t)=Z_r`. Subtracting the interpolation
identities for `A_t` and `A` therefore yields, with no extra sign convention,

\[
 \boxed{P_\ell(A_t)=P_\ell(A)+\frac{r-\ell}{r-s}t.}
\]

As checks, the increment is zero at `ell=r` and is `t` at `ell=s`.

With the direction convention implicit in the required identity, namely the
normalized difference from the fixed `r`-projection to the moving
`s`-projection,

\[
 d(A)=\frac{P_s(A)-P_r(A)}{r-s},
\]

the same subtraction gives

\[
 d(A_t)-d(A)
 =\frac{(xi_0+t-Z_r)-(xi_0-Z_r)}{r-s}
 =\frac{t}{r-s},
\]

hence the boxed plus sign above. If one used the opposite convention for
the *name* `d`, its formula would of course change too; one cannot retain the
brief's convention and insert the minus sign.

Next, `W_r=P_s(B)+lambda d(C)` is fixed and `P_s(B_t)=xi_0+t`. Thus

\[
 xi_0+t+lambda d(C_t)=xi_0+lambda d(C),
 \qquad
 \boxed{d(C_t)=d(C)-t/lambda.}
\]

Finally, the `ell=u` case of the projection formula and the definition of
`lambda` give the exact calculation

\[
\begin{aligned}
P_u(A_t)+c d(C_t)
&=P_u(A)+\frac{r-u}{r-s}t+c d(C)-\frac{c}{lambda}t\\
&=Y+\left(\frac{r-u}{r-s}-\frac{r-u}{r-s}\right)t\\
&=\boxed{Y}.
\end{aligned}
\]

Likewise `P_r(A_t)=Z_r` and
`P_s(B_t)+lambda d(C_t)=W_r`, so both observations really are fixed.

The middle line is only *defined* by the two incidence data
`P_s(B_t)=xi_0+t` and `P_v(B_t)=P_v(C_t)`. Direction uniqueness can make this
reconstruction unique, but does not prove membership in `G`; the joint legality
condition `K_B` remains necessary.

## Runnable control

`shift_check.py` uses exact rational arithmetic. It checks interpolation at
several heights, both fixed observations, the corrected direction change, and
the exact `Y` invariance on deterministic and pseudo-random inputs. It also
checks that the discarded minus signs fail for nonzero `t` and that the
invariant does not detect the isolated `d(A)` typo.

## Convention cross-check against the pinned Davis source (G37-SIGN-B)

After the independent derivation above, the primary-artifact review located an
explicit convention in `round-02-non-averaging/m2-strict-improvement/sources/strict.md`:
it writes `P_t(g)=a+t d` and `d(g)=d`. With **that** convention, the same two
anchor equations give

\[
 (r-s)d(A_t)=(r-s)d(A)-t,
 \qquad d(A_t)=d(A)-\frac{t}{r-s}.
\]

Thus the mandated plus sign is correct for the opposite convention
`P_t(g)=a-t d`, as used in the derivation above, but must not be combined with
Davis's unmodified `a+t d` coordinates. This is a convention/scope issue in the
campaign correction, not a counterexample to the entropy theorem.

For either convention, direct interpolation gives the same asserted increment
`(r-l)(r-s)^{-1}t` for `P_l(A_t)`, and the two relations entering the actual
observations remain

\[
 P_u(A_t)=P_u(A)+\frac{r-u}{r-s}t,
 \qquad d(C_t)=d(C)-t/\lambda,
\]

so `P_u(A_t)+c d(C_t)=Y` exactly. In particular, changing only the displayed
`d(A_t)` sign does **not** cause a `2(r-u)(r-s)^{-1}t` change in `Y`; `d(A)` is
not a term in `Y`. Such a further claim would itself be erroneous. The exact
control now checks both direction conventions explicitly.
