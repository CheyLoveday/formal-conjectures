import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_136_subset : chunkSurvivors 136 ⊆ sieve39n := by decide

theorem chunk_136_covered : ChunkCovered 136 :=
  covered_of_chunk_subset chunk_136_subset

end A343099
