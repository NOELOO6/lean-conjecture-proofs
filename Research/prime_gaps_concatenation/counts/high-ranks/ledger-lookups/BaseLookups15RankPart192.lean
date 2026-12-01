import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt192 : ∀ i, 192 ≤ i → i < 196 → goodRank i=true := batchCheck_ok _ 192 4 (by decide +kernel)
theorem RankAt196 : ∀ i, 196 ≤ i → i < 200 → goodRank i=true := batchCheck_ok _ 196 4 (by decide +kernel)
theorem RankAt200 : ∀ i, 200 ≤ i → i < 204 → goodRank i=true := batchCheck_ok _ 200 4 (by decide +kernel)
theorem RankAt204 : ∀ i, 204 ≤ i → i < 208 → goodRank i=true := batchCheck_ok _ 204 4 (by decide +kernel)
theorem RankAt208 : ∀ i, 208 ≤ i → i < 212 → goodRank i=true := batchCheck_ok _ 208 4 (by decide +kernel)
theorem RankAt212 : ∀ i, 212 ≤ i → i < 216 → goodRank i=true := batchCheck_ok _ 212 4 (by decide +kernel)
theorem RankAt216 : ∀ i, 216 ≤ i → i < 220 → goodRank i=true := batchCheck_ok _ 216 4 (by decide +kernel)
theorem RankAt220 : ∀ i, 220 ≤ i → i < 224 → goodRank i=true := batchCheck_ok _ 220 4 (by decide +kernel)
theorem RankAt224 : ∀ i, 224 ≤ i → i < 228 → goodRank i=true := batchCheck_ok _ 224 4 (by decide +kernel)
theorem RankAt228 : ∀ i, 228 ≤ i → i < 232 → goodRank i=true := batchCheck_ok _ 228 4 (by decide +kernel)
theorem RankAt232 : ∀ i, 232 ≤ i → i < 236 → goodRank i=true := batchCheck_ok _ 232 4 (by decide +kernel)
theorem RankAt236 : ∀ i, 236 ≤ i → i < 240 → goodRank i=true := batchCheck_ok _ 236 4 (by decide +kernel)
theorem RankAt240 : ∀ i, 240 ≤ i → i < 244 → goodRank i=true := batchCheck_ok _ 240 4 (by decide +kernel)
theorem RankAt244 : ∀ i, 244 ≤ i → i < 248 → goodRank i=true := batchCheck_ok _ 244 4 (by decide +kernel)
theorem RankAt248 : ∀ i, 248 ≤ i → i < 252 → goodRank i=true := batchCheck_ok _ 248 4 (by decide +kernel)
theorem RankAt252 : ∀ i, 252 ≤ i → i < 256 → goodRank i=true := batchCheck_ok _ 252 4 (by decide +kernel)
theorem RankAt192To200 : ∀ i, 192 ≤ i → i < 200 → goodRank i=true := check_join RankAt192 RankAt196
theorem RankAt200To208 : ∀ i, 200 ≤ i → i < 208 → goodRank i=true := check_join RankAt200 RankAt204
theorem RankAt192To208 : ∀ i, 192 ≤ i → i < 208 → goodRank i=true := check_join RankAt192To200 RankAt200To208
theorem RankAt208To216 : ∀ i, 208 ≤ i → i < 216 → goodRank i=true := check_join RankAt208 RankAt212
theorem RankAt216To224 : ∀ i, 216 ≤ i → i < 224 → goodRank i=true := check_join RankAt216 RankAt220
theorem RankAt208To224 : ∀ i, 208 ≤ i → i < 224 → goodRank i=true := check_join RankAt208To216 RankAt216To224
theorem RankAt192To224 : ∀ i, 192 ≤ i → i < 224 → goodRank i=true := check_join RankAt192To208 RankAt208To224
theorem RankAt224To232 : ∀ i, 224 ≤ i → i < 232 → goodRank i=true := check_join RankAt224 RankAt228
theorem RankAt232To240 : ∀ i, 232 ≤ i → i < 240 → goodRank i=true := check_join RankAt232 RankAt236
theorem RankAt224To240 : ∀ i, 224 ≤ i → i < 240 → goodRank i=true := check_join RankAt224To232 RankAt232To240
theorem RankAt240To248 : ∀ i, 240 ≤ i → i < 248 → goodRank i=true := check_join RankAt240 RankAt244
theorem RankAt248To256 : ∀ i, 248 ≤ i → i < 256 → goodRank i=true := check_join RankAt248 RankAt252
theorem RankAt240To256 : ∀ i, 240 ≤ i → i < 256 → goodRank i=true := check_join RankAt240To248 RankAt248To256
theorem RankAt224To256 : ∀ i, 224 ≤ i → i < 256 → goodRank i=true := check_join RankAt224To240 RankAt240To256
theorem RankAt192To256 : ∀ i, 192 ≤ i → i < 256 → goodRank i=true := check_join RankAt192To224 RankAt224To256
end FiroozCount.BaseLookups15
