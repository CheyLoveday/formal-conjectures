import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_105_subset : chunkSurvivors 105 ⊆ sieve39n := by decide

theorem chunk_105_covered : ChunkCovered 105 :=
  covered_of_chunk_subset chunk_105_subset

end A343099
