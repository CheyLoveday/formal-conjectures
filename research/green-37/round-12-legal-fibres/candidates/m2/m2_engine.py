#!/usr/bin/env python3
"""Exact rational engine for the Round-12 genuine three-line chain (m2).

Lines (a,d) with P_t(a,d)=a+t d, pairwise distinct directions d.
Chain: B uniform on G; A uniform in s-fibre of P_s(B); C uniform in v-fibre
of P_v(B), independent.  Exact walk mass 1/(N deg_s(U) deg_v(V)).
All graph data and probabilities are Fractions; entropy diagnostics are floats
unless a caller uses the high precision helpers.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from math import log2, log, lcm


class Chain:
    def __init__(self, lines, s, v, u, c, r):
        self.lines = [(Fraction(a), Fraction(d)) for a, d in lines]
        self.s, self.v, self.u, self.c, self.r = map(Fraction, (s, v, u, c, r))
        self.N = len(self.lines)
        assert self.N > 0
        assert len(set(d for _, d in self.lines)) == self.N, "directions distinct"
        assert self.s != self.v and self.u != self.s and self.r not in (self.s, self.u)
        assert self.c != 0

        def P(t, g):
            return g[0] + t * g[1]

        self.P = P
        self.deg_s = Counter(P(self.s, g) for g in self.lines)
        self.deg_v = Counter(P(self.v, g) for g in self.lines)
        self.fib_s = defaultdict(list)
        self.fib_v = defaultdict(list)
        for g in self.lines:
            self.fib_s[P(self.s, g)].append(g)
            self.fib_v[P(self.v, g)].append(g)
        self.lam = self.c * (self.r - self.s) / (self.r - self.u)
        assert self.lam != 0
        prods = [self.deg_s[P(self.s, g)] * self.deg_v[P(self.v, g)]
                 for g in self.lines]
        self.DEN = self.N * lcm(*prods)
        self.states = []
        for B in self.lines:
            U = P(self.s, B)
            V = P(self.v, B)
            w = self.DEN // (self.N * self.deg_s[U] * self.deg_v[V])
            for A in self.fib_s[U]:
                X = P(self.u, A)
                Z = P(self.r, A)
                for C in self.fib_v[V]:
                    D = C[1]
                    Y = X + self.c * D
                    W = U + self.lam * D
                    self.states.append(dict(A=A, B=B, C=C, U=U, V=V, D=D,
                                            X=X, Y=Y, Z=Z, W=W, w=w))
        assert sum(st['w'] for st in self.states) == self.DEN
        self.fibre_r = defaultdict(list)
        for A in self.lines:
            self.fibre_r[P(self.r, A)].append(A)

    # ---- exact distributions -------------------------------------------
    def dist(self, key):
        c = Counter()
        for st in self.states:
            c[key(st)] += st['w']
        return {k: Fraction(v, self.DEN) for k, v in c.items()}

    @staticmethod
    def H(dist, base2=True):
        f = log2 if base2 else log
        return -sum(float(p) * f(float(p)) for p in dist.values() if p > 0)

    def stats(self):
        pZ = self.dist(lambda st: st['Z'])
        pW = self.dist(lambda st: st['W'])
        pZW = self.dist(lambda st: (st['Z'], st['W']))
        pU = self.dist(lambda st: st['U'])
        pUW = self.dist(lambda st: (st['U'], st['W']))
        pUZ = self.dist(lambda st: (st['U'], st['Z']))
        HZ, HW, HZW, HU, HUW, HUZ = map(self.H, (pZ, pW, pZW, pU, pUW, pUZ))
        return dict(N=self.N, lN=log2(self.N), HZ=HZ, HW=HW, HZW=HZW,
                    K=HZ + HW - HZW, IUW=HU + HW - HUW,
                    IUZ=HU + HZ - HUZ, HU=HU,
                    nZ=len(pZ), nW=len(pW), nU=len(pU))

    # ---- exact T_r, T_r^(J), E[C] and hierarchy ------------------------
    def exact_Tr_quantities(self):
        groups = defaultdict(list)
        for idx, st in enumerate(self.states):
            groups[(st['Z'], st['Y'])].append(idx)
        # Correct minimum degree-product formula (m13 correction)
        T = Fraction(0)
        for o, idx in groups.items():
            best = min(self.deg_s[self.states[i]['U']] * self.deg_v[self.states[i]['V']]
                       for i in idx)
            T += Fraction(1, self.N * best)
        # same-J stratified
        TJ = Fraction(0)
        groupsJ = defaultdict(list)
        for idx, st in enumerate(self.states):
            j = (self.deg_s[st['U']].bit_length() - 1,
                 self.deg_v[st['V']].bit_length() - 1)
            groupsJ[(st['Z'], st['Y'], j)].append(idx)
        for _, idx in groupsJ.items():
            best = min(self.deg_s[self.states[i]['U']] * self.deg_v[self.states[i]['V']]
                       for i in idx)
            TJ += Fraction(1, self.N * best)
        # E[C_{O_r}] = sum_o p_o sum_walk pi_o^2
        EC = Fraction(0)
        for o, idx in groups.items():
            Z_o = sum(Fraction(self.states[i]['w'], self.DEN) for i in idx)
            if Z_o == 0:
                continue
            C_o = sum(Fraction(self.states[i]['w'], self.DEN) ** 2 for i in idx) / (Z_o ** 2)
            EC += Z_o * C_o
        # E[1/L_{O,J}] exact unweighted? standard distribution-weighted:
        E_invL = Fraction(0)
        for (z, y, j), idx in groupsJ.items():
            po = sum(Fraction(self.states[i]['w'], self.DEN) for i in idx)
            E_invL += po / len(idx)  # number of walks in same (o,J)
        return dict(T=T, TJ=TJ, EC=EC, E_invL=E_invL,
                    T4=E_invL / 4, T4hi=4 * E_invL)

    # ---- legal support / Lambda_u and exact likelihood ratios ----------
    def lambda_u_sets(self):
        # Lambda_u = {D = d(C): (U, P_v(C)) in E and U = P_s(B)}
        E = set((self.P(self.s, B), self.P(self.v, B)) for B in self.lines)
        Lam = defaultdict(set)
        for B in self.lines:
            U = self.P(self.s, B)
            V = self.P(self.v, B)
            for C in self.fib_v[V]:
                Lam[U].add(C[1])
        return E, Lam

    def exact_likelihood_ratios(self):
        """Return pU,pW,pUW and r_w(u) exactly on all U-pencils."""
        pU = self.dist(lambda st: st['U'])
        pW = self.dist(lambda st: st['W'])
        pUW = self.dist(lambda st: (st['U'], st['W']))
        Us = sorted(self.fib_s.keys())
        Ws = sorted(pW.keys())
        r = {}
        for w in Ws:
            pw = pW[w]
            r[w] = {}
            for u in Us:
                pu = pU[u]
                prob = pUW.get((u, w), Fraction(0))
                r[w][u] = prob / (pu * pw) if pu * pw != 0 else Fraction(0)
        return pU, pW, pUW, r

    def exact_balance_deviation(self):
        """Exact P^*(r_w-1)(z) for every occurring w and every Z-row."""
        cols = sorted(self.fib_s.keys())
        rows = sorted(self.fibre_r.keys())
        pU, pW, pUW, r = self.exact_likelihood_ratios()
        out = {}
        for w in pW:
            rowavg = {}
            for z in rows:
                nz = len(self.fibre_r[z])
                s = Fraction(0)
                for A in self.fibre_r[z]:
                    u = self.P(self.s, A)
                    s += r[w][u] - 1
                rowavg[z] = s / nz
            out[w] = rowavg
        return out
