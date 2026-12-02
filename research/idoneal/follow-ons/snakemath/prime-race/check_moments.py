"""Exact fourth-moment bounds for the FLINT-certified beta-zero brackets."""

import json
from fractions import Fraction as F
from pathlib import Path


def fourth_bound(midpoints, *, census=False):
    scale = 2**42
    max_height = 3000 if census else 300
    if not midpoints or sorted(set(midpoints)) != midpoints:
        raise ValueError("The bracket centers must be increasing and distinct")
    if midpoints[0] < 2 or midpoints[-1]+1 > max_height*scale:
        raise ValueError("Unexpected bracket range")

    all_midpoints = midpoints
    if census:
        midpoints = [t for t in all_midpoints if t+1 < 1500*scale]
    # For every i <= j, include t_i+t_j, and for i < j also include t_j-t_i.
    # If their radius-two brackets are disjoint, only cancelling pairs survive
    # in the Haar fourth moment of the signed Fourier polynomial.
    frequencies = []
    for i, t in enumerate(midpoints):
        for u in midpoints[i:]:
            frequencies.append(u+t)
            if t != u:
                frequencies.append(u-t)
    frequencies.sort()
    gap = min(b-a for a, b in zip(frequencies, frequencies[1:]))
    if frequencies[0] <= 2 or gap <= 4:
        raise ValueError("A fourth-order relation has not been excluded")
    nearest = None
    if census:
        index = 0
        nearest = 2**63
        for frequency in frequencies:
            while index+1 < len(all_midpoints) and all_midpoints[index+1] < frequency:
                index += 1
            nearest = min(nearest, abs(frequency-all_midpoints[index]))
            if index+1 < len(all_midpoints):
                nearest = min(nearest, abs(frequency-all_midpoints[index+1]))
        if nearest <= 3:
            raise ValueError("A pair frequency might coincide with a beta zero")

    def variance_term(t):
        return 2/(F(1, 4) + F(t, scale)**2)

    unit = 10**14
    lower = [F((variance_term(t+1)*unit).__floor__(), unit) for t in midpoints]
    upper = [F((variance_term(t-1)*unit).__ceil__(), unit) for t in midpoints]
    wlo, whi = sum(lower), sum(upper)
    fourth = 3*whi**2 - F(3, 2)*sum(x*x for x in lower)
    # At height 24,000,000 simplicity is within Platt's 25,000,000 certificate.
    # log(2H)<18 and log(2)<1 give the old shell sum at this larger cutoff.
    high = F(10*(2*18**2 + 4*18 + 6), 24_000_000)
    variance = F(15557, 100000) + high

    if census:
        a, c, d = F(7, 4), F(51, 64), -F(59, 64)
    else:
        a, c, d = F(25, 16), F(49, 64), -F(13, 16)
    const, linear = 1-a+c*d*d, -2*c*d
    wcoef = 2*const*c + linear**2 - 2*a*linear
    bound = const**2 + wcoef*(whi if wcoef >= 0 else wlo) + c*c*fourth + a*a*variance
    round_up = F((bound*10**8).__ceil__(), 10**8)
    return {"positive_ordinates": len(midpoints), "pair_frequencies": len(frequencies),
            "census_count": len(all_midpoints) if census else None,
            "minimum_pair_to_zero_gap_units": nearest,
            "minimum_pair_center_gap_units": gap, "scale": scale,
            "variance_upper": str(variance), "nonpositive_mass_upper": str(round_up),
            "positive_lower_log_density": str(1-round_up)}


if __name__ == "__main__":
    path = Path(__file__).with_name("beta-brackets.txt")
    answer = fourth_bound([int(t) for t in path.read_text().splitlines()])
    if F(answer["positive_lower_log_density"]) <= F(9419, 10000):
        raise ArithmeticError(answer)
    print(json.dumps(answer, sort_keys=True, indent=2))
