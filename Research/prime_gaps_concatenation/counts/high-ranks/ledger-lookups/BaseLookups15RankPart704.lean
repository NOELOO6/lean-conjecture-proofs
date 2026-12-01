import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt704 : ∀ i, 704 ≤ i → i < 708 → goodRank i=true := batchCheck_ok _ 704 4 (by decide +kernel)
theorem RankAt708 : ∀ i, 708 ≤ i → i < 712 → goodRank i=true := batchCheck_ok _ 708 4 (by decide +kernel)
theorem RankAt712 : ∀ i, 712 ≤ i → i < 716 → goodRank i=true := batchCheck_ok _ 712 4 (by decide +kernel)
theorem RankAt716 : ∀ i, 716 ≤ i → i < 720 → goodRank i=true := batchCheck_ok _ 716 4 (by decide +kernel)
theorem RankAt720 : ∀ i, 720 ≤ i → i < 724 → goodRank i=true := batchCheck_ok _ 720 4 (by decide +kernel)
theorem RankAt724 : ∀ i, 724 ≤ i → i < 728 → goodRank i=true := batchCheck_ok _ 724 4 (by decide +kernel)
theorem RankAt728 : ∀ i, 728 ≤ i → i < 732 → goodRank i=true := batchCheck_ok _ 728 4 (by decide +kernel)
theorem RankAt732 : ∀ i, 732 ≤ i → i < 736 → goodRank i=true := batchCheck_ok _ 732 4 (by decide +kernel)
theorem RankAt736 : ∀ i, 736 ≤ i → i < 740 → goodRank i=true := batchCheck_ok _ 736 4 (by decide +kernel)
theorem RankAt740 : ∀ i, 740 ≤ i → i < 744 → goodRank i=true := batchCheck_ok _ 740 4 (by decide +kernel)
theorem RankAt744 : ∀ i, 744 ≤ i → i < 748 → goodRank i=true := batchCheck_ok _ 744 4 (by decide +kernel)
theorem RankAt748 : ∀ i, 748 ≤ i → i < 752 → goodRank i=true := batchCheck_ok _ 748 4 (by decide +kernel)
theorem RankAt752 : ∀ i, 752 ≤ i → i < 756 → goodRank i=true := batchCheck_ok _ 752 4 (by decide +kernel)
theorem RankAt756 : ∀ i, 756 ≤ i → i < 760 → goodRank i=true := batchCheck_ok _ 756 4 (by decide +kernel)
theorem RankAt760 : ∀ i, 760 ≤ i → i < 764 → goodRank i=true := batchCheck_ok _ 760 4 (by decide +kernel)
theorem RankAt764 : ∀ i, 764 ≤ i → i < 768 → goodRank i=true := batchCheck_ok _ 764 4 (by decide +kernel)
theorem RankAt704To712 : ∀ i, 704 ≤ i → i < 712 → goodRank i=true := check_join RankAt704 RankAt708
theorem RankAt712To720 : ∀ i, 712 ≤ i → i < 720 → goodRank i=true := check_join RankAt712 RankAt716
theorem RankAt704To720 : ∀ i, 704 ≤ i → i < 720 → goodRank i=true := check_join RankAt704To712 RankAt712To720
theorem RankAt720To728 : ∀ i, 720 ≤ i → i < 728 → goodRank i=true := check_join RankAt720 RankAt724
theorem RankAt728To736 : ∀ i, 728 ≤ i → i < 736 → goodRank i=true := check_join RankAt728 RankAt732
theorem RankAt720To736 : ∀ i, 720 ≤ i → i < 736 → goodRank i=true := check_join RankAt720To728 RankAt728To736
theorem RankAt704To736 : ∀ i, 704 ≤ i → i < 736 → goodRank i=true := check_join RankAt704To720 RankAt720To736
theorem RankAt736To744 : ∀ i, 736 ≤ i → i < 744 → goodRank i=true := check_join RankAt736 RankAt740
theorem RankAt744To752 : ∀ i, 744 ≤ i → i < 752 → goodRank i=true := check_join RankAt744 RankAt748
theorem RankAt736To752 : ∀ i, 736 ≤ i → i < 752 → goodRank i=true := check_join RankAt736To744 RankAt744To752
theorem RankAt752To760 : ∀ i, 752 ≤ i → i < 760 → goodRank i=true := check_join RankAt752 RankAt756
theorem RankAt760To768 : ∀ i, 760 ≤ i → i < 768 → goodRank i=true := check_join RankAt760 RankAt764
theorem RankAt752To768 : ∀ i, 752 ≤ i → i < 768 → goodRank i=true := check_join RankAt752To760 RankAt760To768
theorem RankAt736To768 : ∀ i, 736 ≤ i → i < 768 → goodRank i=true := check_join RankAt736To752 RankAt752To768
theorem RankAt704To768 : ∀ i, 704 ≤ i → i < 768 → goodRank i=true := check_join RankAt704To736 RankAt736To768
end FiroozCount.BaseLookups15
