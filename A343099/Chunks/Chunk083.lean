import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_083_subset : chunkSurvivors 83 ⊆ sieve39n := by decide

theorem chunk_083_covered : ChunkCovered 83 :=
  covered_of_chunk_subset chunk_083_subset

end A343099
