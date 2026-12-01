import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1088 : ∀ i, 1088 ≤ i → i < 1092 → goodRank i=true := batchCheck_ok _ 1088 4 (by decide +kernel)
theorem RankAt1092 : ∀ i, 1092 ≤ i → i < 1096 → goodRank i=true := batchCheck_ok _ 1092 4 (by decide +kernel)
theorem RankAt1096 : ∀ i, 1096 ≤ i → i < 1100 → goodRank i=true := batchCheck_ok _ 1096 4 (by decide +kernel)
theorem RankAt1100 : ∀ i, 1100 ≤ i → i < 1104 → goodRank i=true := batchCheck_ok _ 1100 4 (by decide +kernel)
theorem RankAt1104 : ∀ i, 1104 ≤ i → i < 1108 → goodRank i=true := batchCheck_ok _ 1104 4 (by decide +kernel)
theorem RankAt1108 : ∀ i, 1108 ≤ i → i < 1112 → goodRank i=true := batchCheck_ok _ 1108 4 (by decide +kernel)
theorem RankAt1112 : ∀ i, 1112 ≤ i → i < 1116 → goodRank i=true := batchCheck_ok _ 1112 4 (by decide +kernel)
theorem RankAt1116 : ∀ i, 1116 ≤ i → i < 1120 → goodRank i=true := batchCheck_ok _ 1116 4 (by decide +kernel)
theorem RankAt1120 : ∀ i, 1120 ≤ i → i < 1124 → goodRank i=true := batchCheck_ok _ 1120 4 (by decide +kernel)
theorem RankAt1124 : ∀ i, 1124 ≤ i → i < 1128 → goodRank i=true := batchCheck_ok _ 1124 4 (by decide +kernel)
theorem RankAt1128 : ∀ i, 1128 ≤ i → i < 1132 → goodRank i=true := batchCheck_ok _ 1128 4 (by decide +kernel)
theorem RankAt1132 : ∀ i, 1132 ≤ i → i < 1136 → goodRank i=true := batchCheck_ok _ 1132 4 (by decide +kernel)
theorem RankAt1136 : ∀ i, 1136 ≤ i → i < 1140 → goodRank i=true := batchCheck_ok _ 1136 4 (by decide +kernel)
theorem RankAt1140 : ∀ i, 1140 ≤ i → i < 1144 → goodRank i=true := batchCheck_ok _ 1140 4 (by decide +kernel)
theorem RankAt1144 : ∀ i, 1144 ≤ i → i < 1148 → goodRank i=true := batchCheck_ok _ 1144 4 (by decide +kernel)
theorem RankAt1148 : ∀ i, 1148 ≤ i → i < 1152 → goodRank i=true := batchCheck_ok _ 1148 4 (by decide +kernel)
theorem RankAt1088To1096 : ∀ i, 1088 ≤ i → i < 1096 → goodRank i=true := check_join RankAt1088 RankAt1092
theorem RankAt1096To1104 : ∀ i, 1096 ≤ i → i < 1104 → goodRank i=true := check_join RankAt1096 RankAt1100
theorem RankAt1088To1104 : ∀ i, 1088 ≤ i → i < 1104 → goodRank i=true := check_join RankAt1088To1096 RankAt1096To1104
theorem RankAt1104To1112 : ∀ i, 1104 ≤ i → i < 1112 → goodRank i=true := check_join RankAt1104 RankAt1108
theorem RankAt1112To1120 : ∀ i, 1112 ≤ i → i < 1120 → goodRank i=true := check_join RankAt1112 RankAt1116
theorem RankAt1104To1120 : ∀ i, 1104 ≤ i → i < 1120 → goodRank i=true := check_join RankAt1104To1112 RankAt1112To1120
theorem RankAt1088To1120 : ∀ i, 1088 ≤ i → i < 1120 → goodRank i=true := check_join RankAt1088To1104 RankAt1104To1120
theorem RankAt1120To1128 : ∀ i, 1120 ≤ i → i < 1128 → goodRank i=true := check_join RankAt1120 RankAt1124
theorem RankAt1128To1136 : ∀ i, 1128 ≤ i → i < 1136 → goodRank i=true := check_join RankAt1128 RankAt1132
theorem RankAt1120To1136 : ∀ i, 1120 ≤ i → i < 1136 → goodRank i=true := check_join RankAt1120To1128 RankAt1128To1136
theorem RankAt1136To1144 : ∀ i, 1136 ≤ i → i < 1144 → goodRank i=true := check_join RankAt1136 RankAt1140
theorem RankAt1144To1152 : ∀ i, 1144 ≤ i → i < 1152 → goodRank i=true := check_join RankAt1144 RankAt1148
theorem RankAt1136To1152 : ∀ i, 1136 ≤ i → i < 1152 → goodRank i=true := check_join RankAt1136To1144 RankAt1144To1152
theorem RankAt1120To1152 : ∀ i, 1120 ≤ i → i < 1152 → goodRank i=true := check_join RankAt1120To1136 RankAt1136To1152
theorem RankAt1088To1152 : ∀ i, 1088 ≤ i → i < 1152 → goodRank i=true := check_join RankAt1088To1120 RankAt1120To1152
end FiroozCount.BaseLookups15
