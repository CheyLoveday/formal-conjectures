import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_059_subset : chunkSurvivors 59 ⊆ sieve39n := by decide

theorem chunk_059_covered : ChunkCovered 59 :=
  covered_of_chunk_subset chunk_059_subset

end A343099
