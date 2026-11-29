import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_034_subset : chunkSurvivors 34 ⊆ sieve39n := by decide

theorem chunk_034_covered : ChunkCovered 34 :=
  covered_of_chunk_subset chunk_034_subset

end A343099
