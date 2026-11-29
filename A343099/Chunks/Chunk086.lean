import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_086_subset : chunkSurvivors 86 ⊆ sieve39n := by decide

theorem chunk_086_covered : ChunkCovered 86 :=
  covered_of_chunk_subset chunk_086_subset

end A343099
