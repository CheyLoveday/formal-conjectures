import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_131_subset : chunkSurvivors 131 ⊆ sieve39n := by decide

theorem chunk_131_covered : ChunkCovered 131 :=
  covered_of_chunk_subset chunk_131_subset

end A343099
