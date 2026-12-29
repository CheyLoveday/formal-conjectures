#!/usr/bin/env python3
"""Exact collision/projection oracle for the Green-37 genuine sampled chain.

Everything is exact:
  * lines are (a,d) in Q^m with pairwise distinct directions d (direction uniqueness);
    controls use m=1 or m=2 with integer coordinates (embedded as Fraction);
  * probabilities are rational and represented by integer weights over a common
    denominator D;
  * entropies are represented exactly as Q-linear combinations of log2(p) over
    primes p (unique factorisation makes equality and linear identities decidable;
    log2(p) for distinct primes are Q-linearly independent).

Source definitions (round-11 statement / Davis strict.md, P_t(a,d)=a+t*d):
  G finite direction-unique graph; B uniform on G;
  A uniform on the P_s-fiber of B; C uniform on the P_v-fiber of B; independent;
  U=P_s(A)=P_s(B); V=P_v(B)=P_v(C); D=d(C); X=P_u(A); Y=X+c*D;
  Z_rho=P_rho(A); W_rho=U+lambda_rho*D, lambda_rho=c(rho-s)/(rho-u);
  O_rho=(Z_rho,Y).  Valid rho: rho != s; W_rho needs rho != u.
"""
from __future__ import annotations

from collections import defaultdict
from fractions import Fraction
from math import gcd, log2
import sympy


# --------------------------------------------------------------------------
# exact logarithm vectors
# --------------------------------------------------------------------------
class LogVec:
    """Q-linear combination sum_p c_p * log2(p), p prime (exact)."""

    __slots__ = ("c",)

    def __init__(self, c=None):
        d = {}
        if c:
            for p, v in c.items():
                v = Fraction(v)
                if v:
                    d[int(p)] = v
        self.c = d

    @staticmethod
    def zero():
        return LogVec()

    def __add__(self, other):
        out = dict(self.c)
        for p, v in other.c.items():
            out[p] = out.get(p, Fraction(0)) + v
        return LogVec(out)

    def __sub__(self, other):
        out = dict(self.c)
        for p, v in other.c.items():
            out[p] = out.get(p, Fraction(0)) - v
        return LogVec(out)

    def __neg__(self):
        return LogVec({p: -v for p, v in self.c.items()})

    def scale(self, q):
        q = Fraction(q)
        return LogVec({p: v * q for p, v in self.c.items()})

    def is_zero(self) -> bool:
        return not self.c

    def __eq__(self, other):
        return isinstance(other, LogVec) and self.c == other.c

    def __hash__(self):
        return hash(tuple(sorted(self.c.items())))

    def approx(self) -> float:
        return sum(float(v) * log2(p) for p, v in self.c.items())

    def __repr__(self):
        if not self.c:
            return "0"
        return " + ".join(f"({v})*log2({p})" for p, v in sorted(self.c.items()))


_FACTOR_CACHE = {}


def int_logvec(n: int) -> LogVec:
    """log2(n) as a LogVec for positive integer n."""
    n = int(n)
    if n <= 0:
        raise ValueError("n must be positive")
    c = _FACTOR_CACHE.get(n)
    if c is None:
        c = LogVec(sympy.factorint(n))
        _FACTOR_CACHE[n] = c
    return c


def entropy_weights(weights: dict, total: int) -> LogVec:
    """Exact entropy (base 2) of integer weights over denominator `total`."""
    assert total > 0
    h = int_logvec(total)
    acc = LogVec()
    for w in weights.values():
        if w:
            acc = acc + int_logvec(w).scale(Fraction(w, total))
    return h - acc


# --------------------------------------------------------------------------
# affine line graph over Q^m
# --------------------------------------------------------------------------
def vadd(x, y):
    return tuple(a + b for a, b in zip(x, y))


def vsub(x, y):
    return tuple(a - b for a, b in zip(x, y))


def vmul(t, x):
    t = Fraction(t)
    return tuple(t * a for a in x)


def as_frac(x):
    if isinstance(x, Fraction):
        return x
    return Fraction(x)


def frac_tuple(t):
    return tuple(as_frac(a) for a in t)


class Graph:
    """Finite direction-unique rational line graph g=(a,d), P_t(g)=a+t*d."""

    def __init__(self, lines):
        raw = [(frac_tuple(a), frac_tuple(d)) for a, d in lines]
        self.lines = list(dict.fromkeys(raw))
        dirs = [d for _, d in self.lines]
        if len(set(dirs)) != len(dirs):
            raise ValueError("direction uniqueness violated")
        dims = {len(a) for a, _ in self.lines} | {len(d) for _, d in self.lines}
        if len(dims) != 1:
            raise ValueError("inconsistent ambient dimension")
        self.dim = dims.pop()
        self.N = len(self.lines)
        self.line_set = set(self.lines)
        self.dir_map = {d: g for g, d in ((g, g[1]) for g in self.lines)}

    def P(self, t, g):
        a, d = g
        return vadd(a, vmul(t, d))

    def direction(self, g):
        return g[1]

    def fibers(self, t):
        out = defaultdict(list)
        for g in self.lines:
            out[self.P(t, g)].append(g)
        return {v: tuple(ls) for v, ls in out.items()}

    def directions(self):
        return [d for _, d in self.lines]

    def line_of_direction(self, d):
        return self.dir_map.get(d)


class Chain:
    """Genuine sampled three-line chain on a finite direction-unique graph."""

    def __init__(self, graph: Graph, s, v, u, c):
        self.G = graph
        self.s = Fraction(s)
        self.v = Fraction(v)
        self.u = Fraction(u)
        self.c = Fraction(c)
        if self.s == self.v:
            raise ValueError("s must differ from v")
        if self.u == self.s:
            raise ValueError("u must differ from s")
        if self.c == 0:
            raise ValueError("c must be nonzero")
        self.fib_s = graph.fibers(self.s)
        self.fib_v = graph.fibers(self.v)
        self.deg_s = {val: len(ls) for val, ls in self.fib_s.items()}
        self.deg_v = {val: len(ls) for val, ls in self.fib_v.items()}
        self.rows = self._build_rows()
        self.D = self._common_denominator()
        for row in self.rows:
            row["w"] = self.D // (graph.N * self.deg_s[row["U"]] * self.deg_v[row["V"]])
        assert sum(r["w"] for r in self.rows) == self.D

    def _build_rows(self):
        rows = []
        for B in self.G.lines:
            U = self.G.P(self.s, B)
            V = self.G.P(self.v, B)
            for A in self.fib_s[U]:
                for C in self.fib_v[V]:
                    D = self.G.direction(C)
                    X = self.G.P(self.u, A)
                    Y = vadd(X, vmul(self.c, D))
                    rows.append({
                        "A": A, "B": B, "C": C,
                        "U": U, "V": V, "D": D,
                        "X": X, "Y": Y,
                    })
        return rows

    def _common_denominator(self):
        D = 1
        for r in self.rows:
            d = self.G.N * self.deg_s[r["U"]] * self.deg_v[r["V"]]
            D = D * d // gcd(D, d)
        return D

    # derived quantities -----------------------------------------------
    def lam(self, rho):
        rho = Fraction(rho)
        if rho == self.u:
            raise ValueError("lambda_u undefined")
        return self.c * (rho - self.s) / (rho - self.u)

    def alpha(self, rho):
        rho = Fraction(rho)
        return (self.u - self.s) / (rho - self.s)

    def beta(self, rho):
        rho = Fraction(rho)
        return (rho - self.u) / (rho - self.s)

    def Z(self, row, rho):
        return self.G.P(Fraction(rho), row["A"])

    def W(self, row, rho):
        return vadd(row["U"], vmul(self.lam(rho), row["D"]))

    def O(self, row, rho):
        return (self.Z(row, rho), row["Y"])

    def OU(self, row):
        return (self.Z(row, self.u), row["Y"])   # (X,Y)

    # distributions / entropies ---------------------------------------
    def dist(self, func):
        d = defaultdict(int)
        for r in self.rows:
            d[func(r)] += r["w"]
        return dict(d)

    def Hfun(self, func, total=None):
        total = self.D if total is None else total
        return entropy_weights(self.dist(func), total)

    def Htuple(self, funcs, total=None):
        total = self.D if total is None else total
        return self.Hfun(lambda r: tuple(f(r) for f in funcs), total)

    def I(self, f, g):
        return self.Hfun(f) + self.Hfun(g) - self.Htuple((f, g))

    def Icond(self, f, g, h):
        """I(f;g|h) = H(f,h)+H(g,h)-H(f,g,h)-H(h)."""
        return (self.Htuple((f, h)) + self.Htuple((g, h))
                - self.Htuple((f, g, h)) - self.Hfun(h))

    def Hcond(self, f, h):
        return self.Htuple((f, h)) - self.Hfun(h)

    # recovery checks ----------------------------------------------------
    def determines(self, funcs, target):
        """Check exact determinism: funcs tuple determines target on legal support."""
        seen = {}
        bad = []
        for i, r in enumerate(self.rows):
            key = tuple(f(r) for f in funcs)
            t = target(r)
            if key in seen:
                if seen[key][0] != t:
                    bad.append((key, seen[key][1], i))
                    if len(bad) >= 3:
                        break
            else:
                seen[key] = (t, i)
        return (len(bad) == 0), bad

    def inverse_formula_check(self, lhs, rhs):
        """Verify lhs(r) == rhs(r) (exact tuple equality) on every legal walk."""
        for i, r in enumerate(self.rows):
            if lhs(r) != rhs(r):
                return False, (i, lhs(r), rhs(r))
        return True, None

    def fiber_groups(self, keyfun):
        g = defaultdict(list)
        for i, r in enumerate(self.rows):
            g[keyfun(r)].append(i)
        return {k: tuple(v) for k, v in g.items() if len(v) > 1}

    def output_groups(self, rho):
        """Group legal walks by O_rho (or O_u=(X,Y) when rho==u), non-singletons."""
        if Fraction(rho) == self.u:
            return self.fiber_groups(lambda r: self.OU(r))
        return self.fiber_groups(lambda r: self.O(r, rho))

    def posterior_stats(self, groups):
        """Exact posterior stats for each output fiber (tuple of row indices)."""
        out = []
        for o, idxs in groups.items():
            tot = sum(self.rows[i]["w"] for i in idxs)
            weights = {i: Fraction(self.rows[i]["w"], tot) for i in idxs}
            coll = sum(p * p for p in weights.values())
            maxatom = max(weights.values())
            out.append({"o": o, "idxs": idxs, "total_w": tot,
                        "p_o": Fraction(tot, self.D),
                        "coll": coll, "maxatom": maxatom,
                        "weights": weights})
        return out
