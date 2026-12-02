import CensusAnchorFrom282624To283295Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.CensusAnchorFrom282624To283295
theorem c4608 : batchCheck test 4608 32=true := by decide +kernel
theorem b4608 : (i : ℕ) → (4608 ≤ i) → (i < 4640) → test i=true := batchCheck_ok _ _ _ c4608
theorem c4640 : batchCheck test 4640 32=true := by decide +kernel
theorem b4640 : (i : ℕ) → (4640 ≤ i) → (i < 4672) → test i=true := batchCheck_ok _ _ _ c4640
theorem c4672 : batchCheck test 4672 32=true := by decide +kernel
theorem b4672 : (i : ℕ) → (4672 ≤ i) → (i < 4704) → test i=true := batchCheck_ok _ _ _ c4672
theorem c4704 : batchCheck test 4704 32=true := by decide +kernel
theorem b4704 : (i : ℕ) → (4704 ≤ i) → (i < 4736) → test i=true := batchCheck_ok _ _ _ c4704
theorem c4736 : batchCheck test 4736 32=true := by decide +kernel
theorem b4736 : (i : ℕ) → (4736 ≤ i) → (i < 4768) → test i=true := batchCheck_ok _ _ _ c4736
theorem c4768 : batchCheck test 4768 32=true := by decide +kernel
theorem b4768 : (i : ℕ) → (4768 ≤ i) → (i < 4800) → test i=true := batchCheck_ok _ _ _ c4768
theorem c4800 : batchCheck test 4800 32=true := by decide +kernel
theorem b4800 : (i : ℕ) → (4800 ≤ i) → (i < 4832) → test i=true := batchCheck_ok _ _ _ c4800
theorem c4832 : batchCheck test 4832 32=true := by decide +kernel
theorem b4832 : (i : ℕ) → (4832 ≤ i) → (i < 4864) → test i=true := batchCheck_ok _ _ _ c4832
end FiroozCount.CensusAnchorFrom282624To283295
