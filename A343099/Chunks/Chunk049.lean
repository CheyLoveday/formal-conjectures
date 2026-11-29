import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_049_subset : chunkSurvivors 49 ⊆ sieve39n := by decide

theorem chunk_049_covered : ChunkCovered 49 :=
  covered_of_chunk_subset chunk_049_subset

end A343099
