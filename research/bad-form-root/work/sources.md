- Franz Halter-Koch, *Darstellung natürlicher Zahlen als Summe von Quadraten*, Acta Arithmetica 42 (1982), 11–20, DOI 10.4064/aa-42-1-11-20. Local primary-source scan: `.scratch/halter-koch.pdf`; Corollary 1(c) leaves `? ≥ 5·10^10` and footnote (2) explicitly leaves its existence open. See `halter-koch.md`.
- Franz Halter-Koch is source evidence about the classical formulas, not a complete finite classification or a Lean theorem.

- OEIS A074590, https://oeis.org/A074590: primitive three-square representation count; for n%8=3, h counts primitive binary quadratic forms of discriminant -n and the formula is a(n)=24h. Primitive here means integer triples of gcd one. It gives Grosswald, *Representations of Integers as Sums of Squares*, Springer 1985, p. 54, as the source.
- Command used: `python3 .skill/oeis-query/scripts/oeis.py show A074590 formula reference comment`.
- zbMATH: Zbl 0574.10045, https://zbmath.org/3916389, Emil Grosswald, *Representations of Integers as Sums of Squares*, Springer 1985 (book, 251 pp.), review by G. A. Lomadze.
- Local Mathlib read: `Mathlib/NumberTheory/NumberField/DedekindZeta.lean` has the residue form of the Dirichlet class-number formula. It does not itself provide the primitive three-square count or form representation bijection.
- A targeted local source grep found no existing Grosswald/primitive-three-square count theorem. This is a search result, not a formal claim that no related theorem in another formulation exists.

These citations are leads and evidence about the classical count, not justification for a named unresolved Lean proof obligation. Exact source statements must be checked before deriving `hPrim = nCount` from them.
2026-11-29T10:17:21Z
