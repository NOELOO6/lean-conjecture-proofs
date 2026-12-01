import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt64 : ∀ i, 64 ≤ i → i < 68 → goodRank i=true := batchCheck_ok _ 64 4 (by decide +kernel)
theorem RankAt68 : ∀ i, 68 ≤ i → i < 72 → goodRank i=true := batchCheck_ok _ 68 4 (by decide +kernel)
theorem RankAt72 : ∀ i, 72 ≤ i → i < 76 → goodRank i=true := batchCheck_ok _ 72 4 (by decide +kernel)
theorem RankAt76 : ∀ i, 76 ≤ i → i < 80 → goodRank i=true := batchCheck_ok _ 76 4 (by decide +kernel)
theorem RankAt80 : ∀ i, 80 ≤ i → i < 84 → goodRank i=true := batchCheck_ok _ 80 4 (by decide +kernel)
theorem RankAt84 : ∀ i, 84 ≤ i → i < 88 → goodRank i=true := batchCheck_ok _ 84 4 (by decide +kernel)
theorem RankAt88 : ∀ i, 88 ≤ i → i < 92 → goodRank i=true := batchCheck_ok _ 88 4 (by decide +kernel)
theorem RankAt92 : ∀ i, 92 ≤ i → i < 96 → goodRank i=true := batchCheck_ok _ 92 4 (by decide +kernel)
theorem RankAt96 : ∀ i, 96 ≤ i → i < 100 → goodRank i=true := batchCheck_ok _ 96 4 (by decide +kernel)
theorem RankAt100 : ∀ i, 100 ≤ i → i < 104 → goodRank i=true := batchCheck_ok _ 100 4 (by decide +kernel)
theorem RankAt104 : ∀ i, 104 ≤ i → i < 108 → goodRank i=true := batchCheck_ok _ 104 4 (by decide +kernel)
theorem RankAt108 : ∀ i, 108 ≤ i → i < 112 → goodRank i=true := batchCheck_ok _ 108 4 (by decide +kernel)
theorem RankAt112 : ∀ i, 112 ≤ i → i < 116 → goodRank i=true := batchCheck_ok _ 112 4 (by decide +kernel)
theorem RankAt116 : ∀ i, 116 ≤ i → i < 120 → goodRank i=true := batchCheck_ok _ 116 4 (by decide +kernel)
theorem RankAt120 : ∀ i, 120 ≤ i → i < 124 → goodRank i=true := batchCheck_ok _ 120 4 (by decide +kernel)
theorem RankAt124 : ∀ i, 124 ≤ i → i < 128 → goodRank i=true := batchCheck_ok _ 124 4 (by decide +kernel)
theorem RankAt64To72 : ∀ i, 64 ≤ i → i < 72 → goodRank i=true := check_join RankAt64 RankAt68
theorem RankAt72To80 : ∀ i, 72 ≤ i → i < 80 → goodRank i=true := check_join RankAt72 RankAt76
theorem RankAt64To80 : ∀ i, 64 ≤ i → i < 80 → goodRank i=true := check_join RankAt64To72 RankAt72To80
theorem RankAt80To88 : ∀ i, 80 ≤ i → i < 88 → goodRank i=true := check_join RankAt80 RankAt84
theorem RankAt88To96 : ∀ i, 88 ≤ i → i < 96 → goodRank i=true := check_join RankAt88 RankAt92
theorem RankAt80To96 : ∀ i, 80 ≤ i → i < 96 → goodRank i=true := check_join RankAt80To88 RankAt88To96
theorem RankAt64To96 : ∀ i, 64 ≤ i → i < 96 → goodRank i=true := check_join RankAt64To80 RankAt80To96
theorem RankAt96To104 : ∀ i, 96 ≤ i → i < 104 → goodRank i=true := check_join RankAt96 RankAt100
theorem RankAt104To112 : ∀ i, 104 ≤ i → i < 112 → goodRank i=true := check_join RankAt104 RankAt108
theorem RankAt96To112 : ∀ i, 96 ≤ i → i < 112 → goodRank i=true := check_join RankAt96To104 RankAt104To112
theorem RankAt112To120 : ∀ i, 112 ≤ i → i < 120 → goodRank i=true := check_join RankAt112 RankAt116
theorem RankAt120To128 : ∀ i, 120 ≤ i → i < 128 → goodRank i=true := check_join RankAt120 RankAt124
theorem RankAt112To128 : ∀ i, 112 ≤ i → i < 128 → goodRank i=true := check_join RankAt112To120 RankAt120To128
theorem RankAt96To128 : ∀ i, 96 ≤ i → i < 128 → goodRank i=true := check_join RankAt96To112 RankAt112To128
theorem RankAt64To128 : ∀ i, 64 ≤ i → i < 128 → goodRank i=true := check_join RankAt64To96 RankAt96To128
end FiroozCount.BaseLookups15
