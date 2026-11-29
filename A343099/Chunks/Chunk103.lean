import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_103_subset : chunkSurvivors 103 ⊆ sieve39n := by decide

theorem chunk_103_covered : ChunkCovered 103 :=
  covered_of_chunk_subset chunk_103_subset

end A343099
