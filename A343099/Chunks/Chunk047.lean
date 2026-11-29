import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_047_subset : chunkSurvivors 47 ⊆ sieve39n := by decide

theorem chunk_047_covered : ChunkCovered 47 :=
  covered_of_chunk_subset chunk_047_subset

end A343099
