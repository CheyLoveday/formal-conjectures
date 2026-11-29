import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_072_subset : chunkSurvivors 72 ⊆ sieve39n := by decide

theorem chunk_072_covered : ChunkCovered 72 :=
  covered_of_chunk_subset chunk_072_subset

end A343099
