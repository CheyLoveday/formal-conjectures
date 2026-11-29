import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_027_subset : chunkSurvivors 27 ⊆ sieve39n := by decide

theorem chunk_027_covered : ChunkCovered 27 :=
  covered_of_chunk_subset chunk_027_subset

end A343099
