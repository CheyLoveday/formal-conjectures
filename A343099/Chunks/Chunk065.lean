import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_065_subset : chunkSurvivors 65 ⊆ sieve39n := by decide

theorem chunk_065_covered : ChunkCovered 65 :=
  covered_of_chunk_subset chunk_065_subset

end A343099
