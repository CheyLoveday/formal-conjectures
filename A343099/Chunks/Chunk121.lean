import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_121_subset : chunkSurvivors 121 ⊆ sieve39n := by decide

theorem chunk_121_covered : ChunkCovered 121 :=
  covered_of_chunk_subset chunk_121_subset

end A343099
