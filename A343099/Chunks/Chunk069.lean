import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_069_subset : chunkSurvivors 69 ⊆ sieve39n := by decide

theorem chunk_069_covered : ChunkCovered 69 :=
  covered_of_chunk_subset chunk_069_subset

end A343099
