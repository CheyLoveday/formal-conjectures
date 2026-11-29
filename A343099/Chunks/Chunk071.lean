import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_071_subset : chunkSurvivors 71 ⊆ sieve39n := by decide

theorem chunk_071_covered : ChunkCovered 71 :=
  covered_of_chunk_subset chunk_071_subset

end A343099
