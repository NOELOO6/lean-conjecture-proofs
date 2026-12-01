import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt16384 : ∀ i, 16384 ≤ i → i < 16448 → goodGap i=true := batchCheck_ok _ 16384 64 (by decide +kernel)
theorem PredecessorsAt16448 : ∀ i, 16448 ≤ i → i < 16512 → goodGap i=true := batchCheck_ok _ 16448 64 (by decide +kernel)
theorem PredecessorsAt16512 : ∀ i, 16512 ≤ i → i < 16576 → goodGap i=true := batchCheck_ok _ 16512 64 (by decide +kernel)
theorem PredecessorsAt16576 : ∀ i, 16576 ≤ i → i < 16640 → goodGap i=true := batchCheck_ok _ 16576 64 (by decide +kernel)
theorem PredecessorsAt16640 : ∀ i, 16640 ≤ i → i < 16704 → goodGap i=true := batchCheck_ok _ 16640 64 (by decide +kernel)
theorem PredecessorsAt16704 : ∀ i, 16704 ≤ i → i < 16768 → goodGap i=true := batchCheck_ok _ 16704 64 (by decide +kernel)
theorem PredecessorsAt16768 : ∀ i, 16768 ≤ i → i < 16832 → goodGap i=true := batchCheck_ok _ 16768 64 (by decide +kernel)
theorem PredecessorsAt16832 : ∀ i, 16832 ≤ i → i < 16896 → goodGap i=true := batchCheck_ok _ 16832 64 (by decide +kernel)
theorem PredecessorsAt16896 : ∀ i, 16896 ≤ i → i < 16960 → goodGap i=true := batchCheck_ok _ 16896 64 (by decide +kernel)
theorem PredecessorsAt16960 : ∀ i, 16960 ≤ i → i < 17024 → goodGap i=true := batchCheck_ok _ 16960 64 (by decide +kernel)
theorem PredecessorsAt17024 : ∀ i, 17024 ≤ i → i < 17088 → goodGap i=true := batchCheck_ok _ 17024 64 (by decide +kernel)
theorem PredecessorsAt17088 : ∀ i, 17088 ≤ i → i < 17152 → goodGap i=true := batchCheck_ok _ 17088 64 (by decide +kernel)
theorem PredecessorsAt17152 : ∀ i, 17152 ≤ i → i < 17216 → goodGap i=true := batchCheck_ok _ 17152 64 (by decide +kernel)
theorem PredecessorsAt17216 : ∀ i, 17216 ≤ i → i < 17280 → goodGap i=true := batchCheck_ok _ 17216 64 (by decide +kernel)
theorem PredecessorsAt17280 : ∀ i, 17280 ≤ i → i < 17344 → goodGap i=true := batchCheck_ok _ 17280 64 (by decide +kernel)
theorem PredecessorsAt17344 : ∀ i, 17344 ≤ i → i < 17408 → goodGap i=true := batchCheck_ok _ 17344 64 (by decide +kernel)
theorem PredecessorsAt17408 : ∀ i, 17408 ≤ i → i < 17472 → goodGap i=true := batchCheck_ok _ 17408 64 (by decide +kernel)
theorem PredecessorsAt17472 : ∀ i, 17472 ≤ i → i < 17536 → goodGap i=true := batchCheck_ok _ 17472 64 (by decide +kernel)
theorem PredecessorsAt17536 : ∀ i, 17536 ≤ i → i < 17600 → goodGap i=true := batchCheck_ok _ 17536 64 (by decide +kernel)
theorem PredecessorsAt17600 : ∀ i, 17600 ≤ i → i < 17664 → goodGap i=true := batchCheck_ok _ 17600 64 (by decide +kernel)
theorem PredecessorsAt17664 : ∀ i, 17664 ≤ i → i < 17728 → goodGap i=true := batchCheck_ok _ 17664 64 (by decide +kernel)
theorem PredecessorsAt17728 : ∀ i, 17728 ≤ i → i < 17792 → goodGap i=true := batchCheck_ok _ 17728 64 (by decide +kernel)
theorem PredecessorsAt17792 : ∀ i, 17792 ≤ i → i < 17856 → goodGap i=true := batchCheck_ok _ 17792 64 (by decide +kernel)
theorem PredecessorsAt17856 : ∀ i, 17856 ≤ i → i < 17920 → goodGap i=true := batchCheck_ok _ 17856 64 (by decide +kernel)
theorem PredecessorsAt17920 : ∀ i, 17920 ≤ i → i < 17984 → goodGap i=true := batchCheck_ok _ 17920 64 (by decide +kernel)
theorem PredecessorsAt17984 : ∀ i, 17984 ≤ i → i < 18048 → goodGap i=true := batchCheck_ok _ 17984 64 (by decide +kernel)
theorem PredecessorsAt18048 : ∀ i, 18048 ≤ i → i < 18112 → goodGap i=true := batchCheck_ok _ 18048 64 (by decide +kernel)
theorem PredecessorsAt18112 : ∀ i, 18112 ≤ i → i < 18176 → goodGap i=true := batchCheck_ok _ 18112 64 (by decide +kernel)
theorem PredecessorsAt18176 : ∀ i, 18176 ≤ i → i < 18240 → goodGap i=true := batchCheck_ok _ 18176 64 (by decide +kernel)
theorem PredecessorsAt18240 : ∀ i, 18240 ≤ i → i < 18304 → goodGap i=true := batchCheck_ok _ 18240 64 (by decide +kernel)
theorem PredecessorsAt18304 : ∀ i, 18304 ≤ i → i < 18368 → goodGap i=true := batchCheck_ok _ 18304 64 (by decide +kernel)
theorem PredecessorsAt18368 : ∀ i, 18368 ≤ i → i < 18432 → goodGap i=true := batchCheck_ok _ 18368 64 (by decide +kernel)
theorem PredecessorsAt16384To16512 : ∀ i, 16384 ≤ i → i < 16512 → goodGap i=true := check_join PredecessorsAt16384 PredecessorsAt16448
theorem PredecessorsAt16512To16640 : ∀ i, 16512 ≤ i → i < 16640 → goodGap i=true := check_join PredecessorsAt16512 PredecessorsAt16576
theorem PredecessorsAt16384To16640 : ∀ i, 16384 ≤ i → i < 16640 → goodGap i=true := check_join PredecessorsAt16384To16512 PredecessorsAt16512To16640
theorem PredecessorsAt16640To16768 : ∀ i, 16640 ≤ i → i < 16768 → goodGap i=true := check_join PredecessorsAt16640 PredecessorsAt16704
theorem PredecessorsAt16768To16896 : ∀ i, 16768 ≤ i → i < 16896 → goodGap i=true := check_join PredecessorsAt16768 PredecessorsAt16832
theorem PredecessorsAt16640To16896 : ∀ i, 16640 ≤ i → i < 16896 → goodGap i=true := check_join PredecessorsAt16640To16768 PredecessorsAt16768To16896
theorem PredecessorsAt16384To16896 : ∀ i, 16384 ≤ i → i < 16896 → goodGap i=true := check_join PredecessorsAt16384To16640 PredecessorsAt16640To16896
theorem PredecessorsAt16896To17024 : ∀ i, 16896 ≤ i → i < 17024 → goodGap i=true := check_join PredecessorsAt16896 PredecessorsAt16960
theorem PredecessorsAt17024To17152 : ∀ i, 17024 ≤ i → i < 17152 → goodGap i=true := check_join PredecessorsAt17024 PredecessorsAt17088
theorem PredecessorsAt16896To17152 : ∀ i, 16896 ≤ i → i < 17152 → goodGap i=true := check_join PredecessorsAt16896To17024 PredecessorsAt17024To17152
theorem PredecessorsAt17152To17280 : ∀ i, 17152 ≤ i → i < 17280 → goodGap i=true := check_join PredecessorsAt17152 PredecessorsAt17216
theorem PredecessorsAt17280To17408 : ∀ i, 17280 ≤ i → i < 17408 → goodGap i=true := check_join PredecessorsAt17280 PredecessorsAt17344
theorem PredecessorsAt17152To17408 : ∀ i, 17152 ≤ i → i < 17408 → goodGap i=true := check_join PredecessorsAt17152To17280 PredecessorsAt17280To17408
theorem PredecessorsAt16896To17408 : ∀ i, 16896 ≤ i → i < 17408 → goodGap i=true := check_join PredecessorsAt16896To17152 PredecessorsAt17152To17408
theorem PredecessorsAt16384To17408 : ∀ i, 16384 ≤ i → i < 17408 → goodGap i=true := check_join PredecessorsAt16384To16896 PredecessorsAt16896To17408
theorem PredecessorsAt17408To17536 : ∀ i, 17408 ≤ i → i < 17536 → goodGap i=true := check_join PredecessorsAt17408 PredecessorsAt17472
theorem PredecessorsAt17536To17664 : ∀ i, 17536 ≤ i → i < 17664 → goodGap i=true := check_join PredecessorsAt17536 PredecessorsAt17600
theorem PredecessorsAt17408To17664 : ∀ i, 17408 ≤ i → i < 17664 → goodGap i=true := check_join PredecessorsAt17408To17536 PredecessorsAt17536To17664
theorem PredecessorsAt17664To17792 : ∀ i, 17664 ≤ i → i < 17792 → goodGap i=true := check_join PredecessorsAt17664 PredecessorsAt17728
theorem PredecessorsAt17792To17920 : ∀ i, 17792 ≤ i → i < 17920 → goodGap i=true := check_join PredecessorsAt17792 PredecessorsAt17856
theorem PredecessorsAt17664To17920 : ∀ i, 17664 ≤ i → i < 17920 → goodGap i=true := check_join PredecessorsAt17664To17792 PredecessorsAt17792To17920
theorem PredecessorsAt17408To17920 : ∀ i, 17408 ≤ i → i < 17920 → goodGap i=true := check_join PredecessorsAt17408To17664 PredecessorsAt17664To17920
theorem PredecessorsAt17920To18048 : ∀ i, 17920 ≤ i → i < 18048 → goodGap i=true := check_join PredecessorsAt17920 PredecessorsAt17984
theorem PredecessorsAt18048To18176 : ∀ i, 18048 ≤ i → i < 18176 → goodGap i=true := check_join PredecessorsAt18048 PredecessorsAt18112
theorem PredecessorsAt17920To18176 : ∀ i, 17920 ≤ i → i < 18176 → goodGap i=true := check_join PredecessorsAt17920To18048 PredecessorsAt18048To18176
theorem PredecessorsAt18176To18304 : ∀ i, 18176 ≤ i → i < 18304 → goodGap i=true := check_join PredecessorsAt18176 PredecessorsAt18240
theorem PredecessorsAt18304To18432 : ∀ i, 18304 ≤ i → i < 18432 → goodGap i=true := check_join PredecessorsAt18304 PredecessorsAt18368
theorem PredecessorsAt18176To18432 : ∀ i, 18176 ≤ i → i < 18432 → goodGap i=true := check_join PredecessorsAt18176To18304 PredecessorsAt18304To18432
theorem PredecessorsAt17920To18432 : ∀ i, 17920 ≤ i → i < 18432 → goodGap i=true := check_join PredecessorsAt17920To18176 PredecessorsAt18176To18432
theorem PredecessorsAt17408To18432 : ∀ i, 17408 ≤ i → i < 18432 → goodGap i=true := check_join PredecessorsAt17408To17920 PredecessorsAt17920To18432
theorem PredecessorsAt16384To18432 : ∀ i, 16384 ≤ i → i < 18432 → goodGap i=true := check_join PredecessorsAt16384To17408 PredecessorsAt17408To18432
end FiroozCount.BaseLookups15
