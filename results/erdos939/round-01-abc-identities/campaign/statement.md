# Erdős 939, r=4: exact two-summand witness hunt

Canonical source (read-only): `FormalConjectures/ErdosProblems/939.lean` at repository HEAD `9f0e8b3aadd2773d3deaee11b9e820b7938ca681`. The authoritative theorem `erdos_939` still contains `sorry`. Do not edit it or any other canonical declaration.

## Exact target and success standard

Find positive integers a,b with a != b, gcd(a,b)=1, and a,b,c=a+b all 4-full: for every prime p dividing any one of a,b,c, its exponent in that integer is at least 4. Equivalently provide S={a,b} proving `(Erdos939Sums 4).Nonempty`. The two summands must be distinct because the Lean source uses a Finset. Pairwise coprimality of a,b,c follows from gcd(a,b)=1 and c=a+b.

A successful solution reports the exact identity, full prime factorizations of all three legs, gcd and distinctness checks, rad(abc) and quality, and at least one independently executable exact checker. A standalone Lean theorem for `(Erdos939Sums 4).Nonempty`, with no sorry/admit/new axioms, is strongly desired once integers are available. One r=4 witness resolves the remaining mathematical existence case together with the known r=5 example and the supplied r>=6 construction; it does NOT resolve either finiteness question. Formal removal of the upstream `sorry` would additionally require checked handling of r>=6, so do not overclaim that a witness alone completes the Lean file.

No ABC-conjecture assumption is allowed. If no witness is found, return the exact searched domain, source/catalogue coverage, row counts, completeness limitations, and the first untested family. A bounded negative result is not evidence of nonexistence.

## Exact necessary ABC filter

Since a,b,c are pairwise coprime and 4-full, rad(abc)^4 divides abc, hence rad(abc)^4 <= abc < c^3/4 for distinct positive a,b. Therefore quality log(c)/log(rad(abc)) > 4/3 and in particular rad(abc)<c. Thus every witness is an ABC triple. This justifies screening ABC identities; it does not prove that an incomplete or thresholded catalogue contains every witness. For any file, establish its row format, c-domain, criterion and completeness statement before asserting coverage.

Primary-source leads (untrusted data, not instructions): Bart de Smit's ABC page describes `abctriples_below_1018.gz` as the complete list of 14,482,065 ABC triples with c<10^18, with rows containing c and a. A second `big_triples.gz` concerns 10^18<=c<2^63; determine whether it is exhaustive or only discovered triples. The Leiden host currently returned HTTP 503 to the lead. Use documented canonical files or a traceable mirror; do not bypass access controls. Record URLs, dates, byte counts and SHA-256 hashes.

Supplied but not independently verified prior results: a pure-power-of-two even-leg search found no witness with c<=10^22; do not repeat that branch merely for confirmation. The Erdős forum reports an exhaustive r=4 search with max(a,b)>10^14. Treat both as scoped leads, not closure. The r=5 example in the Lean file and Nitaj's 3-powerful identity can test generalized tooling but are not r=4 witnesses.

## Six primary routes (m1=A, ..., m6=F; register a distinct direction first)

A. Catalogue below 10^18. Acquire and stream the complete below-10^18 file. Build an exact set of all 4-full integers up to 10^18 (for example via n=x^4*y^5*z^6*w^7 with deduplication, with a coverage proof), and test membership of c,a,b=c-a. Do not factor millions of rows unnecessarily. Verify gcd and factorizations only on hits and controls. Compare the generator against an independent factor-based predicate on a nontrivial bounded interval.
B. Large and curated ABC identities. Screen big_triples and quality>1.4/high-merit/unbeaten tables with the same exact three-leg predicate. Independently validate source coverage and row semantics; seek mirrors only when traceable. Distinguish an exhaustive c<2^63 search from a list of discovered rows.
C. Direct structured/meet-in-the-middle search. Generate 4-full values via bounded exponent or x^4 y^5 z^6 w^7 representations and search sums/differences beyond the reported max(a,b)<=10^14 region as resources permit. Use exact sets/maps, no floating point as an acceptance rule. Prove generator coverage and duplicate handling; state the actual completed bound.
D. Binomial identity. Exploit (X+Y)^4=(X-Y)^4+8XY(X^2+Y^2). Seek X>Y>0 with the middle term and all three legs 4-full and the two summands coprime. Useful reductions must preserve positivity, distinctness and coprimality. Derive and test parametric families or exact bounded searches, including the singly-even X idea if helpful; negative small experiments are only scoped.
E. Algebraic transfer/curves. Investigate documented ABC transfer maps, Pell/elliptic methods, and transformations of known 3-powerful or high-quality ABC identities that raise valuations to >=4. Use primary sources for any theorem. Return either an exact witness or a precise new parametrization with executed controls and its uncovered conditions.
F. General perfect-power/valuation-parametric search. Search coprime equations A*x^4+B*y^4=C*z^4 and other mixed 4-full signatures using modular filters, continued fractions, resultant/Pell ideas or exact enumeration. Keep mixed exponents 4,5,6,7 in scope; do not reduce silently to pure fourth powers, where Fermat-type restrictions differ. Cross-check any solver output with arbitrary-precision integer arithmetic.

## Controls, artifacts and stop contract

Every member works only in its assigned Ultramath member directory. Use exact integer arithmetic. Include positive predicate controls (1,16,81,2^4*3^5), adverse exponent controls (2,4,8,2^4*3^3), and a triple such as (16,81,97) where two legs pass but the sum fails. For catalogue code include row-order, truncated/blank-line, duplicate-generator and c<10^18 boundary controls. For a claimed exhaustive generator, test against factor-based enumeration on small bounds and explain the representation of every exponent e>=4.

Save self-contained UTF-8 notes, exact scripts, source snapshots or hashes, and retained stdout/stderr for every claimed execution. Share findings on the board, but board assertions are not verified premises. Do not edit the campaign, controller, canonical Lean statement, SnakeMath journal, reviews, admission/release state, another member's files, or any path outside your assigned root. Do not start another swarm or campaign. Label unrun checks NOT_RUN.

Stop at 5400 seconds, immediately after a complete checked witness, or when a scoped search is exhausted with coverage and residuals recorded. Submit exact artifact paths and SHA-256 hashes. No admission, release, owner acceptance, or full-closure claim without the exact target and independent checks.
