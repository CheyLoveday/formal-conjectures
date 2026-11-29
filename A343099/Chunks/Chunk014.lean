import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_014_subset : chunkSurvivors 14 ⊆ sieve39n := by decide

theorem chunk_014_covered : ChunkCovered 14 :=
  covered_of_chunk_subset chunk_014_subset

end A343099
