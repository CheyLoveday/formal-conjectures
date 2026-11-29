import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_053_subset : chunkSurvivors 53 ⊆ sieve39n := by decide

theorem chunk_053_covered : ChunkCovered 53 :=
  covered_of_chunk_subset chunk_053_subset

end A343099
