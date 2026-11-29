import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_024_subset : chunkSurvivors 24 ⊆ sieve39n := by decide

theorem chunk_024_covered : ChunkCovered 24 :=
  covered_of_chunk_subset chunk_024_subset

end A343099
