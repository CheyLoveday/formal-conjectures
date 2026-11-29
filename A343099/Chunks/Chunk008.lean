import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_008_subset : chunkSurvivors 8 ⊆ sieve39n := by decide

theorem chunk_008_covered : ChunkCovered 8 :=
  covered_of_chunk_subset chunk_008_subset

end A343099
