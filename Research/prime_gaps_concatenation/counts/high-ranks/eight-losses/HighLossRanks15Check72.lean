import HighLossRanks15Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.HighLossRanks15
theorem c18432 : batchCheck test 18432 32=true := by decide +kernel
theorem b18432 : (i : ℕ) → (18432 ≤ i) → (i < 18464) → test i=true := batchCheck_ok _ _ _ c18432
theorem c18464 : batchCheck test 18464 32=true := by decide +kernel
theorem b18464 : (i : ℕ) → (18464 ≤ i) → (i < 18496) → test i=true := batchCheck_ok _ _ _ c18464
theorem c18496 : batchCheck test 18496 32=true := by decide +kernel
theorem b18496 : (i : ℕ) → (18496 ≤ i) → (i < 18528) → test i=true := batchCheck_ok _ _ _ c18496
theorem c18528 : batchCheck test 18528 32=true := by decide +kernel
theorem b18528 : (i : ℕ) → (18528 ≤ i) → (i < 18560) → test i=true := batchCheck_ok _ _ _ c18528
theorem c18560 : batchCheck test 18560 32=true := by decide +kernel
theorem b18560 : (i : ℕ) → (18560 ≤ i) → (i < 18592) → test i=true := batchCheck_ok _ _ _ c18560
theorem c18592 : batchCheck test 18592 32=true := by decide +kernel
theorem b18592 : (i : ℕ) → (18592 ≤ i) → (i < 18624) → test i=true := batchCheck_ok _ _ _ c18592
theorem c18624 : batchCheck test 18624 32=true := by decide +kernel
theorem b18624 : (i : ℕ) → (18624 ≤ i) → (i < 18656) → test i=true := batchCheck_ok _ _ _ c18624
theorem c18656 : batchCheck test 18656 32=true := by decide +kernel
theorem b18656 : (i : ℕ) → (18656 ≤ i) → (i < 18688) → test i=true := batchCheck_ok _ _ _ c18656
end FiroozCount.HighLossRanks15
