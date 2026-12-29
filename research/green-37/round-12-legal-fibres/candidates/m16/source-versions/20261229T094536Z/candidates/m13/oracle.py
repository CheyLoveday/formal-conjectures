#!/usr/bin/env python3
"""Exact full-J oracle for genuine three-line chains on rational graphs.

The source object is a finite direction-unique set G of lines (a,d) in a
rational vector space, P_t(a,d)=a+t*d.  B is uniform on G; given B, A and C
are independent uniform draws from the P_s(B) and P_v(B) fibres.  No output-
only graph or unweighted walk law is used.

Two enumerations are provided:
  * direct: enumerate B, then A and C in its legal fibres;
  * completion: enumerate outer pairs (A,C), reconstruct the unique middle
    line from (P_s(A),P_v(C)), and retain the pair exactly when that line is
    in G.
All masses are integers over a common denominator DEN, where a walk has mass
1/(|G| deg_s(U) deg_v(V)).  Combinatorial comparisons are exact Fraction
calculations.  Entropies are exact rational linear combinations of prime
logarithms; floating values are diagnostics only.  Rational interval enclosures
are available for strict entropy signs.

This is a finite oracle, not an asymptotic Sat(h) proof or adverse sequence.
"""
from __future__ import annotations

from collections import Counter, defaultdict
from dataclasses import dataclass
from fractions import Fraction
from functools import lru_cache
from math import floor, log, log2
from typing import Callable, Iterable, Optional
import json
import sympy as sp

F = Fraction
Vector = tuple[Fraction, ...]


def vec(values: Iterable) -> Vector:
    return tuple(value if isinstance(value, F) else F(value) for value in values)


def vadd(x: Vector, y: Vector) -> Vector:
    return tuple(a + b for a, b in zip(x, y))


def vsub(x: Vector, y: Vector) -> Vector:
    return tuple(a - b for a, b in zip(x, y))


def vscale(t: F, x: Vector) -> Vector:
    t = F(t)
    return tuple(t * a for a in x)


def proj(t: F, line: tuple[Vector, Vector]) -> Vector:
    a, d = line
    return vadd(a, vscale(F(t), d))


def scalar_lines(pairs: Iterable[tuple]) -> list[tuple[Vector, Vector]]:
    """Convert (a,d) scalar pairs, including Fractions, to one-vector lines."""
    return [((F(a),), (F(d),)) for a, d in pairs]


def floor_log2(n: int) -> int:
    assert n > 0
    return n.bit_length() - 1


def json_vec(x: Vector) -> list[str]:
    return [str(a) for a in x]


class LogExpr:
    """A exact rational linear combination of natural prime logarithms."""

    def __init__(self, terms: Optional[dict[int, F]] = None):
        self.terms = {int(p): F(c) for p, c in (terms or {}).items() if c}

    @staticmethod
    def zero() -> "LogExpr":
        return LogExpr()

    @staticmethod
    @lru_cache(maxsize=None)
    def log_int(n: int) -> "LogExpr":
        n = int(n)
        if n <= 0:
            raise ValueError("log_int needs a positive integer")
        if n == 1:
            return LogExpr.zero()
        factors = sp.factorint(n)
        return LogExpr({int(p): F(e) for p, e in factors.items()})

    def __add__(self, other: "LogExpr") -> "LogExpr":
        out = dict(self.terms)
        for p, c in other.terms.items():
            out[p] = out.get(p, F(0)) + c
        return LogExpr(out)

    def __radd__(self, other) -> "LogExpr":
        if other == 0:
            return self
        raise TypeError(other)

    def __neg__(self) -> "LogExpr":
        return LogExpr({p: -c for p, c in self.terms.items()})

    def __sub__(self, other: "LogExpr") -> "LogExpr":
        return self + (-other)

    def scale(self, c: F) -> "LogExpr":
        return LogExpr({p: F(c) * a for p, a in self.terms.items()})

    def __eq__(self, other) -> bool:
        return isinstance(other, LogExpr) and self.terms == other.terms

    def is_zero(self) -> bool:
        return not self.terms

    def interval(self, terms: int = 64) -> tuple[F, F]:
        lo, hi = F(0), F(0)
        for p, c in sorted(self.terms.items()):
            a, b = ln_rational_interval(F(p), terms)
            if c >= 0:
                lo += c * a
                hi += c * b
            else:
                lo += c * b
                hi += c * a
        return lo, hi

    def sign(self, max_terms: int = 256) -> Optional[int]:
        """Return -1/0/1, or None if the enclosure remains inconclusive."""
        if self.is_zero():
            return 0
        n = 32
        while n <= max_terms:
            lo, hi = self.interval(n)
            if lo > 0:
                return 1
            if hi < 0:
                return -1
            n *= 2
        return None

    def diagnostic_float(self) -> float:
        return float(sum(c * log(p) for p, c in self.terms.items()))

    def diagnostic_float2(self) -> float:
        return self.diagnostic_float() / log(2)

    def json(self) -> dict:
        return {
            "prime_log_terms": [[str(p), str(c)] for p, c in sorted(self.terms.items())],
            "diagnostic_nats": self.diagnostic_float(),
            "diagnostic_bits": self.diagnostic_float2(),
        }


def _ln_unit_interval(y: F, terms: int) -> tuple[F, F]:
    """Enclose ln(y) for 1 <= y <= 2 using the atanh series.

    If z=(y-1)/(y+1), then 0 <= z <= 1/3 and
    ln(y)=2*sum_{i>=0} z^(2i+1)/(2i+1).  The returned upper endpoint
    includes a rigorous geometric bound on the omitted tail.
    """
    assert F(1) <= y <= F(2) and terms > 0
    z = (y - 1) / (y + 1)
    z2 = z * z
    power = z
    total = F(0)
    for i in range(terms):
        total += 2 * power / (2 * i + 1)
        power *= z2
    tail = 2 * power / (2 * terms + 1) / (1 - z2)
    return total, total + tail


@lru_cache(maxsize=None)
def ln_rational_interval(x: F, terms: int = 64) -> tuple[F, F]:
    """Rigorous rational endpoints for ln(x), x>0."""
    x = F(x)
    if x <= 0:
        raise ValueError("logarithm needs positive input")
    if x < 1:
        lo, hi = ln_rational_interval(1 / x, terms)
        return -hi, -lo
    # Reduce x to y in [1,2), so x=2^k*y.
    k = x.numerator.bit_length() - x.denominator.bit_length()
    y = x / F(2) ** k if k >= 0 else x * F(2) ** (-k)
    while y < 1:
        k -= 1
        y *= 2
    while y >= 2:
        k += 1
        y /= 2
    l2lo, l2hi = _ln_unit_interval(F(2), terms)
    lylo, lyhi = _ln_unit_interval(y, terms)
    if k >= 0:
        return k * l2lo + lylo, k * l2hi + lyhi
    return k * l2hi + lylo, k * l2lo + lyhi


def entropy_counts(counts: Counter, total: int) -> LogExpr:
    """Exact H of integer counts with probabilities count/total."""
    assert sum(counts.values()) == total and total > 0
    out = LogExpr.log_int(total)
    for n in counts.values():
        if n > 1:
            out = out - LogExpr.log_int(n).scale(F(n, total))
    return out


@dataclass(frozen=True)
class Walk:
    a: int
    b: int
    c: int
    u: Vector
    v: Vector
    d: Vector
    x: Vector
    y: Vector
    z: Vector
    w: Vector
    ds: int
    dv: int
    j: tuple[int, int]
    weight: int

    @property
    def triple(self) -> tuple[int, int, int]:
        return self.a, self.b, self.c

    @property
    def output(self) -> tuple[Vector, Vector]:
        return self.z, self.y

    @property
    def cell(self) -> tuple[Vector, Vector, tuple[int, int]]:
        return self.z, self.y, self.j

    @property
    def degree_product(self) -> int:
        return self.ds * self.dv


class Chain:
    """Genuine chain and exact full-J statistics at one fixed slope r."""

    def __init__(self, lines: Iterable[tuple[Vector, Vector]], *, s, v, u, c, r):
        self.lines = [(vec(a), vec(d)) for a, d in lines]
        self.N = len(self.lines)
        assert self.N > 0
        self.s, self.v, self.u, self.c, self.r = map(F, (s, v, u, c, r))
        assert self.s != self.v
        assert self.u != self.s
        assert self.c != 0
        assert self.r not in (self.s, self.u)
        dim = len(self.lines[0][0])
        assert all(len(a) == dim and len(d) == dim for a, d in self.lines)
        assert len({d for a, d in self.lines}) == self.N, "directions not unique"
        self.dim = dim
        self.dir_line = {d: i for i, (a, d) in enumerate(self.lines)}
        self.sfiber = defaultdict(list)
        self.vfiber = defaultdict(list)
        self.middle = {}
        for i, line in enumerate(self.lines):
            u_value = proj(self.s, line)
            v_value = proj(self.v, line)
            self.sfiber[u_value].append(i)
            self.vfiber[v_value].append(i)
            key = (u_value, v_value)
            assert key not in self.middle, "two projections do not recover B"
            self.middle[key] = i
        self.deg_s = {u_value: len(ii) for u_value, ii in self.sfiber.items()}
        self.deg_v = {v_value: len(ii) for v_value, ii in self.vfiber.items()}
        products = [self.deg_s[proj(self.s, line)] * self.deg_v[proj(self.v, line)]
                    for line in self.lines]
        from math import lcm
        self.DEN = self.N * lcm(*products)
        self.lam = self.c * (self.r - self.s) / (self.r - self.u)
        assert self.lam != 0
        self.alpha = (self.u - self.s) / (self.r - self.s)
        self.beta = (self.r - self.u) / (self.r - self.s)
        assert self.alpha != 0 and self.beta != 0
        self.walks = self.enumerate_completion()
        assert sum(w.weight for w in self.walks) == self.DEN

    def lambda_at(self, r: F) -> F:
        r = F(r)
        assert r not in (self.s, self.u)
        return self.c * (r - self.s) / (r - self.u)

    def make_walk(self, ai: int, bi: int, ci: int) -> Walk:
        A, B, C = self.lines[ai], self.lines[bi], self.lines[ci]
        U = proj(self.s, B)
        V = proj(self.v, B)
        assert proj(self.s, A) == U and proj(self.v, C) == V
        assert self.middle[(U, V)] == bi
        ds, dv = self.deg_s[U], self.deg_v[V]
        denominator = self.N * ds * dv
        assert self.DEN % denominator == 0
        weight = self.DEN // denominator
        D = C[1]
        X = proj(self.u, A)
        Y = vadd(X, vscale(self.c, D))
        Z = proj(self.r, A)
        W = vadd(U, vscale(self.lam, D))
        J = (floor_log2(ds), floor_log2(dv))
        return Walk(ai, bi, ci, U, V, D, X, Y, Z, W, ds, dv, J, weight)

    def enumerate_direct(self) -> list[Walk]:
        """Literal sampler: B uniform, then independent legal A and C."""
        out = []
        for bi, B in enumerate(self.lines):
            U, V = proj(self.s, B), proj(self.v, B)
            for ai in self.sfiber[U]:
                for ci in self.vfiber[V]:
                    out.append(self.make_walk(ai, bi, ci))
        return out

    def enumerate_completion(self) -> list[Walk]:
        """Independent legal-middle reconstruction through (U,V)."""
        out = []
        for ai, A in enumerate(self.lines):
            U = proj(self.s, A)
            for ci, C in enumerate(self.lines):
                V = proj(self.v, C)
                bi = self.middle.get((U, V))
                if bi is not None:
                    out.append(self.make_walk(ai, bi, ci))
        return out

    def crosscheck_engines(self) -> dict:
        direct = self.enumerate_direct()
        completion = self.enumerate_completion()
        dmap = {w.triple: w for w in direct}
        cmap = {w.triple: w for w in completion}
        assert len(dmap) == len(direct) and len(cmap) == len(completion)
        assert dmap.keys() == cmap.keys()
        for key in dmap:
            assert dmap[key] == cmap[key]
        assert {w.triple for w in self.walks} == dmap.keys()
        return {
            "direct_walks": len(direct),
            "completion_walks": len(completion),
            "triple_and_all_fields_equal": True,
            "mass_total_exact": str(F(sum(w.weight for w in direct), self.DEN)),
        }

    def mass(self, w: Walk) -> F:
        return F(w.weight, self.DEN)

    def distribution(self, keyfn: Callable[[Walk], object]) -> Counter:
        out = Counter()
        for w in self.walks:
            out[keyfn(w)] += w.weight
        assert sum(out.values()) == self.DEN
        return out

    def entropy(self, keyfn: Callable[[Walk], object]) -> LogExpr:
        return entropy_counts(self.distribution(keyfn), self.DEN)

    def line_json(self, i: int) -> dict:
        a, d = self.lines[i]
        return {"a": json_vec(a), "d": json_vec(d)}

    def walk_json(self, w: Walk) -> dict:
        return {
            "triple_indices": list(w.triple),
            "lines": [self.line_json(i) for i in w.triple],
            "U": json_vec(w.u), "V": json_vec(w.v), "D": json_vec(w.d),
            "Z": json_vec(w.z), "W": json_vec(w.w), "Y": json_vec(w.y),
            "degrees": [w.ds, w.dv], "J": list(w.j),
            "mass": str(self.mass(w)),
        }

    def output_at(self, w: Walk, r: F) -> tuple[Vector, Vector, Vector]:
        """Return (Z_r,W_r,Y) at another admissible slope."""
        r = F(r)
        lam = self.lambda_at(r)
        A = self.lines[w.a]
        Z = proj(r, A)
        W = vadd(w.u, vscale(lam, w.d))
        return Z, W, w.y

    def recovery_checks(self, second_slopes: Iterable = ()) -> dict:
        def determines(keyfn, valuefn, injective=False):
            seen = {}
            for w in self.walks:
                key, value = keyfn(w), valuefn(w)
                if key in seen:
                    assert seen[key] == value, ("recovery failed", key)
                else:
                    seen[key] = value
            if injective:
                assert len(seen) == len(self.walks)
            return len(seen)

        n_uo = determines(lambda w: (w.u, w.z, w.y), lambda w: w.triple, True)
        n_do = determines(lambda w: (w.d, w.z, w.y), lambda w: w.triple, True)
        n_ay = determines(lambda w: (w.a, w.y), lambda w: w.triple, True)
        determines(lambda w: (w.u, w.w), lambda w: (w.b, w.c))
        determines(lambda w: (w.w, w.y), lambda w: w.z)
        for w in self.walks:
            assert w.y == vadd(vscale(self.alpha, w.z), vscale(self.beta, w.w))
            assert w.z == vscale(1 / self.alpha, vsub(w.y, vscale(self.beta, w.w)))
        # (Z,W) and (Z,Y) have exactly the same partition.
        d_zw = self.distribution(lambda w: (w.z, w.w))
        d_zy = self.distribution(lambda w: (w.z, w.y))
        assert len(d_zw) == len(d_zy)
        assert sorted(d_zw.values()) == sorted(d_zy.values())

        second = []
        for t0 in second_slopes:
            t = F(t0)
            assert t not in (self.s, self.u)
            lam_t = self.lambda_at(t)
            alpha_t = (self.u - self.s) / (t - self.s)
            beta_t = (t - self.u) / (t - self.s)
            def values(w, t=t, lam_t=lam_t, alpha_t=alpha_t, beta_t=beta_t):
                T = proj(t, self.lines[w.a])
                S = vadd(w.u, vscale(lam_t, w.d))
                assert w.y == vadd(vscale(alpha_t, T), vscale(beta_t, S))
                recovered = vscale(1 / alpha_t, vsub(w.y, vscale(beta_t, S)))
                assert recovered == T
                return S, T
            for w in self.walks:
                values(w)
            determines(lambda w: (values(w)[0], w.y), lambda w: values(w)[1])
            second.append(str(t))

        # Fixed-P_r ambient shift in the one-dimensional scalar source.
        # No shifted-line membership in G is asserted.
        shift_checks = 0
        if self.dim == 1:
            for w in self.walks:
                a, d = self.lines[w.a]
                for tau in (F(1), F(-2), F(1, 2)):
                    dt = (d[0] - tau / (self.r - self.s),)
                    at = vsub(w.z, vscale(self.r, dt))
                    shifted = (at, dt)
                    assert proj(self.r, shifted) == w.z
                    for ell in {self.s, self.u, self.v, self.r}:
                        expected = vadd(
                            proj(ell, (a, d)),
                            vscale((self.r - ell) / (self.r - self.s), (tau,)),
                        )
                        assert proj(ell, shifted) == expected
                    shift_checks += 1
        return {
            "U_output_recovers_walk": n_uo,
            "D_output_recovers_walk": n_do,
            "A_Y_recovers_walk": n_ay,
            "U_W_recovers_B_C": True,
            "W_Y_recovers_Z": True,
            "Z_W_iff_Z_Y": True,
            "second_slope_S_Y_recovers_T": second,
            "scalar_shift_sign_checks": shift_checks,
            "shift_membership_asserted": False,
        }

    def collision_checks(self, roster: Iterable) -> dict:
        roster = [F(r) for r in roster]
        assert self.r in roster
        assert all(r not in (self.s, self.u) for r in roster)
        # No two distinct walks collide at two roster slopes.
        joint_max = 0
        pair_results = []
        for i, r in enumerate(roster):
            for t in roster[i + 1:]:
                counts = Counter()
                for w in self.walks:
                    zr, wr, yr = self.output_at(w, r)
                    zt, wt, yt = self.output_at(w, t)
                    counts[(zr, yr, zt, yt)] += 1
                m = max(counts.values(), default=0)
                joint_max = max(joint_max, m)
                assert m == 1, ("two-slope collision", r, t, m)
                pair_results.append({"r": str(r), "t": str(t), "max_joint_fibre": m})
        # Common A, B or C cannot occur inside one output fibre.
        groups = defaultdict(list)
        for w in self.walks:
            groups[w.output].append(w)
        for output, ws in groups.items():
            assert len({w.a for w in ws}) == len(ws)
            assert len({w.b for w in ws}) == len(ws)
            assert len({w.c for w in ws}) == len(ws)
        return {"roster": [str(r) for r in roster], "joint_pairs": pair_results,
                "joint_max": joint_max, "common_line_exclusion": True,
                "outputs_checked": len(groups)}

    def outer_only_hostile_pairs(self) -> list[dict]:
        """Outer (A,C) pairs with a legal output but no legal middle line.

        These are not walks and are never assigned mass.  They falsify only
        the proposed lemma that outer membership plus output equality suffices.
        """
        legal_outputs = {w.output for w in self.walks}
        bad = []
        for ai, A in enumerate(self.lines):
            U = proj(self.s, A)
            X = proj(self.u, A)
            Z = proj(self.r, A)
            for ci, C in enumerate(self.lines):
                V = proj(self.v, C)
                if (U, V) in self.middle:
                    continue
                Y = vadd(X, vscale(self.c, C[1]))
                if (Z, Y) in legal_outputs:
                    bad.append({"A": ai, "C": ci, "output": (Z, Y),
                                "missing_middle_UV": (U, V)})
        return bad

    def diagonal_identity_checks(self) -> dict:
        """Exact diagonal legal fibres when c=r-u.

        At O=(z,z), D^A_y=(z-P_u(A))/(r-u)=d(A).  Direction uniqueness
        gives C=A and (U,V) then gives B=A.  Thus the legal fibre is exactly
        the diagonal of the outer P_r^{-1}(z) pencil.  This is a corollary of
        the Round-11 legal-fibre formula, not an asymptotic counting bound.
        """
        if self.c != self.r - self.u:
            return {"applicable": False}
        expected = defaultdict(list)
        for i, line in enumerate(self.lines):
            expected[proj(self.r, line)].append(i)
        actual = defaultdict(list)
        for w in self.walks:
            actual[w.output].append(w)
        assert {o for o in actual if o[0] == o[1]} == {
            (z, z) for z in expected
        }
        diagonal_mass = F(0)
        for z, indices in expected.items():
            ws = actual[(z, z)]
            assert sorted(w.a for w in ws) == sorted(indices)
            assert all(w.triple == (w.a, w.a, w.a) for w in ws)
            expected_mass = F(0)
            expected_cells = Counter()
            for i in indices:
                line = self.lines[i]
                ds = self.deg_s[proj(self.s, line)]
                dv = self.deg_v[proj(self.v, line)]
                expected_mass += F(1, self.N * ds * dv)
                expected_cells[(floor_log2(ds), floor_log2(dv))] += 1
            assert sum((self.mass(w) for w in ws), F(0)) == expected_mass
            assert Counter(w.j for w in ws) == expected_cells
            diagonal_mass += expected_mass
        for w in self.walks:
            assert (w.y == w.z) == (w.a == w.b == w.c)
        direct_diagonal_mass = sum(
            (self.mass(w) for w in self.walks if w.a == w.b == w.c), F(0))
        assert diagonal_mass == direct_diagonal_mass
        return {
            "applicable": True,
            "condition": "c=r-u",
            "diagonal_outputs": len(expected),
            "diagonal_walks": sum(len(v) for v in expected.values()),
            "diagonal_event_mass": str(diagonal_mass),
            "outer_pencil_diagonal_and_full_J_formulas_match": True,
            "Y_eq_Z_iff_A_eq_B_eq_C": True,
        }

    def stats(self) -> dict:
        groups = defaultdict(list)
        cells = defaultdict(list)
        for w in self.walks:
            groups[w.output].append(w)
            cells[w.cell].append(w)
        B = 1 + floor_log2(self.N)

        T = F(sum(max(w.weight for w in ws) for ws in groups.values()), self.DEN)
        T_min_formula = sum((F(1, self.N * min(w.degree_product for w in ws))
                             for ws in groups.values()), F(0))
        T_max_product_hostile = sum((F(1, self.N * max(w.degree_product for w in ws))
                                     for ws in groups.values()), F(0))
        TJ = F(sum(max(w.weight for w in ws) for ws in cells.values()), self.DEN)
        EC = F(0)
        for ws in groups.values():
            sw = sum(w.weight for w in ws)
            sq = sum(w.weight * w.weight for w in ws)
            EC += F(sq, self.DEN * sw)
        E_inv_L = sum((F(sum(w.weight for w in ws), self.DEN * len(ws))
                       for ws in cells.values()), F(0))
        assert T == T_min_formula
        assert T * T <= EC <= T
        assert T <= TJ <= B * B * T
        assert E_inv_L / 4 <= TJ <= 4 * E_inv_L

        nonuniform_cells = []
        max_cell_weight_ratio = None
        for key, ws in cells.items():
            L = len(ws)
            sw = sum(w.weight for w in ws)
            lo = min(w.weight for w in ws)
            hi = max(w.weight for w in ws)
            # Corrected full-J bracket: L*pi in (1/4,4), not [1/2,2].
            assert L * hi < 4 * sw
            assert 4 * L * lo > sw
            if len({w.weight for w in ws}) > 1:
                nonuniform_cells.append((key, ws))
            ratio = F(hi, lo)
            if max_cell_weight_ratio is None or ratio > max_cell_weight_ratio:
                max_cell_weight_ratio = ratio

        pO = self.distribution(lambda w: w.output)
        pOJ = self.distribution(lambda w: w.cell)
        pUO = self.distribution(lambda w: (w.u, w.z, w.y))
        pUOJ = self.distribution(lambda w: (w.u, w.z, w.y, w.j))
        pXi = self.distribution(lambda w: w.triple)
        H_O = entropy_counts(pO, self.DEN)
        H_OJ = entropy_counts(pOJ, self.DEN)
        H_UO = entropy_counts(pUO, self.DEN)
        H_UOJ = entropy_counts(pUOJ, self.DEN)
        H_Xi = entropy_counts(pXi, self.DEN)
        assert H_UO == H_Xi
        assert H_UOJ == H_Xi
        H_cond_O = H_UO - H_O
        H_cond_OJ = H_UOJ - H_OJ
        assert H_cond_O == H_Xi - H_O
        assert H_cond_OJ == H_Xi - H_OJ
        H_J_given_O = H_OJ - H_O
        assert H_cond_O == H_cond_OJ + H_J_given_O

        ElogL = LogExpr.zero()
        Elog_nJ1 = LogExpr.zero()
        nJ1 = Counter()
        for A in self.lines:
            z = proj(self.r, A)
            ds = self.deg_s[proj(self.s, A)]
            nJ1[(z, floor_log2(ds))] += 1
        for key, ws in cells.items():
            cell_mass = F(sum(w.weight for w in ws), self.DEN)
            ElogL = ElogL + LogExpr.log_int(len(ws)).scale(cell_mass)
        for w in self.walks:
            n = nJ1[(w.z, w.j[0])]
            Elog_nJ1 = Elog_nJ1 + LogExpr.log_int(n).scale(self.mass(w))
        E_DJ = ElogL - H_cond_OJ
        E_loss = Elog_nJ1 - ElogL
        I_A_WJv = Elog_nJ1 - H_cond_OJ
        assert E_loss == I_A_WJv - E_DJ
        # In natural logs the full-J counting sandwich is
        # ElogL-2 ln2 <= H(Xi|O) <= ElogL+H(J|O).
        # The signs are certified by rational interval enclosures; exact zero
        # is detected from prime-log coefficients without numerical evaluation.
        two_bits_nats = LogExpr.log_int(2).scale(2)
        E_DJ_sign = E_DJ.sign(max_terms=256)
        H_J_sign = H_J_given_O.sign(max_terms=256)
        within_bin_sign = (two_bits_nats - E_DJ).sign(max_terms=256)
        counting_lower_sign = (H_cond_O - ElogL + two_bits_nats).sign(max_terms=256)
        assert E_DJ_sign in (0, 1)
        assert H_J_sign in (0, 1)
        assert within_bin_sign == 1
        assert counting_lower_sign == 1

        H_Z = self.entropy(lambda w: w.z)
        H_W = self.entropy(lambda w: w.w)
        H_Y = self.entropy(lambda w: w.y)
        H_ZW = self.entropy(lambda w: (w.z, w.w))
        H_U = self.entropy(lambda w: w.u)
        H_A = self.entropy(lambda w: w.a)
        H_D = self.entropy(lambda w: w.d)
        H_UD = self.entropy(lambda w: (w.u, w.d))
        H_UW = self.entropy(lambda w: (w.u, w.w))
        H_ZU = self.entropy(lambda w: (w.z, w.u))
        H_ZUW = self.entropy(lambda w: (w.z, w.u, w.w))
        H_ZUY = self.entropy(lambda w: (w.z, w.u, w.y))
        assert H_ZU == H_A
        assert H_ZUY == H_Xi
        K = H_Z + H_W - H_ZW
        a_cond = H_UD - H_U
        I_UW = H_U + H_W - H_UW
        J_info = I_UW - K
        assert J_info + K == H_W - a_cond
        I_ZY = H_Z + H_Y - self.entropy(lambda w: (w.z, w.y))
        assert I_ZY == K + H_Y - H_W
        I_ZU_W = H_ZW + H_UW - H_ZUW - H_W
        assert I_ZU_W == H_Z + H_U - H_A - K
        I_AY_Z = H_A - H_Z - H_cond_O

        # A,B,C are exactly uniform under the genuine sampler.
        for index in (0, 1, 2):
            dist = self.distribution(lambda w, index=index: w.triple[index])
            assert len(dist) == self.N
            assert all(F(n, self.DEN) == F(1, self.N) for n in dist.values())

        multi_bin = [(o, {w.j for w in ws}) for o, ws in groups.items()
                     if len({w.j for w in ws}) > 1]
        mixed_product = [(o, ws) for o, ws in groups.items()
                         if len({w.degree_product for w in ws}) > 1]
        checks = {
            "walk_mass_sum_one": sum(w.weight for w in self.walks) == self.DEN,
            "ABC_uniform": True,
            "T_equals_min_degree_product_formula": T == T_min_formula,
            "T2_le_EC_le_T": T * T <= EC <= T,
            "T_le_TJ_le_B2T": T <= TJ <= B * B * T,
            "quarter_EinvL_le_TJ_le_4EinvL": E_inv_L / 4 <= TJ <= 4 * E_inv_L,
            "full_J_posterior_bracket_open_quarter_four": True,
            "U_O_and_U_O_J_recover_walk": H_UO == H_Xi and H_UOJ == H_Xi,
            "full_J_loss_identity": E_loss == I_A_WJv - E_DJ,
            "conditioning_J_exact_chain_rule": H_cond_O == H_cond_OJ + H_J_given_O,
            "full_J_counting_sandwich_interval_signs": (
                E_DJ_sign in (0, 1) and H_J_sign in (0, 1)
                and within_bin_sign == 1 and counting_lower_sign == 1
            ),
            "J_plus_K_eq_HW_minus_HD_given_U": J_info + K == H_W - a_cond,
            "I_ZY_corrected": I_ZY == K + H_Y - H_W,
            "I_ZU_given_W_corrected": I_ZU_W == H_Z + H_U - H_A - K,
        }
        assert all(checks.values())

        def expr_json(e):
            return e.json()

        result = {
            "N": self.N, "DEN": self.DEN, "walks": len(self.walks),
            "outputs": len(groups), "full_J_cells": len(cells),
            "B": B, "max_output_fibre": max(map(len, groups.values())),
            "max_full_J_cell": max(map(len, cells.values())),
            "multi_bin_outputs": len(multi_bin),
            "nonuniform_full_J_cells": len(nonuniform_cells),
            "mixed_degree_product_outputs": len(mixed_product),
            "max_within_cell_weight_ratio": str(max_cell_weight_ratio),
            "T": str(T), "T_min_product_formula": str(T_min_formula),
            "T_max_product_formula_hostile": str(T_max_product_hostile),
            "TJ": str(TJ), "EC": str(EC), "E_inv_L": str(E_inv_L),
            "T2": str(T * T), "B2T": str(B * B * T),
            "H_walk": expr_json(H_Xi), "H_O": expr_json(H_O),
            "H_OJ": expr_json(H_OJ),
            "H_walk_given_O": expr_json(H_cond_O),
            "H_walk_given_OJ": expr_json(H_cond_OJ),
            "E_log_L": expr_json(ElogL),
            "E_DJ": expr_json(E_DJ),
            "counting_sandwich_interval_signs": {
                "E_DJ_nonnegative": E_DJ_sign,
                "H_J_given_O_nonnegative": H_J_sign,
                "two_bits_minus_E_DJ_positive": within_bin_sign,
                "counting_lower_bound_positive": counting_lower_sign,
            },
            "E_log_nJ1": expr_json(Elog_nJ1),
            "E_full_J_loss": expr_json(E_loss),
            "I_A_WJv_given_ZJs": expr_json(I_A_WJv),
            "I_A_Y_given_Z": expr_json(I_AY_Z),
            "H_Z": expr_json(H_Z), "H_W": expr_json(H_W),
            "H_Y": expr_json(H_Y), "H_Z_W": expr_json(H_ZW),
            "H_U": expr_json(H_U), "H_A": expr_json(H_A),
            "H_D": expr_json(H_D), "H_D_given_U": expr_json(a_cond),
            "K": expr_json(K), "J_info": expr_json(J_info),
            "I_UW": expr_json(I_UW), "I_ZY": expr_json(I_ZY),
            "I_ZU_given_W": expr_json(I_ZU_W),
            "H_J_given_O": expr_json(H_J_given_O),
            "checks": checks,
        }
        # Private witnesses are attached by witness_json, not serialized here.
        self._last_groups = groups
        self._last_cells = cells
        self._last_nonuniform = nonuniform_cells
        self._last_multi_bin = multi_bin
        self._last_mixed_product = mixed_product
        self._last_stats = result
        return result

    def witness_json(self) -> dict:
        assert hasattr(self, "_last_stats")
        out = {"nonuniform_full_J": [], "multi_bin_outputs": [],
               "mixed_degree_product_outputs": [], "outer_only_hostile": []}
        for key, ws in self._last_nonuniform[:3]:
            sw = sum(w.weight for w in ws)
            out["nonuniform_full_J"].append({
                "output_Z_Y_J": [json_vec(key[0]), json_vec(key[1]), list(key[2])],
                "L": len(ws), "cell_mass": str(F(sw, self.DEN)),
                "posterior_atoms": sorted({str(F(w.weight, sw)) for w in ws}),
                "walks": [self.walk_json(w) for w in ws],
            })
        for output, bins in self._last_multi_bin[:3]:
            ws = self._last_groups[output]
            out["multi_bin_outputs"].append({
                "output_Z_Y": [json_vec(output[0]), json_vec(output[1])],
                "bins": sorted([list(j) for j in bins]),
                "walks": [self.walk_json(w) for w in ws],
            })
        for output, ws in self._last_mixed_product[:3]:
            out["mixed_degree_product_outputs"].append({
                "output_Z_Y": [json_vec(output[0]), json_vec(output[1])],
                "degree_products": sorted({w.degree_product for w in ws}),
                "walks": [self.walk_json(w) for w in ws],
            })
        for bad in self.outer_only_hostile_pairs()[:3]:
            out["outer_only_hostile"].append({
                "A": self.line_json(bad["A"]), "C": self.line_json(bad["C"]),
                "output_Z_Y": [json_vec(bad["output"][0]), json_vec(bad["output"][1])],
                "missing_middle_UV": [json_vec(bad["missing_middle_UV"][0]),
                                       json_vec(bad["missing_middle_UV"][1])],
                "assigned_walk_mass": "0 (not a legal walk)",
            })
        return out


def six_line_graph() -> list[tuple[Vector, Vector]]:
    """Small genuine rational nonuniform-posterior control.

    This graph is independently re-derived in independent_check.py.  Its use
    here is as a hostile regression, not as a Sat(h) realization.
    """
    return scalar_lines([(-3, 0), (-3, 4), (-2, 1), (3, 2), (3, 3), (3, 5)])


def main():
    ch = Chain(six_line_graph(), s=0, v=1, u=2, c=1, r=3)
    report = {
        "engine_crosscheck": ch.crosscheck_engines(),
        "recoveries": ch.recovery_checks(second_slopes=(-1, F(1, 2))),
        "collisions": ch.collision_checks((3, -1, F(1, 2))),
        "stats": ch.stats(),
        "witnesses": ch.witness_json(),
    }
    print(json.dumps(report, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
