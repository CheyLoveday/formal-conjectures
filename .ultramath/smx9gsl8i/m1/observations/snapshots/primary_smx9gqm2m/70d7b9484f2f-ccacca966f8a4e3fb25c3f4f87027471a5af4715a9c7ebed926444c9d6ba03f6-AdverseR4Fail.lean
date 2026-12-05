import Erdos939SixPlus

-- EXPECTED FAILURE: the constructor requires a proof of 4 ≥ 6; no r=4 claim is made.
example : (Erdos939.Erdos939Sums 4).Nonempty := Erdos939.main 4 (by decide)
