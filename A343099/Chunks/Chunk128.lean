import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_128_subset : chunkSurvivors 128 ⊆ sieve39n := by decide

theorem chunk_128_covered : ChunkCovered 128 :=
  covered_of_chunk_subset chunk_128_subset

end A343099
