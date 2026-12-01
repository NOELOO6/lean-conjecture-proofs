import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt640 : ∀ i, 640 ≤ i → i < 644 → goodRank i=true := batchCheck_ok _ 640 4 (by decide +kernel)
theorem RankAt644 : ∀ i, 644 ≤ i → i < 648 → goodRank i=true := batchCheck_ok _ 644 4 (by decide +kernel)
theorem RankAt648 : ∀ i, 648 ≤ i → i < 652 → goodRank i=true := batchCheck_ok _ 648 4 (by decide +kernel)
theorem RankAt652 : ∀ i, 652 ≤ i → i < 656 → goodRank i=true := batchCheck_ok _ 652 4 (by decide +kernel)
theorem RankAt656 : ∀ i, 656 ≤ i → i < 660 → goodRank i=true := batchCheck_ok _ 656 4 (by decide +kernel)
theorem RankAt660 : ∀ i, 660 ≤ i → i < 664 → goodRank i=true := batchCheck_ok _ 660 4 (by decide +kernel)
theorem RankAt664 : ∀ i, 664 ≤ i → i < 668 → goodRank i=true := batchCheck_ok _ 664 4 (by decide +kernel)
theorem RankAt668 : ∀ i, 668 ≤ i → i < 672 → goodRank i=true := batchCheck_ok _ 668 4 (by decide +kernel)
theorem RankAt672 : ∀ i, 672 ≤ i → i < 676 → goodRank i=true := batchCheck_ok _ 672 4 (by decide +kernel)
theorem RankAt676 : ∀ i, 676 ≤ i → i < 680 → goodRank i=true := batchCheck_ok _ 676 4 (by decide +kernel)
theorem RankAt680 : ∀ i, 680 ≤ i → i < 684 → goodRank i=true := batchCheck_ok _ 680 4 (by decide +kernel)
theorem RankAt684 : ∀ i, 684 ≤ i → i < 688 → goodRank i=true := batchCheck_ok _ 684 4 (by decide +kernel)
theorem RankAt688 : ∀ i, 688 ≤ i → i < 692 → goodRank i=true := batchCheck_ok _ 688 4 (by decide +kernel)
theorem RankAt692 : ∀ i, 692 ≤ i → i < 696 → goodRank i=true := batchCheck_ok _ 692 4 (by decide +kernel)
theorem RankAt696 : ∀ i, 696 ≤ i → i < 700 → goodRank i=true := batchCheck_ok _ 696 4 (by decide +kernel)
theorem RankAt700 : ∀ i, 700 ≤ i → i < 704 → goodRank i=true := batchCheck_ok _ 700 4 (by decide +kernel)
theorem RankAt640To648 : ∀ i, 640 ≤ i → i < 648 → goodRank i=true := check_join RankAt640 RankAt644
theorem RankAt648To656 : ∀ i, 648 ≤ i → i < 656 → goodRank i=true := check_join RankAt648 RankAt652
theorem RankAt640To656 : ∀ i, 640 ≤ i → i < 656 → goodRank i=true := check_join RankAt640To648 RankAt648To656
theorem RankAt656To664 : ∀ i, 656 ≤ i → i < 664 → goodRank i=true := check_join RankAt656 RankAt660
theorem RankAt664To672 : ∀ i, 664 ≤ i → i < 672 → goodRank i=true := check_join RankAt664 RankAt668
theorem RankAt656To672 : ∀ i, 656 ≤ i → i < 672 → goodRank i=true := check_join RankAt656To664 RankAt664To672
theorem RankAt640To672 : ∀ i, 640 ≤ i → i < 672 → goodRank i=true := check_join RankAt640To656 RankAt656To672
theorem RankAt672To680 : ∀ i, 672 ≤ i → i < 680 → goodRank i=true := check_join RankAt672 RankAt676
theorem RankAt680To688 : ∀ i, 680 ≤ i → i < 688 → goodRank i=true := check_join RankAt680 RankAt684
theorem RankAt672To688 : ∀ i, 672 ≤ i → i < 688 → goodRank i=true := check_join RankAt672To680 RankAt680To688
theorem RankAt688To696 : ∀ i, 688 ≤ i → i < 696 → goodRank i=true := check_join RankAt688 RankAt692
theorem RankAt696To704 : ∀ i, 696 ≤ i → i < 704 → goodRank i=true := check_join RankAt696 RankAt700
theorem RankAt688To704 : ∀ i, 688 ≤ i → i < 704 → goodRank i=true := check_join RankAt688To696 RankAt696To704
theorem RankAt672To704 : ∀ i, 672 ≤ i → i < 704 → goodRank i=true := check_join RankAt672To688 RankAt688To704
theorem RankAt640To704 : ∀ i, 640 ≤ i → i < 704 → goodRank i=true := check_join RankAt640To672 RankAt672To704
end FiroozCount.BaseLookups15
