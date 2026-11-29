import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_111_subset : chunkSurvivors 111 ⊆ sieve39n := by decide

theorem chunk_111_covered : ChunkCovered 111 :=
  covered_of_chunk_subset chunk_111_subset

end A343099
