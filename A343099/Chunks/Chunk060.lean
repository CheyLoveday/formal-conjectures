import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_060_subset : chunkSurvivors 60 ⊆ sieve39n := by decide

theorem chunk_060_covered : ChunkCovered 60 :=
  covered_of_chunk_subset chunk_060_subset

end A343099
