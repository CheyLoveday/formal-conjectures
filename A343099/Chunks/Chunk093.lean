import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_093_subset : chunkSurvivors 93 ⊆ sieve39n := by decide

theorem chunk_093_covered : ChunkCovered 93 :=
  covered_of_chunk_subset chunk_093_subset

end A343099
