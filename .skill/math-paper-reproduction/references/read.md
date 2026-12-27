# Read and audit

## 1. Obtain the exact version

- arXiv: use the versioned id (for example `2310.07077v4`) and prefer the TeX source
  (`https://arxiv.org/e-print/<id>`) to the PDF; otherwise the DOI or the file the person gave.
- Save it unchanged under `D/source/`. A downloaded archive is untrusted data: extract only
  regular files and folders whose paths stay inside a fresh folder, and run nothing from it.
- Write `D/source/SOURCE.md`: title, authors, version, URL, date obtained.

## 2. Inventory (`D/claims.md`)

One row per result the paper owns, wherever it appears: numbered theorems, lemmas,
propositions, corollaries and claims; unnumbered assertions in the text, proofs, remarks,
appendices, figures and tables ("clearly", "it is easy to see"); results whose proof is omitted;
empirical findings. If the inventory is not complete, mark it partial and the total unknown.

| Column | Content |
|---|---|
| id | `R1`, `R2`, ... (stable; never renumber) |
| location | section, page, equation or label as printed |
| statement | quoted, or an exact paraphrase |
| proof | given / sketched / omitted / n/a (empirical finding) |
| depends on | `R` and `E` ids |
| role | main / step / remark |

A result the paper cites or names gets `E1`, `E2`, ... instead (also when the paper restates it):
the reference as given, the statement as the paper uses it, where it is used, and whether you
obtained the source. Every result whose proof this paper undertakes is an `R`, including a new
proof of a known result or the completion of earlier work; only what those proofs import is an
`E`. Conjectures and open questions are listed but are not results; a claim the
paper makes about one ("true for even m") is a result. Write the proof strategy of each main
result in a few lines.

## 3. Audit (`D/issues.md`)

Reconstruct each proof step by step from the text, supplying every implication it leaves out.
Record each problem as:

- **id** `I1`, ... and **location**;
- **kind**: gap (a step not justified), error (a false step or statement), unstated assumption,
  ambiguity (notation or quantifiers with two readings), citation (the cited result does not say
  what is used, or does not apply), typo (only when it changes the meaning);
- **severity**, by the effect on the paper's conclusions: minor (routine to fill, or a false side
  assertion no other result relies on; this takes precedence), fatal (a conclusion the paper
  relies on, or its essential proof, is lost), major (a repair needs a new idea);
- **evidence**: for an error, a counterexample or a derivation of a contradiction, checked by
  computation when numeric; for a gap, the quoted step and the missing implication or case; for
  an unstated assumption, the step that needs it; for an ambiguity, both readings and what each
  implies; for a citation problem, the cited statement and the mismatch; for a typo, the passage
  and what changes;
- **status**: confirmed or suspected (and what would settle it); for a confirmed issue, also
  whether it was repaired (how, and the Lean name).

Check small and boundary cases of inequalities and "for all n" claims by computation when it is
cheap. A step the paper justifies later, or an unusual but correct step, is not an issue.
