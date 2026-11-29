import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_037_subset : chunkSurvivors 37 ⊆ sieve39n := by decide

theorem chunk_037_covered : ChunkCovered 37 :=
  covered_of_chunk_subset chunk_037_subset

end A343099
