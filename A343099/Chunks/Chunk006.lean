import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_006_subset : chunkSurvivors 6 ⊆ sieve39n := by decide

theorem chunk_006_covered : ChunkCovered 6 :=
  covered_of_chunk_subset chunk_006_subset

end A343099
