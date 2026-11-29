import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_004_subset : chunkSurvivors 4 ⊆ sieve39n := by decide

theorem chunk_004_covered : ChunkCovered 4 :=
  covered_of_chunk_subset chunk_004_subset

end A343099
