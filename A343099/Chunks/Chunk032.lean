import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_032_subset : chunkSurvivors 32 ⊆ sieve39n := by decide

theorem chunk_032_covered : ChunkCovered 32 :=
  covered_of_chunk_subset chunk_032_subset

end A343099
