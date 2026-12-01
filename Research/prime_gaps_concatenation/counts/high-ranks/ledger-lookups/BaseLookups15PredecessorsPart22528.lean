import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt22528 : ∀ i, 22528 ≤ i → i < 22592 → goodGap i=true := batchCheck_ok _ 22528 64 (by decide +kernel)
theorem PredecessorsAt22592 : ∀ i, 22592 ≤ i → i < 22656 → goodGap i=true := batchCheck_ok _ 22592 64 (by decide +kernel)
theorem PredecessorsAt22656 : ∀ i, 22656 ≤ i → i < 22720 → goodGap i=true := batchCheck_ok _ 22656 64 (by decide +kernel)
theorem PredecessorsAt22720 : ∀ i, 22720 ≤ i → i < 22784 → goodGap i=true := batchCheck_ok _ 22720 64 (by decide +kernel)
theorem PredecessorsAt22784 : ∀ i, 22784 ≤ i → i < 22848 → goodGap i=true := batchCheck_ok _ 22784 64 (by decide +kernel)
theorem PredecessorsAt22848 : ∀ i, 22848 ≤ i → i < 22912 → goodGap i=true := batchCheck_ok _ 22848 64 (by decide +kernel)
theorem PredecessorsAt22912 : ∀ i, 22912 ≤ i → i < 22976 → goodGap i=true := batchCheck_ok _ 22912 64 (by decide +kernel)
theorem PredecessorsAt22976 : ∀ i, 22976 ≤ i → i < 23040 → goodGap i=true := batchCheck_ok _ 22976 64 (by decide +kernel)
theorem PredecessorsAt23040 : ∀ i, 23040 ≤ i → i < 23104 → goodGap i=true := batchCheck_ok _ 23040 64 (by decide +kernel)
theorem PredecessorsAt23104 : ∀ i, 23104 ≤ i → i < 23168 → goodGap i=true := batchCheck_ok _ 23104 64 (by decide +kernel)
theorem PredecessorsAt23168 : ∀ i, 23168 ≤ i → i < 23232 → goodGap i=true := batchCheck_ok _ 23168 64 (by decide +kernel)
theorem PredecessorsAt23232 : ∀ i, 23232 ≤ i → i < 23296 → goodGap i=true := batchCheck_ok _ 23232 64 (by decide +kernel)
theorem PredecessorsAt23296 : ∀ i, 23296 ≤ i → i < 23360 → goodGap i=true := batchCheck_ok _ 23296 64 (by decide +kernel)
theorem PredecessorsAt23360 : ∀ i, 23360 ≤ i → i < 23424 → goodGap i=true := batchCheck_ok _ 23360 64 (by decide +kernel)
theorem PredecessorsAt23424 : ∀ i, 23424 ≤ i → i < 23488 → goodGap i=true := batchCheck_ok _ 23424 64 (by decide +kernel)
theorem PredecessorsAt23488 : ∀ i, 23488 ≤ i → i < 23552 → goodGap i=true := batchCheck_ok _ 23488 64 (by decide +kernel)
theorem PredecessorsAt23552 : ∀ i, 23552 ≤ i → i < 23616 → goodGap i=true := batchCheck_ok _ 23552 64 (by decide +kernel)
theorem PredecessorsAt23616 : ∀ i, 23616 ≤ i → i < 23680 → goodGap i=true := batchCheck_ok _ 23616 64 (by decide +kernel)
theorem PredecessorsAt23680 : ∀ i, 23680 ≤ i → i < 23744 → goodGap i=true := batchCheck_ok _ 23680 64 (by decide +kernel)
theorem PredecessorsAt23744 : ∀ i, 23744 ≤ i → i < 23808 → goodGap i=true := batchCheck_ok _ 23744 64 (by decide +kernel)
theorem PredecessorsAt23808 : ∀ i, 23808 ≤ i → i < 23872 → goodGap i=true := batchCheck_ok _ 23808 64 (by decide +kernel)
theorem PredecessorsAt23872 : ∀ i, 23872 ≤ i → i < 23936 → goodGap i=true := batchCheck_ok _ 23872 64 (by decide +kernel)
theorem PredecessorsAt23936 : ∀ i, 23936 ≤ i → i < 24000 → goodGap i=true := batchCheck_ok _ 23936 64 (by decide +kernel)
theorem PredecessorsAt24000 : ∀ i, 24000 ≤ i → i < 24064 → goodGap i=true := batchCheck_ok _ 24000 64 (by decide +kernel)
theorem PredecessorsAt24064 : ∀ i, 24064 ≤ i → i < 24128 → goodGap i=true := batchCheck_ok _ 24064 64 (by decide +kernel)
theorem PredecessorsAt24128 : ∀ i, 24128 ≤ i → i < 24192 → goodGap i=true := batchCheck_ok _ 24128 64 (by decide +kernel)
theorem PredecessorsAt24192 : ∀ i, 24192 ≤ i → i < 24256 → goodGap i=true := batchCheck_ok _ 24192 64 (by decide +kernel)
theorem PredecessorsAt24256 : ∀ i, 24256 ≤ i → i < 24320 → goodGap i=true := batchCheck_ok _ 24256 64 (by decide +kernel)
theorem PredecessorsAt24320 : ∀ i, 24320 ≤ i → i < 24384 → goodGap i=true := batchCheck_ok _ 24320 64 (by decide +kernel)
theorem PredecessorsAt24384 : ∀ i, 24384 ≤ i → i < 24448 → goodGap i=true := batchCheck_ok _ 24384 64 (by decide +kernel)
theorem PredecessorsAt24448 : ∀ i, 24448 ≤ i → i < 24512 → goodGap i=true := batchCheck_ok _ 24448 64 (by decide +kernel)
theorem PredecessorsAt24512 : ∀ i, 24512 ≤ i → i < 24576 → goodGap i=true := batchCheck_ok _ 24512 64 (by decide +kernel)
theorem PredecessorsAt22528To22656 : ∀ i, 22528 ≤ i → i < 22656 → goodGap i=true := check_join PredecessorsAt22528 PredecessorsAt22592
theorem PredecessorsAt22656To22784 : ∀ i, 22656 ≤ i → i < 22784 → goodGap i=true := check_join PredecessorsAt22656 PredecessorsAt22720
theorem PredecessorsAt22528To22784 : ∀ i, 22528 ≤ i → i < 22784 → goodGap i=true := check_join PredecessorsAt22528To22656 PredecessorsAt22656To22784
theorem PredecessorsAt22784To22912 : ∀ i, 22784 ≤ i → i < 22912 → goodGap i=true := check_join PredecessorsAt22784 PredecessorsAt22848
theorem PredecessorsAt22912To23040 : ∀ i, 22912 ≤ i → i < 23040 → goodGap i=true := check_join PredecessorsAt22912 PredecessorsAt22976
theorem PredecessorsAt22784To23040 : ∀ i, 22784 ≤ i → i < 23040 → goodGap i=true := check_join PredecessorsAt22784To22912 PredecessorsAt22912To23040
theorem PredecessorsAt22528To23040 : ∀ i, 22528 ≤ i → i < 23040 → goodGap i=true := check_join PredecessorsAt22528To22784 PredecessorsAt22784To23040
theorem PredecessorsAt23040To23168 : ∀ i, 23040 ≤ i → i < 23168 → goodGap i=true := check_join PredecessorsAt23040 PredecessorsAt23104
theorem PredecessorsAt23168To23296 : ∀ i, 23168 ≤ i → i < 23296 → goodGap i=true := check_join PredecessorsAt23168 PredecessorsAt23232
theorem PredecessorsAt23040To23296 : ∀ i, 23040 ≤ i → i < 23296 → goodGap i=true := check_join PredecessorsAt23040To23168 PredecessorsAt23168To23296
theorem PredecessorsAt23296To23424 : ∀ i, 23296 ≤ i → i < 23424 → goodGap i=true := check_join PredecessorsAt23296 PredecessorsAt23360
theorem PredecessorsAt23424To23552 : ∀ i, 23424 ≤ i → i < 23552 → goodGap i=true := check_join PredecessorsAt23424 PredecessorsAt23488
theorem PredecessorsAt23296To23552 : ∀ i, 23296 ≤ i → i < 23552 → goodGap i=true := check_join PredecessorsAt23296To23424 PredecessorsAt23424To23552
theorem PredecessorsAt23040To23552 : ∀ i, 23040 ≤ i → i < 23552 → goodGap i=true := check_join PredecessorsAt23040To23296 PredecessorsAt23296To23552
theorem PredecessorsAt22528To23552 : ∀ i, 22528 ≤ i → i < 23552 → goodGap i=true := check_join PredecessorsAt22528To23040 PredecessorsAt23040To23552
theorem PredecessorsAt23552To23680 : ∀ i, 23552 ≤ i → i < 23680 → goodGap i=true := check_join PredecessorsAt23552 PredecessorsAt23616
theorem PredecessorsAt23680To23808 : ∀ i, 23680 ≤ i → i < 23808 → goodGap i=true := check_join PredecessorsAt23680 PredecessorsAt23744
theorem PredecessorsAt23552To23808 : ∀ i, 23552 ≤ i → i < 23808 → goodGap i=true := check_join PredecessorsAt23552To23680 PredecessorsAt23680To23808
theorem PredecessorsAt23808To23936 : ∀ i, 23808 ≤ i → i < 23936 → goodGap i=true := check_join PredecessorsAt23808 PredecessorsAt23872
theorem PredecessorsAt23936To24064 : ∀ i, 23936 ≤ i → i < 24064 → goodGap i=true := check_join PredecessorsAt23936 PredecessorsAt24000
theorem PredecessorsAt23808To24064 : ∀ i, 23808 ≤ i → i < 24064 → goodGap i=true := check_join PredecessorsAt23808To23936 PredecessorsAt23936To24064
theorem PredecessorsAt23552To24064 : ∀ i, 23552 ≤ i → i < 24064 → goodGap i=true := check_join PredecessorsAt23552To23808 PredecessorsAt23808To24064
theorem PredecessorsAt24064To24192 : ∀ i, 24064 ≤ i → i < 24192 → goodGap i=true := check_join PredecessorsAt24064 PredecessorsAt24128
theorem PredecessorsAt24192To24320 : ∀ i, 24192 ≤ i → i < 24320 → goodGap i=true := check_join PredecessorsAt24192 PredecessorsAt24256
theorem PredecessorsAt24064To24320 : ∀ i, 24064 ≤ i → i < 24320 → goodGap i=true := check_join PredecessorsAt24064To24192 PredecessorsAt24192To24320
theorem PredecessorsAt24320To24448 : ∀ i, 24320 ≤ i → i < 24448 → goodGap i=true := check_join PredecessorsAt24320 PredecessorsAt24384
theorem PredecessorsAt24448To24576 : ∀ i, 24448 ≤ i → i < 24576 → goodGap i=true := check_join PredecessorsAt24448 PredecessorsAt24512
theorem PredecessorsAt24320To24576 : ∀ i, 24320 ≤ i → i < 24576 → goodGap i=true := check_join PredecessorsAt24320To24448 PredecessorsAt24448To24576
theorem PredecessorsAt24064To24576 : ∀ i, 24064 ≤ i → i < 24576 → goodGap i=true := check_join PredecessorsAt24064To24320 PredecessorsAt24320To24576
theorem PredecessorsAt23552To24576 : ∀ i, 23552 ≤ i → i < 24576 → goodGap i=true := check_join PredecessorsAt23552To24064 PredecessorsAt24064To24576
theorem PredecessorsAt22528To24576 : ∀ i, 22528 ≤ i → i < 24576 → goodGap i=true := check_join PredecessorsAt22528To23552 PredecessorsAt23552To24576
end FiroozCount.BaseLookups15
