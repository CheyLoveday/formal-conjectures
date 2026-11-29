"""Check the source proposition and exception set against both frozen inputs."""
from hashlib import sha1
from itertools import combinations
from math import isqrt
from pathlib import Path
import re


root = Path(__file__).resolve().parents[1]
record = (root / "sources/oeis-a343099.seq.txt").read_bytes()
registration = (root / "sources/registered-a343099.lean.txt").read_bytes()
audit = (root / "h3/StatementAudit.lean").read_text()


def git_blob(data):
    return sha1(f"blob {len(data)}\0".encode() + data).hexdigest()


def match_body(pattern, source):
    match = re.search(pattern, source, re.M | re.S)
    assert match is not None, pattern
    return match.group(1)


def normalize(source):
    return re.sub(r"\s+", "", source)


def definition(name, source):
    return match_body(rf"^def {name}\b[^\n]*?:=\s*(.*?)\n\n", source)


assert git_blob(record) == "07f6f1b470aa72e421c79fd69778e5a691ae220a"
assert git_blob(registration) == "6dfed3675af86c6d6841a2676fbc66831d2e4665"
raw_record = record.decode()
raw_registration = registration.decode()
oeis_exceptions = match_body(
    r"^%C A343099 Conjecture: contains all numbers == 3 \(mod 8\) except (.*?)\.", raw_record
)
registered_exceptions = definition("exceptions", raw_registration)
exception_tuple = tuple(map(int, re.findall(r"\d+", registered_exceptions)))
assert exception_tuple == tuple(map(int, oeis_exceptions.split(", ")))
assert len(exception_tuple) == len(set(exception_tuple)) == 13
assert all(n % 8 == 3 for n in exception_tuple)
assert "%N A343099 Sums of 3 distinct odd squares." in raw_record

for field in ("IsSumThreeDistinctOddSquares", "exceptions"):
    assert normalize(definition(field, raw_registration)) == normalize(definition(field, audit)), field
registered_main = match_body(r"^theorem main :\s*(.*?)\s*:= by\s", raw_registration)
assert normalize(registered_main) == normalize(definition("MainType", audit))
assert normalize(registered_main) == normalize(
    "∀ n : ℕ, n % 8 = 3 → (IsSumThreeDistinctOddSquares n ↔ n ∉ exceptions)"
)

print("Both source blob identities and the exact registered declaration match.")
print("OEIS and OMA agree on the 3 mod 8 domain and every one of the 13 exceptions.")

bound = 200_000
squares = tuple(odd**2 for odd in range(1, isqrt(bound) + 1, 2))
represented = {total for a, b, c in combinations(squares, 3) if (total := a + b + c) <= bound}
checked_domain = range(3, bound + 1, 8)
assert all(n % 8 == 3 for n in represented)
assert tuple(n for n in checked_domain if n not in represented) == exception_tuple
print(f"Independent bounded check: {len(checked_domain):,} inputs through {bound:,}, exactly 13 exceptions.")
