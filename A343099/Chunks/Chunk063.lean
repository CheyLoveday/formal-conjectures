import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_063_subset : chunkSurvivors 63 ⊆ sieve39n := by decide

theorem chunk_063_covered : ChunkCovered 63 :=
  covered_of_chunk_subset chunk_063_subset

end A343099
