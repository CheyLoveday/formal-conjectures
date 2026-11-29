import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_114_subset : chunkSurvivors 114 ⊆ sieve39n := by decide

theorem chunk_114_covered : ChunkCovered 114 :=
  covered_of_chunk_subset chunk_114_subset

end A343099
