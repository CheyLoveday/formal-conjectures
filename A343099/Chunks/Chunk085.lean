import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_085_subset : chunkSurvivors 85 ⊆ sieve39n := by decide

theorem chunk_085_covered : ChunkCovered 85 :=
  covered_of_chunk_subset chunk_085_subset

end A343099
