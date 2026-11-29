import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_041_subset : chunkSurvivors 41 ⊆ sieve39n := by decide

theorem chunk_041_covered : ChunkCovered 41 :=
  covered_of_chunk_subset chunk_041_subset

end A343099
