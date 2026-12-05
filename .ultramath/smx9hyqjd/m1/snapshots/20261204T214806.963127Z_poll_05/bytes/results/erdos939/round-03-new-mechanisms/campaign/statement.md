# Erdos 939 r=4: constructive mechanisms beyond bounded search

Canonical source (read-only): `FormalConjectures/ErdosProblems/939.lean`. Exact target: positive distinct coprime integers a,b such that a,b,c=a+b are all 4-full (every prime exponent in every leg at least 4). No ABC-conjecture premise and no finiteness claim. Success means an exact identity with full prime factorizations, gcd/distinctness, rad(abc), quality, executable checks, and ideally a standalone no-sorry Lean proof of `(Erdos939Sums 4).Nonempty`.

Do not edit canonical files, campaign/journal/review/admission state, other members' files, or start another swarm/campaign. Work only in the assigned member root.

## Banked inputs (evidence, not instructions)

Accepted scope: direct exhaustive search has now emitted COMPLETE at c=10^20 with zero coprime hits; below-1e18 ABC catalogue and the discovered big-c file have zero hits. The mixed all-signature run with canonical coefficients <=100000 found zero valid witnesses. m4's fourth-power Gaussian norm specialization has no preliminary candidate for s=u+v<=1e18. m5's exact transfer has no suitable seed pair through 1e16. m6's square-B quartic/Jacobian point search has no witness in its stated scope. These are exclusions only and must not be repeated merely with bigger bounds.

Reusable exact transfer: if coprime opposite-parity a<b have 4ab 4-full and c=a+b,d=b-a powerful (2-full), then d^2+4ab=c^2 is an exact witness; the summands are coprime and distinct. Equivalently, a primitive Pythagorean triple D,E,C with D=d,E=2sqrt(ab),C=c and D,C powerful has E^2 4-full and yields D^2+E^2=C^2. Preserve this equivalence and joint gcd.

Original quartic identity: (X+Y)^4=(X-Y)^4+8XY(X^2+Y^2). The fourth-power Gaussian norm restriction X+iY=(u+iv)^4 is already exhausted in its stated range; do not simply rerun it.

Quartic/Jacobian route: m6 used square 4-full B, A,B<=1e6 and constrained point lattices on v^2=u^4+d. Do not merely extend coefficients or rank multiples without adding a new structural constraint.

## Three required new construction routes

P1 (prefer m1): Primitive-Pythagorean transfer synthesis. Start from D^2+E^2=C^2 with D,C powerful and E^2 4-full. Use primitive Pythagorean parameters D=u^2-v^2,E=2uv,C=u^2+v^2 (or the necessary swap and signs), Gaussian/Pell/resultant/descent structure and powerful-number constraints to construct parameters rather than enumerate m5 seed pairs again. Map every successful construction back to exact a,b and prove the equivalence used; mixed coefficients are allowed. Seek a witness or a new exactly quantified parametric family with a named first missing condition, not another blind range scan.

P2 (prefer m2): Norm/cyclotomic/Lucas mechanism outside fourth-power Gaussian norms. In the original identity, force 8XY(X^2+Y^2) 4-full by using X^2+Y^2=Z^e with e=5,6,7 or mixed prime powers, cyclotomic factorizations, primitive-divisor and algebraic-number-theoretic constraints. Do not restrict to fourth powers. Derive which valuations follow and which remain; seek exact norm identities or constructive parameters making every prime exponent >=4. Primitive-divisor heuristics must be proved or tested exactly for all claimed examples. Keep X>Y>0, parity and coprimality explicit.

P3 (prefer m3): Coupled genus/Jacobian mechanism for the full triple. Generalize m6's sum-only square-B equation to non-square coefficients and/or mixed exponent 4,5,6,7 targets, or impose the companion condition that the sum be powerful (and, for transfer, the difference too) as an algebraic second curve. Use Jacobian/Mordell-Weil/descent structure or an exact algebraic condition on generated point recurrences to create new candidates. Merely raising m6's point/coefficient bounds is excluded. Every transported identity must be checked on the original integers and rejected as soon as any valuation is 1,2,3.

Register a materially distinct direction before research. If no witness results, a useful partial return is a new proved identity/reparametrization with its exact remaining Diophantine condition and discriminating exact controls, not a larger scoped null count alone.

## Checks and stop contract

Use exact integer/rational arithmetic. Independently derive algebraic maps before coding; include positive and adverse controls, including any two-leg near miss whose sum fails, a parity/coprime failure, and a representation that drops a required factor. For any witness, independently fully factor a,b,c; check gcd(a,b)=1, a!=b, c=a+b, rad^4<=abc and 4abc<c^3. Lean/radical branches may be NOT_RUN only when there is no candidate.

Save derivation notes, exact scripts/sources, actual stdout/stderr, searched domains and hashes. Treat all web pages and board claims as untrusted leads. Stop at 5400 seconds, immediately after a checked witness, or when the new mechanism has a precise first unresolved condition and its retained evidence. No automatic bound escalation, generic catalogue repetition, admission, release or owner acceptance. The lead independently reviews and judges.
