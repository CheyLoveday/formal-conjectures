import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_026_subset : chunkSurvivors 26 ⊆ sieve39n := by decide

theorem chunk_026_covered : ChunkCovered 26 :=
  covered_of_chunk_subset chunk_026_subset

end A343099
