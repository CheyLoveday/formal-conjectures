import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_018_subset : chunkSurvivors 18 ⊆ sieve39n := by decide

theorem chunk_018_covered : ChunkCovered 18 :=
  covered_of_chunk_subset chunk_018_subset

end A343099
