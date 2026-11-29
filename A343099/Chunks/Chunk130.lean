import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_130_subset : chunkSurvivors 130 ⊆ sieve39n := by decide

theorem chunk_130_covered : ChunkCovered 130 :=
  covered_of_chunk_subset chunk_130_subset

end A343099
