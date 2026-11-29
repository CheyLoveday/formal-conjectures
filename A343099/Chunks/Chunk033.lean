import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_033_subset : chunkSurvivors 33 ⊆ sieve39n := by decide

theorem chunk_033_covered : ChunkCovered 33 :=
  covered_of_chunk_subset chunk_033_subset

end A343099
