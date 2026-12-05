# Erdős #686 · Ratio 4 at length five

## Run directive

**Catalogue declaration** · `Erdos686.erdos_686.variants.four` at `339eb89`.

1. **Lead.** Freeze the pinned ratio-4 declaration, length $k=5$, and the
   unbounded source domain $x,y\in\mathbb Z$, $y\ge3$, $x\ge y+5$,
   where $(x,y)=(m+3,n+3)$. The corresponding rational model has
   $r=x/y>1$ and $w\in\mathbb Q$. Its finite control panel is the ratio-252
   lift below and both signs $w=\pm9$ at $r=1$ for ratio 4.
2. **Producer.** Return the discriminant model, inverse and every lift
   guard in `model.md`. Key the rows in `lifts.json` by ratio, length,
   rational point $(r,w)$ and reconstructed block starts when available.
   Show the ratio-252 control recovering
   $(x,y,r,z)=(8,3,8/3,9)$ with products $30240$ and $120$.
3. **Independent check.** Expand the five factors directly, reconstruct
   the inverse independently, and confirm the two ratio-4 control signs
   give $z=1$ and $z=4$, both outside the guarded source. A single person
   can take multiple roles if the independent check uses a different
   derivation. Return `review.md` with the checked model and the first missing input for
   complete length-five point coverage. Stop at that input or a verified
   source witness. The control panel gives no height cutoff for the target.

## Closure target

Decide `Erdos686.erdos_686.variants.four`. A positive answer is a triple of
natural numbers $(k,n,m)$ with $k\ge2$, $m\ge n+k$, and
$\prod_{i=1}^k(m+i)=4\prod_{i=1}^k(n+i)$. Here $n=0$ is admissible. A
negative answer requires exclusion at every length $k\ge2$. A witness at
$k=5$ closes the ratio-4 variant, and a complete exclusion at $k=5$ settles that
length. The general all-ratios problem and ratio 25 have separate declarations.
[Pinned Lean statement](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/686.lean#L58-L120)

## Existing work and first gap

The catalogue gives an inline exclusion at length two and records a cited
exclusion at length three. At length four let $H(t)=(t+1)(t+4)/2$.
The product at start $t$ is $4H(t)(H(t)+1)$, and $m\ge n+4$ implies
$H(m)-H(n)\ge2$, so the length-two exclusion applies at the starts
$H(m)-1,H(n)-1$. The E364
genus-2 work gives a reusable order of operations for certifying rational-point
coverage and transporting points back to an integer source. Its rank and
saturation information concerns a different curve. The first gap here is a
certified arithmetic decision on the guarded length-five source.
[Catalogue and cited forum reference](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/686.lean#L64-L99) ·
[E364 genus-2 review and method limits](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0364-s5-genus2-1.md)

## First attack

Freeze the centred polynomial $P(t)=t(t^2-1)(t^2-4)$ and source
$(x,y)=(m+3,n+3)$. With $r=x/y$ and $z=y^2$, the source equation leads to
$(r^5-4)z^2-5(r^3-4)z+4(r-4)=0$. Audit the proposed discriminant model
$w^2=9r^6+64r^5-200r^3+64r+144$ in both directions. For every candidate
point, recover $z$ and require a positive integral square $z=y^2$, integer
$x=ry$, $y\ge3$, $x\ge y+5$, and the original product equality.

Use the ODskills structural-invariants route to certify the lift first. Then
test whether exact descent supplies a usable Jacobian rank upper bound and
the saturation inputs for a complete Chabauty and Mordell–Weil sieve route, as
applicable. The discriminating output is a justified route to exhaust the
source lifts, or the first missing completeness input. Bound the first round
to this curve and length.

### Strategy to test

**Filter on the integer source before a rank computation.** Write $x=hs,\ y=ht$ with $h=\gcd(x,y)$ and $\gcd(s,t)=1$. Direct expansion of $P(hs)=4P(ht)$ gives

$$
h^4(s^5-4t^5)-5h^2(s^3-4t^3)+4(s-4t)=0.
$$

Hence $h^2\mid4(s-4t)$. Also $P(v)/v^5=(1-v^{-2})(1-4v^{-2})$ increases for $v\ge3$, so $1<s/t<4^{1/5}$. Since $x-y\ge5$, this forces $y\ge16$. Try the square-divisor and ratio filters on each rational-point lift before pursuing the Jacobian. Check the lower bound by comparing $20^5$ with $4\cdot15^5$. The smooth genus-two model already implies qualitative finiteness by Faltings. The length-five decision still requires either one admissible lift or an effective exclusion of them all. [Faltings, *Endlichkeitssätze für abelsche Varietäten über Zahlkörpern*](https://doi.org/10.1007/BF01388432)

## Intermediate checks

1. **Check the source rewrite.** The centred product is $P(t)$ for both
   blocks. Substitute $x=ry$ and divide by positive $y$ to obtain the quadratic
   in $z$. Verify the discriminant coefficients independently and keep
   $r^5-4\ne0$ explicit. A rational fifth power equal to 4 would have a
   2-adic valuation divisible by five. The sextic has degree six modulo 7, and the Euclidean algorithm on it and its derivative has nonzero remainder degrees 4, 1 and 0. Thus it is squarefree over the rationals, as the genus-two model requires.
2. **Check full reconstruction.** Put $A=r^5-4$. Recover
   $z=(w+5(r^3-4))/(2A)$ and handle both signs of $w$. Verify the integer,
   square, positivity and separation gates against $P(x)=4P(y)$ before
   declaring a witness. The ratio-252 control exercises $n=0$.
3. **Check the completeness input.** For a negative result, establish
   completeness for the points capable of passing those gates. If the
   chosen descent or sieve needs Jacobian rank, subgroup saturation or
   verified coverage of local classes, record each as its own obligation.
   A bounded point list leaves length five open.

## Controls and decision

- Positive control. With ratio temporarily set to $252$, the same length-five
  transport should round-trip $(n,m)=(0,5)$. Its original blocks have products
  $120$ and $30240$.
- Adverse control. At ratio 4 the model admits $(r,w)=(1,9)$, which must
  fail the disjoint-block lift. Its retention would confuse a rational point
  with an admissible source witness.
- A faithful lift and complete certificate permit a length-five decision.
  Failed round-trips send the model back for repair. Rank estimates, residue
  control gaps, and height-limited searches record only the evidence they
  supply and identify the unresolved obligation.

## Using ODskills and SnakeMath

Use `derive-structural-invariants` to write the two-way source map, then
`audit-computational-evidence` to compare any point data against a direct
integer-block checker and the two controls. A later custom curve producer
would take the pinned Lean declaration, the centred polynomial and the
guarded lift as inputs. Retain its exact model, tool/version, rank and
saturation claims with their receipts, and an independently checked lift
table. Separately verify any claimed completeness certificate.

Select those files by byte length and SHA-256 in a `snakemath/campaign-v1`
Mathfile. Give a checked point panel its own finite scope and keep an
all-height length-five exclusion as a universal claim with a separate
completeness obligation. From the local packet directory run
`snakemath --mathfile Mathfile.yaml validate`,
`snakemath --mathfile Mathfile.yaml plan` and
`snakemath --mathfile Mathfile.yaml run --dry-run`. The arithmetic producer
and direct checker are custom steps. Package the checked model and verify the returned archive.

```sh
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

[SnakeMath campaign format](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Return a length-five lift specification with exact model, branch guards, tested
round-trips, and status of rank, saturation, and residue coverage. If the
coverage check fails, preserve the first unresolved step and its guard.
