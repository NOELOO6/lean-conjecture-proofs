import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt225280 : ∀ i, 225280 ≤ i → i < 225344 → goodGap i=true := batchCheck_ok _ 225280 64 (by decide +kernel)
theorem PredecessorsAt225344 : ∀ i, 225344 ≤ i → i < 225408 → goodGap i=true := batchCheck_ok _ 225344 64 (by decide +kernel)
theorem PredecessorsAt225408 : ∀ i, 225408 ≤ i → i < 225472 → goodGap i=true := batchCheck_ok _ 225408 64 (by decide +kernel)
theorem PredecessorsAt225472 : ∀ i, 225472 ≤ i → i < 225536 → goodGap i=true := batchCheck_ok _ 225472 64 (by decide +kernel)
theorem PredecessorsAt225536 : ∀ i, 225536 ≤ i → i < 225600 → goodGap i=true := batchCheck_ok _ 225536 64 (by decide +kernel)
theorem PredecessorsAt225600 : ∀ i, 225600 ≤ i → i < 225664 → goodGap i=true := batchCheck_ok _ 225600 64 (by decide +kernel)
theorem PredecessorsAt225664 : ∀ i, 225664 ≤ i → i < 225728 → goodGap i=true := batchCheck_ok _ 225664 64 (by decide +kernel)
theorem PredecessorsAt225728 : ∀ i, 225728 ≤ i → i < 225792 → goodGap i=true := batchCheck_ok _ 225728 64 (by decide +kernel)
theorem PredecessorsAt225792 : ∀ i, 225792 ≤ i → i < 225856 → goodGap i=true := batchCheck_ok _ 225792 64 (by decide +kernel)
theorem PredecessorsAt225856 : ∀ i, 225856 ≤ i → i < 225920 → goodGap i=true := batchCheck_ok _ 225856 64 (by decide +kernel)
theorem PredecessorsAt225920 : ∀ i, 225920 ≤ i → i < 225984 → goodGap i=true := batchCheck_ok _ 225920 64 (by decide +kernel)
theorem PredecessorsAt225984 : ∀ i, 225984 ≤ i → i < 226048 → goodGap i=true := batchCheck_ok _ 225984 64 (by decide +kernel)
theorem PredecessorsAt226048 : ∀ i, 226048 ≤ i → i < 226112 → goodGap i=true := batchCheck_ok _ 226048 64 (by decide +kernel)
theorem PredecessorsAt226112 : ∀ i, 226112 ≤ i → i < 226176 → goodGap i=true := batchCheck_ok _ 226112 64 (by decide +kernel)
theorem PredecessorsAt226176 : ∀ i, 226176 ≤ i → i < 226240 → goodGap i=true := batchCheck_ok _ 226176 64 (by decide +kernel)
theorem PredecessorsAt226240 : ∀ i, 226240 ≤ i → i < 226304 → goodGap i=true := batchCheck_ok _ 226240 64 (by decide +kernel)
theorem PredecessorsAt226304 : ∀ i, 226304 ≤ i → i < 226368 → goodGap i=true := batchCheck_ok _ 226304 64 (by decide +kernel)
theorem PredecessorsAt226368 : ∀ i, 226368 ≤ i → i < 226432 → goodGap i=true := batchCheck_ok _ 226368 64 (by decide +kernel)
theorem PredecessorsAt226432 : ∀ i, 226432 ≤ i → i < 226496 → goodGap i=true := batchCheck_ok _ 226432 64 (by decide +kernel)
theorem PredecessorsAt226496 : ∀ i, 226496 ≤ i → i < 226560 → goodGap i=true := batchCheck_ok _ 226496 64 (by decide +kernel)
theorem PredecessorsAt226560 : ∀ i, 226560 ≤ i → i < 226624 → goodGap i=true := batchCheck_ok _ 226560 64 (by decide +kernel)
theorem PredecessorsAt226624 : ∀ i, 226624 ≤ i → i < 226688 → goodGap i=true := batchCheck_ok _ 226624 64 (by decide +kernel)
theorem PredecessorsAt226688 : ∀ i, 226688 ≤ i → i < 226752 → goodGap i=true := batchCheck_ok _ 226688 64 (by decide +kernel)
theorem PredecessorsAt226752 : ∀ i, 226752 ≤ i → i < 226816 → goodGap i=true := batchCheck_ok _ 226752 64 (by decide +kernel)
theorem PredecessorsAt226816 : ∀ i, 226816 ≤ i → i < 226880 → goodGap i=true := batchCheck_ok _ 226816 64 (by decide +kernel)
theorem PredecessorsAt226880 : ∀ i, 226880 ≤ i → i < 226944 → goodGap i=true := batchCheck_ok _ 226880 64 (by decide +kernel)
theorem PredecessorsAt226944 : ∀ i, 226944 ≤ i → i < 227008 → goodGap i=true := batchCheck_ok _ 226944 64 (by decide +kernel)
theorem PredecessorsAt227008 : ∀ i, 227008 ≤ i → i < 227072 → goodGap i=true := batchCheck_ok _ 227008 64 (by decide +kernel)
theorem PredecessorsAt227072 : ∀ i, 227072 ≤ i → i < 227136 → goodGap i=true := batchCheck_ok _ 227072 64 (by decide +kernel)
theorem PredecessorsAt227136 : ∀ i, 227136 ≤ i → i < 227200 → goodGap i=true := batchCheck_ok _ 227136 64 (by decide +kernel)
theorem PredecessorsAt227200 : ∀ i, 227200 ≤ i → i < 227264 → goodGap i=true := batchCheck_ok _ 227200 64 (by decide +kernel)
theorem PredecessorsAt227264 : ∀ i, 227264 ≤ i → i < 227328 → goodGap i=true := batchCheck_ok _ 227264 64 (by decide +kernel)
theorem PredecessorsAt225280To225408 : ∀ i, 225280 ≤ i → i < 225408 → goodGap i=true := check_join PredecessorsAt225280 PredecessorsAt225344
theorem PredecessorsAt225408To225536 : ∀ i, 225408 ≤ i → i < 225536 → goodGap i=true := check_join PredecessorsAt225408 PredecessorsAt225472
theorem PredecessorsAt225280To225536 : ∀ i, 225280 ≤ i → i < 225536 → goodGap i=true := check_join PredecessorsAt225280To225408 PredecessorsAt225408To225536
theorem PredecessorsAt225536To225664 : ∀ i, 225536 ≤ i → i < 225664 → goodGap i=true := check_join PredecessorsAt225536 PredecessorsAt225600
theorem PredecessorsAt225664To225792 : ∀ i, 225664 ≤ i → i < 225792 → goodGap i=true := check_join PredecessorsAt225664 PredecessorsAt225728
theorem PredecessorsAt225536To225792 : ∀ i, 225536 ≤ i → i < 225792 → goodGap i=true := check_join PredecessorsAt225536To225664 PredecessorsAt225664To225792
theorem PredecessorsAt225280To225792 : ∀ i, 225280 ≤ i → i < 225792 → goodGap i=true := check_join PredecessorsAt225280To225536 PredecessorsAt225536To225792
theorem PredecessorsAt225792To225920 : ∀ i, 225792 ≤ i → i < 225920 → goodGap i=true := check_join PredecessorsAt225792 PredecessorsAt225856
theorem PredecessorsAt225920To226048 : ∀ i, 225920 ≤ i → i < 226048 → goodGap i=true := check_join PredecessorsAt225920 PredecessorsAt225984
theorem PredecessorsAt225792To226048 : ∀ i, 225792 ≤ i → i < 226048 → goodGap i=true := check_join PredecessorsAt225792To225920 PredecessorsAt225920To226048
theorem PredecessorsAt226048To226176 : ∀ i, 226048 ≤ i → i < 226176 → goodGap i=true := check_join PredecessorsAt226048 PredecessorsAt226112
theorem PredecessorsAt226176To226304 : ∀ i, 226176 ≤ i → i < 226304 → goodGap i=true := check_join PredecessorsAt226176 PredecessorsAt226240
theorem PredecessorsAt226048To226304 : ∀ i, 226048 ≤ i → i < 226304 → goodGap i=true := check_join PredecessorsAt226048To226176 PredecessorsAt226176To226304
theorem PredecessorsAt225792To226304 : ∀ i, 225792 ≤ i → i < 226304 → goodGap i=true := check_join PredecessorsAt225792To226048 PredecessorsAt226048To226304
theorem PredecessorsAt225280To226304 : ∀ i, 225280 ≤ i → i < 226304 → goodGap i=true := check_join PredecessorsAt225280To225792 PredecessorsAt225792To226304
theorem PredecessorsAt226304To226432 : ∀ i, 226304 ≤ i → i < 226432 → goodGap i=true := check_join PredecessorsAt226304 PredecessorsAt226368
theorem PredecessorsAt226432To226560 : ∀ i, 226432 ≤ i → i < 226560 → goodGap i=true := check_join PredecessorsAt226432 PredecessorsAt226496
theorem PredecessorsAt226304To226560 : ∀ i, 226304 ≤ i → i < 226560 → goodGap i=true := check_join PredecessorsAt226304To226432 PredecessorsAt226432To226560
theorem PredecessorsAt226560To226688 : ∀ i, 226560 ≤ i → i < 226688 → goodGap i=true := check_join PredecessorsAt226560 PredecessorsAt226624
theorem PredecessorsAt226688To226816 : ∀ i, 226688 ≤ i → i < 226816 → goodGap i=true := check_join PredecessorsAt226688 PredecessorsAt226752
theorem PredecessorsAt226560To226816 : ∀ i, 226560 ≤ i → i < 226816 → goodGap i=true := check_join PredecessorsAt226560To226688 PredecessorsAt226688To226816
theorem PredecessorsAt226304To226816 : ∀ i, 226304 ≤ i → i < 226816 → goodGap i=true := check_join PredecessorsAt226304To226560 PredecessorsAt226560To226816
theorem PredecessorsAt226816To226944 : ∀ i, 226816 ≤ i → i < 226944 → goodGap i=true := check_join PredecessorsAt226816 PredecessorsAt226880
theorem PredecessorsAt226944To227072 : ∀ i, 226944 ≤ i → i < 227072 → goodGap i=true := check_join PredecessorsAt226944 PredecessorsAt227008
theorem PredecessorsAt226816To227072 : ∀ i, 226816 ≤ i → i < 227072 → goodGap i=true := check_join PredecessorsAt226816To226944 PredecessorsAt226944To227072
theorem PredecessorsAt227072To227200 : ∀ i, 227072 ≤ i → i < 227200 → goodGap i=true := check_join PredecessorsAt227072 PredecessorsAt227136
theorem PredecessorsAt227200To227328 : ∀ i, 227200 ≤ i → i < 227328 → goodGap i=true := check_join PredecessorsAt227200 PredecessorsAt227264
theorem PredecessorsAt227072To227328 : ∀ i, 227072 ≤ i → i < 227328 → goodGap i=true := check_join PredecessorsAt227072To227200 PredecessorsAt227200To227328
theorem PredecessorsAt226816To227328 : ∀ i, 226816 ≤ i → i < 227328 → goodGap i=true := check_join PredecessorsAt226816To227072 PredecessorsAt227072To227328
theorem PredecessorsAt226304To227328 : ∀ i, 226304 ≤ i → i < 227328 → goodGap i=true := check_join PredecessorsAt226304To226816 PredecessorsAt226816To227328
theorem PredecessorsAt225280To227328 : ∀ i, 225280 ≤ i → i < 227328 → goodGap i=true := check_join PredecessorsAt225280To226304 PredecessorsAt226304To227328
end FiroozCount.BaseLookups15
