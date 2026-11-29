import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_021_subset : chunkSurvivors 21 ⊆ sieve39n := by decide

theorem chunk_021_covered : ChunkCovered 21 :=
  covered_of_chunk_subset chunk_021_subset

end A343099
