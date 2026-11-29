import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_035_subset : chunkSurvivors 35 ⊆ sieve39n := by decide

theorem chunk_035_covered : ChunkCovered 35 :=
  covered_of_chunk_subset chunk_035_subset

end A343099
