"""Recover both degree-five cube equations via exact trace cubics."""

from pathlib import Path
import importlib.util
import json
import sys


def back(x, y, j):
    # If ε²=ε+1, these are the coordinates of ε^j (x+yε)^3.
    a = x**3 + 3 * x * y * y + y**3
    b = 3 * x * x * y + 3 * x * y * y + 2 * y**3
    for _ in range(j):
        a, b = b, a + b
    return a, b


def run(mixed_path):
    spec = importlib.util.spec_from_file_location("mixed", mixed_path)
    mixed = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mixed)
    vectors = {
        "lower": [(0, 3, 3, 2), (1, 3, 6, 3), (1, 6, 9, 5)],
        "upper": [(2, 3, 9, 4), (1, 9, 12, 7), (3, 12, 21, 11)],
    }
    packet = []
    for kind, forms in vectors.items():
        coefficients = [(5, 1, 2, T, ()) for T in forms]
        results = mixed.thue(coefficients)
        recovered = []
        for j, solutions in enumerate(results):
            for x, y in solutions:
                a, b = back(x, y, j)
                assert mixed.evaluate(forms[j], x, y) == 1
                norm = a * a + a * b - b * b
                norm_root = (-1) ** j * (x * x + x * y - y * y)
                assert norm_root**3 == norm
                if kind == "lower":
                    assert b == 1
                    S, remainder = divmod(a + 1, 2)
                    assert 4 * norm == (2 * a + 1) ** 2 - 5
                    if remainder == 0:
                        assert 4 * S * S - 2 * S - 1 == norm
                    good = remainder == 0 and S > 1 and S % 2 == 1 and norm_root > 0
                else:
                    assert 2 * a + b == 1
                    S, remainder = divmod(5 * b + 1, 4)
                    assert -4 * norm == 5 * b * b - 1
                    if remainder == 0:
                        assert 4 * S * S - 2 * S - 1 == -5 * norm
                    good = remainder == 0 and S > 1 and S % 2 == 1 and norm_root < 0
                recovered.append(
                    dict(
                        unit_power=j,
                        variables=[x, y],
                        element=[a, b],
                        norm=norm,
                        recovered_S_if_integral=S if remainder == 0 else None,
                        eligible=good,
                    )
                )
        packet.append(dict(orientation=kind, forms=forms, inverse=recovered))
    return packet


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(run(Path(sys.argv[1])), indent=2))
