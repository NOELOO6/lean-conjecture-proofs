import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2176 : ∀ i, 2176 ≤ i → i < 2180 → goodRank i=true := batchCheck_ok _ 2176 4 (by decide +kernel)
theorem RankAt2180 : ∀ i, 2180 ≤ i → i < 2184 → goodRank i=true := batchCheck_ok _ 2180 4 (by decide +kernel)
theorem RankAt2184 : ∀ i, 2184 ≤ i → i < 2188 → goodRank i=true := batchCheck_ok _ 2184 4 (by decide +kernel)
theorem RankAt2188 : ∀ i, 2188 ≤ i → i < 2192 → goodRank i=true := batchCheck_ok _ 2188 4 (by decide +kernel)
theorem RankAt2192 : ∀ i, 2192 ≤ i → i < 2196 → goodRank i=true := batchCheck_ok _ 2192 4 (by decide +kernel)
theorem RankAt2196 : ∀ i, 2196 ≤ i → i < 2200 → goodRank i=true := batchCheck_ok _ 2196 4 (by decide +kernel)
theorem RankAt2200 : ∀ i, 2200 ≤ i → i < 2204 → goodRank i=true := batchCheck_ok _ 2200 4 (by decide +kernel)
theorem RankAt2204 : ∀ i, 2204 ≤ i → i < 2208 → goodRank i=true := batchCheck_ok _ 2204 4 (by decide +kernel)
theorem RankAt2208 : ∀ i, 2208 ≤ i → i < 2212 → goodRank i=true := batchCheck_ok _ 2208 4 (by decide +kernel)
theorem RankAt2212 : ∀ i, 2212 ≤ i → i < 2216 → goodRank i=true := batchCheck_ok _ 2212 4 (by decide +kernel)
theorem RankAt2216 : ∀ i, 2216 ≤ i → i < 2220 → goodRank i=true := batchCheck_ok _ 2216 4 (by decide +kernel)
theorem RankAt2220 : ∀ i, 2220 ≤ i → i < 2224 → goodRank i=true := batchCheck_ok _ 2220 4 (by decide +kernel)
theorem RankAt2224 : ∀ i, 2224 ≤ i → i < 2228 → goodRank i=true := batchCheck_ok _ 2224 4 (by decide +kernel)
theorem RankAt2228 : ∀ i, 2228 ≤ i → i < 2232 → goodRank i=true := batchCheck_ok _ 2228 4 (by decide +kernel)
theorem RankAt2232 : ∀ i, 2232 ≤ i → i < 2236 → goodRank i=true := batchCheck_ok _ 2232 4 (by decide +kernel)
theorem RankAt2236 : ∀ i, 2236 ≤ i → i < 2240 → goodRank i=true := batchCheck_ok _ 2236 4 (by decide +kernel)
theorem RankAt2176To2184 : ∀ i, 2176 ≤ i → i < 2184 → goodRank i=true := check_join RankAt2176 RankAt2180
theorem RankAt2184To2192 : ∀ i, 2184 ≤ i → i < 2192 → goodRank i=true := check_join RankAt2184 RankAt2188
theorem RankAt2176To2192 : ∀ i, 2176 ≤ i → i < 2192 → goodRank i=true := check_join RankAt2176To2184 RankAt2184To2192
theorem RankAt2192To2200 : ∀ i, 2192 ≤ i → i < 2200 → goodRank i=true := check_join RankAt2192 RankAt2196
theorem RankAt2200To2208 : ∀ i, 2200 ≤ i → i < 2208 → goodRank i=true := check_join RankAt2200 RankAt2204
theorem RankAt2192To2208 : ∀ i, 2192 ≤ i → i < 2208 → goodRank i=true := check_join RankAt2192To2200 RankAt2200To2208
theorem RankAt2176To2208 : ∀ i, 2176 ≤ i → i < 2208 → goodRank i=true := check_join RankAt2176To2192 RankAt2192To2208
theorem RankAt2208To2216 : ∀ i, 2208 ≤ i → i < 2216 → goodRank i=true := check_join RankAt2208 RankAt2212
theorem RankAt2216To2224 : ∀ i, 2216 ≤ i → i < 2224 → goodRank i=true := check_join RankAt2216 RankAt2220
theorem RankAt2208To2224 : ∀ i, 2208 ≤ i → i < 2224 → goodRank i=true := check_join RankAt2208To2216 RankAt2216To2224
theorem RankAt2224To2232 : ∀ i, 2224 ≤ i → i < 2232 → goodRank i=true := check_join RankAt2224 RankAt2228
theorem RankAt2232To2240 : ∀ i, 2232 ≤ i → i < 2240 → goodRank i=true := check_join RankAt2232 RankAt2236
theorem RankAt2224To2240 : ∀ i, 2224 ≤ i → i < 2240 → goodRank i=true := check_join RankAt2224To2232 RankAt2232To2240
theorem RankAt2208To2240 : ∀ i, 2208 ≤ i → i < 2240 → goodRank i=true := check_join RankAt2208To2224 RankAt2224To2240
theorem RankAt2176To2240 : ∀ i, 2176 ≤ i → i < 2240 → goodRank i=true := check_join RankAt2176To2208 RankAt2208To2240
end FiroozCount.BaseLookups15
