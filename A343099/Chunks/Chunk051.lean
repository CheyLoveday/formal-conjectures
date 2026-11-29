import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_051_subset : chunkSurvivors 51 ⊆ sieve39n := by decide

theorem chunk_051_covered : ChunkCovered 51 :=
  covered_of_chunk_subset chunk_051_subset

end A343099
