# Assemble the scoped A343099 v1.0.0 packet

The manuscript's editable authority is `paper/A343099.md`. The proof and
reference archives and authenticated evidence originate at
`e63e8dacfef0f8174da1fd636287931c26634dcb`. The build copies only selected
items to produce the standalone deposit candidate. The author confirmed
redistribution of the included donor material on 1 December 2026. The build
and checks operate offline and use the existing Lean evidence.

From the repository root, using Pandoc 3.9.0.2 and Tectonic 0.16.9 with its
cached bundle, generate the PDF from the manuscript in the selected article
commit. Compare a fresh render byte by byte before freezing the commit.

```sh
env SOURCE_DATE_EPOCH=1796083200 pandoc --from=markdown \
  --pdf-engine=tectonic --pdf-engine-opt=--only-cached \
  --metadata='author=Chey G. A. Loveday' \
  --metadata='title-meta=Three distinct odd squares through a single-circle prime bound' \
  -V papersize:a4 -V geometry:margin=22mm -V colorlinks=true -V urlcolor:MidnightBlue \
  -o paper/A343099.pdf paper/A343099.md
```

Use the pinned registration and a fresh output directory. Substitute the
commit containing the selected manuscript, generated PDF and this recipe.

```sh
registration_file=$(mktemp)
curl -fLSs https://raw.githubusercontent.com/lefttosolve2/open-math-agents/67bdb5b869f286a4459acd597ccc87ab04a6f6de/statements/oeis-a343099.lean -o "$registration_file"
python3 publication/a343099/assemble.py --registration "$registration_file" \
  --article-commit HEAD --output /tmp/a343099-deposit-candidate
```

The output includes an extracted tree, deterministic ZIP, outer SHA-256,
standalone PDF and manual-deposit metadata. Inside the packet, see the
generated `README.md` and `verification/README.md` for source reconstruction
with the original `prepare.py`, finite replay and offline odProof inspection.
