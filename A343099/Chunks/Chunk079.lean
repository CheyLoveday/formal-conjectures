import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_079_subset : chunkSurvivors 79 ⊆ sieve39n := by decide

theorem chunk_079_covered : ChunkCovered 79 :=
  covered_of_chunk_subset chunk_079_subset

end A343099
