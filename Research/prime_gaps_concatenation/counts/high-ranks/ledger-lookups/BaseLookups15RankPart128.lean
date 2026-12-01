import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt128 : ∀ i, 128 ≤ i → i < 132 → goodRank i=true := batchCheck_ok _ 128 4 (by decide +kernel)
theorem RankAt132 : ∀ i, 132 ≤ i → i < 136 → goodRank i=true := batchCheck_ok _ 132 4 (by decide +kernel)
theorem RankAt136 : ∀ i, 136 ≤ i → i < 140 → goodRank i=true := batchCheck_ok _ 136 4 (by decide +kernel)
theorem RankAt140 : ∀ i, 140 ≤ i → i < 144 → goodRank i=true := batchCheck_ok _ 140 4 (by decide +kernel)
theorem RankAt144 : ∀ i, 144 ≤ i → i < 148 → goodRank i=true := batchCheck_ok _ 144 4 (by decide +kernel)
theorem RankAt148 : ∀ i, 148 ≤ i → i < 152 → goodRank i=true := batchCheck_ok _ 148 4 (by decide +kernel)
theorem RankAt152 : ∀ i, 152 ≤ i → i < 156 → goodRank i=true := batchCheck_ok _ 152 4 (by decide +kernel)
theorem RankAt156 : ∀ i, 156 ≤ i → i < 160 → goodRank i=true := batchCheck_ok _ 156 4 (by decide +kernel)
theorem RankAt160 : ∀ i, 160 ≤ i → i < 164 → goodRank i=true := batchCheck_ok _ 160 4 (by decide +kernel)
theorem RankAt164 : ∀ i, 164 ≤ i → i < 168 → goodRank i=true := batchCheck_ok _ 164 4 (by decide +kernel)
theorem RankAt168 : ∀ i, 168 ≤ i → i < 172 → goodRank i=true := batchCheck_ok _ 168 4 (by decide +kernel)
theorem RankAt172 : ∀ i, 172 ≤ i → i < 176 → goodRank i=true := batchCheck_ok _ 172 4 (by decide +kernel)
theorem RankAt176 : ∀ i, 176 ≤ i → i < 180 → goodRank i=true := batchCheck_ok _ 176 4 (by decide +kernel)
theorem RankAt180 : ∀ i, 180 ≤ i → i < 184 → goodRank i=true := batchCheck_ok _ 180 4 (by decide +kernel)
theorem RankAt184 : ∀ i, 184 ≤ i → i < 188 → goodRank i=true := batchCheck_ok _ 184 4 (by decide +kernel)
theorem RankAt188 : ∀ i, 188 ≤ i → i < 192 → goodRank i=true := batchCheck_ok _ 188 4 (by decide +kernel)
theorem RankAt128To136 : ∀ i, 128 ≤ i → i < 136 → goodRank i=true := check_join RankAt128 RankAt132
theorem RankAt136To144 : ∀ i, 136 ≤ i → i < 144 → goodRank i=true := check_join RankAt136 RankAt140
theorem RankAt128To144 : ∀ i, 128 ≤ i → i < 144 → goodRank i=true := check_join RankAt128To136 RankAt136To144
theorem RankAt144To152 : ∀ i, 144 ≤ i → i < 152 → goodRank i=true := check_join RankAt144 RankAt148
theorem RankAt152To160 : ∀ i, 152 ≤ i → i < 160 → goodRank i=true := check_join RankAt152 RankAt156
theorem RankAt144To160 : ∀ i, 144 ≤ i → i < 160 → goodRank i=true := check_join RankAt144To152 RankAt152To160
theorem RankAt128To160 : ∀ i, 128 ≤ i → i < 160 → goodRank i=true := check_join RankAt128To144 RankAt144To160
theorem RankAt160To168 : ∀ i, 160 ≤ i → i < 168 → goodRank i=true := check_join RankAt160 RankAt164
theorem RankAt168To176 : ∀ i, 168 ≤ i → i < 176 → goodRank i=true := check_join RankAt168 RankAt172
theorem RankAt160To176 : ∀ i, 160 ≤ i → i < 176 → goodRank i=true := check_join RankAt160To168 RankAt168To176
theorem RankAt176To184 : ∀ i, 176 ≤ i → i < 184 → goodRank i=true := check_join RankAt176 RankAt180
theorem RankAt184To192 : ∀ i, 184 ≤ i → i < 192 → goodRank i=true := check_join RankAt184 RankAt188
theorem RankAt176To192 : ∀ i, 176 ≤ i → i < 192 → goodRank i=true := check_join RankAt176To184 RankAt184To192
theorem RankAt160To192 : ∀ i, 160 ≤ i → i < 192 → goodRank i=true := check_join RankAt160To176 RankAt176To192
theorem RankAt128To192 : ∀ i, 128 ≤ i → i < 192 → goodRank i=true := check_join RankAt128To160 RankAt160To192
end FiroozCount.BaseLookups15
