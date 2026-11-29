import A343099.ChunkSieve

namespace A343099

set_option maxRecDepth 1000000 in
set_option maxHeartbeats 0 in
theorem chunk_139_subset : chunkSurvivors 139 ⊆ sieve39n := by decide

theorem chunk_139_covered : ChunkCovered 139 :=
  covered_of_chunk_subset chunk_139_subset

end A343099
