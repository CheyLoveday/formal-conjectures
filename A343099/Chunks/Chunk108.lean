import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_108_subset : chunkSurvivors 108 ⊆ sieve39n := by decide

theorem chunk_108_covered : ChunkCovered 108 :=
  covered_of_chunk_subset chunk_108_subset

end A343099
