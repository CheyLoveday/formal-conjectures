import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_084_subset : chunkSurvivors 84 ⊆ sieve39n := by decide

theorem chunk_084_covered : ChunkCovered 84 :=
  covered_of_chunk_subset chunk_084_subset

end A343099
