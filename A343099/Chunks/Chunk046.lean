import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_046_subset : chunkSurvivors 46 ⊆ sieve39n := by decide

theorem chunk_046_covered : ChunkCovered 46 :=
  covered_of_chunk_subset chunk_046_subset

end A343099
