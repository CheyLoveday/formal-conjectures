import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_005_subset : chunkSurvivors 5 ⊆ sieve39n := by decide

theorem chunk_005_covered : ChunkCovered 5 :=
  covered_of_chunk_subset chunk_005_subset

end A343099
