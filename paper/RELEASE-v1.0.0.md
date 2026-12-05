# A343099 v1.0.0 release candidate

**Three distinct odd squares through a single-circle prime bound**
by Chey G. A. Loveday, Overdog.ai Ltd, Colchester, England.

For every natural number congruent to 3 modulo 8, the article proves
that representation as a sum of three distinct positive odd squares is
equivalent to lying outside the thirteen listed exceptions. The proof
combines the native quaternion and lifting arguments with a single-circle
prime bound, an attributed determinant estimate, and kernel-checked finite
coverage. It credits the earlier Open Math Agents proof of the registered result.
[Exact theorem](A343099.md#theorem-1)

## Reading and verification

- [PDF](A343099.pdf) and [editable publication source](A343099.md).
- [Lamport-Plus companion](LAMPORT_PLUS.md) and [theorem-to-Lean crosswalk](CROSSWALK.md).
- [Source-matched odProof coverage and assurance](ASSURANCE.md) and
  [six-checker Modal receipt](../verification/prime-mass/README.md#full-verification).
- [Citation metadata](../CITATION.cff) and [licence notice](../LICENSE.md).

The standalone reading package contains the article PDF and source, citation
metadata, licence terms and a file digest manifest. The verification and
reconstruction material is linked from the article to the working branch.
The research checkout retains the full receipt and evidence history.
Original sources and dependencies are identified in the verification record.

The prepared asset is `a343099-v1.0.0-reading.zip`. Its SHA-256 is
`9821a10e82b32db5dc6885f75046a55ad3f0bb8ff86dabe09d2e5547dc642e6f`. The package uses six explicit files and a
`SHA256SUMS` member, with members stored in name order and timestamps fixed
to 1 December 2026. Rebuilding the package with
[`build_reading_zip.py`](build_reading_zip.py) produced identical bytes.

## Scale

The reading article is four pages and states one main theorem. The
frozen formal project has 59 Lean library modules and one auxiliary Lean
reporter, with about 0.61 MB of source and metadata. Coverage identified
1,864 project-owned declarations. The strict audit covered 78,901 exported
units, including the dependency closure. The candidate and reference
exports were about 615 MB each. The full checked operation took just over
two hours on Modal. The wider working branch contains earlier research
and is substantially larger than the selected proof project.

## Release state

The byline, affiliation and split licence terms follow the immutable
Shifted Squares precedent. The licence notice limits the prospective grant
to original contributions and records the unresolved redistribution scope of
the donor excerpts. A release of the whole Git tree needs that rights review.
The intended reading package avoids redistribution of the donor source
archives. The release date and identifier remain unassigned. Claim Closure,
independent human review and publication status are separate from the completed
mechanical assurance.
