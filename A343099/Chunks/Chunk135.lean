import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_135_subset : chunkSurvivors 135 ⊆ sieve39n := by decide

theorem chunk_135_covered : ChunkCovered 135 :=
  covered_of_chunk_subset chunk_135_subset

end A343099
