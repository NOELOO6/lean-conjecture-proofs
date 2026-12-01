import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1152 : ∀ i, 1152 ≤ i → i < 1156 → goodRank i=true := batchCheck_ok _ 1152 4 (by decide +kernel)
theorem RankAt1156 : ∀ i, 1156 ≤ i → i < 1160 → goodRank i=true := batchCheck_ok _ 1156 4 (by decide +kernel)
theorem RankAt1160 : ∀ i, 1160 ≤ i → i < 1164 → goodRank i=true := batchCheck_ok _ 1160 4 (by decide +kernel)
theorem RankAt1164 : ∀ i, 1164 ≤ i → i < 1168 → goodRank i=true := batchCheck_ok _ 1164 4 (by decide +kernel)
theorem RankAt1168 : ∀ i, 1168 ≤ i → i < 1172 → goodRank i=true := batchCheck_ok _ 1168 4 (by decide +kernel)
theorem RankAt1172 : ∀ i, 1172 ≤ i → i < 1176 → goodRank i=true := batchCheck_ok _ 1172 4 (by decide +kernel)
theorem RankAt1176 : ∀ i, 1176 ≤ i → i < 1180 → goodRank i=true := batchCheck_ok _ 1176 4 (by decide +kernel)
theorem RankAt1180 : ∀ i, 1180 ≤ i → i < 1184 → goodRank i=true := batchCheck_ok _ 1180 4 (by decide +kernel)
theorem RankAt1184 : ∀ i, 1184 ≤ i → i < 1188 → goodRank i=true := batchCheck_ok _ 1184 4 (by decide +kernel)
theorem RankAt1188 : ∀ i, 1188 ≤ i → i < 1192 → goodRank i=true := batchCheck_ok _ 1188 4 (by decide +kernel)
theorem RankAt1192 : ∀ i, 1192 ≤ i → i < 1196 → goodRank i=true := batchCheck_ok _ 1192 4 (by decide +kernel)
theorem RankAt1196 : ∀ i, 1196 ≤ i → i < 1200 → goodRank i=true := batchCheck_ok _ 1196 4 (by decide +kernel)
theorem RankAt1200 : ∀ i, 1200 ≤ i → i < 1204 → goodRank i=true := batchCheck_ok _ 1200 4 (by decide +kernel)
theorem RankAt1204 : ∀ i, 1204 ≤ i → i < 1208 → goodRank i=true := batchCheck_ok _ 1204 4 (by decide +kernel)
theorem RankAt1208 : ∀ i, 1208 ≤ i → i < 1212 → goodRank i=true := batchCheck_ok _ 1208 4 (by decide +kernel)
theorem RankAt1212 : ∀ i, 1212 ≤ i → i < 1216 → goodRank i=true := batchCheck_ok _ 1212 4 (by decide +kernel)
theorem RankAt1152To1160 : ∀ i, 1152 ≤ i → i < 1160 → goodRank i=true := check_join RankAt1152 RankAt1156
theorem RankAt1160To1168 : ∀ i, 1160 ≤ i → i < 1168 → goodRank i=true := check_join RankAt1160 RankAt1164
theorem RankAt1152To1168 : ∀ i, 1152 ≤ i → i < 1168 → goodRank i=true := check_join RankAt1152To1160 RankAt1160To1168
theorem RankAt1168To1176 : ∀ i, 1168 ≤ i → i < 1176 → goodRank i=true := check_join RankAt1168 RankAt1172
theorem RankAt1176To1184 : ∀ i, 1176 ≤ i → i < 1184 → goodRank i=true := check_join RankAt1176 RankAt1180
theorem RankAt1168To1184 : ∀ i, 1168 ≤ i → i < 1184 → goodRank i=true := check_join RankAt1168To1176 RankAt1176To1184
theorem RankAt1152To1184 : ∀ i, 1152 ≤ i → i < 1184 → goodRank i=true := check_join RankAt1152To1168 RankAt1168To1184
theorem RankAt1184To1192 : ∀ i, 1184 ≤ i → i < 1192 → goodRank i=true := check_join RankAt1184 RankAt1188
theorem RankAt1192To1200 : ∀ i, 1192 ≤ i → i < 1200 → goodRank i=true := check_join RankAt1192 RankAt1196
theorem RankAt1184To1200 : ∀ i, 1184 ≤ i → i < 1200 → goodRank i=true := check_join RankAt1184To1192 RankAt1192To1200
theorem RankAt1200To1208 : ∀ i, 1200 ≤ i → i < 1208 → goodRank i=true := check_join RankAt1200 RankAt1204
theorem RankAt1208To1216 : ∀ i, 1208 ≤ i → i < 1216 → goodRank i=true := check_join RankAt1208 RankAt1212
theorem RankAt1200To1216 : ∀ i, 1200 ≤ i → i < 1216 → goodRank i=true := check_join RankAt1200To1208 RankAt1208To1216
theorem RankAt1184To1216 : ∀ i, 1184 ≤ i → i < 1216 → goodRank i=true := check_join RankAt1184To1200 RankAt1200To1216
theorem RankAt1152To1216 : ∀ i, 1152 ≤ i → i < 1216 → goodRank i=true := check_join RankAt1152To1184 RankAt1184To1216
end FiroozCount.BaseLookups15
