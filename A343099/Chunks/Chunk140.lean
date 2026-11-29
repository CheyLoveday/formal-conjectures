import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_140_subset : chunkSurvivors 140 ⊆ sieve39n := by decide

theorem chunk_140_covered : ChunkCovered 140 :=
  covered_of_chunk_subset chunk_140_subset

end A343099
