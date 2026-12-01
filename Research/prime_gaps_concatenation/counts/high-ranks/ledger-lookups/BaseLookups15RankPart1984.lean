import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt1984 : ∀ i, 1984 ≤ i → i < 1988 → goodRank i=true := batchCheck_ok _ 1984 4 (by decide +kernel)
theorem RankAt1988 : ∀ i, 1988 ≤ i → i < 1992 → goodRank i=true := batchCheck_ok _ 1988 4 (by decide +kernel)
theorem RankAt1992 : ∀ i, 1992 ≤ i → i < 1996 → goodRank i=true := batchCheck_ok _ 1992 4 (by decide +kernel)
theorem RankAt1996 : ∀ i, 1996 ≤ i → i < 2000 → goodRank i=true := batchCheck_ok _ 1996 4 (by decide +kernel)
theorem RankAt2000 : ∀ i, 2000 ≤ i → i < 2004 → goodRank i=true := batchCheck_ok _ 2000 4 (by decide +kernel)
theorem RankAt2004 : ∀ i, 2004 ≤ i → i < 2008 → goodRank i=true := batchCheck_ok _ 2004 4 (by decide +kernel)
theorem RankAt2008 : ∀ i, 2008 ≤ i → i < 2012 → goodRank i=true := batchCheck_ok _ 2008 4 (by decide +kernel)
theorem RankAt2012 : ∀ i, 2012 ≤ i → i < 2016 → goodRank i=true := batchCheck_ok _ 2012 4 (by decide +kernel)
theorem RankAt2016 : ∀ i, 2016 ≤ i → i < 2020 → goodRank i=true := batchCheck_ok _ 2016 4 (by decide +kernel)
theorem RankAt2020 : ∀ i, 2020 ≤ i → i < 2024 → goodRank i=true := batchCheck_ok _ 2020 4 (by decide +kernel)
theorem RankAt2024 : ∀ i, 2024 ≤ i → i < 2028 → goodRank i=true := batchCheck_ok _ 2024 4 (by decide +kernel)
theorem RankAt2028 : ∀ i, 2028 ≤ i → i < 2032 → goodRank i=true := batchCheck_ok _ 2028 4 (by decide +kernel)
theorem RankAt2032 : ∀ i, 2032 ≤ i → i < 2036 → goodRank i=true := batchCheck_ok _ 2032 4 (by decide +kernel)
theorem RankAt2036 : ∀ i, 2036 ≤ i → i < 2040 → goodRank i=true := batchCheck_ok _ 2036 4 (by decide +kernel)
theorem RankAt2040 : ∀ i, 2040 ≤ i → i < 2044 → goodRank i=true := batchCheck_ok _ 2040 4 (by decide +kernel)
theorem RankAt2044 : ∀ i, 2044 ≤ i → i < 2048 → goodRank i=true := batchCheck_ok _ 2044 4 (by decide +kernel)
theorem RankAt1984To1992 : ∀ i, 1984 ≤ i → i < 1992 → goodRank i=true := check_join RankAt1984 RankAt1988
theorem RankAt1992To2000 : ∀ i, 1992 ≤ i → i < 2000 → goodRank i=true := check_join RankAt1992 RankAt1996
theorem RankAt1984To2000 : ∀ i, 1984 ≤ i → i < 2000 → goodRank i=true := check_join RankAt1984To1992 RankAt1992To2000
theorem RankAt2000To2008 : ∀ i, 2000 ≤ i → i < 2008 → goodRank i=true := check_join RankAt2000 RankAt2004
theorem RankAt2008To2016 : ∀ i, 2008 ≤ i → i < 2016 → goodRank i=true := check_join RankAt2008 RankAt2012
theorem RankAt2000To2016 : ∀ i, 2000 ≤ i → i < 2016 → goodRank i=true := check_join RankAt2000To2008 RankAt2008To2016
theorem RankAt1984To2016 : ∀ i, 1984 ≤ i → i < 2016 → goodRank i=true := check_join RankAt1984To2000 RankAt2000To2016
theorem RankAt2016To2024 : ∀ i, 2016 ≤ i → i < 2024 → goodRank i=true := check_join RankAt2016 RankAt2020
theorem RankAt2024To2032 : ∀ i, 2024 ≤ i → i < 2032 → goodRank i=true := check_join RankAt2024 RankAt2028
theorem RankAt2016To2032 : ∀ i, 2016 ≤ i → i < 2032 → goodRank i=true := check_join RankAt2016To2024 RankAt2024To2032
theorem RankAt2032To2040 : ∀ i, 2032 ≤ i → i < 2040 → goodRank i=true := check_join RankAt2032 RankAt2036
theorem RankAt2040To2048 : ∀ i, 2040 ≤ i → i < 2048 → goodRank i=true := check_join RankAt2040 RankAt2044
theorem RankAt2032To2048 : ∀ i, 2032 ≤ i → i < 2048 → goodRank i=true := check_join RankAt2032To2040 RankAt2040To2048
theorem RankAt2016To2048 : ∀ i, 2016 ≤ i → i < 2048 → goodRank i=true := check_join RankAt2016To2032 RankAt2032To2048
theorem RankAt1984To2048 : ∀ i, 1984 ≤ i → i < 2048 → goodRank i=true := check_join RankAt1984To2016 RankAt2016To2048
end FiroozCount.BaseLookups15
