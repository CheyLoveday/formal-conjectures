import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_095_subset : chunkSurvivors 95 ⊆ sieve39n := by decide

theorem chunk_095_covered : ChunkCovered 95 :=
  covered_of_chunk_subset chunk_095_subset

end A343099
