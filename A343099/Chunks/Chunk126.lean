import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_126_subset : chunkSurvivors 126 ⊆ sieve39n := by decide

theorem chunk_126_covered : ChunkCovered 126 :=
  covered_of_chunk_subset chunk_126_subset

end A343099
