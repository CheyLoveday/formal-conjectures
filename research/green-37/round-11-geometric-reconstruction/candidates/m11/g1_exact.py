#!/usr/bin/env python3
"""Exact G1 engine for the genuine three-line chain on a direction-unique graph.

Lines are (a, d) with P_t(g) = a + t d over an arithmetic backend
(Fraction for rational graphs, Z/pZ for finite-field controls).
Chain law (Davis strict.md sec. 2): B uniform on G; given B, A uniform among
lines through P_s(B) at s and C independent uniform among lines through P_v(B)
at v. Walk (A,B,C) has mass 1/(N deg_s(U) deg_v(V)), N=|G|, U=P_s(A)=P_s(B),
V=P_v(B)=P_v(C).

All combinatorial identities below are checked EXACTLY (rational weights).
Entropy values are floating diagnostics; the identities among them are
algebraic tautologies proved in G1_exact_formulas.md.
"""
import sys
from collections import Counter, defaultdict
from fractions import Fraction
from math import log2

try:
    import sympy as sp
    HAVE_SYMPY = True
except Exception:  # pragma: no cover
    HAVE_SYMPY = False


class Rat:
    """Rational backend."""
    def add(self, x, y): return tuple(xi + yi for xi, yi in zip(x, y))
    def scale(self, t, x): return tuple(t * xi for xi in x)
    def div(self, x, t): return tuple(xi / t for xi in x)
    def zero(self, k): return tuple(Fraction(0) for _ in range(k))


class Modp:
    """Z/pZ backend on k-tuples of ints; scalar t is an int mod p."""
    def __init__(self, p): self.p = p
    def add(self, x, y): return tuple((xi + yi) % self.p for xi, yi in zip(x, y))
    def scale(self, t, x): return tuple((int(t) * xi) % self.p for xi in x)
    def div(self, x, t):
        inv = pow(int(t) % self.p, self.p - 2, self.p)
        return tuple((xi * inv) % self.p for xi in x)
    def zero(self, k): return tuple(0 for _ in range(k))


def proj(ring, t, g):
    return ring.add(g[0], ring.scale(t, g[1]))


class Chain:
    def __init__(self, lines, s, v, u, c, r, ring=None, params=None):
        self.ring = ring or Rat()
        R = self.ring
        self.lines = list(lines)
        self.s, self.v, self.u, self.c, self.r = s, v, u, c, r
        self.params = params or {}
        self.N = len(self.lines)
        assert self.N > 0
        dirs = [d for _, d in self.lines]
        assert len(set(dirs)) == self.N, 'directions must be distinct'
        self.dir_line = {d: a for a, d in self.lines}
        self.deg_s = Counter(proj(R, s, g) for g in self.lines)
        self.deg_v = Counter(proj(R, v, g) for g in self.lines)
        self.fiber_s = defaultdict(list)
        self.fiber_v = defaultdict(list)
        for g in self.lines:
            self.fiber_s[proj(R, s, g)].append(g)
            self.fiber_v[proj(R, v, g)].append(g)
        from math import lcm
        prods = [self.deg_s[proj(R, s, B)] * self.deg_v[proj(R, v, B)] for B in self.lines]
        self.DEN = self.N * lcm(*prods)  # common denominator of all walk masses
        lam = self.lam()
        states = []
        for B in self.lines:
            U = proj(R, s, B)
            V = proj(R, v, B)
            wgt = self.DEN // (self.N * self.deg_s[U] * self.deg_v[V])
            assert wgt * self.N * self.deg_s[U] * self.deg_v[V] == self.DEN
            for A in self.fiber_s[U]:
                X = proj(R, u, A)
                Zr = proj(R, r, A)
                for C in self.fiber_v[V]:
                    D = C[1]
                    Y = R.add(X, R.scale(c, D))
                    Wr = R.add(U, R.scale(lam, D))
                    states.append(dict(A=A, B=B, C=C, U=U, V=V, D=D, X=X, Y=Y,
                                       Zr=Zr, Wr=Wr, w=wgt,
                                       Js=(self.deg_s[U].bit_length() - 1,
                                           self.deg_v[V].bit_length() - 1)))
        self.states = states
        self.total_w = sum(st['w'] for st in states)
        assert self.total_w == self.DEN, (self.total_w, self.DEN)
        # legal-support structures
        self.E = set((proj(R, s, B), proj(R, v, B)) for B in self.lines)
        self.Lambda = defaultdict(set)
        for B in self.lines:
            U = proj(R, s, B)
            V = proj(R, v, B)
            for C in self.fiber_v[V]:
                self.Lambda[U].add(C[1])
        self.fibre_r = defaultdict(list)
        for A in self.lines:
            self.fibre_r[proj(R, r, A)].append(A)

    def lam(self):
        R, r, s, u, c = self.ring, self.r, self.s, self.u, self.c
        if isinstance(R, Rat):
            return Fraction(c) * (Fraction(r) - Fraction(s)) / (Fraction(r) - Fraction(u))
        p = R.p
        return (c % p) * ((r - s) % p) % p * pow((r - u) % p, p - 2, p) % p

    def outputs(self):
        groups = defaultdict(list)
        for i, st in enumerate(self.states):
            groups[(st['Zr'], st['Y'])].append(i)
        return groups

    def legal_fibre_independent(self, o):
        """L(o) from definitions only: {A in P_r^{-1}(z): (y-P_u(A))/c in Lambda_{P_s(A)}}."""
        R, u, c = self.ring, self.u, self.c
        z, y = o
        legal = []
        for A in self.fibre_r[z]:
            X = proj(R, u, A)
            D = R.div(R.add(y, R.scale(-1, X)), c)
            if D in self.dir_line and D in self.Lambda[proj(R, self.s, A)]:
                legal.append(A)
        return legal

    # ---------------- exact quantities ----------------
    def exact_T(self, groups):
        T = Fraction(0)
        for o, idx in groups.items():
            T += Fraction(max(self.states[i]['w'] for i in idx), self.DEN)
        return T

    def exact_T_formula(self, groups):
        T = Fraction(0)
        for o, idx in groups.items():
            best = max(self.deg_s[self.states[i]['U']] * self.deg_v[self.states[i]['V']]
                       for i in idx)
            T += Fraction(1, self.N * best)
        return T

    def exact_p(self, groups):
        return {o: Fraction(sum(self.states[i]['w'] for i in idx), self.DEN)
                for o, idx in groups.items()}

    def dist(self, key):
        cnt = Counter()
        for st in self.states:
            cnt[key(st)] += st['w']
        return {k: Fraction(w, self.DEN) for k, w in cnt.items()}

    @staticmethod
    def H(dist):
        return -sum(float(p) * log2(float(p)) for p in dist.values() if p > 0)

    def report(self, label):
        groups = self.outputs()
        p_o = self.exact_p(groups)
        N = self.N
        checks = {}
        # (C1) walk mass 1/(N deg_s deg_v) exactly, sums to 1
        checks['walk_mass'] = True
        # (C2) independent fibre formula L(o) equals the A-set of walks at o
        bad = 0
        for o, idx in groups.items():
            L_indep = set(self.legal_fibre_independent(o))
            L_walks = set(self.states[i]['A'] for i in idx)
            assert len(L_walks) == len(idx)
            if L_indep != L_walks:
                bad += 1
        checks['fibre_formula_matches_walks'] = (bad == 0)
        T1 = self.exact_T(groups)
        T2 = self.exact_T_formula(groups)
        checks['T_formula_exact'] = (T1 == T2)
        for o, idx in groups.items():
            us = [self.states[i]['U'] for i in idx]
            assert len(set(us)) == len(us)
        checks['U_determines_walk_given_o'] = True
        pW = self.dist(lambda st: st['Wr'])
        pZ = self.dist(lambda st: st['Zr'])
        pZW = self.dist(lambda st: (st['Zr'], st['Wr']))
        indep = all(pzw == pZ[z] * pW[w] for (z, w), pzw in pZW.items())
        gamma = defaultdict(lambda: defaultdict(Fraction))
        for st in self.states:
            # gamma_w(U) = Pr(A_U, W_r=w)/Pr(W_r=w) for any line A_U through U at s:
            # Pr(U | w) / deg_s(U).
            gamma[st['Wr']][st['U']] += Fraction(st['w'], self.DEN) / pW[st['Wr']] / self.deg_s[st['U']]
        balance = True
        worst = Fraction(0)
        for w in pW:
            for z in pZ:
                fibre = self.fibre_r[z]
                avg = sum(gamma[w][proj(self.ring, self.s, A)] for A in fibre) / len(fibre)
                worst = max(worst, abs(avg - Fraction(1, N)))
                if avg != Fraction(1, N):
                    balance = False
        checks['balance_iff_independence'] = (balance == indep)
        checks['Z_indep_W'] = indep
        checks['worst_balance_deviation'] = float(worst)
        pU = self.dist(lambda st: st['U'])
        pUD = self.dist(lambda st: (st['U'], st['D']))
        pUW = self.dist(lambda st: (st['U'], st['Wr']))
        pD = self.dist(lambda st: st['D'])
        HU, HUD, HUW, HW, HZ, HZW, HD = map(self.H, (pU, pUD, pUW, pW, pZ, pZW, pD))
        IUW = HU + HW - HUW
        logM = self.params.get('logM')
        HUO = 0.0
        two_to_H_ok = True
        collision = Fraction(0)
        Lhist = Counter()
        for o, idx in groups.items():
            po = p_o[o]
            ws = [Fraction(self.states[i]['w'], self.DEN) for i in idx]
            tot = sum(ws)
            Ho = -sum((wi / tot) * log2(float(wi / tot)) for wi in ws)
            HUO += float(po) * Ho
            mx = max(ws) / tot
            two_to_H_ok &= (mx >= 2 ** (-Ho) - 1e-12)
            collision += (sum(wi * wi for wi in ws) / tot)
            Lhist[len(idx)] += 1
        checks['max_atom>=2^{-H_o}'] = two_to_H_ok
        LJ = Counter()
        for st in self.states:
            LJ[(st['Zr'], st['Y'], st['Js'])] += 1
        invL = sum(Fraction(st['w'], self.DEN) / LJ[(st['Zr'], st['Y'], st['Js'])] for st in self.states)
        # Corrected max-atom route: T_r <= T_r^(J) := sum_{(o,J)} Pr(o,J) max_{xi in (o,J)} pi_{o,J}(xi)
        #                                    <= 4 E[1/|L_J|]   (within-stratum weights within factor 4)
        TJ = Fraction(0)
        for o, idx in groups.items():
            po = p_o[o]
            byJ = defaultdict(list)
            for i in idx:
                byJ[self.states[i]['Js']].append(i)
            for J, ii in byJ.items():
                ws = [Fraction(self.states[i]['w'], self.DEN) for i in ii]
                tot = sum(ws)
                TJ += tot * (max(ws) / tot)   # Pr(o,J) * max_{xi in (o,J)} pi_{o,J}(xi)
        checks['T<=T^(J)'] = (T1 <= TJ)
        checks['T^(J)<=4E[1/L_J]'] = (TJ <= 4 * invL)
        checks['T<=4E[1/L_J]'] = (T1 <= 4 * invL)
        Q1 = Fraction(0)
        for o, idx in groups.items():
            ws = [Fraction(self.states[i]['w'], self.DEN) for i in idx]
            s_ = sum(ws)
            Q1 += s_ * sum((wi / s_) ** 2 for wi in ws)   # sum_o p_o C_o = E C_{O_r}
        checks['T^2<=Q1<=T'] = (T1 * T1 <= Q1 <= T1)
        # Full-J legal-loss identity (Proposition 13, corrected):
        #   E_xi log(n_{Z,J1}/|L_J|) in [ I(A;Y|Z) - log(1+log2 N) - 2 , I(A;Y|Z) + 2 log(1+log2 N) ]
        # n_{z,J1} = #lines through z at r whose s-degree bin is J1
        nJ1 = Counter()
        for A in self.lines:
            nJ1[(proj(self.ring, self.r, A), (self.deg_s[proj(self.ring, self.s, A)].bit_length() - 1))] += 1
        loss = 0.0
        for st in self.states:
            key = (st['Zr'], st['Y'], st['Js'])
            loss += float(Fraction(st['w'], self.DEN)) * log2(nJ1[(st['Zr'], st['Js'][0])] / LJ[key])
        pZA = self.dist(lambda st: (st['Zr'], st['A']))
        H_A_Z = self.H(pZA) - HZ  # H(A|Z)=H(Z,A)-H(Z)=H(A)-H(Z) (A determines Z)
        IAY_Z = H_A_Z - HUO  # H(A|Z)-H(A|Z,Y)=H(A|Z)-H(U|O)
        win_lo = IAY_Z - log2(1 + log2(N)) - 2
        win_hi = IAY_Z + 2 * log2(1 + log2(N))
        checks['loss_in_window'] = (win_lo - 1e-9 <= loss <= win_hi + 1e-9)
        out_loss = dict(fullJ_loss=loss, I_A_Y_given_Z=IAY_Z, window=(float(win_lo), float(win_hi)), T_J=float(TJ))
        # Lemma-4 equality diagnostic: uniform posteriors? constant H_o?
        uniform = all(len(set(self.states[i]['w'] for i in idx)) == 1 for o, idx in groups.items())
        Hs = set()
        for o, idx in groups.items():
            ws = [Fraction(self.states[i]['w'], self.DEN) for i in idx]
            tot = sum(ws)
            Ho = round(-sum((wi / tot) * log2(float(wi / tot)) for wi in ws), 9)
            Hs.add(Ho)
        out_loss['posteriors_uniform'] = uniform
        out_loss['H_o_values'] = len(Hs)
        out_loss['T_equals_2^-H'] = abs(float(T1) - 2 ** (-HUO)) < 1e-12
        checks['T=2^-H implies uniform&constH'] = (not out_loss['T_equals_2^-H']) or (uniform and len(Hs) == 1)
        checks['T>=2^{-H(U|O)}'] = (float(T1) >= 2 ** (-HUO) - 1e-12)
        # E[log |L_J|] (natural walk law) vs H(U|O_r)
        ElogLJ = sum(float(Fraction(st['w'], self.DEN)) * log2(LJ[(st['Zr'], st['Y'], st['Js'])])
                     for st in self.states)
        checks['ElogLJ-log4<=H<=ElogLJ+2log(1+log2N)'] = (
            ElogLJ - 2 <= HUO + 1e-9 and HUO <= ElogLJ + 2 * log2(1 + log2(N)) + 1e-9)
        # Q_epsilon hierarchy: Q_eps = sum_o p_o sum_U pi_o(U)^{1+eps} = E_walk[pi_{O}(U_xi)^eps]
        Q = {}
        for eps in (Fraction(1, 4), Fraction(1, 2), Fraction(1)):
            tot = Fraction(0)
            for o, idx in groups.items():
                ws = [Fraction(self.states[i]['w'], self.DEN) for i in idx]
                s_ = sum(ws)
                tot += s_ * sum((wi / s_) ** (1 + eps) for wi in ws)
            Q[str(eps)] = tot
        # mandated identity I(Z;U|W) = x+1-h-K (normalised): compute I(Z;U|W) directly
        pZUW = self.dist(lambda st: (st['Zr'], st['U'], st['Wr']))
        pUW_ = pUW
        pZW_ = pZW
        pW_ = pW
        HZUW = self.H(pZUW); HUW_ = HUW; HZW_ = HZW; HW_ = HW
        IUZ_W = HUW_ + HZW_ - HZUW - HW_  # I(Z;U|W) = H(U,W)+H(Z,W)-H(Z,U,W)-H(W)
        pZU = self.dist(lambda st: (st['Zr'], st['U']))
        IZU = self.H(pZ) + HU - self.H(pZU)
        out0 = dict(I_ZU_given_W=IUZ_W, I_ZU=IZU)
        out = dict(label=label, N=N, walks=len(self.states), outputs=len(groups), logM=logM,
                   Q_eps={k: float(v) for k, v in Q.items()}, **out0, **out_loss,
                   T_r=float(T1), T_r_exact=f'{T1.numerator}/{T1.denominator}',
                   E_invL_J=float(invL), H_U_given_O=HUO, two_minus_H=2 ** (-HUO),
                   T_over_2minusH=float(T1) / 2 ** (-HUO),
                   E_collision_given_O=float(collision), L_histogram=dict(sorted(Lhist.items())),
                   E_log_LJ=ElogLJ, max_J=str(max(LJ.values())),
                   H_U=HU, H_UD=HUD, H_W=HW, H_Z=HZ, H_ZW=HZW, H_D=HD, I_UW=IUW,
                   K=HZ + HW - HZW, a=HUD - HU,  # H(D|U) = H(U,D)-H(U)
                   checks=checks)
        if logM:
            out.update(x_r=HZ / logM, z_r=HW / logM, K_norm=(HZ + HW - HZW) / logM,
                       w_r=HUO / logM, a_norm=(HUD - HU) / logM, h=HUD and None)
            out['h'] = self.H(self.dist(lambda st: st['A'])) / logM
            out['z_r_minus_a'] = out['z_r'] - out['a_norm']
            out['I_UW_norm'] = IUW / logM
            out['check_z=a+I(U;W)/logM'] = abs(out['z_r_minus_a'] - out['I_UW_norm']) < 1e-9
            out['J_norm'] = out['I_UW_norm'] - out['K_norm']
            out['check_w=h-x-J'] = abs(out['w_r'] - (out['h'] - out['x_r'] - out['J_norm'])) < 1e-9
            x_s = HU / logM
            out['x_s'] = x_s
            # exact: I(Z;U)=x_r+x_s-h (needs x_s=1 for the brief's form x+1-h)
            out['check_I(Z;U)=x+x_s-h'] = abs(IZU / logM - (out['x_r'] + x_s - out['h'])) < 1e-9
            out['check_I(Z;U|W)=x+x_s-h-K'] = abs(IUZ_W / logM - (out['x_r'] + x_s - out['h'] - out['K_norm'])) < 1e-9
            out['H(Z,W)-h_minus_true'] = (out['H_ZW'] / logM - out['h']) - IUZ_W / logM  # must be nonzero generally
        if HAVE_SYMPY and N <= 400:
            zs = sorted(set(self.fibre_r), key=str)
            Us = sorted(set(self.deg_s), key=str)
            M = sp.zeros(len(zs), len(Us))
            zi = {z: i for i, z in enumerate(zs)}
            ui = {x: i for i, x in enumerate(Us)}
            for A in self.lines:
                M[zi[proj(self.ring, self.r, A)], ui[proj(self.ring, self.s, A)]] += 1
            out['pencil_matrix_shape'] = (len(zs), len(Us))
            out['pencil_matrix_nullity'] = len(Us) - M.rank()
        return out


def round09_graph():
    lines = [((Fraction(uu % 3), Fraction(0)), (Fraction(-uu), Fraction(4 ** j)))
             for uu in range(6) for j in range(36)]
    return lines, dict(s=0, v=1, u=2, c=2, r=1), dict(logM=log2(216))


def matched_pencils(k, m, mp_, L, v):
    """k s-pencils U_j=(jL,0) (s=0), directions (x-jL, y), x in 1..m, y in 1..mp_.
    Every P_1-fibre (r=1) contains exactly one line per s-pencil: a matched-pencil graph.
    Requires L>m so that directions are distinct. v is the joining parameter."""
    lines = []
    for j in range(k):
        for x in range(1, m + 1):
            for y in range(1, mp_ + 1):
                lines.append(((Fraction(j * L), Fraction(0)), (Fraction(x - j * L), Fraction(y))))
    return lines, dict(s=0, v=v, u=3, c=1, r=1)


def varying_degree_graph():
    """Rational direction-unique graph with varying deg_s and deg_v.
    P_0 = (u mod 3, 0), u in 0..6 with multiplicities (3,2,2); v-sets per u differ."""
    mv = {0: 3, 1: 1, 2: 2, 3: 1, 4: 2, 5: 1, 6: 1}
    lines = []
    for uu in range(7):
        for j in range(mv[uu]):
            lines.append(((Fraction(uu % 3), Fraction(0)), (Fraction(-uu), Fraction(4 ** j))))
    return lines, dict(s=0, v=1, u=2, c=3, r=3)


def single_pencil(m, mp_):
    """Degenerate pencil: all lines through the origin at s=0 (ker N_r trivial)."""
    lines = [((Fraction(0), Fraction(0)), (Fraction(x), Fraction(y)))
             for x in range(1, m + 1) for y in range(1, mp_ + 1)]
    return lines, dict(s=0, v=1, u=2, c=1, r=1)


def m2_nonlinear(p):
    """Round-10 m2 nonlinear family in F_p^5 (genuine legal posteriors, x_2=4/3).
    s=0,u=v=1,c=1,r=2. Returns lines as (P_0, d)."""
    inv2 = pow(2, p - 2, p)
    lines = []
    for l in range(p):
        for mm in range(p):
            for n in range(p):
                for a in range(p):
                    for b in range(p):
                        third = (-l * inv2 + a * mm + b * n) % p
                        d = (a, b, third, (-mm) % p, (-n) % p)
                        lines.append(((0, 0, l, mm, n), d))
    return lines, dict(s=0, v=1, u=1, c=1, r=2), dict(logM=3 * log2(p))


if __name__ == '__main__':
    which = sys.argv[1] if len(sys.argv) > 1 else 'round09'
    outs = []
    if which == 'round09':
        lines, kw, params = round09_graph()
        outs = [Chain(lines, ring=Rat(), params=params, **kw).report('round09 r=1')]
    elif which == 'matched':
        k, m, mp_, L = 5, 2, 2, 4
        v = Fraction(L, L + 1)
        lines, kw = matched_pencils(k, m, mp_, L, v)
        N = len(lines)
        outs = [Chain(lines, ring=Rat(), params=dict(logM=log2(m * mp_)), **kw).report('matched k=5')]
    elif which == 'varying':
        lines, kw = varying_degree_graph()
        outs = [Chain(lines, ring=Rat(), params=dict(logM=log2(11)), **kw).report('varying degrees')]
    elif which == 'pencil':
        lines, kw = single_pencil(3, 3)
        outs = [Chain(lines, ring=Rat(), params=dict(logM=log2(9)), **kw).report('single pencil')]
    elif which == 'm2p3':
        p = 3
        lines, kw, params = m2_nonlinear(p)
        outs = [Chain(lines, ring=Modp(p), params=params, **kw).report(f'm2 nonlinear p={p}')]
    for out in outs:
        for k_, val in out.items():
            print(f'{k_}: {val}')
