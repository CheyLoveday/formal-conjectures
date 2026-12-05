"""Replay the rational parameter bounds using the retained second-round packet."""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import zipfile


HERE = Path(__file__).resolve().parent
ROUND2 = "29d264e85d4af3480fff2631466e1b3a4d80fc64bc7602592bd0daf6d6f14f3d"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--round2", type=Path, default=HERE.parent/"inputs/round2.zip")
    args = parser.parse_args()
    source = hashlib.sha256(args.round2.read_bytes()).hexdigest()
    if source != ROUND2:
        raise ValueError("the supplied archive differs from the retained source")
    with zipfile.ZipFile(args.round2) as packet:
        receipt = json.loads(packet.read("variance/receipt.json"))
        raw = packet.read("inputs/beta-census-3000.txt")
    if hashlib.sha256(raw).hexdigest() != "9a813e175dba97ecbd3d8816543fdd096f2dec478b077cd198cedb5273c4cb18":
        raise ValueError("the beta census differs")
    centers = list(map(int, raw.splitlines()))
    if len(centers) != 3130 or sorted(set(centers)) != centers or centers[0]-1 <= 6*2**42:
        raise ValueError("the certified first ordinate must exceed six")
    linear = Q(receipt["linear_sum_upper"])
    variance = Q(receipt["variance_upper"])
    b = Q(1,2)
    low_endpoint = Q(1,4)
    # Largest signed coefficient sum needed in differentiating F_a, 1/4 <= a <= 1.
    derivative_error = (36+b*b)/(36+low_endpoint**2)*linear
    slope = b-derivative_error
    # Squared multiplicity variance for 0 < a <= 1.
    weighted_variance = (36+b*b)/36*variance
    cantelli = b*b/(b*b+weighted_variance)
    if not (derivative_error < Q(1,6) and slope > Q(1,3) and weighted_variance < Q(157,1000)
            and cantelli > Q(1,2)):
        raise ArithmeticError("the stated ranges did not verify")
    print(json.dumps({
        "round2_sha256":source, "positive_certified_ordinates":len(centers),
        "first_ordinate_lower":str(Q(centers[0]-1,2**42)),
        "derivative_parameter_interval":["1/4","1"],
        "negative_derivative_lower":str(slope),
        "weighted_variance_upper_a_le_one":str(weighted_variance),
        "cantelli_strict_lead_lower_a_le_one":str(cantelli),
        "parameter_averaged_small_ball_factor":6,
    },indent=2,sort_keys=True))


if __name__ == "__main__":
    main()
