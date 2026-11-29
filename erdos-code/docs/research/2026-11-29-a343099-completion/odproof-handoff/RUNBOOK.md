# Operator runbook — cloud only

Read [odProof Modal execution](https://github.com/CheyLoveday/odproof/blob/cecb980fe7c3c7573418027e3a7b05002fdda442/docs/MODAL_EXECUTION.md) at the reviewed controller revision. Its config.py accepts only Lean 4.35.0. The package uses the retained 4.35.0 lock, Mathlib 56a005855ea17e0b0958f73ec801ae140b0a1679; Jacobi follow-ups and the earlier finite candidate are cross-version replay targets. The previous OMA-pinned 4.33.1 candidate remains untouched as historical source, not a runnable input to this controller.

## 0. Preflight and operator selection (no Lean on host)

Materialize this directory from the exact committed ref on the authenticated odProof controller. Check the source manifest and generated SHA256SUMS. Use the actual installed formal-code CLI and selected compatible immutable image/environment. Check controller qualification, campaign spend and lifetime, allocation, Volume ID, and original receipts independently. Current environment is not established by this packet. Do not use the historical dependency-free smoke image as evidence of Mathlib compatibility. No local Lean/Lake run, implicit dependency hydration, new provider configuration or automatic retry.

Choose an approved allocation JSON, campaign budget JSON, APP, IMAGE, VOLUME, ENV_PREFIX, ENV_SHA256 and a fresh RESULT path. These are operator-controlled runtime values; this producer deliberately does not invent provider IDs, quotas, budget or credentials. Read source review, then use preview as the authoritative source bundle identity.

## 1. Focused finite tail first

```sh
formal-code verify "$PACKET/finite-candidate" "$RESULT" \
  --modal --modal-app "$APP" --modal-image "$IMAGE" --modal-volume "$VOLUME" \
  --modal-environment "$ENV_PREFIX@$ENV_SHA256" \
  --allocation-profile "$ALLOCATION" \
  --focused-checks "$PACKET/execution/focused-finite.json" \
  --check-only > "$PREVIEW"
```

Review the preview; if approved, same selection and fresh result path, remove --check-only and use --reviewed-preview "$PREVIEW" --campaign-budget "$BUDGET" --progress-json. Inspect with `formal-code inspect "$RESULT" --request "$RESULT.expected.json"`. Both rows and all three root type witnesses/axioms must pass; preserve actual logs and cleanup observations. No same-VM repair unless selected with its unchanged scratch/type witnesses and explicit --keep-for-repair authority.

## 2. Focused consolidated replay

Repeat with candidate as PROJECT and execution/focused-consolidation.json. The plan has a topological order for all 34 selected modules plus two literal-type reporters. Inspect all build failures separately; the port of Jacobi follow-ups and the new catalogue join may need correction. Do not rename theorem targets, weaken hypotheses or silently substitute another pin. If failure is in existing source, preserve the original bytes and record the minimal source repair and re-review. Both reporters expose conditional types.

## 3. Strict finite assurance, separately selected

Use a fresh destination. Preview and then approved launch as above, but omit --focused-checks and add the following arguments to the normal verify command:

```sh
--reference "$PACKET/finite-reference" \
--target A343099.CatalogueTail.witnesses \
--target A343099.CatalogueTail.filtered_catalogue \
--target A343099.CatalogueTail.core_of_bad_in_catalogue \
--protected-definition A343099.CatalogueTail.Rep \
--protected-definition A343099.CatalogueTail.appendix \
--protected-definition A343099.CatalogueTail.represented \
--protected-definition A343099.CatalogueTail.cores
```

Candidate PROJECT is finite-candidate. The finite reference has independently written bounded witness search and matching protected definitions; uncompiled. Require all six actual checker results, dependency-complete strict axiom audit and exact comparison. A focused pass is not this gate.

## 4. Mathematical closure and final assurance

Work the remaining obligations using ODskills. Once one route yields a proof without premises beyond the original statement, write A343099.solution, freeze a new source revision and exact independent specification/comparison selection, then run strict native assurance under odProof. Do not invoke the final gate now. Fork publication is separate and needs review.

## 5. Incident handling

No blind retry after an ambiguous launch. Use `formal-code recover "$RESULT"` and the documented --stage-logs selection; stop an owned sandbox only through the supported --stop path. Preserve result, independently acquired expected context, source digest, exact image/environment, all stage logs and cleanup. A failed or unsupported run remains failed/incomplete, not a source-level proof defect unless diagnosed.
