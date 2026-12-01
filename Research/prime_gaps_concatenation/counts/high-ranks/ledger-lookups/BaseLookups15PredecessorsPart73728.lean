import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt73728 : ∀ i, 73728 ≤ i → i < 73792 → goodGap i=true := batchCheck_ok _ 73728 64 (by decide +kernel)
theorem PredecessorsAt73792 : ∀ i, 73792 ≤ i → i < 73856 → goodGap i=true := batchCheck_ok _ 73792 64 (by decide +kernel)
theorem PredecessorsAt73856 : ∀ i, 73856 ≤ i → i < 73920 → goodGap i=true := batchCheck_ok _ 73856 64 (by decide +kernel)
theorem PredecessorsAt73920 : ∀ i, 73920 ≤ i → i < 73984 → goodGap i=true := batchCheck_ok _ 73920 64 (by decide +kernel)
theorem PredecessorsAt73984 : ∀ i, 73984 ≤ i → i < 74048 → goodGap i=true := batchCheck_ok _ 73984 64 (by decide +kernel)
theorem PredecessorsAt74048 : ∀ i, 74048 ≤ i → i < 74112 → goodGap i=true := batchCheck_ok _ 74048 64 (by decide +kernel)
theorem PredecessorsAt74112 : ∀ i, 74112 ≤ i → i < 74176 → goodGap i=true := batchCheck_ok _ 74112 64 (by decide +kernel)
theorem PredecessorsAt74176 : ∀ i, 74176 ≤ i → i < 74240 → goodGap i=true := batchCheck_ok _ 74176 64 (by decide +kernel)
theorem PredecessorsAt74240 : ∀ i, 74240 ≤ i → i < 74304 → goodGap i=true := batchCheck_ok _ 74240 64 (by decide +kernel)
theorem PredecessorsAt74304 : ∀ i, 74304 ≤ i → i < 74368 → goodGap i=true := batchCheck_ok _ 74304 64 (by decide +kernel)
theorem PredecessorsAt74368 : ∀ i, 74368 ≤ i → i < 74432 → goodGap i=true := batchCheck_ok _ 74368 64 (by decide +kernel)
theorem PredecessorsAt74432 : ∀ i, 74432 ≤ i → i < 74496 → goodGap i=true := batchCheck_ok _ 74432 64 (by decide +kernel)
theorem PredecessorsAt74496 : ∀ i, 74496 ≤ i → i < 74560 → goodGap i=true := batchCheck_ok _ 74496 64 (by decide +kernel)
theorem PredecessorsAt74560 : ∀ i, 74560 ≤ i → i < 74624 → goodGap i=true := batchCheck_ok _ 74560 64 (by decide +kernel)
theorem PredecessorsAt74624 : ∀ i, 74624 ≤ i → i < 74688 → goodGap i=true := batchCheck_ok _ 74624 64 (by decide +kernel)
theorem PredecessorsAt74688 : ∀ i, 74688 ≤ i → i < 74752 → goodGap i=true := batchCheck_ok _ 74688 64 (by decide +kernel)
theorem PredecessorsAt74752 : ∀ i, 74752 ≤ i → i < 74816 → goodGap i=true := batchCheck_ok _ 74752 64 (by decide +kernel)
theorem PredecessorsAt74816 : ∀ i, 74816 ≤ i → i < 74880 → goodGap i=true := batchCheck_ok _ 74816 64 (by decide +kernel)
theorem PredecessorsAt74880 : ∀ i, 74880 ≤ i → i < 74944 → goodGap i=true := batchCheck_ok _ 74880 64 (by decide +kernel)
theorem PredecessorsAt74944 : ∀ i, 74944 ≤ i → i < 75008 → goodGap i=true := batchCheck_ok _ 74944 64 (by decide +kernel)
theorem PredecessorsAt75008 : ∀ i, 75008 ≤ i → i < 75072 → goodGap i=true := batchCheck_ok _ 75008 64 (by decide +kernel)
theorem PredecessorsAt75072 : ∀ i, 75072 ≤ i → i < 75136 → goodGap i=true := batchCheck_ok _ 75072 64 (by decide +kernel)
theorem PredecessorsAt75136 : ∀ i, 75136 ≤ i → i < 75200 → goodGap i=true := batchCheck_ok _ 75136 64 (by decide +kernel)
theorem PredecessorsAt75200 : ∀ i, 75200 ≤ i → i < 75264 → goodGap i=true := batchCheck_ok _ 75200 64 (by decide +kernel)
theorem PredecessorsAt75264 : ∀ i, 75264 ≤ i → i < 75328 → goodGap i=true := batchCheck_ok _ 75264 64 (by decide +kernel)
theorem PredecessorsAt75328 : ∀ i, 75328 ≤ i → i < 75392 → goodGap i=true := batchCheck_ok _ 75328 64 (by decide +kernel)
theorem PredecessorsAt75392 : ∀ i, 75392 ≤ i → i < 75456 → goodGap i=true := batchCheck_ok _ 75392 64 (by decide +kernel)
theorem PredecessorsAt75456 : ∀ i, 75456 ≤ i → i < 75520 → goodGap i=true := batchCheck_ok _ 75456 64 (by decide +kernel)
theorem PredecessorsAt75520 : ∀ i, 75520 ≤ i → i < 75584 → goodGap i=true := batchCheck_ok _ 75520 64 (by decide +kernel)
theorem PredecessorsAt75584 : ∀ i, 75584 ≤ i → i < 75648 → goodGap i=true := batchCheck_ok _ 75584 64 (by decide +kernel)
theorem PredecessorsAt75648 : ∀ i, 75648 ≤ i → i < 75712 → goodGap i=true := batchCheck_ok _ 75648 64 (by decide +kernel)
theorem PredecessorsAt75712 : ∀ i, 75712 ≤ i → i < 75776 → goodGap i=true := batchCheck_ok _ 75712 64 (by decide +kernel)
theorem PredecessorsAt73728To73856 : ∀ i, 73728 ≤ i → i < 73856 → goodGap i=true := check_join PredecessorsAt73728 PredecessorsAt73792
theorem PredecessorsAt73856To73984 : ∀ i, 73856 ≤ i → i < 73984 → goodGap i=true := check_join PredecessorsAt73856 PredecessorsAt73920
theorem PredecessorsAt73728To73984 : ∀ i, 73728 ≤ i → i < 73984 → goodGap i=true := check_join PredecessorsAt73728To73856 PredecessorsAt73856To73984
theorem PredecessorsAt73984To74112 : ∀ i, 73984 ≤ i → i < 74112 → goodGap i=true := check_join PredecessorsAt73984 PredecessorsAt74048
theorem PredecessorsAt74112To74240 : ∀ i, 74112 ≤ i → i < 74240 → goodGap i=true := check_join PredecessorsAt74112 PredecessorsAt74176
theorem PredecessorsAt73984To74240 : ∀ i, 73984 ≤ i → i < 74240 → goodGap i=true := check_join PredecessorsAt73984To74112 PredecessorsAt74112To74240
theorem PredecessorsAt73728To74240 : ∀ i, 73728 ≤ i → i < 74240 → goodGap i=true := check_join PredecessorsAt73728To73984 PredecessorsAt73984To74240
theorem PredecessorsAt74240To74368 : ∀ i, 74240 ≤ i → i < 74368 → goodGap i=true := check_join PredecessorsAt74240 PredecessorsAt74304
theorem PredecessorsAt74368To74496 : ∀ i, 74368 ≤ i → i < 74496 → goodGap i=true := check_join PredecessorsAt74368 PredecessorsAt74432
theorem PredecessorsAt74240To74496 : ∀ i, 74240 ≤ i → i < 74496 → goodGap i=true := check_join PredecessorsAt74240To74368 PredecessorsAt74368To74496
theorem PredecessorsAt74496To74624 : ∀ i, 74496 ≤ i → i < 74624 → goodGap i=true := check_join PredecessorsAt74496 PredecessorsAt74560
theorem PredecessorsAt74624To74752 : ∀ i, 74624 ≤ i → i < 74752 → goodGap i=true := check_join PredecessorsAt74624 PredecessorsAt74688
theorem PredecessorsAt74496To74752 : ∀ i, 74496 ≤ i → i < 74752 → goodGap i=true := check_join PredecessorsAt74496To74624 PredecessorsAt74624To74752
theorem PredecessorsAt74240To74752 : ∀ i, 74240 ≤ i → i < 74752 → goodGap i=true := check_join PredecessorsAt74240To74496 PredecessorsAt74496To74752
theorem PredecessorsAt73728To74752 : ∀ i, 73728 ≤ i → i < 74752 → goodGap i=true := check_join PredecessorsAt73728To74240 PredecessorsAt74240To74752
theorem PredecessorsAt74752To74880 : ∀ i, 74752 ≤ i → i < 74880 → goodGap i=true := check_join PredecessorsAt74752 PredecessorsAt74816
theorem PredecessorsAt74880To75008 : ∀ i, 74880 ≤ i → i < 75008 → goodGap i=true := check_join PredecessorsAt74880 PredecessorsAt74944
theorem PredecessorsAt74752To75008 : ∀ i, 74752 ≤ i → i < 75008 → goodGap i=true := check_join PredecessorsAt74752To74880 PredecessorsAt74880To75008
theorem PredecessorsAt75008To75136 : ∀ i, 75008 ≤ i → i < 75136 → goodGap i=true := check_join PredecessorsAt75008 PredecessorsAt75072
theorem PredecessorsAt75136To75264 : ∀ i, 75136 ≤ i → i < 75264 → goodGap i=true := check_join PredecessorsAt75136 PredecessorsAt75200
theorem PredecessorsAt75008To75264 : ∀ i, 75008 ≤ i → i < 75264 → goodGap i=true := check_join PredecessorsAt75008To75136 PredecessorsAt75136To75264
theorem PredecessorsAt74752To75264 : ∀ i, 74752 ≤ i → i < 75264 → goodGap i=true := check_join PredecessorsAt74752To75008 PredecessorsAt75008To75264
theorem PredecessorsAt75264To75392 : ∀ i, 75264 ≤ i → i < 75392 → goodGap i=true := check_join PredecessorsAt75264 PredecessorsAt75328
theorem PredecessorsAt75392To75520 : ∀ i, 75392 ≤ i → i < 75520 → goodGap i=true := check_join PredecessorsAt75392 PredecessorsAt75456
theorem PredecessorsAt75264To75520 : ∀ i, 75264 ≤ i → i < 75520 → goodGap i=true := check_join PredecessorsAt75264To75392 PredecessorsAt75392To75520
theorem PredecessorsAt75520To75648 : ∀ i, 75520 ≤ i → i < 75648 → goodGap i=true := check_join PredecessorsAt75520 PredecessorsAt75584
theorem PredecessorsAt75648To75776 : ∀ i, 75648 ≤ i → i < 75776 → goodGap i=true := check_join PredecessorsAt75648 PredecessorsAt75712
theorem PredecessorsAt75520To75776 : ∀ i, 75520 ≤ i → i < 75776 → goodGap i=true := check_join PredecessorsAt75520To75648 PredecessorsAt75648To75776
theorem PredecessorsAt75264To75776 : ∀ i, 75264 ≤ i → i < 75776 → goodGap i=true := check_join PredecessorsAt75264To75520 PredecessorsAt75520To75776
theorem PredecessorsAt74752To75776 : ∀ i, 74752 ≤ i → i < 75776 → goodGap i=true := check_join PredecessorsAt74752To75264 PredecessorsAt75264To75776
theorem PredecessorsAt73728To75776 : ∀ i, 73728 ≤ i → i < 75776 → goodGap i=true := check_join PredecessorsAt73728To74752 PredecessorsAt74752To75776
end FiroozCount.BaseLookups15
