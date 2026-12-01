import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1216 : ∀ i, 1216 ≤ i → i < 1220 → goodRank i=true := batchCheck_ok _ 1216 4 (by decide +kernel)
theorem RankAt1220 : ∀ i, 1220 ≤ i → i < 1224 → goodRank i=true := batchCheck_ok _ 1220 4 (by decide +kernel)
theorem RankAt1224 : ∀ i, 1224 ≤ i → i < 1228 → goodRank i=true := batchCheck_ok _ 1224 4 (by decide +kernel)
theorem RankAt1228 : ∀ i, 1228 ≤ i → i < 1232 → goodRank i=true := batchCheck_ok _ 1228 4 (by decide +kernel)
theorem RankAt1232 : ∀ i, 1232 ≤ i → i < 1236 → goodRank i=true := batchCheck_ok _ 1232 4 (by decide +kernel)
theorem RankAt1236 : ∀ i, 1236 ≤ i → i < 1240 → goodRank i=true := batchCheck_ok _ 1236 4 (by decide +kernel)
theorem RankAt1240 : ∀ i, 1240 ≤ i → i < 1244 → goodRank i=true := batchCheck_ok _ 1240 4 (by decide +kernel)
theorem RankAt1244 : ∀ i, 1244 ≤ i → i < 1248 → goodRank i=true := batchCheck_ok _ 1244 4 (by decide +kernel)
theorem RankAt1248 : ∀ i, 1248 ≤ i → i < 1252 → goodRank i=true := batchCheck_ok _ 1248 4 (by decide +kernel)
theorem RankAt1252 : ∀ i, 1252 ≤ i → i < 1256 → goodRank i=true := batchCheck_ok _ 1252 4 (by decide +kernel)
theorem RankAt1256 : ∀ i, 1256 ≤ i → i < 1260 → goodRank i=true := batchCheck_ok _ 1256 4 (by decide +kernel)
theorem RankAt1260 : ∀ i, 1260 ≤ i → i < 1264 → goodRank i=true := batchCheck_ok _ 1260 4 (by decide +kernel)
theorem RankAt1264 : ∀ i, 1264 ≤ i → i < 1268 → goodRank i=true := batchCheck_ok _ 1264 4 (by decide +kernel)
theorem RankAt1268 : ∀ i, 1268 ≤ i → i < 1272 → goodRank i=true := batchCheck_ok _ 1268 4 (by decide +kernel)
theorem RankAt1272 : ∀ i, 1272 ≤ i → i < 1276 → goodRank i=true := batchCheck_ok _ 1272 4 (by decide +kernel)
theorem RankAt1276 : ∀ i, 1276 ≤ i → i < 1280 → goodRank i=true := batchCheck_ok _ 1276 4 (by decide +kernel)
theorem RankAt1216To1224 : ∀ i, 1216 ≤ i → i < 1224 → goodRank i=true := check_join RankAt1216 RankAt1220
theorem RankAt1224To1232 : ∀ i, 1224 ≤ i → i < 1232 → goodRank i=true := check_join RankAt1224 RankAt1228
theorem RankAt1216To1232 : ∀ i, 1216 ≤ i → i < 1232 → goodRank i=true := check_join RankAt1216To1224 RankAt1224To1232
theorem RankAt1232To1240 : ∀ i, 1232 ≤ i → i < 1240 → goodRank i=true := check_join RankAt1232 RankAt1236
theorem RankAt1240To1248 : ∀ i, 1240 ≤ i → i < 1248 → goodRank i=true := check_join RankAt1240 RankAt1244
theorem RankAt1232To1248 : ∀ i, 1232 ≤ i → i < 1248 → goodRank i=true := check_join RankAt1232To1240 RankAt1240To1248
theorem RankAt1216To1248 : ∀ i, 1216 ≤ i → i < 1248 → goodRank i=true := check_join RankAt1216To1232 RankAt1232To1248
theorem RankAt1248To1256 : ∀ i, 1248 ≤ i → i < 1256 → goodRank i=true := check_join RankAt1248 RankAt1252
theorem RankAt1256To1264 : ∀ i, 1256 ≤ i → i < 1264 → goodRank i=true := check_join RankAt1256 RankAt1260
theorem RankAt1248To1264 : ∀ i, 1248 ≤ i → i < 1264 → goodRank i=true := check_join RankAt1248To1256 RankAt1256To1264
theorem RankAt1264To1272 : ∀ i, 1264 ≤ i → i < 1272 → goodRank i=true := check_join RankAt1264 RankAt1268
theorem RankAt1272To1280 : ∀ i, 1272 ≤ i → i < 1280 → goodRank i=true := check_join RankAt1272 RankAt1276
theorem RankAt1264To1280 : ∀ i, 1264 ≤ i → i < 1280 → goodRank i=true := check_join RankAt1264To1272 RankAt1272To1280
theorem RankAt1248To1280 : ∀ i, 1248 ≤ i → i < 1280 → goodRank i=true := check_join RankAt1248To1264 RankAt1264To1280
theorem RankAt1216To1280 : ∀ i, 1216 ≤ i → i < 1280 → goodRank i=true := check_join RankAt1216To1248 RankAt1248To1280
end FiroozCount.BaseLookups15
