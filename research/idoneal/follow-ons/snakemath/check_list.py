"""Verify every tabulated member with PARI, independently of the large-field sieve."""
import json
from pathlib import Path
import subprocess


def run():
    data = json.loads(Path(__file__).with_name("listed-orders.json").read_bytes())
    commands, expected = [], []
    for exponent, fields, orders in ((6,432,1236), (7,33,40)):
        table = data[str(exponent)]
        if len(table["maximal"]) != fields or len(table["nonmaximal"]) != orders-fields:
            raise ValueError("Incomplete catalogue selection")
        classes = table["maximal"] + table["nonmaximal"]
        if len(set(classes)) != orders:
            raise ValueError("Duplicate input discriminant")
        for idx, d in enumerate(classes):
            commands.append(f"print(isfundamental({d}),\" \",quadclassunit({d}).cyc[1])")
            expected.append(f"{int(idx<fields)} {exponent}")
    result=subprocess.run(["gp","-fq"],input="\n".join(commands)+"\n",text=True,
                          check=True,capture_output=True)
    if result.stderr or result.stdout.splitlines()!=expected:
        raise ValueError("PARI invariants disagree with the discriminant table")
    print("Matched all 1,276 discriminants, their maximality and the two tabulated exponents.")


if __name__ == "__main__":
    run()
