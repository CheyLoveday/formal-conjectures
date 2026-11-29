import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_096_subset : chunkSurvivors 96 ⊆ sieve39n := by decide

theorem chunk_096_covered : ChunkCovered 96 :=
  covered_of_chunk_subset chunk_096_subset

end A343099
