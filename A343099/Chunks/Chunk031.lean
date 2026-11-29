import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_031_subset : chunkSurvivors 31 ⊆ sieve39n := by decide

theorem chunk_031_covered : ChunkCovered 31 :=
  covered_of_chunk_subset chunk_031_subset

end A343099
