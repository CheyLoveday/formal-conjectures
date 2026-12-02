"""Recheck the full Ross and Paderborn catalogues with Python 3.9+ and PARI/GP."""
import argparse
import ast
import hashlib
import json
import re
import subprocess
from math import lcm
from pathlib import Path
from urllib.request import urlopen


ROSS_COMMIT = "119301b8bcae42a891062d4877b77b6dbc8e820f"
ROSS_BASE = f"https://raw.githubusercontent.com/erick-ross/research-data/{ROSS_COMMIT}/class-groups-small-exp/"
FIELD_FILE = "Imaginary_quadratic_fields_with_small_exponents.txt"
FIELD_URL = "https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG-Computeralgebra/" + FIELD_FILE
HASHES = {
    "Table-1.txt": "272bf444d3a93a9599ef52459e69ad514c40b892b23dc779ba10577d185a9f25",
    "Table-2.txt": "2ef62dcb0c72650930a05f4077f4d1cdbd283e7a7d5f1ddf9c7f03a8a040374b",
    "Table-3.txt": "09b6714b76d51fa25b46404197a40e204757292311bbe7f0c7b23f73e9bc6144",
    "Table-4.txt": "7f89b1d971ae6ae028d590cfcfcfeb8f5737a1467c267f9c63af2a49c66eb868",
    "Table-5.txt": "13d6c399430d1dac4c9eb106ca49aafaa2f98c4744dbfd03a8a1e7fa5bc7413d",
    "Table-6.txt": "4ad98dad1f21f4622da3e477f625554674e9127c1dfedf40862142263631b1fe",
    "Table-7.txt": "fc49ae0646ba19f1a5c9b05ec9e5fd32f5ef3e77290265f2bcf6bed194f43328",
    "Table-8.txt": "9ac6d519b997f7046e0aa4ae3d226fbbe21bed627e276597523e4fcb469a0c01",
    FIELD_FILE: "fac4beaef3848afb3311eea6037d457e7c98fffd0aed0fa0cdebd6418c68773d",
}


def read_source(name, directory):
    if directory is None:
        url = FIELD_URL if name == FIELD_FILE else ROSS_BASE + name
        with urlopen(url, timeout=60) as response:
            raw = response.read()
    else:
        raw = (directory / name).read_bytes()
    if hashlib.sha256(raw).hexdigest() != HASHES[name]:
        raise ValueError(f"Unexpected SHA-256 for {name}")
    return raw.decode()


def field_groups(text):
    groups = {}
    for d, cyclic in re.findall(r"<(-\d+),\s*(\[[\s,\d]*\])>", text):
        d = int(d)
        if d in groups:
            raise ValueError(f"Repeated field {d}")
        groups[d] = tuple(ast.literal_eval(cyclic))
    if len(groups) != 1555:
        raise ValueError("Unexpected field count")
    return groups


def order_groups(text, exponent):
    lines = text.splitlines()
    order = ast.literal_eval(lines[2])
    groups = {}
    for line in lines:
        if line.startswith("Group="):
            match = re.fullmatch(r"Group='([^']*)': (\[.*\])", line)
            if match is None:
                raise ValueError(f"Invalid group row: {line}")
            cyclic = tuple(map(int, re.findall(r"Z(\d+)", match[1])))
            if lcm(*cyclic) != exponent:
                raise ValueError(f"Unexpected exponent in {match[1]}")
            for d in ast.literal_eval(match[2]):
                if d in groups:
                    raise ValueError(f"Repeated order {d}")
                groups[d] = cyclic
    if len(order) != len(set(order)) or set(order) != set(groups):
        raise ValueError(f"Group rows disagree with the order list at exponent {exponent}")
    return order, groups


def check_pari(groups, fields):
    commands = ["print(version())"]
    for d in groups:
        commands.append(f'print(isfundamental({d}),"|",quadclassunit({d}).cyc)')
    result = subprocess.run(["gp", "-fq"], input="\n".join(commands) + "\n",
                            text=True, capture_output=True, check=True)
    lines = result.stdout.splitlines()
    if result.stderr or len(lines) != len(groups) + 1:
        raise ValueError("PARI produced an error or an incomplete result: " + result.stderr)
    for d, line in zip(groups, lines[1:]):
        fundamental, invariants = line.split("|")
        pari_group = tuple(reversed(ast.literal_eval(invariants)))
        if int(fundamental) != int(d in fields) or pari_group != groups[d]:
            raise ValueError(f"PARI disagrees at {d}: {line}")
    return ".".join(map(str, ast.literal_eval(lines[0])))


def check(directory):
    fields = field_groups(read_source(FIELD_FILE, directory))
    local = json.loads(Path(__file__).resolve().parents[1].joinpath("listed-orders.json").read_bytes())
    groups = {}
    by_exponent = {}
    for e in range(1, 9):
        name = f"Table-{e}.txt"
        order, tabulated = order_groups(read_source(name, directory), e)
        if groups.keys() & tabulated.keys():
            raise ValueError("Repeated order across exponents")
        groups.update(tabulated)
        maximal = [d for d in order if d in fields]
        nonmaximal = [d for d in order if d not in fields]
        expected = {d for d, inv in fields.items() if lcm(*inv) == e}
        if set(maximal) != expected or any(tabulated[d] != fields[d] for d in maximal):
            raise ValueError(f"Field and order catalogues disagree at exponent {e}")
        if e in (6, 7) and local[str(e)] != {"maximal": maximal, "nonmaximal": nonmaximal,
                                             "upstream_sha256": HASHES[name]}:
            raise ValueError(f"listed-orders.json disagrees at exponent {e}")
        by_exponent[str(e)] = {"orders": len(order), "maximal": len(maximal), "nonmaximal": len(nonmaximal)}
    if len(groups) != 4251 or not fields.keys() <= groups.keys():
        raise ValueError("Unexpected global catalogue coverage")
    return {
        "ross_revision": ROSS_COMMIT, "source_sha256": HASHES,
        "pari_version": check_pari(groups, fields),
        "pari_full_invariants_and_maximality_checked": len(groups),
        "maximal_orders": len(fields), "nonmaximal_orders": len(groups) - len(fields),
        "by_exponent": by_exponent,
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input-dir", type=Path, help="Read all nine pinned files here, fully offline.")
    print(json.dumps(check(parser.parse_args().input_dir), sort_keys=True, indent=2))
