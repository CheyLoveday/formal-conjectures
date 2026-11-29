import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_089_subset : chunkSurvivors 89 ⊆ sieve39n := by decide

theorem chunk_089_covered : ChunkCovered 89 :=
  covered_of_chunk_subset chunk_089_subset

end A343099
