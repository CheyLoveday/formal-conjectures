# Source coverage and exact Lean semantics

## de Smit catalogue source audit

Data reviewed read-only from primary m1:

* URL: `https://pub.math.leidenuniv.nl/~desmit/abc/abctriples_below_1018.gz`
  (redirects to the `~smitbde` path).
* Compressed bytes: 187,442,951. Independently recomputed SHA-256:
  `8d40b46d6962aa14b2f4723eafcbaa68644a786a5b35db0d706a22ce51fd912c`.
  This equals primary m1's recorded checksum. Independent `gzip -t` passed.
* Independently measured decompressed bytes: 461,648,558; decompressed
  SHA-256: `a1f8a67ce3825fb2baf22de2b14a140ff7ef65c04f0a4714b3c2b0ee5f5aff6e`.
* The first rows are exactly `9 1`, `32 5`, `49 1`, etc. The independent full
  stream found 14,482,065 rows, all matching ASCII decimal `c a` plus newline,
  `0 < a < b := c-a < c < 10^18`, and `gcd(a,b)=1`. Both `c` and `(c,a)` are
  nondecreasing. There are no duplicate `a` values within any `c` group.
  Last row: `999999998000000001 1`.

The live de Smit index page returned HTTP 503 to this shadow. Public search
results for the official URL `https://pub.math.leidenuniv.nl/~smitbde/abc/index.php?set=1`
state that an ABC triple is coprime positive `a+b=c`, `a<b`, with
`rad(abc)<c`; that the file has one line containing `c` and `a` per triple;
and that ABC@home reached a complete list of 14,482,065 triples below `10^18`.
The search result also points to Chapter 7 of Palenstijn's thesis for the
algorithm and its completeness argument. Search-result text is used only as a
lead; the thesis itself was fetched from the institutional repository.

Primary source retained here:

* Willem Jan Palenstijn, *Radicals in Arithmetic* (2014), Chapter 7,
  "Enumerating ABC triples", publisher's corrected version:
  `https://scholarlypublications.universiteitleiden.nl/download/1887/25833/11?col=81522199220002711&col=81522199360002711`
* Repository record: `https://hdl.handle.net/1887/25833` (the abstract also
  says the algorithm enumerated all ABC triples up to `10^18`).
* Local `palenstijn_ch7.pdf`, 18 pages, SHA-256
  `e8a3cc6be1cd3e7d0df5799e853aeee617c74bf126f0987b98f36b22aacc3e12`;
  `palenstijn_ch7.txt` is the retained `pdftotext -layout` output.

Sections 7.1 and 7.3 define ABC triples by `a+b=c`, `a<=b`, global gcd 1 and
`rad(abc)<c`; Theorem 7.10 says Algorithm 7.11 lists exactly all triples in a
prescribed radical rectangle. Section 7.3 explains that these rectangles cover
the full radical range. Section 7.5 reports 14,482,065 results below `10^18`,
duplicate client output checks, and deterministic internal counters intended
to check complete work-unit coverage. This is a documented external
completeness argument, not just a threshold list of discovered high-quality
triples.

This shadow did **not** rerun the original ABC@home algorithm or its distributed
work-unit audit. Therefore completeness still relies on the cited published
source and data provenance. The independent computation here proves exactly
what happens on every row of the hashed byte stream. It is not a universal
theorem beyond `c<10^18` and not a nonexistence/finiteness claim.

Every target witness has distinct positive coprime legs and `rad(abc)<c` by
Phase 1. After interchanging `a,b` if needed it satisfies `a<b`; global gcd 1
and pairwise coprimality are equivalent when `a+b=c`. Thus a target with
`c<10^18` lies in the source's intended domain. Zero hits on all rows excludes
that bounded case subject to the stated external catalogue-completeness
premise.

## Current primary scanner issues resolved or diagnosed

The first primary m1 source read had pairwise-gcd filters on generator bases.
Its then-current self-test rejected generator equality. The concrete omitted
value is `512=2^9=2^4*2^5`: pairwise-coprime bases would force prime 2 into a
single base, requiring 9 to be a positive multiple of 4, 5, 6 or 7. Before the
shadow's source copy was made, primary m1 removed those filters. The current
snapshot, SHA-256
`9bbeaa0a864265542888cf2c76f52be75f77d411db62a77ab1c1a9a9c46e3414`,
passes its self-test and exactly matches this shadow's factor reference at
200,000 and full set at `10^18`. The old defect is not attributed to the fixed
current artifact. The failed audit based on the outdated assumption and its
stderr are retained explicitly.

The primary parser rejects adjacent duplicates but not the nonadjacent sequence
`9 1 / 9 2 / 9 1`; this behavior is recorded in `binary_and_controls.json`.
It does not affect the real-file conclusion: the independent scanner detects
such duplicates and found none. Blank lines, an unterminated final row,
truncated gzip, decreasing `c`, equal legs, gcd failures, and `c=10^18` are all
rejected; `c=10^18-1` is accepted by the structural boundary control.

## Canonical Lean semantics (read-only)

Canonical source: `FormalConjectures/ErdosProblems/939.lean`, with the exact
frozen statement quoted in the task brief. No canonical file was edited.
`Erdos939Sums r` is a set of `Finset Nat` satisfying:

1. `S.card = r - 2`;
2. `S.Coprime`, reducibly `S.gcd id = 1` from
   `FormalConjecturesForMathlib/Data/Nat/Prime/Finset.lean`;
3. `r.Full (sum s in S, s)`; and
4. every `s in S` satisfies `0<s` and `r.Full s`.

`Nat.Full k n` is `forall p in n.primeFactors, p^k divides n` from
`FormalConjecturesForMathlib/Data/Nat/Full.lean`. For positive `n` this is
exactly the prime-exponent condition used by the oracle; `1` qualifies
vacuously. For `r=4`, `S={a,b}` has card 2 exactly when `a!=b`, its sum is
`a+b`, and its Finset gcd is `gcd(a,b)`. Thus the frozen two-summand target is
neither a repeated-leg nor a pure-power-only relaxation. Positivity excludes
Lean's vacuously full zero summand.

No primary witness-specific Lean file has been submitted for replay at the time
of this note. Witness compilation, `#print axioms`, and exact evaluation of a
candidate Finset are therefore **NOT_RUN**. A generic import probe failed
because this project's local module oleans were not built in the configured
standalone Lean path; it did not test or refute any witness. The definitions
above were checked directly against their source files.
