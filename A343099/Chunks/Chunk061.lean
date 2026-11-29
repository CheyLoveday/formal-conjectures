import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_061_subset : chunkSurvivors 61 ⊆ sieve39n := by decide

theorem chunk_061_covered : ChunkCovered 61 :=
  covered_of_chunk_subset chunk_061_subset

end A343099
