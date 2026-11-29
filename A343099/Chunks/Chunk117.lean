import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_117_subset : chunkSurvivors 117 ⊆ sieve39n := by decide

theorem chunk_117_covered : ChunkCovered 117 :=
  covered_of_chunk_subset chunk_117_subset

end A343099
