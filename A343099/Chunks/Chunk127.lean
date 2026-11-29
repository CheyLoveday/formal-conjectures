import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_127_subset : chunkSurvivors 127 ⊆ sieve39n := by decide

theorem chunk_127_covered : ChunkCovered 127 :=
  covered_of_chunk_subset chunk_127_subset

end A343099
