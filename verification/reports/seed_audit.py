"""A343099 seed audit (swarm smx1yknwj / m2 / d6).

Checks, for squarefree d = 3 mod 8:
  (1) d = 2a^2 + b^2  <=>  every prime divisor of d is 1 or 3 mod 8,
  (2) Bad d (no three distinct odd squares) => d = 2a^2 + b^2  (PT1, Lean-checked),
  (3) the squarefree bad cores up to N are exactly A343099.cores,
  (4) no Bad d has a prime factor 5 or 7 mod 8 (Lean: support_of_bad).
"""
import numpy as np
from sympy import factorint

N = int(__import__("os").environ.get("SEED_AUDIT_N", 2000000))

# ---------- three distinct odd squares ----------
odds = np.arange(1, int(N ** 0.5) + 1, 2, dtype=np.int64)
sq = odds * odds
rep = np.zeros(N + 1, dtype=bool)
pairs = np.zeros(0, dtype=np.int64)
for k in range(2, len(sq)):
    newpairs = sq[:k - 1] + sq[k - 1]
    pairs = np.concatenate([pairs, newpairs])
    pairs = pairs[pairs <= N - sq[k]]
    rep[pairs + sq[k]] = True


def squarefree(n):
    return all(e == 1 for e in factorint(n).values())


def has_seed(d):
    for a in range(int((d // 2) ** 0.5) + 1):
        r = d - 2 * a * a
        if r < 0:
            break
        b = int(r ** 0.5)
        if b * b == r:
            return True
    return False


cores = [3, 11, 19, 43, 51, 67, 123, 163, 187, 267, 627]

bad_sf, seed_no, mism = [], [], []
support_violation, seed_violation = [], []
checked = 0
for d in range(3, N + 1, 8):
    if not squarefree(d):
        continue
    checked += 1
    factors = list(factorint(d))
    prime_ok = all(p % 8 in (1, 3) for p in factors)
    seed = has_seed(d)
    bad = not rep[d]
    if seed != prime_ok:
        mism.append((d, factors, seed, prime_ok))
    if bad:
        bad_sf.append(d)
        if any(p % 8 in (5, 7) for p in factors):
            support_violation.append((d, factors))
        if not seed:
            seed_violation.append(d)
    if seed and not bad:
        seed_no.append(d)

bad_all = [d for d in range(3, N + 1, 8) if not rep[d]]

print(f"N = {N}")
print(f"squarefree d = 3 mod 8 checked: {checked}")
print(f"seed <=> all prime factors in {{1,3}} mod 8 : mismatches = {len(mism)}")
if mism[:5]:
    print("  first mismatches:", mism[:5])
print(f"Bad squarefree d: {len(bad_sf)} -> {bad_sf}")
print(f"equals A343099.cores: {bad_sf == cores}")
print(f"Bad squarefree d with a prime factor 5/7 mod 8: {support_violation}")
print(f"Bad squarefree d without a seed: {seed_violation}")
print(f"seed but not Bad (count): {len(seed_no)}   first few: {seed_no[:12]}")
print(f"Bad (all, incl. non-squarefree): {len(bad_all)} -> {bad_all[:40]}")
