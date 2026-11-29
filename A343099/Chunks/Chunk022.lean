import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_022_subset : chunkSurvivors 22 ⊆ sieve39n := by decide

theorem chunk_022_covered : ChunkCovered 22 :=
  covered_of_chunk_subset chunk_022_subset

end A343099
