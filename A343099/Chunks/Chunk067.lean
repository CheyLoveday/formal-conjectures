import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_067_subset : chunkSurvivors 67 ⊆ sieve39n := by decide

theorem chunk_067_covered : ChunkCovered 67 :=
  covered_of_chunk_subset chunk_067_subset

end A343099
