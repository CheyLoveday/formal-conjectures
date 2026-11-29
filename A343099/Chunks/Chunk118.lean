import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_118_subset : chunkSurvivors 118 ⊆ sieve39n := by decide

theorem chunk_118_covered : ChunkCovered 118 :=
  covered_of_chunk_subset chunk_118_subset

end A343099
