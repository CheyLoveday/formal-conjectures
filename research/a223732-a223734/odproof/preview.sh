#!/bin/sh
set -eu
if [ "$#" -lt 1 ]; then
    printf '%s\n' "Usage: sh preview.sh NEW_RESULT_DIRECTORY [Modal selection options]" >&2
    exit 2
fi
directory=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
destination=$1
shift
exec "${A22373X_FORMAL_CODE:-formal-code}" verify "$directory/candidate" "$destination" \
  --reference "$directory/reference" --independent-reference-layout --modal \
  --target A22373x.a223732 \
  --target A22373x.a223733 \
  --target A22373x.a223734 \
  --target A22373x.complete \
  --target A22373x.finiteMatches \
  --target A22373x.count_eq_literal_card \
  --protected-definition A22373x.IsRepresentation \
  --protected-definition A22373x.literalRepresentations \
  --protected-definition A22373x.count \
  --protected-definition A22373x.representations \
  --protected-definition A22373x.ExactlyTwoEqual \
  --protected-definition A22373x.repeatedCount \
  --protected-definition A22373x.IsZeroPair \
  --protected-definition A22373x.zeroCount \
  --protected-definition A22373x.OtherResidue \
  --protected-definition A22373x.DiscriminantAbs \
  --protected-definition A22373x.IsOrderDiscriminantAbs \
  --protected-definition A22373x.IsFundamentalAbs \
  --protected-definition A22373x.reducedFormWeight \
  --protected-definition A22373x.classNumber \
  --protected-definition A22373x.eulerFactor \
  --protected-definition A22373x.maxUnitIndex \
  --protected-definition A22373x.unitIndex \
  --protected-definition A22373x.primeProduct \
  --protected-definition A22373x.orderNumerator \
  --protected-definition A22373x.orderDenominator \
  --protected-definition A22373x.smallFundamentalFields \
  --protected-definition A22373x.values1 \
  --protected-definition A22373x.values2 \
  --protected-definition A22373x.values3 \
  "$@" --check-only
