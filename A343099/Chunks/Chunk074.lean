import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_074_subset : chunkSurvivors 74 ⊆ sieve39n := by decide

theorem chunk_074_covered : ChunkCovered 74 :=
  covered_of_chunk_subset chunk_074_subset

end A343099
