import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_125_subset : chunkSurvivors 125 ⊆ sieve39n := by decide

theorem chunk_125_covered : ChunkCovered 125 :=
  covered_of_chunk_subset chunk_125_subset

end A343099
