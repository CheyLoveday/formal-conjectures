import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_137_subset : chunkSurvivors 137 ⊆ sieve39n := by decide

theorem chunk_137_covered : ChunkCovered 137 :=
  covered_of_chunk_subset chunk_137_subset

end A343099
