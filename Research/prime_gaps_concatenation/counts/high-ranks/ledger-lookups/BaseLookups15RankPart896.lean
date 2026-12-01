import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt896 : ∀ i, 896 ≤ i → i < 900 → goodRank i=true := batchCheck_ok _ 896 4 (by decide +kernel)
theorem RankAt900 : ∀ i, 900 ≤ i → i < 904 → goodRank i=true := batchCheck_ok _ 900 4 (by decide +kernel)
theorem RankAt904 : ∀ i, 904 ≤ i → i < 908 → goodRank i=true := batchCheck_ok _ 904 4 (by decide +kernel)
theorem RankAt908 : ∀ i, 908 ≤ i → i < 912 → goodRank i=true := batchCheck_ok _ 908 4 (by decide +kernel)
theorem RankAt912 : ∀ i, 912 ≤ i → i < 916 → goodRank i=true := batchCheck_ok _ 912 4 (by decide +kernel)
theorem RankAt916 : ∀ i, 916 ≤ i → i < 920 → goodRank i=true := batchCheck_ok _ 916 4 (by decide +kernel)
theorem RankAt920 : ∀ i, 920 ≤ i → i < 924 → goodRank i=true := batchCheck_ok _ 920 4 (by decide +kernel)
theorem RankAt924 : ∀ i, 924 ≤ i → i < 928 → goodRank i=true := batchCheck_ok _ 924 4 (by decide +kernel)
theorem RankAt928 : ∀ i, 928 ≤ i → i < 932 → goodRank i=true := batchCheck_ok _ 928 4 (by decide +kernel)
theorem RankAt932 : ∀ i, 932 ≤ i → i < 936 → goodRank i=true := batchCheck_ok _ 932 4 (by decide +kernel)
theorem RankAt936 : ∀ i, 936 ≤ i → i < 940 → goodRank i=true := batchCheck_ok _ 936 4 (by decide +kernel)
theorem RankAt940 : ∀ i, 940 ≤ i → i < 944 → goodRank i=true := batchCheck_ok _ 940 4 (by decide +kernel)
theorem RankAt944 : ∀ i, 944 ≤ i → i < 948 → goodRank i=true := batchCheck_ok _ 944 4 (by decide +kernel)
theorem RankAt948 : ∀ i, 948 ≤ i → i < 952 → goodRank i=true := batchCheck_ok _ 948 4 (by decide +kernel)
theorem RankAt952 : ∀ i, 952 ≤ i → i < 956 → goodRank i=true := batchCheck_ok _ 952 4 (by decide +kernel)
theorem RankAt956 : ∀ i, 956 ≤ i → i < 960 → goodRank i=true := batchCheck_ok _ 956 4 (by decide +kernel)
theorem RankAt896To904 : ∀ i, 896 ≤ i → i < 904 → goodRank i=true := check_join RankAt896 RankAt900
theorem RankAt904To912 : ∀ i, 904 ≤ i → i < 912 → goodRank i=true := check_join RankAt904 RankAt908
theorem RankAt896To912 : ∀ i, 896 ≤ i → i < 912 → goodRank i=true := check_join RankAt896To904 RankAt904To912
theorem RankAt912To920 : ∀ i, 912 ≤ i → i < 920 → goodRank i=true := check_join RankAt912 RankAt916
theorem RankAt920To928 : ∀ i, 920 ≤ i → i < 928 → goodRank i=true := check_join RankAt920 RankAt924
theorem RankAt912To928 : ∀ i, 912 ≤ i → i < 928 → goodRank i=true := check_join RankAt912To920 RankAt920To928
theorem RankAt896To928 : ∀ i, 896 ≤ i → i < 928 → goodRank i=true := check_join RankAt896To912 RankAt912To928
theorem RankAt928To936 : ∀ i, 928 ≤ i → i < 936 → goodRank i=true := check_join RankAt928 RankAt932
theorem RankAt936To944 : ∀ i, 936 ≤ i → i < 944 → goodRank i=true := check_join RankAt936 RankAt940
theorem RankAt928To944 : ∀ i, 928 ≤ i → i < 944 → goodRank i=true := check_join RankAt928To936 RankAt936To944
theorem RankAt944To952 : ∀ i, 944 ≤ i → i < 952 → goodRank i=true := check_join RankAt944 RankAt948
theorem RankAt952To960 : ∀ i, 952 ≤ i → i < 960 → goodRank i=true := check_join RankAt952 RankAt956
theorem RankAt944To960 : ∀ i, 944 ≤ i → i < 960 → goodRank i=true := check_join RankAt944To952 RankAt952To960
theorem RankAt928To960 : ∀ i, 928 ≤ i → i < 960 → goodRank i=true := check_join RankAt928To944 RankAt944To960
theorem RankAt896To960 : ∀ i, 896 ≤ i → i < 960 → goodRank i=true := check_join RankAt896To928 RankAt928To960
end FiroozCount.BaseLookups15
