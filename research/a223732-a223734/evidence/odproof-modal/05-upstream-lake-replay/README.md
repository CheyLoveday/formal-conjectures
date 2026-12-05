# Supplemental upstream Lake comparator replay

**PASS.** The upstream Lean 4.35.0 comparator ran from 14:47:41 to 16:26:13
UTC on 5 December 2026 and returned 0. Its output records acceptance by Lean
paranoid, Lean4Lean, Nanoda, con-leche, con-ron and the default Lean kernel.
Modal reported terminal exit 0 at authenticated readback. [Comparator output](stdout.bin) ·
[Verified receipt and cleanup](verification.json)

The request binds the exact solution and challenge NDJSON exports, the original
comparison configuration, six target declarations and the original receipt.
Both export hashes and the configuration hash matched before and after the
command. The global declarations retain their explicit `PublishedInputs`
hypotheses. The audit of 24 protected definitions is in the original odProof
evidence. [Frozen replay request](request.json) · [Comparison configuration](comparator.json) ·
[Original protected comparison](../04-linear/terminal/acceptance.json)

The upstream Lake CLI ran inside a network-blocked Modal VM on the original
image. The verifier reused odProof’s digest-pinned upstream inspector driver and
read-only input mounts. The existing six-hour Modal lease governed the VM. The
standalone replay applied no separate comparator deadline. Its receipt records
the actual command and runtime binary hashes. [Worker](worker.py) ·
[Replay receipt](receipt.json) · [Modal Sandbox lifetime](https://modal.com/docs/guide/sandboxes#timeouts)

The authenticated readback bound the receipt to the exact Modal run tags and
completion marker, checked both log streams, and confirmed provider exit.
This evidence supplies the upstream comparator outcome that the original run
left incomplete. The original odProof receipt retains its terminal verdict
and timeout record. [Acquisition](launch.json) · [Completion marker](complete.json) ·
[Original inspection](../04-linear/terminal/inspection.json)

Run `shasum -a 256 -c SHA256SUMS` in this directory to verify the retained
files.
