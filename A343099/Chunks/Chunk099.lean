import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_099_subset : chunkSurvivors 99 ⊆ sieve39n := by decide

theorem chunk_099_covered : ChunkCovered 99 :=
  covered_of_chunk_subset chunk_099_subset

end A343099
