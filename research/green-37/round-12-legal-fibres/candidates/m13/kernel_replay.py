#!/usr/bin/env python3
"""Independent full-J replay of m15's Round-12 kernel countercontrol.

Construction provenance: board d12/f2 and .ultramath/smy8hzmhr/m15/
KERNEL_COUNTERCONTROL.md.  This file re-derives the graph and uses the m13
oracle plus SymPy exact rank; it does not import or execute m15's checker.
All entropy formula checks are exact prime-log identities, not float tests.

Scope: genuine rational chains, but P_2 is injective and reverse residual is
zero.  No Sat(h), outer-cap, global-q, or full-premise adverse claim.
"""
import json

import sympy as sp

from oracle import Chain, F, LogExpr, floor_log2, proj


def build(k, m, mp):
    """Re-derived matched pencils with one modified line per group."""
    assert k >= 1 and m >= 1 and mp >= 1
    n = m * mp
    L = 2 * m + 1
    lines = []
    modified = []
    for j in range(1, k + 1):
        for x in range(1, m + 1):
            for y in range(1, mp + 1):
                a = (F(j * L), F(0))
                if (x, y) == (1, 1):
                    M = (k + j + 1) * L * L
                    d = (F(M), F(1))
                    modified.append(len(lines))
                else:
                    d = (F(x - j * L), F(y))
                lines.append((a, d))
    return lines, modified, n


def exact_pencil(ch, modified):
    rows = sorted({proj(ch.r, line) for line in ch.lines})
    cols = sorted(ch.deg_s)
    row = {value: i for i, value in enumerate(rows)}
    col = {value: i for i, value in enumerate(cols)}
    matrix = [[0 for _ in cols] for _ in rows]
    for line in ch.lines:
        i, j = row[proj(ch.r, line)], col[proj(ch.s, line)]
        assert matrix[i][j] == 0  # (P_s,P_r) determines a line
        matrix[i][j] = 1
    for index in modified:
        line = ch.lines[index]
        i, j = row[proj(ch.r, line)], col[proj(ch.s, line)]
        assert sum(matrix[i]) == 1 and matrix[i][j] == 1
    rank = sp.Matrix(matrix).rank()
    assert rank == len(cols)
    return {
        "rows": len(rows), "columns": len(cols), "rank": int(rank),
        "nullity": len(cols) - int(rank),
        "modified_singleton_rows": len(modified),
    }


def run_case(k, m, mp):
    lines, modified, n = build(k, m, mp)
    N = len(lines)
    assert N == k * n
    ch = Chain(lines, s=0, v=2, u=3, c=2, r=1)
    assert ch.lam == F(-1)
    assert len(ch.deg_v) == N and set(ch.deg_v.values()) == {1}
    assert set(ch.deg_s.values()) == {n} and len(ch.deg_s) == k
    assert len(ch.walks) == N * n
    assert {ch.mass(w) for w in ch.walks} == {F(1, N * n)}
    assert {w.j for w in ch.walks} == {(floor_log2(n), 0)}
    assert len({w.output for w in ch.walks}) == len(ch.walks)
    assert len({w.cell for w in ch.walks}) == len(ch.walks)

    pencil = exact_pencil(ch, modified)
    assert pencil["nullity"] == 0 and pencil["rank"] == k
    engines = ch.crosscheck_engines()
    recoveries = ch.recovery_checks(second_slopes=(4, -1))
    collisions = ch.collision_checks((1, 4, -1))
    stats = ch.stats()
    diagonal = ch.diagonal_identity_checks()
    assert not diagonal["applicable"]  # here c=2 while r-u=-2
    assert stats["T"] == stats["TJ"] == stats["EC"] == "1"
    assert all(stats["checks"].values())
    assert stats["H_walk_given_O"]["prime_log_terms"] == []
    assert stats["E_log_L"]["prime_log_terms"] == []

    H_U = ch.entropy(lambda w: w.u)
    H_D = ch.entropy(lambda w: w.d)
    H_W = ch.entropy(lambda w: w.w)
    H_Z = ch.entropy(lambda w: w.z)
    H_UD = ch.entropy(lambda w: (w.u, w.d))
    H_UW = ch.entropy(lambda w: (w.u, w.w))
    H_ZW = ch.entropy(lambda w: (w.z, w.w))
    H_UZW = ch.entropy(lambda w: (w.u, w.z, w.w))
    logk, logn, logN = (LogExpr.log_int(k), LogExpr.log_int(n),
                         LogExpr.log_int(N))
    assert H_U == logk
    assert H_D == logN
    assert H_W == logN
    a_cond = H_UD - H_U
    assert a_cond == logn
    assert H_Z == logn + logk.scale(F(1, n))
    assert H_UW == H_W
    I_UW = H_U + H_W - H_UW
    assert I_UW == logk
    assert H_W - a_cond == I_UW  # exact positive z-a gap
    assert H_ZW == logN + logn
    K = H_Z + H_W - H_ZW
    assert K == logk.scale(F(1, n))
    assert K.sign() == 1
    J_info = I_UW - K
    assert J_info == logk.scale(1 - F(1, n))
    assert H_UZW == H_ZW  # W determines U, hence reverse residual is zero.

    normalized = None
    if (k, m, mp) == (2, 4, 8):
        assert (N, n) == (64, 32)
        assert logN == logk.scale(6)
        normalized = {
            "normalization": "log N (not log M)",
            "K": "log(2)/32",
            "K_over_logN": str(F(1, 6 * n)),
            "I_UW_over_logN": str(F(1, 6)),
            "reason": "log N=6 log 2 and n=32 exactly",
        }
        assert normalized["K_over_logN"] == "1/192"
        assert normalized["I_UW_over_logN"] == "1/6"

    return {
        "k": k, "m": m, "mp": mp, "N": N, "n": n,
        "walks": len(ch.walks), "mass": str(F(1, N * n)),
        "P2_injective_failed_outer_cap": True,
        "pencil": pencil, "engines": engines,
        "recoveries": recoveries,
        "collision_joint_max": collisions["joint_max"],
        "diagonal_identity": diagonal,
        "T": stats["T"], "TJ": stats["TJ"], "EC": stats["EC"],
        "full_J_cells": stats["full_J_cells"],
        "exact_entropy_identities": {
            "H_U": "log(k)", "H_D": "log(N)", "H_W": "log(N)",
            "H_D_given_U": "log(n)", "H_Z": "log(n)+log(k)/n",
            "K": "log(k)/n", "I_UW": "log(k)",
            "z_minus_a": "log(k) = I_UW",
            "J_info": "(1-1/n)log(k)", "reverse": "0",
            "all_prime_log_equalities": True,
        },
        "normalized": normalized,
    }


def main():
    cases = [(2, 2, 2), (3, 2, 2), (3, 3, 2), (4, 3, 3), (2, 4, 8)]
    reports = [run_case(*case) for case in cases]
    out = {
        "scope": "exact genuine-rational kernel countercontrol; no Sat(h) or full-premise adverse claim",
        "provenance": "m15 d12/f2 construction independently re-derived and replayed by m13",
        "cases": reports,
        "asymptotic_family_proved_from_exact_formulas": {
            "parameters": "k=j, m=j^2, mp=j^3 (j>=2)",
            "n": "j^5", "N": "j^6",
            "K": "log(j)/j^5 -> 0",
            "K_over_logN": "1/(6j^5) -> 0",
            "I_UW_over_logN": "1/6 for every j",
            "z_minus_a_over_logN": "1/6 for every j",
            "pencil_kernel": "zero for every j",
            "inference": "symbolic formulas, not a finite-trend extrapolation",
        },
        "failed_premises": ["P_2 outer cap (injective)", "positive reverse residual",
                            "Sat(h)", "growing outer roster", "fresh global q"],
    }
    with open("kernel_replay.json", "w", encoding="utf-8") as fh:
        json.dump(out, fh, indent=2, ensure_ascii=False)
        fh.write("\n")
    for r in reports:
        print(f"k={r['k']},m={r['m']},mp={r['mp']}: N={r['N']}, walks={r['walks']}, "
              f"rank={r['pencil']['rank']}, nullity=0, T=TJ=EC=1, exact entropy formulas PASS")
    print("j=2 asymptotic member: K/logN=1/192 and I(U;W)/logN=1/6 exactly")
    print("symbolic family: K/logN=1/(6j^5)->0, gap/logN=1/6, kernel=0 for every j")
    print("KERNEL REPLAY PASSED; P_2 injective, reverse=0, no Sat(h)/full-premise claim")


if __name__ == "__main__":
    main()
