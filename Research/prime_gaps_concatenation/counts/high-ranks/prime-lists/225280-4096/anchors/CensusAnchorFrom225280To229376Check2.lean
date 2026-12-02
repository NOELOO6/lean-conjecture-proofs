import CensusAnchorFrom225280To229376Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom225280To229376
theorem c512 : batchCheck test 512 32=true := by decide +kernel
theorem b512 : (i : ℕ) → (512 ≤ i) → (i < 544) → test i=true := batchCheck_ok _ _ _ c512
theorem c544 : batchCheck test 544 32=true := by decide +kernel
theorem b544 : (i : ℕ) → (544 ≤ i) → (i < 576) → test i=true := batchCheck_ok _ _ _ c544
theorem c576 : batchCheck test 576 32=true := by decide +kernel
theorem b576 : (i : ℕ) → (576 ≤ i) → (i < 608) → test i=true := batchCheck_ok _ _ _ c576
theorem c608 : batchCheck test 608 32=true := by decide +kernel
theorem b608 : (i : ℕ) → (608 ≤ i) → (i < 640) → test i=true := batchCheck_ok _ _ _ c608
theorem c640 : batchCheck test 640 32=true := by decide +kernel
theorem b640 : (i : ℕ) → (640 ≤ i) → (i < 672) → test i=true := batchCheck_ok _ _ _ c640
theorem c672 : batchCheck test 672 32=true := by decide +kernel
theorem b672 : (i : ℕ) → (672 ≤ i) → (i < 704) → test i=true := batchCheck_ok _ _ _ c672
theorem c704 : batchCheck test 704 32=true := by decide +kernel
theorem b704 : (i : ℕ) → (704 ≤ i) → (i < 736) → test i=true := batchCheck_ok _ _ _ c704
theorem c736 : batchCheck test 736 32=true := by decide +kernel
theorem b736 : (i : ℕ) → (736 ≤ i) → (i < 768) → test i=true := batchCheck_ok _ _ _ c736
end FiroozCount.CensusAnchorFrom225280To229376
