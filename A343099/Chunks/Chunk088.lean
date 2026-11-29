import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_088_subset : chunkSurvivors 88 ⊆ sieve39n := by decide

theorem chunk_088_covered : ChunkCovered 88 :=
  covered_of_chunk_subset chunk_088_subset

end A343099
