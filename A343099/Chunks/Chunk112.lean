import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_112_subset : chunkSurvivors 112 ⊆ sieve39n := by decide

theorem chunk_112_covered : ChunkCovered 112 :=
  covered_of_chunk_subset chunk_112_subset

end A343099
