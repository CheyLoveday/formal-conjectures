import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_029_subset : chunkSurvivors 29 ⊆ sieve39n := by decide

theorem chunk_029_covered : ChunkCovered 29 :=
  covered_of_chunk_subset chunk_029_subset

end A343099
