import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_019_subset : chunkSurvivors 19 ⊆ sieve39n := by decide

theorem chunk_019_covered : ChunkCovered 19 :=
  covered_of_chunk_subset chunk_019_subset

end A343099
