import PrimeCensusAnchors15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.PrimeCensusAnchors15
theorem c8704 : batchCheck test 8704 32=true := by decide +kernel
theorem b8704 : (i : ℕ) → (8704 ≤ i) → (i < 8736) → test i=true := batchCheck_ok _ _ _ c8704
theorem c8736 : batchCheck test 8736 32=true := by decide +kernel
theorem b8736 : (i : ℕ) → (8736 ≤ i) → (i < 8768) → test i=true := batchCheck_ok _ _ _ c8736
theorem c8768 : batchCheck test 8768 32=true := by decide +kernel
theorem b8768 : (i : ℕ) → (8768 ≤ i) → (i < 8800) → test i=true := batchCheck_ok _ _ _ c8768
theorem c8800 : batchCheck test 8800 32=true := by decide +kernel
theorem b8800 : (i : ℕ) → (8800 ≤ i) → (i < 8832) → test i=true := batchCheck_ok _ _ _ c8800
theorem c8832 : batchCheck test 8832 32=true := by decide +kernel
theorem b8832 : (i : ℕ) → (8832 ≤ i) → (i < 8864) → test i=true := batchCheck_ok _ _ _ c8832
theorem c8864 : batchCheck test 8864 32=true := by decide +kernel
theorem b8864 : (i : ℕ) → (8864 ≤ i) → (i < 8896) → test i=true := batchCheck_ok _ _ _ c8864
theorem c8896 : batchCheck test 8896 32=true := by decide +kernel
theorem b8896 : (i : ℕ) → (8896 ≤ i) → (i < 8928) → test i=true := batchCheck_ok _ _ _ c8896
theorem c8928 : batchCheck test 8928 32=true := by decide +kernel
theorem b8928 : (i : ℕ) → (8928 ≤ i) → (i < 8960) → test i=true := batchCheck_ok _ _ _ c8928
end FiroozCount.PrimeCensusAnchors15
