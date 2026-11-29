import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_011_subset : chunkSurvivors 11 ⊆ sieve39n := by decide

theorem chunk_011_covered : ChunkCovered 11 :=
  covered_of_chunk_subset chunk_011_subset

end A343099
