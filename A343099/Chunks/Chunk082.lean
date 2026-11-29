import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_082_subset : chunkSurvivors 82 ⊆ sieve39n := by decide

theorem chunk_082_covered : ChunkCovered 82 :=
  covered_of_chunk_subset chunk_082_subset

end A343099
