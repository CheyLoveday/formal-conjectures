import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_040_subset : chunkSurvivors 40 ⊆ sieve39n := by decide

theorem chunk_040_covered : ChunkCovered 40 :=
  covered_of_chunk_subset chunk_040_subset

end A343099
