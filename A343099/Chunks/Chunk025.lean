import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_025_subset : chunkSurvivors 25 ⊆ sieve39n := by decide

theorem chunk_025_covered : ChunkCovered 25 :=
  covered_of_chunk_subset chunk_025_subset

end A343099
