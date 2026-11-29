import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_064_subset : chunkSurvivors 64 ⊆ sieve39n := by decide

theorem chunk_064_covered : ChunkCovered 64 :=
  covered_of_chunk_subset chunk_064_subset

end A343099
