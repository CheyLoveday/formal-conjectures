import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_001_subset : chunkSurvivors 1 ⊆ sieve39n := by decide

theorem chunk_001_covered : ChunkCovered 1 :=
  covered_of_chunk_subset chunk_001_subset

end A343099
