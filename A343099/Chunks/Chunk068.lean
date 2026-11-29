import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_068_subset : chunkSurvivors 68 ⊆ sieve39n := by decide

theorem chunk_068_covered : ChunkCovered 68 :=
  covered_of_chunk_subset chunk_068_subset

end A343099
