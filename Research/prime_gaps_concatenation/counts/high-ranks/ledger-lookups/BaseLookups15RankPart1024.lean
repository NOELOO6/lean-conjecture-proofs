import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1024 : ∀ i, 1024 ≤ i → i < 1028 → goodRank i=true := batchCheck_ok _ 1024 4 (by decide +kernel)
theorem RankAt1028 : ∀ i, 1028 ≤ i → i < 1032 → goodRank i=true := batchCheck_ok _ 1028 4 (by decide +kernel)
theorem RankAt1032 : ∀ i, 1032 ≤ i → i < 1036 → goodRank i=true := batchCheck_ok _ 1032 4 (by decide +kernel)
theorem RankAt1036 : ∀ i, 1036 ≤ i → i < 1040 → goodRank i=true := batchCheck_ok _ 1036 4 (by decide +kernel)
theorem RankAt1040 : ∀ i, 1040 ≤ i → i < 1044 → goodRank i=true := batchCheck_ok _ 1040 4 (by decide +kernel)
theorem RankAt1044 : ∀ i, 1044 ≤ i → i < 1048 → goodRank i=true := batchCheck_ok _ 1044 4 (by decide +kernel)
theorem RankAt1048 : ∀ i, 1048 ≤ i → i < 1052 → goodRank i=true := batchCheck_ok _ 1048 4 (by decide +kernel)
theorem RankAt1052 : ∀ i, 1052 ≤ i → i < 1056 → goodRank i=true := batchCheck_ok _ 1052 4 (by decide +kernel)
theorem RankAt1056 : ∀ i, 1056 ≤ i → i < 1060 → goodRank i=true := batchCheck_ok _ 1056 4 (by decide +kernel)
theorem RankAt1060 : ∀ i, 1060 ≤ i → i < 1064 → goodRank i=true := batchCheck_ok _ 1060 4 (by decide +kernel)
theorem RankAt1064 : ∀ i, 1064 ≤ i → i < 1068 → goodRank i=true := batchCheck_ok _ 1064 4 (by decide +kernel)
theorem RankAt1068 : ∀ i, 1068 ≤ i → i < 1072 → goodRank i=true := batchCheck_ok _ 1068 4 (by decide +kernel)
theorem RankAt1072 : ∀ i, 1072 ≤ i → i < 1076 → goodRank i=true := batchCheck_ok _ 1072 4 (by decide +kernel)
theorem RankAt1076 : ∀ i, 1076 ≤ i → i < 1080 → goodRank i=true := batchCheck_ok _ 1076 4 (by decide +kernel)
theorem RankAt1080 : ∀ i, 1080 ≤ i → i < 1084 → goodRank i=true := batchCheck_ok _ 1080 4 (by decide +kernel)
theorem RankAt1084 : ∀ i, 1084 ≤ i → i < 1088 → goodRank i=true := batchCheck_ok _ 1084 4 (by decide +kernel)
theorem RankAt1024To1032 : ∀ i, 1024 ≤ i → i < 1032 → goodRank i=true := check_join RankAt1024 RankAt1028
theorem RankAt1032To1040 : ∀ i, 1032 ≤ i → i < 1040 → goodRank i=true := check_join RankAt1032 RankAt1036
theorem RankAt1024To1040 : ∀ i, 1024 ≤ i → i < 1040 → goodRank i=true := check_join RankAt1024To1032 RankAt1032To1040
theorem RankAt1040To1048 : ∀ i, 1040 ≤ i → i < 1048 → goodRank i=true := check_join RankAt1040 RankAt1044
theorem RankAt1048To1056 : ∀ i, 1048 ≤ i → i < 1056 → goodRank i=true := check_join RankAt1048 RankAt1052
theorem RankAt1040To1056 : ∀ i, 1040 ≤ i → i < 1056 → goodRank i=true := check_join RankAt1040To1048 RankAt1048To1056
theorem RankAt1024To1056 : ∀ i, 1024 ≤ i → i < 1056 → goodRank i=true := check_join RankAt1024To1040 RankAt1040To1056
theorem RankAt1056To1064 : ∀ i, 1056 ≤ i → i < 1064 → goodRank i=true := check_join RankAt1056 RankAt1060
theorem RankAt1064To1072 : ∀ i, 1064 ≤ i → i < 1072 → goodRank i=true := check_join RankAt1064 RankAt1068
theorem RankAt1056To1072 : ∀ i, 1056 ≤ i → i < 1072 → goodRank i=true := check_join RankAt1056To1064 RankAt1064To1072
theorem RankAt1072To1080 : ∀ i, 1072 ≤ i → i < 1080 → goodRank i=true := check_join RankAt1072 RankAt1076
theorem RankAt1080To1088 : ∀ i, 1080 ≤ i → i < 1088 → goodRank i=true := check_join RankAt1080 RankAt1084
theorem RankAt1072To1088 : ∀ i, 1072 ≤ i → i < 1088 → goodRank i=true := check_join RankAt1072To1080 RankAt1080To1088
theorem RankAt1056To1088 : ∀ i, 1056 ≤ i → i < 1088 → goodRank i=true := check_join RankAt1056To1072 RankAt1072To1088
theorem RankAt1024To1088 : ∀ i, 1024 ≤ i → i < 1088 → goodRank i=true := check_join RankAt1024To1056 RankAt1056To1088
end FiroozCount.BaseLookups15
