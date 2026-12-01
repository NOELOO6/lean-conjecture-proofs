import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt2112 : ∀ i, 2112 ≤ i → i < 2116 → goodRank i=true := batchCheck_ok _ 2112 4 (by decide +kernel)
theorem RankAt2116 : ∀ i, 2116 ≤ i → i < 2120 → goodRank i=true := batchCheck_ok _ 2116 4 (by decide +kernel)
theorem RankAt2120 : ∀ i, 2120 ≤ i → i < 2124 → goodRank i=true := batchCheck_ok _ 2120 4 (by decide +kernel)
theorem RankAt2124 : ∀ i, 2124 ≤ i → i < 2128 → goodRank i=true := batchCheck_ok _ 2124 4 (by decide +kernel)
theorem RankAt2128 : ∀ i, 2128 ≤ i → i < 2132 → goodRank i=true := batchCheck_ok _ 2128 4 (by decide +kernel)
theorem RankAt2132 : ∀ i, 2132 ≤ i → i < 2136 → goodRank i=true := batchCheck_ok _ 2132 4 (by decide +kernel)
theorem RankAt2136 : ∀ i, 2136 ≤ i → i < 2140 → goodRank i=true := batchCheck_ok _ 2136 4 (by decide +kernel)
theorem RankAt2140 : ∀ i, 2140 ≤ i → i < 2144 → goodRank i=true := batchCheck_ok _ 2140 4 (by decide +kernel)
theorem RankAt2144 : ∀ i, 2144 ≤ i → i < 2148 → goodRank i=true := batchCheck_ok _ 2144 4 (by decide +kernel)
theorem RankAt2148 : ∀ i, 2148 ≤ i → i < 2152 → goodRank i=true := batchCheck_ok _ 2148 4 (by decide +kernel)
theorem RankAt2152 : ∀ i, 2152 ≤ i → i < 2156 → goodRank i=true := batchCheck_ok _ 2152 4 (by decide +kernel)
theorem RankAt2156 : ∀ i, 2156 ≤ i → i < 2160 → goodRank i=true := batchCheck_ok _ 2156 4 (by decide +kernel)
theorem RankAt2160 : ∀ i, 2160 ≤ i → i < 2164 → goodRank i=true := batchCheck_ok _ 2160 4 (by decide +kernel)
theorem RankAt2164 : ∀ i, 2164 ≤ i → i < 2168 → goodRank i=true := batchCheck_ok _ 2164 4 (by decide +kernel)
theorem RankAt2168 : ∀ i, 2168 ≤ i → i < 2172 → goodRank i=true := batchCheck_ok _ 2168 4 (by decide +kernel)
theorem RankAt2172 : ∀ i, 2172 ≤ i → i < 2176 → goodRank i=true := batchCheck_ok _ 2172 4 (by decide +kernel)
theorem RankAt2112To2120 : ∀ i, 2112 ≤ i → i < 2120 → goodRank i=true := check_join RankAt2112 RankAt2116
theorem RankAt2120To2128 : ∀ i, 2120 ≤ i → i < 2128 → goodRank i=true := check_join RankAt2120 RankAt2124
theorem RankAt2112To2128 : ∀ i, 2112 ≤ i → i < 2128 → goodRank i=true := check_join RankAt2112To2120 RankAt2120To2128
theorem RankAt2128To2136 : ∀ i, 2128 ≤ i → i < 2136 → goodRank i=true := check_join RankAt2128 RankAt2132
theorem RankAt2136To2144 : ∀ i, 2136 ≤ i → i < 2144 → goodRank i=true := check_join RankAt2136 RankAt2140
theorem RankAt2128To2144 : ∀ i, 2128 ≤ i → i < 2144 → goodRank i=true := check_join RankAt2128To2136 RankAt2136To2144
theorem RankAt2112To2144 : ∀ i, 2112 ≤ i → i < 2144 → goodRank i=true := check_join RankAt2112To2128 RankAt2128To2144
theorem RankAt2144To2152 : ∀ i, 2144 ≤ i → i < 2152 → goodRank i=true := check_join RankAt2144 RankAt2148
theorem RankAt2152To2160 : ∀ i, 2152 ≤ i → i < 2160 → goodRank i=true := check_join RankAt2152 RankAt2156
theorem RankAt2144To2160 : ∀ i, 2144 ≤ i → i < 2160 → goodRank i=true := check_join RankAt2144To2152 RankAt2152To2160
theorem RankAt2160To2168 : ∀ i, 2160 ≤ i → i < 2168 → goodRank i=true := check_join RankAt2160 RankAt2164
theorem RankAt2168To2176 : ∀ i, 2168 ≤ i → i < 2176 → goodRank i=true := check_join RankAt2168 RankAt2172
theorem RankAt2160To2176 : ∀ i, 2160 ≤ i → i < 2176 → goodRank i=true := check_join RankAt2160To2168 RankAt2168To2176
theorem RankAt2144To2176 : ∀ i, 2144 ≤ i → i < 2176 → goodRank i=true := check_join RankAt2144To2160 RankAt2160To2176
theorem RankAt2112To2176 : ∀ i, 2112 ≤ i → i < 2176 → goodRank i=true := check_join RankAt2112To2144 RankAt2144To2176
end FiroozCount.BaseLookups15
