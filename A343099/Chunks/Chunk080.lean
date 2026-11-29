import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_080_subset : chunkSurvivors 80 ⊆ sieve39n := by decide

theorem chunk_080_covered : ChunkCovered 80 :=
  covered_of_chunk_subset chunk_080_subset

end A343099
