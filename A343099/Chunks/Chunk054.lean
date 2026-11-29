import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_054_subset : chunkSurvivors 54 ⊆ sieve39n := by decide

theorem chunk_054_covered : ChunkCovered 54 :=
  covered_of_chunk_subset chunk_054_subset

end A343099
