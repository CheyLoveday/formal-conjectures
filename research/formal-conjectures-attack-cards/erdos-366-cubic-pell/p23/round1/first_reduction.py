"""Compute the first 23-adic integral residues from the defining trace recurrence."""
import json
from math import comb

P = 23


def determinant(rows):
    if not rows:
        return 1
    return sum((-1)**j * value * determinant([r[:j] + r[j+1:] for r in rows[1:]])
               for j, value in enumerate(rows[0])) % P


def main():
    previous, current = [1], [-1, 1]
    for _ in range(2, 12):
        step = [0] + current
        for j, value in enumerate(previous):
            step[j] -= value
        previous, current = current, step
    assert len(current) == 12
    shifted = [sum(c * comb(i, j) * (-2)**(i-j) for i,c in enumerate(current) if i >= j)
               for j in range(12)]
    assert shifted[-1] == 1 and shifted[0] == -P and all(a % P == 0 for a in shifted[:-1])
    loss = [-((a // P) * pow(2, -1, P)) % P for a in shifted[:5]]

    def row(t, corrections):
        return [(pow(t, 2*j+1, P) * pow(2*j+1, -1, P) + corrections[j]*pow(t, P, P)) % P
                for j in range(5)]

    def cofactors(m):
        return [(-1)**j * determinant([r[:j] + r[j+1:] for r in m]) % P for j in range(5)]

    abscissae = [-1, 0, 1, 2]
    parameters = []
    for x in abscissae:
        assert sum(c * x**i for i, c in enumerate(current)) == 1
        t, = [t for t in range(1, P) if t*t*(x+2) % P == 1 and pow(t, 11, P) == 1]
        parameters.append(t)
    matrix = [row(t, loss) for t in parameters]
    null = cofactors(matrix)
    dot = lambda a, b: sum(u*v for u, v in zip(a, b)) % P
    assert all(dot(r, null) == 0 for r in matrix) and null == [21, 6, 11, 1, 12]
    zeros = [(t, dot(null, [pow(t, 2*j, P) for j in range(5)]))
             for t in range(P) if dot(row(t, loss), null) == 0]
    assert {t for t,_ in zeros} == {0, *parameters, *((-t) % P for t in parameters)}
    assert all(slope for _, slope in zeros)
    omitted = cofactors([row(t, [0]*5) for t in parameters])
    assert any(dot(r, omitted) for r in matrix)
    return {"F_ascending":current, "F_at_u_minus_2_ascending":shifted, "corrections":loss,
            "abscissae":abscissae, "parameters":parameters, "point_log_rows":matrix,
            "signed_minors":null, "zero_residue_and_derivative":zeros,
            "omitted_term_fails_on_actual_logarithms":True}


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable Python assertions")
    print(json.dumps(main(), indent=2))
