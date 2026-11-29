import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_129_subset : chunkSurvivors 129 ⊆ sieve39n := by decide

theorem chunk_129_covered : ChunkCovered 129 :=
  covered_of_chunk_subset chunk_129_subset

end A343099
