"""Replay the unnormalised Hilbert signs and the two prime-kernel controls."""

import json
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "round2"))
from hilbert_units import (  # noqa: E402
    F,
    UNITS,
    evaluate,
    fingerprint,
    lmul,
    norm,
    split_fingerprint_test,
    trace2,
)


def bit(value, prime):
    assert value % prime
    symbol = pow(value, (prime - 1) // 2, prime)
    assert symbol in (1, prime - 1)
    return int(symbol == prime - 1)


def depth(value, prime):
    count = 0
    assert value
    while value % prime == 0:
        value //= prime
        count += 1
    return count


def unit_at(unit, alpha, gamma, eta, prime):
    return (
        sum(
            evaluate(part, alpha, prime) * generator
            for part, generator in zip(unit, (1, gamma, eta), strict=True)
        )
        % prime
    )


def fields():
    split_fingerprint_test()
    assert [norm(unit) for unit in UNITS] == [1, 1]
    signs = {}
    for parity, h in (("even", 2), ("odd", 1)):
        element = ((6 * h,) + (0,) * 10, (-1,) + (0,) * 10, (0,) * 11)
        numerator = fingerprint(element)
        signs[parity] = [
            trace2(lmul(numerator, fingerprint(unit), 2)[0]) for unit in UNITS
        ]
    assert signs == {"even": [0, 0], "odd": [1, 1]}
    ramified = [unit_at(unit, -2, 0, 0, 23) for unit in UNITS]
    assert ramified == [6, 18]
    ramified_bits = [bit(value, 23) for value in ramified]
    assert ramified_bits == [0, 0]
    return {
        "dyadic_absolute_bits": signs,
        "ramified_23_unit_residues": ramified,
        "ramified_23_bits": ramified_bits,
    }


def controls():
    result = subprocess.run(
        ["gp", "-q", "-f", str(HERE / "verify-uniform-prime-controls.gp")],
        cwd=HERE,
        capture_output=True,
        text=True,
        check=True,
    )
    if result.stderr:
        raise RuntimeError(result.stderr)
    primes = json.loads(result.stdout)
    output = []
    for h, e, prime, steps in primes:
        H = 6 * h**3
        L = H - 1
        X = 4 * H - 2
        assert h % 6 == 0
        assert evaluate(F, X) == 23**e * prime
        assert depth(evaluate(F, X), prime) == 1
        residues = [unit_at(unit, X, 6 * h, 12 * h**2, prime) for unit in UNITS]
        prime_bits = [bit(value, prime) for value in residues]
        assert prime_bits == [0, 0]
        assert H % prime
        result = {
            "h": h,
            "H": H,
            "L": L,
            "X": X,
            "private_prime_kernel": prime,
            "ramified_exponent": e,
            "ecpp_certificate_steps": steps,
            "left_depth_23": depth(L, 23),
            "unit_residues_at_selected_root": residues,
            "unit_nonsquare_bits": prime_bits,
            "upper_endpoint_depth_at_private_prime": 2,
        }
        if h == 2418:
            assert depth(L, 23) == 1 and depth(L, 7) == 1
            assert evaluate(F, -X) % 7
            result["lower_endpoint_depth_at_7"] = 1
        output.append(result)
    return output


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps({**fields(), "controls": controls()}, indent=2))
