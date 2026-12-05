"""Select and verify the local idoneal result packet with the pinned SnakeMath CLI.

Use SNAKEMATH_SOURCE or --source to point to a local repository containing the
commit. select refreshes Returnfile.yaml. verify reads it. deliver also writes
idoneal-results.zip and packet-check.json. The latter two are derived outputs.
"""
import argparse
import hashlib
import io
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import zipfile

import yaml


ROOT = Path(__file__).resolve().parent
REVISION = "ebd4ca7a74b3e6739f82da404ded960a776e873d"
SELECTION = "Returnfile.yaml"
ARCHIVE = "idoneal-results.zip"
CHECK = "packet-check.json"
TOP_LEVEL = (
    "README.md", "PIPELINE.md", "capture.py", "Mathfile.yaml", "Snakefile",
    "Followup.smk", "targets.json", "source-lock.json", "listed-orders.json",
    "check_list.py", "package_return.py",
)
DIRECTORIES = (
    "class-bands", "e6-arithmetic", "e7-arithmetic", "e7-analytic",
    "replication", "prime-race", "evidence",
)
EXTENSIONS = {".md", ".csv", ".cpp", ".c", ".h", ".lean", ".txt", ".py", ".json"}


def digest(data):
    return hashlib.sha256(data).hexdigest()


def pretty(value):
    return (json.dumps(value, indent=2, sort_keys=True) + "\n").encode()


def replace(path, data):
    """Refresh a derived file atomically, without rewriting an exact repeat."""
    if path.exists() and path.read_bytes() == data:
        return
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as stream:
        staged = Path(stream.name)
        try:
            stream.write(data)
            stream.flush()
            os.fsync(stream.fileno())
        except BaseException:
            staged.unlink()
            raise
    try:
        os.replace(staged, path)
    finally:
        staged.unlink(missing_ok=True)


def members(root):
    paths = [root / name for name in TOP_LEVEL]
    for name in DIRECTORIES:
        folder = root / name
        if not folder.is_dir() or folder.is_symlink():
            raise ValueError(f"missing or aliased result folder {name}")
        paths.extend(path for path in folder.rglob("*") if path.suffix in EXTENSIONS)
    result = {}
    for path in sorted(paths):
        name = path.relative_to(root).as_posix()
        if path.is_symlink() or not path.is_file():
            raise ValueError(f"missing or aliased result file {name}")
        data = path.read_bytes()
        result[name] = {"bytes": len(data), "sha256": digest(data)}
    return result


def selection(root):
    observed = members(root)
    if observed["package_return.py"]["sha256"] != digest(Path(__file__).read_bytes()):
        raise ValueError("the selected packager differs from the executing source")
    targets = json.loads((root / "targets.json").read_bytes())
    lock = json.loads((root / "source-lock.json").read_bytes())
    intake = yaml.safe_load((root / "Mathfile.yaml").read_bytes())
    claims, statements, facts, routes = [], {}, {}, []

    def claim(lane, name, scope, statement):
        revision = digest(statement.encode("utf-8"))
        claims.append(dict(lane=lane, claim=name, revision=revision, scope=scope))
        statements[lane] = statement
        facts[lane] = dict(claim=name, revision=revision, scope=scope, witness=None)

    def route(lane, kind, evidence, *premises):
        routes.append(dict(conclusion=dict(facts[lane]), premises=[dict(facts[p]) for p in premises],
                           joins=[], kind=kind, evidence=observed[evidence]["sha256"]))

    claim("six-traces", "finite/exponent-six-traces", "finite",
          "All 110 eligible prime branches from 2069 through 2909 contain zero admissible "
          "traces among 2792824812301 positions for exponent six in the stated inert-or-ramified sieve.")
    claim("seven-traces", "finite/exponent-seven-traces", "finite",
          "All 353 eligible prime branches from 701 through 3391 contain zero admissible "
          "traces among 429810068955587 positions for exponent seven in the stated inert-prime sieve.")
    claim("positive-list", "finite/positive-order-controls", "finite",
          "The 1276 supplied discriminants are distinct within their exponent tables and "
          "have the stated maximality and exact exponents. The exponent-six table has 432 "
          "maximal and 804 nonmaximal orders. The exponent-seven table has 33 maximal and 7 nonmaximal orders.")
    claim("class-bands", "finite/rank-box-calculation", "finite",
          "In the 1123 tested discriminant intervals the class-number bounds computed in "
          "class-bands/bands.py leave empty windows for ranks fourteen and fifteen.")
    claim("race-zeros", "finite/mod-four-zero-and-frequency-checks", "finite",
          "There are 3130 simple positive beta zeros below height 3000. The 1399 ordinates "
          "below 1500 yield 1957201 distinct positive pair frequencies, disjoint from those zeros. "
          "The finite ball calculation gives a strict upper bound of 0.15557 for the baseline "
          "in prime-race/README.md.")
    claim("ekn", "external/ekn-bounded-field-census", "finite",
          "Elsenhans, Klueners and Nicolae enumerate all imaginary quadratic fields of "
          "class-group exponent six or seven through absolute fundamental discriminant "
          "310000000000000000000 inclusive, with 432 and 33 fields respectively.")
    claim("yu-six", "external/yu-conditional-least-split-fundamental", "universal",
          "Assuming RH for zeta and primitive quadratic Dirichlet L-functions, Yu v1.1 "
          "Theorem 5 bounds the least split prime by q < (6/5) log(|D|)^2 for negative "
          "fundamental discriminants above the EKN census.")
    claim("yu-seven", "external/yu-conditional-least-split-prime-discriminant", "universal",
          "Assuming RH for zeta and primitive quadratic Dirichlet L-functions, Yu v1.1 "
          "Theorem 1 bounds the least split prime by q < log(p)^2 when D=-p, p is a prime "
          "congruent to three modulo four, and p is above the EKN census.")
    claim("order-reduction", "external/aiken-et-al-orders", "universal",
          "Under ERH, Aiken, Ross, Shvydkoy and Xue Theorem 1.3(5),(6) reduces "
          "completeness of their exponent-six and exponent-seven order lists to "
          "completeness of the respective field lists.")
    claim("race-analysis", "external/mod-four-explicit-formula", "universal",
          "Dirichlet beta satisfies GRH. The normalized mod-four race has Fiorilli's "
          "Besicovitch explicit formula. Platt's low-zero simplicity verification and "
          "the Bennett-Martin-O'Bryant-Rechnitzer zero-count bounds apply in the ranges "
          "specified in prime-race/README.md.")
    claim("field-six", "fundamental/exponent-six", "universal",
          "Under RH for zeta and primitive quadratic Dirichlet L-functions exactly 432 "
          "imaginary quadratic fields have exact class-group exponent six, with largest "
          "absolute discriminant 5761140.")
    claim("field", "fundamental/exponent-seven", "universal", targets["exponent7"])
    claim("orders-six", "orders/exponent-six", "universal",
          "Under ERH, the 1236 imaginary quadratic orders of exact class-group exponent "
          "six in Aiken, Ross, Shvydkoy and Xue Table A.6 are the complete list.")
    claim("orders-seven", "orders/exponent-seven", "universal",
          "Under ERH, the 40 imaginary quadratic orders of exact class-group exponent "
          "seven in Aiken, Ross, Shvydkoy and Xue Table A.7 are the complete list.")
    claim("race-lower", "prime-race/mod-four-lower-logarithmic-density", "universal",
          "Under the cited Dirichlet GRH input, for the ordinary strict lead pi(x;4,3)>pi(x;4,1) the lower logarithmic density "
          "is at least 5954723/6250000. The limiting law of the difference times log(x)/sqrt(x) "
          "assigns mass at most 295277/6250000 to the nonpositive half-line.")
    claim("race", lock["declaration"], "universal", lock["signature_utf8"])
    if lock["signature_sha256"] != facts["race"]["revision"] or targets["prime_race"] != facts["race"]["claim"]:
        raise ValueError("catalogue declaration or signature differs")
    active = {entry["lane"]: entry for entry in claims}
    for entry in intake["claims"]:
        if active.get(entry["lane"]) != entry:
            raise ValueError(f"intake claim differs at {entry['lane']}")
    if {entry["lane"] for entry in intake["claims"]} != {"field", "race"}:
        raise ValueError("intake no longer selects the two original targets")

    route("six-traces", "finite_check", "evidence/comparison.json")
    route("seven-traces", "finite_check", "evidence/comparison.json")
    route("positive-list", "finite_check", "evidence/comparison.json")
    route("class-bands", "finite_check", "class-bands/results.json")
    route("race-zeros", "finite_check", "evidence/race.json")
    route("ekn", "reviewed_argument", "e6-arithmetic/README.md")
    route("yu-six", "reviewed_argument", "e6-arithmetic/README.md")
    route("yu-seven", "reviewed_argument", "e7-arithmetic/README.md")
    route("order-reduction", "reviewed_argument", "README.md")
    route("race-analysis", "reviewed_argument", "prime-race/README.md")
    route("field-six", "reviewed_argument", "e6-arithmetic/README.md",
          "six-traces", "ekn", "yu-six", "positive-list")
    route("field", "reviewed_argument", "e7-arithmetic/README.md",
          "seven-traces", "ekn", "yu-seven", "positive-list")
    route("orders-six", "reviewed_argument", "e6-arithmetic/README.md",
          "field-six", "order-reduction", "positive-list")
    route("orders-seven", "reviewed_argument", "e7-arithmetic/README.md",
          "field", "order-reduction", "positive-list")
    route("race-lower", "reviewed_argument", "prime-race/README.md", "race-zeros", "race-analysis")
    # The exact limiting density still has no closing route.
    cfg = dict(schema="snakemath/campaign-v1", campaign="Idoneal-research-return", claims=claims,
               derivations=routes, budget=intake["budget"], members=observed)
    comments = ["# Generated by package_return.py select. Each claim revision hashes its exact UTF-8 statement."]
    for lane, statement in statements.items():
        comments.append(f"# {lane} = " + json.dumps(statement, ensure_ascii=True))
    return ("\n".join(comments) + "\n" + yaml.safe_dump(cfg, sort_keys=False)).encode("utf-8")


def pinned_environment(source, work):
    """Read only committed engine code, including when the source worktree is dirty."""
    archive = subprocess.check_output(["git", "-C", source, "archive", "--format=zip", REVISION, "src/snakemath"])
    with zipfile.ZipFile(io.BytesIO(archive)) as package:
        for name in package.namelist():
            if name.startswith("src/snakemath/") and name.endswith(".py"):
                path = work / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_bytes(package.read(name))
    return {**os.environ, "PYTHONPATH": str(work / "src"), "PYTHONDONTWRITEBYTECODE": "1"}


def verify(root, source, work):
    env = pinned_environment(source, work)
    mathfile = root / SELECTION

    def native(*args, reject=None):
        cmd = [sys.executable, "-B", "-m", "snakemath.cli", "-m", mathfile, *args]
        result = subprocess.run(cmd, cwd=work, env=env, capture_output=True, text=True)
        if reject is not None:
            if result.returncode != 1 or reject not in result.stderr:
                raise ValueError(f"unexpected mutation result {result.returncode}: {result.stderr}")
            return
        if result.returncode:
            raise ValueError(result.stderr.strip() or f"native command failed: {args}")
        return json.loads(result.stdout)

    validation = native("validate")
    if mathfile.read_bytes() != selection(root):
        raise ValueError("Returnfile.yaml differs from the current packet selection")
    assessment = native("assess")
    cfg = yaml.safe_load(mathfile.read_bytes())
    if (len(assessment["blocked"]) != len(cfg["derivations"])
            or set(assessment["blocked"].values()) != {"ADMISSION_MISSING"}
            or assessment["supported"] or any(c["grounded"] for c in assessment["claims"])):
        raise ValueError("expected an empty native admission policy and no grounded claims")
    archive, second = work / "first.zip", work / "second.zip"
    first_result = native("packet", "export", archive)
    second_result = native("packet", "export", second)
    payload = archive.read_bytes()
    if first_result != second_result or payload != second.read_bytes() or digest(payload) != first_result["archive_sha256"]:
        raise ValueError("the two native exports differ")
    native("packet", "verify", archive)
    native("packet", "verify", second)
    corrupted = bytearray(payload)
    corrupted[len(corrupted) // 2] ^= 1
    mutant = work / "mutated.zip"
    mutant.write_bytes(corrupted)
    native("packet", "verify", mutant, reject="archive differs from the independently selected campaign bytes")

    report = dict(schema="idoneal/local-return-check-v1", snakemath_revision=REVISION,
                  validation=validation, assessment=assessment, export=first_result,
                  selected_files=len(cfg["members"]), selection_sha256=digest(mathfile.read_bytes()),
                  independent_exports=2, byte_identical=True, one_byte_mutation="rejected",
                  global_prime_race_closing_routes=0)
    return payload, pretty(report)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("select", "verify", "deliver"))
    parser.add_argument("--source", type=Path, default=os.environ.get("SNAKEMATH_SOURCE"),
                        help="local SnakeMath Git repository containing the pinned commit")
    parser.add_argument("--campaign-dir", type=Path, default=ROOT)
    args = parser.parse_args()
    root = args.campaign_dir.resolve(strict=True)
    if args.mode == "select":
        replace(root / SELECTION, selection(root))
        print(SELECTION, digest((root / SELECTION).read_bytes()))
        return
    if args.source is None:
        parser.error("verify and deliver require --source or SNAKEMATH_SOURCE")
    with tempfile.TemporaryDirectory(prefix="idoneal-return-") as name:
        payload, report = verify(root, args.source.resolve(strict=True), Path(name))
    if args.mode == "verify" and (root / ARCHIVE).exists() != (root / CHECK).exists():
        raise ValueError("the retained ZIP and its packet check must be present together")
    for filename, data in ((ARCHIVE, payload), (CHECK, report)):
        path = root / filename
        if args.mode == "deliver":
            replace(path, data)
        elif path.exists() and path.read_bytes() != data:
            raise ValueError(f"retained {filename} differs from the verified selection")
    sys.stdout.buffer.write(report)


if __name__ == "__main__":
    main()
