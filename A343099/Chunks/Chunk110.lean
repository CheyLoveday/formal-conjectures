import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_110_subset : chunkSurvivors 110 ⊆ sieve39n := by decide

theorem chunk_110_covered : ChunkCovered 110 :=
  covered_of_chunk_subset chunk_110_subset

end A343099
