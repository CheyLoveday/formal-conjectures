import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_048_subset : chunkSurvivors 48 ⊆ sieve39n := by decide

theorem chunk_048_covered : ChunkCovered 48 :=
  covered_of_chunk_subset chunk_048_subset

end A343099
