import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_107_subset : chunkSurvivors 107 ⊆ sieve39n := by decide

theorem chunk_107_covered : ChunkCovered 107 :=
  covered_of_chunk_subset chunk_107_subset

end A343099
