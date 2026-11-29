import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_010_subset : chunkSurvivors 10 ⊆ sieve39n := by decide

theorem chunk_010_covered : ChunkCovered 10 :=
  covered_of_chunk_subset chunk_010_subset

end A343099
