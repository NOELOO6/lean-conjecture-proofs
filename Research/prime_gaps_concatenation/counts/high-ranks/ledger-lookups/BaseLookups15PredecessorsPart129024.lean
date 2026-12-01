import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt129024 : ∀ i, 129024 ≤ i → i < 129088 → goodGap i=true := batchCheck_ok _ 129024 64 (by decide +kernel)
theorem PredecessorsAt129088 : ∀ i, 129088 ≤ i → i < 129152 → goodGap i=true := batchCheck_ok _ 129088 64 (by decide +kernel)
theorem PredecessorsAt129152 : ∀ i, 129152 ≤ i → i < 129216 → goodGap i=true := batchCheck_ok _ 129152 64 (by decide +kernel)
theorem PredecessorsAt129216 : ∀ i, 129216 ≤ i → i < 129280 → goodGap i=true := batchCheck_ok _ 129216 64 (by decide +kernel)
theorem PredecessorsAt129280 : ∀ i, 129280 ≤ i → i < 129344 → goodGap i=true := batchCheck_ok _ 129280 64 (by decide +kernel)
theorem PredecessorsAt129344 : ∀ i, 129344 ≤ i → i < 129408 → goodGap i=true := batchCheck_ok _ 129344 64 (by decide +kernel)
theorem PredecessorsAt129408 : ∀ i, 129408 ≤ i → i < 129472 → goodGap i=true := batchCheck_ok _ 129408 64 (by decide +kernel)
theorem PredecessorsAt129472 : ∀ i, 129472 ≤ i → i < 129536 → goodGap i=true := batchCheck_ok _ 129472 64 (by decide +kernel)
theorem PredecessorsAt129536 : ∀ i, 129536 ≤ i → i < 129600 → goodGap i=true := batchCheck_ok _ 129536 64 (by decide +kernel)
theorem PredecessorsAt129600 : ∀ i, 129600 ≤ i → i < 129664 → goodGap i=true := batchCheck_ok _ 129600 64 (by decide +kernel)
theorem PredecessorsAt129664 : ∀ i, 129664 ≤ i → i < 129728 → goodGap i=true := batchCheck_ok _ 129664 64 (by decide +kernel)
theorem PredecessorsAt129728 : ∀ i, 129728 ≤ i → i < 129792 → goodGap i=true := batchCheck_ok _ 129728 64 (by decide +kernel)
theorem PredecessorsAt129792 : ∀ i, 129792 ≤ i → i < 129856 → goodGap i=true := batchCheck_ok _ 129792 64 (by decide +kernel)
theorem PredecessorsAt129856 : ∀ i, 129856 ≤ i → i < 129920 → goodGap i=true := batchCheck_ok _ 129856 64 (by decide +kernel)
theorem PredecessorsAt129920 : ∀ i, 129920 ≤ i → i < 129984 → goodGap i=true := batchCheck_ok _ 129920 64 (by decide +kernel)
theorem PredecessorsAt129984 : ∀ i, 129984 ≤ i → i < 130048 → goodGap i=true := batchCheck_ok _ 129984 64 (by decide +kernel)
theorem PredecessorsAt130048 : ∀ i, 130048 ≤ i → i < 130112 → goodGap i=true := batchCheck_ok _ 130048 64 (by decide +kernel)
theorem PredecessorsAt130112 : ∀ i, 130112 ≤ i → i < 130176 → goodGap i=true := batchCheck_ok _ 130112 64 (by decide +kernel)
theorem PredecessorsAt130176 : ∀ i, 130176 ≤ i → i < 130240 → goodGap i=true := batchCheck_ok _ 130176 64 (by decide +kernel)
theorem PredecessorsAt130240 : ∀ i, 130240 ≤ i → i < 130304 → goodGap i=true := batchCheck_ok _ 130240 64 (by decide +kernel)
theorem PredecessorsAt130304 : ∀ i, 130304 ≤ i → i < 130368 → goodGap i=true := batchCheck_ok _ 130304 64 (by decide +kernel)
theorem PredecessorsAt130368 : ∀ i, 130368 ≤ i → i < 130432 → goodGap i=true := batchCheck_ok _ 130368 64 (by decide +kernel)
theorem PredecessorsAt130432 : ∀ i, 130432 ≤ i → i < 130496 → goodGap i=true := batchCheck_ok _ 130432 64 (by decide +kernel)
theorem PredecessorsAt130496 : ∀ i, 130496 ≤ i → i < 130560 → goodGap i=true := batchCheck_ok _ 130496 64 (by decide +kernel)
theorem PredecessorsAt130560 : ∀ i, 130560 ≤ i → i < 130624 → goodGap i=true := batchCheck_ok _ 130560 64 (by decide +kernel)
theorem PredecessorsAt130624 : ∀ i, 130624 ≤ i → i < 130688 → goodGap i=true := batchCheck_ok _ 130624 64 (by decide +kernel)
theorem PredecessorsAt130688 : ∀ i, 130688 ≤ i → i < 130752 → goodGap i=true := batchCheck_ok _ 130688 64 (by decide +kernel)
theorem PredecessorsAt130752 : ∀ i, 130752 ≤ i → i < 130816 → goodGap i=true := batchCheck_ok _ 130752 64 (by decide +kernel)
theorem PredecessorsAt130816 : ∀ i, 130816 ≤ i → i < 130880 → goodGap i=true := batchCheck_ok _ 130816 64 (by decide +kernel)
theorem PredecessorsAt130880 : ∀ i, 130880 ≤ i → i < 130944 → goodGap i=true := batchCheck_ok _ 130880 64 (by decide +kernel)
theorem PredecessorsAt130944 : ∀ i, 130944 ≤ i → i < 131008 → goodGap i=true := batchCheck_ok _ 130944 64 (by decide +kernel)
theorem PredecessorsAt131008 : ∀ i, 131008 ≤ i → i < 131072 → goodGap i=true := batchCheck_ok _ 131008 64 (by decide +kernel)
theorem PredecessorsAt129024To129152 : ∀ i, 129024 ≤ i → i < 129152 → goodGap i=true := check_join PredecessorsAt129024 PredecessorsAt129088
theorem PredecessorsAt129152To129280 : ∀ i, 129152 ≤ i → i < 129280 → goodGap i=true := check_join PredecessorsAt129152 PredecessorsAt129216
theorem PredecessorsAt129024To129280 : ∀ i, 129024 ≤ i → i < 129280 → goodGap i=true := check_join PredecessorsAt129024To129152 PredecessorsAt129152To129280
theorem PredecessorsAt129280To129408 : ∀ i, 129280 ≤ i → i < 129408 → goodGap i=true := check_join PredecessorsAt129280 PredecessorsAt129344
theorem PredecessorsAt129408To129536 : ∀ i, 129408 ≤ i → i < 129536 → goodGap i=true := check_join PredecessorsAt129408 PredecessorsAt129472
theorem PredecessorsAt129280To129536 : ∀ i, 129280 ≤ i → i < 129536 → goodGap i=true := check_join PredecessorsAt129280To129408 PredecessorsAt129408To129536
theorem PredecessorsAt129024To129536 : ∀ i, 129024 ≤ i → i < 129536 → goodGap i=true := check_join PredecessorsAt129024To129280 PredecessorsAt129280To129536
theorem PredecessorsAt129536To129664 : ∀ i, 129536 ≤ i → i < 129664 → goodGap i=true := check_join PredecessorsAt129536 PredecessorsAt129600
theorem PredecessorsAt129664To129792 : ∀ i, 129664 ≤ i → i < 129792 → goodGap i=true := check_join PredecessorsAt129664 PredecessorsAt129728
theorem PredecessorsAt129536To129792 : ∀ i, 129536 ≤ i → i < 129792 → goodGap i=true := check_join PredecessorsAt129536To129664 PredecessorsAt129664To129792
theorem PredecessorsAt129792To129920 : ∀ i, 129792 ≤ i → i < 129920 → goodGap i=true := check_join PredecessorsAt129792 PredecessorsAt129856
theorem PredecessorsAt129920To130048 : ∀ i, 129920 ≤ i → i < 130048 → goodGap i=true := check_join PredecessorsAt129920 PredecessorsAt129984
theorem PredecessorsAt129792To130048 : ∀ i, 129792 ≤ i → i < 130048 → goodGap i=true := check_join PredecessorsAt129792To129920 PredecessorsAt129920To130048
theorem PredecessorsAt129536To130048 : ∀ i, 129536 ≤ i → i < 130048 → goodGap i=true := check_join PredecessorsAt129536To129792 PredecessorsAt129792To130048
theorem PredecessorsAt129024To130048 : ∀ i, 129024 ≤ i → i < 130048 → goodGap i=true := check_join PredecessorsAt129024To129536 PredecessorsAt129536To130048
theorem PredecessorsAt130048To130176 : ∀ i, 130048 ≤ i → i < 130176 → goodGap i=true := check_join PredecessorsAt130048 PredecessorsAt130112
theorem PredecessorsAt130176To130304 : ∀ i, 130176 ≤ i → i < 130304 → goodGap i=true := check_join PredecessorsAt130176 PredecessorsAt130240
theorem PredecessorsAt130048To130304 : ∀ i, 130048 ≤ i → i < 130304 → goodGap i=true := check_join PredecessorsAt130048To130176 PredecessorsAt130176To130304
theorem PredecessorsAt130304To130432 : ∀ i, 130304 ≤ i → i < 130432 → goodGap i=true := check_join PredecessorsAt130304 PredecessorsAt130368
theorem PredecessorsAt130432To130560 : ∀ i, 130432 ≤ i → i < 130560 → goodGap i=true := check_join PredecessorsAt130432 PredecessorsAt130496
theorem PredecessorsAt130304To130560 : ∀ i, 130304 ≤ i → i < 130560 → goodGap i=true := check_join PredecessorsAt130304To130432 PredecessorsAt130432To130560
theorem PredecessorsAt130048To130560 : ∀ i, 130048 ≤ i → i < 130560 → goodGap i=true := check_join PredecessorsAt130048To130304 PredecessorsAt130304To130560
theorem PredecessorsAt130560To130688 : ∀ i, 130560 ≤ i → i < 130688 → goodGap i=true := check_join PredecessorsAt130560 PredecessorsAt130624
theorem PredecessorsAt130688To130816 : ∀ i, 130688 ≤ i → i < 130816 → goodGap i=true := check_join PredecessorsAt130688 PredecessorsAt130752
theorem PredecessorsAt130560To130816 : ∀ i, 130560 ≤ i → i < 130816 → goodGap i=true := check_join PredecessorsAt130560To130688 PredecessorsAt130688To130816
theorem PredecessorsAt130816To130944 : ∀ i, 130816 ≤ i → i < 130944 → goodGap i=true := check_join PredecessorsAt130816 PredecessorsAt130880
theorem PredecessorsAt130944To131072 : ∀ i, 130944 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt130944 PredecessorsAt131008
theorem PredecessorsAt130816To131072 : ∀ i, 130816 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt130816To130944 PredecessorsAt130944To131072
theorem PredecessorsAt130560To131072 : ∀ i, 130560 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt130560To130816 PredecessorsAt130816To131072
theorem PredecessorsAt130048To131072 : ∀ i, 130048 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt130048To130560 PredecessorsAt130560To131072
theorem PredecessorsAt129024To131072 : ∀ i, 129024 ≤ i → i < 131072 → goodGap i=true := check_join PredecessorsAt129024To130048 PredecessorsAt130048To131072
end FiroozCount.BaseLookups15
