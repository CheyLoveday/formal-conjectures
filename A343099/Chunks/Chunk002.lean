import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_002_subset : chunkSurvivors 2 ⊆ sieve39n := by decide

theorem chunk_002_covered : ChunkCovered 2 :=
  covered_of_chunk_subset chunk_002_subset

end A343099
