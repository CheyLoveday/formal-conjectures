import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_073_subset : chunkSurvivors 73 ⊆ sieve39n := by decide

theorem chunk_073_covered : ChunkCovered 73 :=
  covered_of_chunk_subset chunk_073_subset

end A343099
