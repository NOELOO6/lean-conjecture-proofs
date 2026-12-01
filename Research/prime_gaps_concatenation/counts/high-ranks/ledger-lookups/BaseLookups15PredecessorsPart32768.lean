import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt32768 : ∀ i, 32768 ≤ i → i < 32832 → goodGap i=true := batchCheck_ok _ 32768 64 (by decide +kernel)
theorem PredecessorsAt32832 : ∀ i, 32832 ≤ i → i < 32896 → goodGap i=true := batchCheck_ok _ 32832 64 (by decide +kernel)
theorem PredecessorsAt32896 : ∀ i, 32896 ≤ i → i < 32960 → goodGap i=true := batchCheck_ok _ 32896 64 (by decide +kernel)
theorem PredecessorsAt32960 : ∀ i, 32960 ≤ i → i < 33024 → goodGap i=true := batchCheck_ok _ 32960 64 (by decide +kernel)
theorem PredecessorsAt33024 : ∀ i, 33024 ≤ i → i < 33088 → goodGap i=true := batchCheck_ok _ 33024 64 (by decide +kernel)
theorem PredecessorsAt33088 : ∀ i, 33088 ≤ i → i < 33152 → goodGap i=true := batchCheck_ok _ 33088 64 (by decide +kernel)
theorem PredecessorsAt33152 : ∀ i, 33152 ≤ i → i < 33216 → goodGap i=true := batchCheck_ok _ 33152 64 (by decide +kernel)
theorem PredecessorsAt33216 : ∀ i, 33216 ≤ i → i < 33280 → goodGap i=true := batchCheck_ok _ 33216 64 (by decide +kernel)
theorem PredecessorsAt33280 : ∀ i, 33280 ≤ i → i < 33344 → goodGap i=true := batchCheck_ok _ 33280 64 (by decide +kernel)
theorem PredecessorsAt33344 : ∀ i, 33344 ≤ i → i < 33408 → goodGap i=true := batchCheck_ok _ 33344 64 (by decide +kernel)
theorem PredecessorsAt33408 : ∀ i, 33408 ≤ i → i < 33472 → goodGap i=true := batchCheck_ok _ 33408 64 (by decide +kernel)
theorem PredecessorsAt33472 : ∀ i, 33472 ≤ i → i < 33536 → goodGap i=true := batchCheck_ok _ 33472 64 (by decide +kernel)
theorem PredecessorsAt33536 : ∀ i, 33536 ≤ i → i < 33600 → goodGap i=true := batchCheck_ok _ 33536 64 (by decide +kernel)
theorem PredecessorsAt33600 : ∀ i, 33600 ≤ i → i < 33664 → goodGap i=true := batchCheck_ok _ 33600 64 (by decide +kernel)
theorem PredecessorsAt33664 : ∀ i, 33664 ≤ i → i < 33728 → goodGap i=true := batchCheck_ok _ 33664 64 (by decide +kernel)
theorem PredecessorsAt33728 : ∀ i, 33728 ≤ i → i < 33792 → goodGap i=true := batchCheck_ok _ 33728 64 (by decide +kernel)
theorem PredecessorsAt33792 : ∀ i, 33792 ≤ i → i < 33856 → goodGap i=true := batchCheck_ok _ 33792 64 (by decide +kernel)
theorem PredecessorsAt33856 : ∀ i, 33856 ≤ i → i < 33920 → goodGap i=true := batchCheck_ok _ 33856 64 (by decide +kernel)
theorem PredecessorsAt33920 : ∀ i, 33920 ≤ i → i < 33984 → goodGap i=true := batchCheck_ok _ 33920 64 (by decide +kernel)
theorem PredecessorsAt33984 : ∀ i, 33984 ≤ i → i < 34048 → goodGap i=true := batchCheck_ok _ 33984 64 (by decide +kernel)
theorem PredecessorsAt34048 : ∀ i, 34048 ≤ i → i < 34112 → goodGap i=true := batchCheck_ok _ 34048 64 (by decide +kernel)
theorem PredecessorsAt34112 : ∀ i, 34112 ≤ i → i < 34176 → goodGap i=true := batchCheck_ok _ 34112 64 (by decide +kernel)
theorem PredecessorsAt34176 : ∀ i, 34176 ≤ i → i < 34240 → goodGap i=true := batchCheck_ok _ 34176 64 (by decide +kernel)
theorem PredecessorsAt34240 : ∀ i, 34240 ≤ i → i < 34304 → goodGap i=true := batchCheck_ok _ 34240 64 (by decide +kernel)
theorem PredecessorsAt34304 : ∀ i, 34304 ≤ i → i < 34368 → goodGap i=true := batchCheck_ok _ 34304 64 (by decide +kernel)
theorem PredecessorsAt34368 : ∀ i, 34368 ≤ i → i < 34432 → goodGap i=true := batchCheck_ok _ 34368 64 (by decide +kernel)
theorem PredecessorsAt34432 : ∀ i, 34432 ≤ i → i < 34496 → goodGap i=true := batchCheck_ok _ 34432 64 (by decide +kernel)
theorem PredecessorsAt34496 : ∀ i, 34496 ≤ i → i < 34560 → goodGap i=true := batchCheck_ok _ 34496 64 (by decide +kernel)
theorem PredecessorsAt34560 : ∀ i, 34560 ≤ i → i < 34624 → goodGap i=true := batchCheck_ok _ 34560 64 (by decide +kernel)
theorem PredecessorsAt34624 : ∀ i, 34624 ≤ i → i < 34688 → goodGap i=true := batchCheck_ok _ 34624 64 (by decide +kernel)
theorem PredecessorsAt34688 : ∀ i, 34688 ≤ i → i < 34752 → goodGap i=true := batchCheck_ok _ 34688 64 (by decide +kernel)
theorem PredecessorsAt34752 : ∀ i, 34752 ≤ i → i < 34816 → goodGap i=true := batchCheck_ok _ 34752 64 (by decide +kernel)
theorem PredecessorsAt32768To32896 : ∀ i, 32768 ≤ i → i < 32896 → goodGap i=true := check_join PredecessorsAt32768 PredecessorsAt32832
theorem PredecessorsAt32896To33024 : ∀ i, 32896 ≤ i → i < 33024 → goodGap i=true := check_join PredecessorsAt32896 PredecessorsAt32960
theorem PredecessorsAt32768To33024 : ∀ i, 32768 ≤ i → i < 33024 → goodGap i=true := check_join PredecessorsAt32768To32896 PredecessorsAt32896To33024
theorem PredecessorsAt33024To33152 : ∀ i, 33024 ≤ i → i < 33152 → goodGap i=true := check_join PredecessorsAt33024 PredecessorsAt33088
theorem PredecessorsAt33152To33280 : ∀ i, 33152 ≤ i → i < 33280 → goodGap i=true := check_join PredecessorsAt33152 PredecessorsAt33216
theorem PredecessorsAt33024To33280 : ∀ i, 33024 ≤ i → i < 33280 → goodGap i=true := check_join PredecessorsAt33024To33152 PredecessorsAt33152To33280
theorem PredecessorsAt32768To33280 : ∀ i, 32768 ≤ i → i < 33280 → goodGap i=true := check_join PredecessorsAt32768To33024 PredecessorsAt33024To33280
theorem PredecessorsAt33280To33408 : ∀ i, 33280 ≤ i → i < 33408 → goodGap i=true := check_join PredecessorsAt33280 PredecessorsAt33344
theorem PredecessorsAt33408To33536 : ∀ i, 33408 ≤ i → i < 33536 → goodGap i=true := check_join PredecessorsAt33408 PredecessorsAt33472
theorem PredecessorsAt33280To33536 : ∀ i, 33280 ≤ i → i < 33536 → goodGap i=true := check_join PredecessorsAt33280To33408 PredecessorsAt33408To33536
theorem PredecessorsAt33536To33664 : ∀ i, 33536 ≤ i → i < 33664 → goodGap i=true := check_join PredecessorsAt33536 PredecessorsAt33600
theorem PredecessorsAt33664To33792 : ∀ i, 33664 ≤ i → i < 33792 → goodGap i=true := check_join PredecessorsAt33664 PredecessorsAt33728
theorem PredecessorsAt33536To33792 : ∀ i, 33536 ≤ i → i < 33792 → goodGap i=true := check_join PredecessorsAt33536To33664 PredecessorsAt33664To33792
theorem PredecessorsAt33280To33792 : ∀ i, 33280 ≤ i → i < 33792 → goodGap i=true := check_join PredecessorsAt33280To33536 PredecessorsAt33536To33792
theorem PredecessorsAt32768To33792 : ∀ i, 32768 ≤ i → i < 33792 → goodGap i=true := check_join PredecessorsAt32768To33280 PredecessorsAt33280To33792
theorem PredecessorsAt33792To33920 : ∀ i, 33792 ≤ i → i < 33920 → goodGap i=true := check_join PredecessorsAt33792 PredecessorsAt33856
theorem PredecessorsAt33920To34048 : ∀ i, 33920 ≤ i → i < 34048 → goodGap i=true := check_join PredecessorsAt33920 PredecessorsAt33984
theorem PredecessorsAt33792To34048 : ∀ i, 33792 ≤ i → i < 34048 → goodGap i=true := check_join PredecessorsAt33792To33920 PredecessorsAt33920To34048
theorem PredecessorsAt34048To34176 : ∀ i, 34048 ≤ i → i < 34176 → goodGap i=true := check_join PredecessorsAt34048 PredecessorsAt34112
theorem PredecessorsAt34176To34304 : ∀ i, 34176 ≤ i → i < 34304 → goodGap i=true := check_join PredecessorsAt34176 PredecessorsAt34240
theorem PredecessorsAt34048To34304 : ∀ i, 34048 ≤ i → i < 34304 → goodGap i=true := check_join PredecessorsAt34048To34176 PredecessorsAt34176To34304
theorem PredecessorsAt33792To34304 : ∀ i, 33792 ≤ i → i < 34304 → goodGap i=true := check_join PredecessorsAt33792To34048 PredecessorsAt34048To34304
theorem PredecessorsAt34304To34432 : ∀ i, 34304 ≤ i → i < 34432 → goodGap i=true := check_join PredecessorsAt34304 PredecessorsAt34368
theorem PredecessorsAt34432To34560 : ∀ i, 34432 ≤ i → i < 34560 → goodGap i=true := check_join PredecessorsAt34432 PredecessorsAt34496
theorem PredecessorsAt34304To34560 : ∀ i, 34304 ≤ i → i < 34560 → goodGap i=true := check_join PredecessorsAt34304To34432 PredecessorsAt34432To34560
theorem PredecessorsAt34560To34688 : ∀ i, 34560 ≤ i → i < 34688 → goodGap i=true := check_join PredecessorsAt34560 PredecessorsAt34624
theorem PredecessorsAt34688To34816 : ∀ i, 34688 ≤ i → i < 34816 → goodGap i=true := check_join PredecessorsAt34688 PredecessorsAt34752
theorem PredecessorsAt34560To34816 : ∀ i, 34560 ≤ i → i < 34816 → goodGap i=true := check_join PredecessorsAt34560To34688 PredecessorsAt34688To34816
theorem PredecessorsAt34304To34816 : ∀ i, 34304 ≤ i → i < 34816 → goodGap i=true := check_join PredecessorsAt34304To34560 PredecessorsAt34560To34816
theorem PredecessorsAt33792To34816 : ∀ i, 33792 ≤ i → i < 34816 → goodGap i=true := check_join PredecessorsAt33792To34304 PredecessorsAt34304To34816
theorem PredecessorsAt32768To34816 : ∀ i, 32768 ≤ i → i < 34816 → goodGap i=true := check_join PredecessorsAt32768To33792 PredecessorsAt33792To34816
end FiroozCount.BaseLookups15
