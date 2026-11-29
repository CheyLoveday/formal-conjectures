import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_100_subset : chunkSurvivors 100 ⊆ sieve39n := by decide

theorem chunk_100_covered : ChunkCovered 100 :=
  covered_of_chunk_subset chunk_100_subset

end A343099
