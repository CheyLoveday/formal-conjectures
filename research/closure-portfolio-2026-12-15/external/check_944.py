"""Static checks only. Supply the flat receipt / proof source directory and FC source root."""
import hashlib
import json
import sys
from pathlib import Path

ext, upstream = map(Path, sys.argv[1:])
files = {
    ext / 'PrizeSubmission.lean': 'ff64da81f406c33c600b392b27708bd88102e51a790c761b921c7d1c07dc1ea5',
    ext / 'Erdos944.lean': 'f10e4b93691bde98c457e3a95bf8cc92ece6d883dd9795beb92a1d2d7ec343a4',
    ext / '944.lean': '73d02fcfcf60c128fa0b51264890ef786c9e8779b927dbdeb436f4b98bb9f11c',
    ext / 'Vertex.lean': 'eefba705cef22c0c9e9886eb64212373f296f4d814c0c86061271e793f8281ea',
    ext / 'manifest.json': '011e3531fc902847e85b4cf4fa66d1e0447be78d8d5a7a25ada8a4f3685748ab',
    ext / 'axiom-audit.log': 'e792f654144ed56b6867113450583fb59cbfdef776d9111043899bf014466be1',
    upstream / 'FormalConjecturesForMathlib/Combinatorics/SimpleGraph/Coloring/Vertex.lean': '8359fad57eb96580a08bb35bf4fe83526b5d49bda8db727a067be5ee18055e28',
    upstream / 'FormalConjectures/ErdosProblems/944.lean': '2d9aa7c15ddeafdb79f0ca2805750c3284496bbea5870a037726a7d9727ab5eb',
}
if not __debug__:
    raise RuntimeError("Run without -O")
for path, digest in files.items():
    assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, path
manifest = json.loads((ext / 'manifest.json').read_text())
assert manifest['original_source_hashes']['Solutions/Erdos944.lean'] == files[ext / 'Erdos944.lean']
assert manifest['status'] == 'verified' and manifest['additional_axioms_or_sorryAx'] is False
assert manifest['repository_commit'] == 'd42416ace335b42e05c6f46d250c869bce4b5239'
assert manifest['proof_declarations_audited'] == 2339
assert "'Erdos944Prize.finite_all' depends on axioms: [propext, Classical.choice, Quot.sound]" in (ext / 'axiom-audit.log').read_text()
def definition(path, name):
    data = path.read_bytes()
    token = b'\ndef ' + name.encode() + b' '
    assert data.count(token) == 1
    return data.split(token, 1)[1].split(b'\n\n', 1)[0]
compared = []
for path in files:
    if upstream not in path.parents:
        continue
    names = ['SimpleGraph.IsErdos944'] if path.name == '944.lean' else ['IsCriticalEdges', 'Subgraph.IsCriticalVerts', 'Subgraph.IsCriticalVertex', 'IsCritical']
    for name in names:
        assert definition(path, name) == definition(ext / path.name, name)
        compared.append(name)
print(json.dumps(dict(matching_definitions=compared, matching_pins=len(files), external_manifest_matches_source=True, lean_replay=False), indent=2))
