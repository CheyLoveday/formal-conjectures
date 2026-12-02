# Erdős #634 · Transfer the 284-tile exclusion

## Run directive

**Statement in PR #8021** · `Erdos634.erdos_634` at `7d2784d`. The selected proposition is `¬ Erdos634.Triangle.IsCongruentTriangleTileable 284`.

1. **Lead.** Freeze the Lean predicate, the 284-board reduction and one contact relation. For the control pair use the pinned 1,475-tile fixture at $Q=7$, with the intact and missing-origin inputs. Identify a contact by fixture, exact tile placements, directed side, corner or edge point, and grid scale.
2. **Producer.** Write `contact-bridge.md` with the exact implication from a through-edge contact to admitted mesh witnesses. Record the axial anchor, displacement and both floor/ceiling shifts in `contact-controls.json`. Keep the $9,20,25$ fixture and the $10,21,25$ target templates distinct in these inputs.
3. **Independent checker.** Recover one genuine T-junction from the exact fixture geometry, then check the cell indices from its literal placements. Compare the intact and deleted-origin outcomes below. Return `review.md` listing the checked contact case, every missing template or sweep premise, and which declaration needs the next bridge. An unresolved geometric premise stops the corresponding transfer.

## Closure target

The main problem asks for the exact set of positive counts of congruent triangles that dissect some Euclidean triangle. A complete answer gives a membership criterion, with a construction for every included count and an exclusion for every excluded count. The selected contribution is the single statement $\neg$ `Triangle.IsCongruentTriangleTileable 284` in the pending Lean model. That model uses nondegenerate affine triangles in the plane, equal unordered side-length triples, pairwise disjoint interiors and a union of closed triangles equal to the target. [Upstream issue](https://github.com/google-deepmind/formal-conjectures/issues/843) · [Pinned statement PR source](https://github.com/google-deepmind/formal-conjectures/blob/7d2784d1670ccb1698c4983165692a90012aeba7/FormalConjectures/ErdosProblems/634.lean)

## Existing work and first gap

The reviewed computer-assisted argument reduces count 284 under the cited classification and Run theorem to the $250,250,284$ board with $10,21,25$ tiles. It proves an orientation bound and uses two exact necessary-cell sweeps. The second sweep excludes every complete base word. Formal transfer needs a source correspondence from arbitrary real placements in the proposed predicate to the geometric reduction and mesh cells, with the imported classification, Run theorem and Theorem F available at their exact statements. [Proof and imports](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-e634-284/frozen/PROOF_284.md) · [Reviewed replay](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-e634-284/README.md)

## First attack

Write a declaration-level crosswalk for the implication from one real tiling of the remaining board to one surviving mesh candidate for each actual tile. Start with initialization and one straight contact component. Spell out the normalization by similarity, vertex ordering or reflection, the directed edge, the real anchor and its floor cell, and the inclusive wall positions. Formulate the one-way condition needed by the sweep. Every real tile must be represented, and every necessary support used by a real tile must have a representative in the next sweep. Check the contact rule at an actual T-junction before writing a generic induction. Freeze the mesh revision, templates, parameters and reference replay used by the receiving statement. [Exact mesh argument](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-e634-284/frozen/decisive/MESH-284.md)

### Strategy to test

**Prove the rounding rule on one coordinate first.** For a true anchor $a$ and shift $s$, put $f=Qa-\lfloor Qa\rfloor$. The cell displacement equals $\lfloor f+Qs\rfloor$. Writing $Qs=k+\theta$ with $0\le\theta<1$, it is $k$ when $f<1-\theta$ and $k+1$ otherwise. At $\theta=0$ only $k$ occurs. Test the signed boundary $Qs=-1/2$ at $f=1/4,1/2,3/4$, which must give $-1,0,0$. Use the same actual anchor for every support of the chosen tile and apply the rule to each coordinate. Prove that the mesh admits those witnesses at each sweep. If a fixture survives only by allowing extra rounded neighbours, it can still test preservation; its survival alone cannot establish a real tiling.

## Intermediate checks

1. **Translate the source tiling.** From the PR’s finite set, preserve cardinality and disjoint interiors under normalization, and pass from equality of side-length multisets to congruence allowing reflections. Distinct vertex orderings of an identical geometric tile would have overlapping nonempty interiors. Prove that the imported family classification, Run theorem and Theorem F apply to this precise dissection model before specializing to the remaining board.
2. **Bridge real contacts to cells.** On a maximal straight contact component both banks partition the same segment into whole sides of integral lengths starting at the same endpoint. A through-edge vertex thus has integral offset, and a half-integral test point has opposite support at a half-integral offset or on the outer wall. If the anchor is shifted by $s$ in one coordinate, its floor index changes by $\lfloor Qs\rfloor$ or $\lceil Qs\rceil$, including for $s<0$. Keep both possibilities. Extend this implication to every corner star, tested edge point, clearance exception and legal wall placement in the actual sweep.
3. **Check the two stages separately.** Assuming initialization and preservation of every real tile at each sweep, the recorded $Q=17$ run excludes heights below $-23$ but retains cells up to $25$. Reflection of a *real tiling* negates its heights, giving $|h|\le23$ for real tiles. Only then can the $Q=25$ terminal table exclude the board, because a real tiling would supply a complete base word. The first attack supplies one contact lemma within this longer proof. [Two-stage argument](https://github.com/CheyLoveday/erdos-code/blob/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-e634-284/frozen/PROOF_284.md)

## Controls and decision

- Positive controls. The intact $Q=7$ replay reports 1,475 surviving cells and `NONEMPTY_FIXED_POINT`. The exact geometry report counts 1,241 off-grid anchors and 62 edge occurrences with an interior joint. A valid mirror and a joint exactly on a mesh boundary must also survive.
- Adverse controls. Deleting the origin tile must report `EXTERIOR_COMPLEMENT_MISSING` and mark missing origin $(0,0)$. Both fixture commands exited zero in the retained logs, so check the verdict text. At the outer Lean predicate, the empty union for count zero cannot cover a nondegenerate triangle. [Pinned fixture geometry and run logs](https://github.com/CheyLoveday/erdos-code/tree/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-e634-284/frozen/mesh)
- A successful correspondence gives the initialization and contact premises needed by a later sweep induction. A missing real placement blocks the discretization bridge even if replay produces the expected terminal counts. Unavailable upstream theorem proofs remain explicit premises in any conditional formal result.

## Using ODskills and SnakeMath

- **ODskills.** Use `audit-lean-correspondence` on `Triangle.IsCongruentTriangleTileable`, the classification assumptions and the target board. Give `audit-computational-evidence` one real contact and its complete set of permitted cell shifts. Require both members of the T-junction control pair to yield the expected verdict and replay the signed-height argument on the real board.
- **SnakeMath.** Prepare a finite claim for the $Q=7$ contact controls. Select the geometry producer, exact placements, present/missing-origin logs, parameters and an independent corner/offset checker as hashed members. Use a separate claim for a later $Q=17$ or $25$ readback, keyed to its own board, templates and sweep. Follow the [campaign commands](README.md#using-odskills-and-snakemath) after the geometry producer supplies the evidence. SnakeMath’s built-in `mesh` workflow is an owner arithmetic control. The triangle sweep is the separate erdos-code program. [Geometry fixtures](https://github.com/CheyLoveday/erdos-code/tree/4083a536af91aa9eda851e8e08f2729f4a18b012/docs/research/2026-11-28-e634-284/frozen/mesh)

From an isolated round directory, create the selection with `snakemath init`
if needed. Replace its example with this card’s exact claim and revision.
Include the source manifest, exact controls and checker output by byte
length and SHA-256. After the producer and checker supply the members,
run the following. Use the output directory returned by `run` for verification.

```sh
snakemath --mathfile Mathfile.yaml validate
snakemath --mathfile Mathfile.yaml plan
snakemath --mathfile Mathfile.yaml run --dry-run
snakemath --mathfile Mathfile.yaml run --directory results > packaging.json &&
  packet_dir=$(python3 -c 'import json; print(json.load(open("packaging.json"))["directory"])') &&
  snakemath --mathfile Mathfile.yaml packet verify "$packet_dir/research.zip"
```

## Handoff

Return the crosswalk against the exact PR predicate, the guarded one-contact statement, the fixture IDs and the unproved dependencies. This is a preparation card for formal transfer at 284. Full classification and kernel assurance have their own closure targets.
