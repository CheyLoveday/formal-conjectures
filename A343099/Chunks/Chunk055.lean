import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_055_subset : chunkSurvivors 55 ⊆ sieve39n := by decide

theorem chunk_055_covered : ChunkCovered 55 :=
  covered_of_chunk_subset chunk_055_subset

end A343099
