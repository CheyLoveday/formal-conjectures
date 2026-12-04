# SnakeMath–Ultramath integration package

- [Design, scheduling rule, and scope](DESIGN.md)
- [odskills integration review and next steps](ODSKILLS-INTEGRATION-PLAN.md)
- [Accepted independent integration reviews](integration-reviews/manifest.json)
- [Controlled proof ensemble result](ensemble-test-01/result.json)
- [Controlled counterexample ensemble result](ensemble-test-02/result.json)
- [Adapter implementation](adapter.py)
- [Schedule JSON Schema](schedule.schema.json)
- [Member report JSON Schema](ultramath-report.schema.json)
- [Reproducible tests](test_adapter.py)
- [Recorded 11-test run](TEST_RESULTS.txt)
- [V2 design and limits](V2-DESIGN.md)
- [V2 bounded diff summary](V2-DIFF.md)
- [V2 test output](V2_TEST_RESULTS.txt)
- [V2 tested source snapshot and hashes](V2-SNAPSHOT.json)
- [Live v2 operational harness](harness_v2.py)
- [Controller stress report](stress-v2-01/OPERATIONS-REPORT.md)
- [Harness test results](stress-v2-01/HARNESS_TEST_RESULTS.txt)
- [Project controller skill and runbooks](../../.skill/coordinate-snakemath-ultramath/SKILL.md)
- [Live test summary](live-test/result.json)
- [Live verification log](live-test/verification.txt)
- [Live SnakeMath commands](live-test/commands.log)

Run the tests with Python 3.12 and the installed SnakeMath `workflow` dependencies:

```sh
TMPDIR="$PWD/.scratch/snakemath-ultramath-tests" \
  .research-venv/bin/python results/snakemath-ultramath/test_adapter.py
```

Current result: 11 tests passed. The separate live-artifact test also passed real SnakeMath ingestion and packet verification. See the design document for the exact boundary of that claim.
