import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_009_subset : chunkSurvivors 9 ⊆ sieve39n := by decide

theorem chunk_009_covered : ChunkCovered 9 :=
  covered_of_chunk_subset chunk_009_subset

end A343099
