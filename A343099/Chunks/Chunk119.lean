import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_119_subset : chunkSurvivors 119 ⊆ sieve39n := by decide

theorem chunk_119_covered : ChunkCovered 119 :=
  covered_of_chunk_subset chunk_119_subset

end A343099
