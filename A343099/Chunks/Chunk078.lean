import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_078_subset : chunkSurvivors 78 ⊆ sieve39n := by decide

theorem chunk_078_covered : ChunkCovered 78 :=
  covered_of_chunk_subset chunk_078_subset

end A343099
