import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_106_subset : chunkSurvivors 106 ⊆ sieve39n := by decide

theorem chunk_106_covered : ChunkCovered 106 :=
  covered_of_chunk_subset chunk_106_subset

end A343099
