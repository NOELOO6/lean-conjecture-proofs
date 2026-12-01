import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt768 : ∀ i, 768 ≤ i → i < 772 → goodRank i=true := batchCheck_ok _ 768 4 (by decide +kernel)
theorem RankAt772 : ∀ i, 772 ≤ i → i < 776 → goodRank i=true := batchCheck_ok _ 772 4 (by decide +kernel)
theorem RankAt776 : ∀ i, 776 ≤ i → i < 780 → goodRank i=true := batchCheck_ok _ 776 4 (by decide +kernel)
theorem RankAt780 : ∀ i, 780 ≤ i → i < 784 → goodRank i=true := batchCheck_ok _ 780 4 (by decide +kernel)
theorem RankAt784 : ∀ i, 784 ≤ i → i < 788 → goodRank i=true := batchCheck_ok _ 784 4 (by decide +kernel)
theorem RankAt788 : ∀ i, 788 ≤ i → i < 792 → goodRank i=true := batchCheck_ok _ 788 4 (by decide +kernel)
theorem RankAt792 : ∀ i, 792 ≤ i → i < 796 → goodRank i=true := batchCheck_ok _ 792 4 (by decide +kernel)
theorem RankAt796 : ∀ i, 796 ≤ i → i < 800 → goodRank i=true := batchCheck_ok _ 796 4 (by decide +kernel)
theorem RankAt800 : ∀ i, 800 ≤ i → i < 804 → goodRank i=true := batchCheck_ok _ 800 4 (by decide +kernel)
theorem RankAt804 : ∀ i, 804 ≤ i → i < 808 → goodRank i=true := batchCheck_ok _ 804 4 (by decide +kernel)
theorem RankAt808 : ∀ i, 808 ≤ i → i < 812 → goodRank i=true := batchCheck_ok _ 808 4 (by decide +kernel)
theorem RankAt812 : ∀ i, 812 ≤ i → i < 816 → goodRank i=true := batchCheck_ok _ 812 4 (by decide +kernel)
theorem RankAt816 : ∀ i, 816 ≤ i → i < 820 → goodRank i=true := batchCheck_ok _ 816 4 (by decide +kernel)
theorem RankAt820 : ∀ i, 820 ≤ i → i < 824 → goodRank i=true := batchCheck_ok _ 820 4 (by decide +kernel)
theorem RankAt824 : ∀ i, 824 ≤ i → i < 828 → goodRank i=true := batchCheck_ok _ 824 4 (by decide +kernel)
theorem RankAt828 : ∀ i, 828 ≤ i → i < 832 → goodRank i=true := batchCheck_ok _ 828 4 (by decide +kernel)
theorem RankAt768To776 : ∀ i, 768 ≤ i → i < 776 → goodRank i=true := check_join RankAt768 RankAt772
theorem RankAt776To784 : ∀ i, 776 ≤ i → i < 784 → goodRank i=true := check_join RankAt776 RankAt780
theorem RankAt768To784 : ∀ i, 768 ≤ i → i < 784 → goodRank i=true := check_join RankAt768To776 RankAt776To784
theorem RankAt784To792 : ∀ i, 784 ≤ i → i < 792 → goodRank i=true := check_join RankAt784 RankAt788
theorem RankAt792To800 : ∀ i, 792 ≤ i → i < 800 → goodRank i=true := check_join RankAt792 RankAt796
theorem RankAt784To800 : ∀ i, 784 ≤ i → i < 800 → goodRank i=true := check_join RankAt784To792 RankAt792To800
theorem RankAt768To800 : ∀ i, 768 ≤ i → i < 800 → goodRank i=true := check_join RankAt768To784 RankAt784To800
theorem RankAt800To808 : ∀ i, 800 ≤ i → i < 808 → goodRank i=true := check_join RankAt800 RankAt804
theorem RankAt808To816 : ∀ i, 808 ≤ i → i < 816 → goodRank i=true := check_join RankAt808 RankAt812
theorem RankAt800To816 : ∀ i, 800 ≤ i → i < 816 → goodRank i=true := check_join RankAt800To808 RankAt808To816
theorem RankAt816To824 : ∀ i, 816 ≤ i → i < 824 → goodRank i=true := check_join RankAt816 RankAt820
theorem RankAt824To832 : ∀ i, 824 ≤ i → i < 832 → goodRank i=true := check_join RankAt824 RankAt828
theorem RankAt816To832 : ∀ i, 816 ≤ i → i < 832 → goodRank i=true := check_join RankAt816To824 RankAt824To832
theorem RankAt800To832 : ∀ i, 800 ≤ i → i < 832 → goodRank i=true := check_join RankAt800To816 RankAt816To832
theorem RankAt768To832 : ∀ i, 768 ≤ i → i < 832 → goodRank i=true := check_join RankAt768To800 RankAt800To832
end FiroozCount.BaseLookups15
