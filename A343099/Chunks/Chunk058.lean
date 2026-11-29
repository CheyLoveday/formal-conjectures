import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_058_subset : chunkSurvivors 58 ⊆ sieve39n := by decide

theorem chunk_058_covered : ChunkCovered 58 :=
  covered_of_chunk_subset chunk_058_subset

end A343099
