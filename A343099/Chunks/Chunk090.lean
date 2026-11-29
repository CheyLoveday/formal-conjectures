import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_090_subset : chunkSurvivors 90 ⊆ sieve39n := by decide

theorem chunk_090_covered : ChunkCovered 90 :=
  covered_of_chunk_subset chunk_090_subset

end A343099
