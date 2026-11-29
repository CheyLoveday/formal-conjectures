import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_134_subset : chunkSurvivors 134 ⊆ sieve39n := by decide

theorem chunk_134_covered : ChunkCovered 134 :=
  covered_of_chunk_subset chunk_134_subset

end A343099
