import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_015_subset : chunkSurvivors 15 ⊆ sieve39n := by decide

theorem chunk_015_covered : ChunkCovered 15 :=
  covered_of_chunk_subset chunk_015_subset

end A343099
