import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_075_subset : chunkSurvivors 75 ⊆ sieve39n := by decide

theorem chunk_075_covered : ChunkCovered 75 :=
  covered_of_chunk_subset chunk_075_subset

end A343099
