import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt960 : ∀ i, 960 ≤ i → i < 964 → goodRank i=true := batchCheck_ok _ 960 4 (by decide +kernel)
theorem RankAt964 : ∀ i, 964 ≤ i → i < 968 → goodRank i=true := batchCheck_ok _ 964 4 (by decide +kernel)
theorem RankAt968 : ∀ i, 968 ≤ i → i < 972 → goodRank i=true := batchCheck_ok _ 968 4 (by decide +kernel)
theorem RankAt972 : ∀ i, 972 ≤ i → i < 976 → goodRank i=true := batchCheck_ok _ 972 4 (by decide +kernel)
theorem RankAt976 : ∀ i, 976 ≤ i → i < 980 → goodRank i=true := batchCheck_ok _ 976 4 (by decide +kernel)
theorem RankAt980 : ∀ i, 980 ≤ i → i < 984 → goodRank i=true := batchCheck_ok _ 980 4 (by decide +kernel)
theorem RankAt984 : ∀ i, 984 ≤ i → i < 988 → goodRank i=true := batchCheck_ok _ 984 4 (by decide +kernel)
theorem RankAt988 : ∀ i, 988 ≤ i → i < 992 → goodRank i=true := batchCheck_ok _ 988 4 (by decide +kernel)
theorem RankAt992 : ∀ i, 992 ≤ i → i < 996 → goodRank i=true := batchCheck_ok _ 992 4 (by decide +kernel)
theorem RankAt996 : ∀ i, 996 ≤ i → i < 1000 → goodRank i=true := batchCheck_ok _ 996 4 (by decide +kernel)
theorem RankAt1000 : ∀ i, 1000 ≤ i → i < 1004 → goodRank i=true := batchCheck_ok _ 1000 4 (by decide +kernel)
theorem RankAt1004 : ∀ i, 1004 ≤ i → i < 1008 → goodRank i=true := batchCheck_ok _ 1004 4 (by decide +kernel)
theorem RankAt1008 : ∀ i, 1008 ≤ i → i < 1012 → goodRank i=true := batchCheck_ok _ 1008 4 (by decide +kernel)
theorem RankAt1012 : ∀ i, 1012 ≤ i → i < 1016 → goodRank i=true := batchCheck_ok _ 1012 4 (by decide +kernel)
theorem RankAt1016 : ∀ i, 1016 ≤ i → i < 1020 → goodRank i=true := batchCheck_ok _ 1016 4 (by decide +kernel)
theorem RankAt1020 : ∀ i, 1020 ≤ i → i < 1024 → goodRank i=true := batchCheck_ok _ 1020 4 (by decide +kernel)
theorem RankAt960To968 : ∀ i, 960 ≤ i → i < 968 → goodRank i=true := check_join RankAt960 RankAt964
theorem RankAt968To976 : ∀ i, 968 ≤ i → i < 976 → goodRank i=true := check_join RankAt968 RankAt972
theorem RankAt960To976 : ∀ i, 960 ≤ i → i < 976 → goodRank i=true := check_join RankAt960To968 RankAt968To976
theorem RankAt976To984 : ∀ i, 976 ≤ i → i < 984 → goodRank i=true := check_join RankAt976 RankAt980
theorem RankAt984To992 : ∀ i, 984 ≤ i → i < 992 → goodRank i=true := check_join RankAt984 RankAt988
theorem RankAt976To992 : ∀ i, 976 ≤ i → i < 992 → goodRank i=true := check_join RankAt976To984 RankAt984To992
theorem RankAt960To992 : ∀ i, 960 ≤ i → i < 992 → goodRank i=true := check_join RankAt960To976 RankAt976To992
theorem RankAt992To1000 : ∀ i, 992 ≤ i → i < 1000 → goodRank i=true := check_join RankAt992 RankAt996
theorem RankAt1000To1008 : ∀ i, 1000 ≤ i → i < 1008 → goodRank i=true := check_join RankAt1000 RankAt1004
theorem RankAt992To1008 : ∀ i, 992 ≤ i → i < 1008 → goodRank i=true := check_join RankAt992To1000 RankAt1000To1008
theorem RankAt1008To1016 : ∀ i, 1008 ≤ i → i < 1016 → goodRank i=true := check_join RankAt1008 RankAt1012
theorem RankAt1016To1024 : ∀ i, 1016 ≤ i → i < 1024 → goodRank i=true := check_join RankAt1016 RankAt1020
theorem RankAt1008To1024 : ∀ i, 1008 ≤ i → i < 1024 → goodRank i=true := check_join RankAt1008To1016 RankAt1016To1024
theorem RankAt992To1024 : ∀ i, 992 ≤ i → i < 1024 → goodRank i=true := check_join RankAt992To1008 RankAt1008To1024
theorem RankAt960To1024 : ∀ i, 960 ≤ i → i < 1024 → goodRank i=true := check_join RankAt960To992 RankAt992To1024
end FiroozCount.BaseLookups15
