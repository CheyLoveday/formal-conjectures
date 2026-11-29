import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_007_subset : chunkSurvivors 7 ⊆ sieve39n := by decide

theorem chunk_007_covered : ChunkCovered 7 :=
  covered_of_chunk_subset chunk_007_subset

end A343099
