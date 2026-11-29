import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_116_subset : chunkSurvivors 116 ⊆ sieve39n := by decide

theorem chunk_116_covered : ChunkCovered 116 :=
  covered_of_chunk_subset chunk_116_subset

end A343099
