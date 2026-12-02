# Erdős #933 · The 2,3-part of consecutive integers

## Run directive

**Catalogue declaration** · `Erdos933.erdos_933` at `339eb89`.

1. **Source reviewer.** Freeze the catalogue and the two erdos-code derivations linked below. The analytic target is $N(H)>0$ for arbitrarily large integer $H$, using the actual $1\le a,b\le H$ and radius $H^{-3/2}$. Freeze a finite replay on the full square $1\le a,b\le512$ at $H=512$, with `source-lock.json` recording the revisions and integer threshold.
2. **Arithmetic analyst.** Give `modulus-and-length.md` the exact discrepancy hypotheses and compare them with the nested powers of 3 and the available prefix lengths. A custom finite producer should emit `endpoint-panel.json` with keys `source revision, H, a, b` and values $u,d$ and threshold result. Join carry data only across its literal adjacent indices. Reconstruct each passing row's two starts from its own $u$ and $B=3^b$.
3. **Independent checker.** Recompute inverse residues with extended Euclid for the finite replay. Check the squared integer threshold and both CRT orientations. The panel must give 46 hits, while $(a,b)=(1,1)$ gives $u=2$ and starts 3 and 2. A mutated residue must fail $2^a u\equiv1\pmod{3^b}$. The published $5^m$ grid comparison is a separate adverse test of the qualitative-distribution inference. Write `independent-check.json`.
4. **Reviewer.** Stop with `endpoint-verdict.md` and the exact unchecked hypothesis or uniform margin. The finite replay supports only the selected panel. A proof of hits at arbitrarily large $H$ for this shrinking rate gives an affirmative answer. A strictly positive uniform lower bound on the original endpoint score would give a negative one.

From the local evidence directory, use `snakemath --mathfile Mathfile.yaml validate`, `snakemath --mathfile Mathfile.yaml plan`, and `snakemath --mathfile Mathfile.yaml run --dry-run`. After the producer and independent replay supply the panel, use the packaging commands below. The engine packages the scoped integer evidence. The discrepancy proof carries the implication at unbounded $H$.

```sh
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

## Closure target

With $S(n)=2^{v_2(n(n+1))}3^{v_3(n(n+1))}$, decide whether $\limsup_{n\to\infty}S(n)/(n\log n)=+\infty$. The affirmative answer needs arbitrarily large ratios at arbitrarily large starts. The negative answer needs an eventual finite bound across all starts. [Pinned Lean statement](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/933.lean#L33-L51)

## Existing work and first gap

For $a,b\ge1$ let $A=2^a$, $B=3^b$, $u=A^{-1}\bmod B$ in $\{1,\ldots,B-1\}$, and $d=\min(u,B-u)$. The least positive starts for the two split-support divisibility systems are $Au-1$ and $A(B-u)$. A reconstructed start may have greater actual depths. The retained reduction makes the affirmative answer equivalent to

$$
\inf_{a,b\ge1}(a\log 2+b\log 3)d/B=0.
$$

The existing shrinking-target record gives exact finite counts, and the joint dynamical follow-up provides an exact carry relation between adjacent rows and columns. Their next gap is a quantitative estimate on an actual short segment of the nested prime-power array. [Endpoint equivalence](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/p0933-smooth-part-ratio-1.md#2-reduction-lean-scratch) · [Shrinking-target record](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-10-04-conditional-extension/versions/p0933_endpoint_derivations_v1.md) · [Joint carries and adverse model](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-10-04-two-step-transport/versions/p0933_p0364_obstructions_v1.md)

## First attack

Use the existing sufficient target $N(H)>0$ for unbounded integer $H$, where $N(H)$ counts $1\le a,b\le H$ satisfying $d^2 H^3\le B^2$. Ask whether the actual carry rules can give a lower bound for hits on these short prefixes. Start from the integer endpoint indicator, bracket the rows where the unit grid permits a hit, and compare it with one available discrepancy estimate using the same $3^b$ moduli and the same exponent range. Use ODskills' bottleneck framing to record any loss from short prefixes or correlations between nested rows. Stop at a source-matched estimate or its first failed hypothesis. A bound giving $N(H)>0$ at unbounded $H$ sends the score to zero through the retained reconstruction.

### Strategy to test

**Use the weakest shrinking target that pays the theorem.** Set $H=\max(a,b)$. Since $H\log 2\le\log(2^a3^b)\le H\log 6$, the endpoint infimum vanishes exactly when for every integer $q\ge1$ there are pairs with $qHd\le3^b$. As $q$ grows these pairs necessarily leave each finite box. Compare a proposed estimate against this integer test first. A gain such as $d/3^b\le1/(H\log H)$ on an unbounded sequence would suffice even if the $H^{-3/2}$ target fails. As a control, the catalogue family $n=2^{3^r}$ has exponents $(3^r,r+1)$ and gives the constant ratio $3/\log 2$ for $r\ge1$. Its infinitely many hits above one never make the ratio diverge. [Catalogue lower-bound construction](https://github.com/google-deepmind/formal-conjectures/blob/339eb89fa3ccad70e71e864ec31b33ec5810345e/FormalConjectures/ErdosProblems/933.lean)

## Intermediate checks

1. **Checked reduction.** For the smaller reconstructed start $r$ and $Q=AB$, the retained comparison places $Q/(r\log r)$ between 1 and 6 times $1/((d/B)\log Q)$. The CRT witness guarantees $Q\mid r(r+1)$. The converse uses the actual valuations of each split-support start and the fact that the least start in its class gives the greatest quotient with numerator $Q$. Outside split support, $S(n)\le n+1$, so those starts cannot cause an infinite limsup.
2. **Checked threshold and finite controls.** $d^2H^3\le B^2$ gives $(d/B)\log Q\le(\log 6)H^{-1/2}$ when $a,b\le H$. Hits for unbounded $H$ force the exponent pairs to leave each finite box, and a bounded original $r$ cannot support unbounded $Q$. The recorded $H=512$ count and the carry check apply within their named finite ranges.
3. **Open.** Establish a quantitative hit theorem on the actual powers of 3 in short exponent prefixes. The chosen shrinking rate suffices. Qualitative equidistribution and complete-period bounds do not establish that rate for these prefixes.

## Controls and decision

- **Positive control.** At $a=b=1$, $u=2$ and the smaller split-support start is $2$. For the shrinking-window indicator use the retained 46 hits at $H=512$ and the exact threshold inequalities on both sides of the boundary.
- **Adverse control.** Keep the retained $5^m$-denominator model, whose normalized unit distributions approach Lebesgue while the shrinking endpoints receive no points. It tests any appeal to qualitative equidistribution. Residues at adjacent $b$ are nested under reduction from $3^{b+1}$ to $3^b$. Use a joint estimate before combining hit counts across those rows.
- **Decision.** A positive lower bound at unbounded $H$ closes the affirmative target. One constant bounding the endpoint score away from zero simultaneously for all $(a,b)$ closes the negative target. Failure of the chosen hit rate leaves weaker rates available. A finite miss or record stays tied to its searched box.

## Using ODskills and SnakeMath

Use `reframe-mathematical-bottleneck` to compare the discrepancy theorem's modulus and length hypotheses against $B=3^b$ and $a\le H$. Use `attack-mathematical-claim` on the inference from qualitative equidistribution, with the retained $5^m$ grid as an adverse model. Lock both erdos-code #933 derivations above and the catalogue declaration. A future custom producer can emit exact $(a,b,u,d)$ rows with threshold side, carry bits and coverage. An independent checker should recompute $u$ by modular inversion, compare the integer threshold and reconstruct the CRT starts. Use `audit-computational-evidence` to check the range and deliberately mutate a residue.

SnakeMath's installed workflow would assess and package the supplied finite claim and its receipts under the selected Mathfile. Bind the source hashes and exact panel. The producer, independent replay, and any asymptotic argument remain project-owned inputs to assessment. [SnakeMath campaign format](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/docs/campaigns.md) · [Local campaign commands](README.md#using-odskills-and-snakemath)

## Handoff

Save the exact exponent and modulus ranges, endpoint comparison, reconstruction formula, candidate inequality and failed guard or proved margin. A future finite diagnostic can retain its exact integer test and signed witness digests in the same way as the SnakeMath P3 follow-up. [SnakeMath follow-up precedent](https://github.com/CheyLoveday/SnakeMath/blob/8c11144ec3721eb75d8a26b8869f28c35eb83f28/campaigns/formal-conjectures/p3-followup/README.md)
