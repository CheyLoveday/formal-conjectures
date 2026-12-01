#!/bin/sh
# Exact reviewed-preview and submitted focused odProof commands.
# Use a fresh result destination when preparing another candidate.

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code verify \
  /tmp/a343099-odproof-review/candidate /tmp/a343099-odproof-review/result \
  --modal --modal-app formal-code-platform-smoke --modal-image im-1eZV5Fu5n17PhqLiUHmIwH \
  --modal-volume id:vo-4T4UAac89bUTqqQSnEb1L2 \
  --modal-environment mathlib-preparations/e0bd0089e793424cbd7f3d0d24b7342c@aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4 \
  --allocation-profile /tmp/a343099-odproof-review/allocation.json \
  --campaign-budget /tmp/a343099-odproof-sketch-3/proposed-campaign.json \
  --focused-checks /tmp/a343099-odproof-review/focused.json --check-only > /tmp/a343099-odproof-review/preview.json

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code verify \
  /tmp/a343099-odproof-review/candidate /tmp/a343099-odproof-review/result \
  --modal --modal-app formal-code-platform-smoke --modal-image im-1eZV5Fu5n17PhqLiUHmIwH \
  --modal-volume id:vo-4T4UAac89bUTqqQSnEb1L2 \
  --modal-environment mathlib-preparations/e0bd0089e793424cbd7f3d0d24b7342c@aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4 \
  --allocation-profile /tmp/a343099-odproof-review/allocation.json \
  --campaign-budget /tmp/a343099-odproof-sketch-3/proposed-campaign.json \
  --focused-checks /tmp/a343099-odproof-review/focused.json --reviewed-preview /tmp/a343099-odproof-review/preview.json --progress-json > /tmp/a343099-odproof-review/focused.stdout 2> /tmp/a343099-odproof-review/focused.stderr

# A failed verification may return 1 while collecting valid stage evidence.
for stage in build-density build-finite build-determinant; do
  MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code recover \
    /tmp/a343099-odproof-review/result --stage-logs "$stage" \
    > "/tmp/a343099-odproof-review/$stage.recover.json"
done

/tmp/a343099-odproof-cli/bin/formal-code inspect \
  /tmp/a343099-odproof-review/result \
  --request /tmp/a343099-odproof-review/result.expected.json \
  > /tmp/a343099-odproof-review/inspection.json

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code verify \
  /tmp/a343099-odproof-repair/candidate /tmp/a343099-odproof-repair/result \
  --modal --modal-app formal-code-platform-smoke --modal-image im-1eZV5Fu5n17PhqLiUHmIwH \
  --modal-volume id:vo-4T4UAac89bUTqqQSnEb1L2 \
  --modal-environment mathlib-preparations/e0bd0089e793424cbd7f3d0d24b7342c@aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4 \
  --allocation-profile /tmp/a343099-odproof-repair/allocation.json \
  --campaign-budget /tmp/a343099-odproof-repair/proposed-second-campaign.json \
  --focused-checks /tmp/a343099-odproof-repair/focused.json --keep-for-repair --check-only > /tmp/a343099-odproof-repair/repair-enabled-preview.json

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code verify \
  /tmp/a343099-odproof-repair/candidate /tmp/a343099-odproof-repair/result \
  --modal --modal-app formal-code-platform-smoke --modal-image im-1eZV5Fu5n17PhqLiUHmIwH \
  --modal-volume id:vo-4T4UAac89bUTqqQSnEb1L2 \
  --modal-environment mathlib-preparations/e0bd0089e793424cbd7f3d0d24b7342c@aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4 \
  --allocation-profile /tmp/a343099-odproof-repair/allocation.json \
  --campaign-budget /tmp/a343099-odproof-repair/proposed-second-campaign.json \
  --focused-checks /tmp/a343099-odproof-repair/focused.json --keep-for-repair --reviewed-preview /tmp/a343099-odproof-repair/repair-enabled-preview.json --retry-of /tmp/a343099-odproof-review/result --progress-json > /tmp/a343099-odproof-repair/submit.stdout 2> /tmp/a343099-odproof-repair/submit.stderr

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code recover \
  /tmp/a343099-odproof-repair/result --repair /tmp/a343099-odproof-packing-repair/candidate \
  --progress-json > /tmp/a343099-odproof-packing-repair/recover.stdout 2> /tmp/a343099-odproof-packing-repair/recover.stderr

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code recover \
  /tmp/a343099-odproof-repair/result --repair /tmp/a343099-odproof-packing-casts/candidate \
  --progress-json > /tmp/a343099-odproof-packing-casts/recover.stdout 2> /tmp/a343099-odproof-packing-casts/recover.stderr

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code recover \
  /tmp/a343099-odproof-repair/result --repair /tmp/a343099-odproof-same-lease-literal/candidate \
  --progress-json > /tmp/a343099-odproof-same-lease-literal/recover.stdout 2> /tmp/a343099-odproof-same-lease-literal/recover.stderr

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code recover \
  /tmp/a343099-odproof-repair/result --stop --progress-json \
  > /tmp/a343099-odproof-same-lease-literal/stop.stdout \
  2> /tmp/a343099-odproof-same-lease-literal/stop.stderr

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code verify \
  /tmp/a343099-odproof-frozen-witness-v2/candidate /tmp/a343099-odproof-frozen-witness-v2/result \
  --modal --modal-app formal-code-platform-smoke --modal-image im-1eZV5Fu5n17PhqLiUHmIwH \
  --modal-volume id:vo-4T4UAac89bUTqqQSnEb1L2 \
  --modal-environment mathlib-preparations/e0bd0089e793424cbd7f3d0d24b7342c@aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4 \
  --allocation-profile /tmp/a343099-odproof-frozen-witness-v2/approved-allocation.json \
  --campaign-budget /tmp/a343099-odproof-frozen-witness-v2/approved-witness-campaign.json \
  --focused-checks /tmp/a343099-odproof-frozen-witness-v2/focused-target.json --check-only > /tmp/a343099-odproof-frozen-witness-v2/approved-preview.json

MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code verify \
  /tmp/a343099-odproof-frozen-witness-v2/candidate /tmp/a343099-odproof-frozen-witness-v2/result \
  --modal --modal-app formal-code-platform-smoke --modal-image im-1eZV5Fu5n17PhqLiUHmIwH \
  --modal-volume id:vo-4T4UAac89bUTqqQSnEb1L2 \
  --modal-environment mathlib-preparations/e0bd0089e793424cbd7f3d0d24b7342c@aae22b4782e2ffe13689e9b57e8772caae150a7022c4394ce23fec09960682d4 \
  --allocation-profile /tmp/a343099-odproof-frozen-witness-v2/approved-allocation.json \
  --campaign-budget /tmp/a343099-odproof-frozen-witness-v2/approved-witness-campaign.json \
  --focused-checks /tmp/a343099-odproof-frozen-witness-v2/focused-target.json --reviewed-preview /tmp/a343099-odproof-frozen-witness-v2/approved-preview.json --progress-json > /tmp/a343099-odproof-frozen-witness-v2/submit.stdout 2> /tmp/a343099-odproof-frozen-witness-v2/submit.stderr

/tmp/a343099-odproof-cli/bin/formal-code inspect \
  /tmp/a343099-odproof-frozen-witness-v2/result \
  --request /tmp/a343099-odproof-frozen-witness-v2/result.expected.json \
  > /tmp/a343099-odproof-frozen-witness-v2/inspection.json

for a343_stage in build-classification scratch-registered-type-and-axioms axioms-registered-type-and-axioms; do
  MODAL_PROFILE=overdog-carf /tmp/a343099-odproof-cli/bin/formal-code recover \
    /tmp/a343099-odproof-frozen-witness-v2/result --stage-logs "$a343_stage" \
    > "/tmp/a343099-odproof-frozen-witness-v2/$a343_stage.recover.json"
done
