import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_101_subset : chunkSurvivors 101 ⊆ sieve39n := by decide

theorem chunk_101_covered : ChunkCovered 101 :=
  covered_of_chunk_subset chunk_101_subset

end A343099
