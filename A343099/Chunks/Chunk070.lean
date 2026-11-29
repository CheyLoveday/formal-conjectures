import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_070_subset : chunkSurvivors 70 ⊆ sieve39n := by decide

theorem chunk_070_covered : ChunkCovered 70 :=
  covered_of_chunk_subset chunk_070_subset

end A343099
