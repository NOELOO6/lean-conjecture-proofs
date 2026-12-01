import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt832 : ∀ i, 832 ≤ i → i < 836 → goodRank i=true := batchCheck_ok _ 832 4 (by decide +kernel)
theorem RankAt836 : ∀ i, 836 ≤ i → i < 840 → goodRank i=true := batchCheck_ok _ 836 4 (by decide +kernel)
theorem RankAt840 : ∀ i, 840 ≤ i → i < 844 → goodRank i=true := batchCheck_ok _ 840 4 (by decide +kernel)
theorem RankAt844 : ∀ i, 844 ≤ i → i < 848 → goodRank i=true := batchCheck_ok _ 844 4 (by decide +kernel)
theorem RankAt848 : ∀ i, 848 ≤ i → i < 852 → goodRank i=true := batchCheck_ok _ 848 4 (by decide +kernel)
theorem RankAt852 : ∀ i, 852 ≤ i → i < 856 → goodRank i=true := batchCheck_ok _ 852 4 (by decide +kernel)
theorem RankAt856 : ∀ i, 856 ≤ i → i < 860 → goodRank i=true := batchCheck_ok _ 856 4 (by decide +kernel)
theorem RankAt860 : ∀ i, 860 ≤ i → i < 864 → goodRank i=true := batchCheck_ok _ 860 4 (by decide +kernel)
theorem RankAt864 : ∀ i, 864 ≤ i → i < 868 → goodRank i=true := batchCheck_ok _ 864 4 (by decide +kernel)
theorem RankAt868 : ∀ i, 868 ≤ i → i < 872 → goodRank i=true := batchCheck_ok _ 868 4 (by decide +kernel)
theorem RankAt872 : ∀ i, 872 ≤ i → i < 876 → goodRank i=true := batchCheck_ok _ 872 4 (by decide +kernel)
theorem RankAt876 : ∀ i, 876 ≤ i → i < 880 → goodRank i=true := batchCheck_ok _ 876 4 (by decide +kernel)
theorem RankAt880 : ∀ i, 880 ≤ i → i < 884 → goodRank i=true := batchCheck_ok _ 880 4 (by decide +kernel)
theorem RankAt884 : ∀ i, 884 ≤ i → i < 888 → goodRank i=true := batchCheck_ok _ 884 4 (by decide +kernel)
theorem RankAt888 : ∀ i, 888 ≤ i → i < 892 → goodRank i=true := batchCheck_ok _ 888 4 (by decide +kernel)
theorem RankAt892 : ∀ i, 892 ≤ i → i < 896 → goodRank i=true := batchCheck_ok _ 892 4 (by decide +kernel)
theorem RankAt832To840 : ∀ i, 832 ≤ i → i < 840 → goodRank i=true := check_join RankAt832 RankAt836
theorem RankAt840To848 : ∀ i, 840 ≤ i → i < 848 → goodRank i=true := check_join RankAt840 RankAt844
theorem RankAt832To848 : ∀ i, 832 ≤ i → i < 848 → goodRank i=true := check_join RankAt832To840 RankAt840To848
theorem RankAt848To856 : ∀ i, 848 ≤ i → i < 856 → goodRank i=true := check_join RankAt848 RankAt852
theorem RankAt856To864 : ∀ i, 856 ≤ i → i < 864 → goodRank i=true := check_join RankAt856 RankAt860
theorem RankAt848To864 : ∀ i, 848 ≤ i → i < 864 → goodRank i=true := check_join RankAt848To856 RankAt856To864
theorem RankAt832To864 : ∀ i, 832 ≤ i → i < 864 → goodRank i=true := check_join RankAt832To848 RankAt848To864
theorem RankAt864To872 : ∀ i, 864 ≤ i → i < 872 → goodRank i=true := check_join RankAt864 RankAt868
theorem RankAt872To880 : ∀ i, 872 ≤ i → i < 880 → goodRank i=true := check_join RankAt872 RankAt876
theorem RankAt864To880 : ∀ i, 864 ≤ i → i < 880 → goodRank i=true := check_join RankAt864To872 RankAt872To880
theorem RankAt880To888 : ∀ i, 880 ≤ i → i < 888 → goodRank i=true := check_join RankAt880 RankAt884
theorem RankAt888To896 : ∀ i, 888 ≤ i → i < 896 → goodRank i=true := check_join RankAt888 RankAt892
theorem RankAt880To896 : ∀ i, 880 ≤ i → i < 896 → goodRank i=true := check_join RankAt880To888 RankAt888To896
theorem RankAt864To896 : ∀ i, 864 ≤ i → i < 896 → goodRank i=true := check_join RankAt864To880 RankAt880To896
theorem RankAt832To896 : ∀ i, 832 ≤ i → i < 896 → goodRank i=true := check_join RankAt832To864 RankAt864To896
end FiroozCount.BaseLookups15
