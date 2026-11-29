import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_057_subset : chunkSurvivors 57 ⊆ sieve39n := by decide

theorem chunk_057_covered : ChunkCovered 57 :=
  covered_of_chunk_subset chunk_057_subset

end A343099
