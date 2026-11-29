"""Offline tests for oeis.py. Run: python -m unittest discover -s skills/oeis-query/scripts -p 'test_*.py'"""

import importlib.util
import unittest
from pathlib import Path

spec = importlib.util.spec_from_file_location("oeis", Path(__file__).resolve().with_name("oeis.py"))
oeis = importlib.util.module_from_spec(spec)
spec.loader.exec_module(oeis)


class ANumbers(unittest.TestCase):
    def test_forms(self):
        for s in ("A000108", "a108", "108", "000108"):
            self.assertEqual(oeis.anumber(s), "A000108")

    def test_refusals(self):
        for s in ("St000018", "A12345678", "1,2,5"):
            with self.assertRaises(oeis.Fail):
                oeis.anumber(s)


TEXT = """# Greetings from The On-Line Encyclopedia of Integer Sequences! http://oeis.org/

Search: seq:1,2,5,14,42
Showing 1-2 of 26

%I A000108 M1459 N0577 #2268 Nov 03 2026 10:38:48
%S A000108 1,1,2,5,14,42,
%T A000108 132,429
%N A000108 Catalan numbers.
%F A000108 a(n) = binomial(2*n, n)/(n+1).
%F A000108 G.f.: (1 - sqrt(1 - 4*x)) / (2*x).
%O A000108 0,3
%K A000108 core,nonn

%I A120588
%S A120588 1,1,1,2,5,14
%N A120588 G.f. is 1 + x*c(x).
%O A120588 0,4
"""


class Text(unittest.TestCase):
    def test_entries(self):
        e = oeis.entries(TEXT)
        self.assertEqual(list(e), ["A000108", "A120588"])
        self.assertEqual("".join(e["A000108"]["S"] + e["A000108"]["T"]), "1,1,2,5,14,42,132,429")
        self.assertEqual(len(e["A000108"]["F"]), 2)
        self.assertEqual(e["A120588"]["O"], ["0,4"])


if __name__ == "__main__":
    unittest.main()
