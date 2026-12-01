import BaseLookups15RankInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem RankAt576 : ∀ i, 576 ≤ i → i < 580 → goodRank i=true := batchCheck_ok _ 576 4 (by decide +kernel)
theorem RankAt580 : ∀ i, 580 ≤ i → i < 584 → goodRank i=true := batchCheck_ok _ 580 4 (by decide +kernel)
theorem RankAt584 : ∀ i, 584 ≤ i → i < 588 → goodRank i=true := batchCheck_ok _ 584 4 (by decide +kernel)
theorem RankAt588 : ∀ i, 588 ≤ i → i < 592 → goodRank i=true := batchCheck_ok _ 588 4 (by decide +kernel)
theorem RankAt592 : ∀ i, 592 ≤ i → i < 596 → goodRank i=true := batchCheck_ok _ 592 4 (by decide +kernel)
theorem RankAt596 : ∀ i, 596 ≤ i → i < 600 → goodRank i=true := batchCheck_ok _ 596 4 (by decide +kernel)
theorem RankAt600 : ∀ i, 600 ≤ i → i < 604 → goodRank i=true := batchCheck_ok _ 600 4 (by decide +kernel)
theorem RankAt604 : ∀ i, 604 ≤ i → i < 608 → goodRank i=true := batchCheck_ok _ 604 4 (by decide +kernel)
theorem RankAt608 : ∀ i, 608 ≤ i → i < 612 → goodRank i=true := batchCheck_ok _ 608 4 (by decide +kernel)
theorem RankAt612 : ∀ i, 612 ≤ i → i < 616 → goodRank i=true := batchCheck_ok _ 612 4 (by decide +kernel)
theorem RankAt616 : ∀ i, 616 ≤ i → i < 620 → goodRank i=true := batchCheck_ok _ 616 4 (by decide +kernel)
theorem RankAt620 : ∀ i, 620 ≤ i → i < 624 → goodRank i=true := batchCheck_ok _ 620 4 (by decide +kernel)
theorem RankAt624 : ∀ i, 624 ≤ i → i < 628 → goodRank i=true := batchCheck_ok _ 624 4 (by decide +kernel)
theorem RankAt628 : ∀ i, 628 ≤ i → i < 632 → goodRank i=true := batchCheck_ok _ 628 4 (by decide +kernel)
theorem RankAt632 : ∀ i, 632 ≤ i → i < 636 → goodRank i=true := batchCheck_ok _ 632 4 (by decide +kernel)
theorem RankAt636 : ∀ i, 636 ≤ i → i < 640 → goodRank i=true := batchCheck_ok _ 636 4 (by decide +kernel)
theorem RankAt576To584 : ∀ i, 576 ≤ i → i < 584 → goodRank i=true := check_join RankAt576 RankAt580
theorem RankAt584To592 : ∀ i, 584 ≤ i → i < 592 → goodRank i=true := check_join RankAt584 RankAt588
theorem RankAt576To592 : ∀ i, 576 ≤ i → i < 592 → goodRank i=true := check_join RankAt576To584 RankAt584To592
theorem RankAt592To600 : ∀ i, 592 ≤ i → i < 600 → goodRank i=true := check_join RankAt592 RankAt596
theorem RankAt600To608 : ∀ i, 600 ≤ i → i < 608 → goodRank i=true := check_join RankAt600 RankAt604
theorem RankAt592To608 : ∀ i, 592 ≤ i → i < 608 → goodRank i=true := check_join RankAt592To600 RankAt600To608
theorem RankAt576To608 : ∀ i, 576 ≤ i → i < 608 → goodRank i=true := check_join RankAt576To592 RankAt592To608
theorem RankAt608To616 : ∀ i, 608 ≤ i → i < 616 → goodRank i=true := check_join RankAt608 RankAt612
theorem RankAt616To624 : ∀ i, 616 ≤ i → i < 624 → goodRank i=true := check_join RankAt616 RankAt620
theorem RankAt608To624 : ∀ i, 608 ≤ i → i < 624 → goodRank i=true := check_join RankAt608To616 RankAt616To624
theorem RankAt624To632 : ∀ i, 624 ≤ i → i < 632 → goodRank i=true := check_join RankAt624 RankAt628
theorem RankAt632To640 : ∀ i, 632 ≤ i → i < 640 → goodRank i=true := check_join RankAt632 RankAt636
theorem RankAt624To640 : ∀ i, 624 ≤ i → i < 640 → goodRank i=true := check_join RankAt624To632 RankAt632To640
theorem RankAt608To640 : ∀ i, 608 ≤ i → i < 640 → goodRank i=true := check_join RankAt608To624 RankAt624To640
theorem RankAt576To640 : ∀ i, 576 ≤ i → i < 640 → goodRank i=true := check_join RankAt576To608 RankAt608To640
end FiroozCount.BaseLookups15
