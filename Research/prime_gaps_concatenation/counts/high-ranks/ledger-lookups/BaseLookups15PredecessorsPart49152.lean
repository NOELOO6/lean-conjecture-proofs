import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt49152 : ∀ i, 49152 ≤ i → i < 49216 → goodGap i=true := batchCheck_ok _ 49152 64 (by decide +kernel)
theorem PredecessorsAt49216 : ∀ i, 49216 ≤ i → i < 49280 → goodGap i=true := batchCheck_ok _ 49216 64 (by decide +kernel)
theorem PredecessorsAt49280 : ∀ i, 49280 ≤ i → i < 49344 → goodGap i=true := batchCheck_ok _ 49280 64 (by decide +kernel)
theorem PredecessorsAt49344 : ∀ i, 49344 ≤ i → i < 49408 → goodGap i=true := batchCheck_ok _ 49344 64 (by decide +kernel)
theorem PredecessorsAt49408 : ∀ i, 49408 ≤ i → i < 49472 → goodGap i=true := batchCheck_ok _ 49408 64 (by decide +kernel)
theorem PredecessorsAt49472 : ∀ i, 49472 ≤ i → i < 49536 → goodGap i=true := batchCheck_ok _ 49472 64 (by decide +kernel)
theorem PredecessorsAt49536 : ∀ i, 49536 ≤ i → i < 49600 → goodGap i=true := batchCheck_ok _ 49536 64 (by decide +kernel)
theorem PredecessorsAt49600 : ∀ i, 49600 ≤ i → i < 49664 → goodGap i=true := batchCheck_ok _ 49600 64 (by decide +kernel)
theorem PredecessorsAt49664 : ∀ i, 49664 ≤ i → i < 49728 → goodGap i=true := batchCheck_ok _ 49664 64 (by decide +kernel)
theorem PredecessorsAt49728 : ∀ i, 49728 ≤ i → i < 49792 → goodGap i=true := batchCheck_ok _ 49728 64 (by decide +kernel)
theorem PredecessorsAt49792 : ∀ i, 49792 ≤ i → i < 49856 → goodGap i=true := batchCheck_ok _ 49792 64 (by decide +kernel)
theorem PredecessorsAt49856 : ∀ i, 49856 ≤ i → i < 49920 → goodGap i=true := batchCheck_ok _ 49856 64 (by decide +kernel)
theorem PredecessorsAt49920 : ∀ i, 49920 ≤ i → i < 49984 → goodGap i=true := batchCheck_ok _ 49920 64 (by decide +kernel)
theorem PredecessorsAt49984 : ∀ i, 49984 ≤ i → i < 50048 → goodGap i=true := batchCheck_ok _ 49984 64 (by decide +kernel)
theorem PredecessorsAt50048 : ∀ i, 50048 ≤ i → i < 50112 → goodGap i=true := batchCheck_ok _ 50048 64 (by decide +kernel)
theorem PredecessorsAt50112 : ∀ i, 50112 ≤ i → i < 50176 → goodGap i=true := batchCheck_ok _ 50112 64 (by decide +kernel)
theorem PredecessorsAt50176 : ∀ i, 50176 ≤ i → i < 50240 → goodGap i=true := batchCheck_ok _ 50176 64 (by decide +kernel)
theorem PredecessorsAt50240 : ∀ i, 50240 ≤ i → i < 50304 → goodGap i=true := batchCheck_ok _ 50240 64 (by decide +kernel)
theorem PredecessorsAt50304 : ∀ i, 50304 ≤ i → i < 50368 → goodGap i=true := batchCheck_ok _ 50304 64 (by decide +kernel)
theorem PredecessorsAt50368 : ∀ i, 50368 ≤ i → i < 50432 → goodGap i=true := batchCheck_ok _ 50368 64 (by decide +kernel)
theorem PredecessorsAt50432 : ∀ i, 50432 ≤ i → i < 50496 → goodGap i=true := batchCheck_ok _ 50432 64 (by decide +kernel)
theorem PredecessorsAt50496 : ∀ i, 50496 ≤ i → i < 50560 → goodGap i=true := batchCheck_ok _ 50496 64 (by decide +kernel)
theorem PredecessorsAt50560 : ∀ i, 50560 ≤ i → i < 50624 → goodGap i=true := batchCheck_ok _ 50560 64 (by decide +kernel)
theorem PredecessorsAt50624 : ∀ i, 50624 ≤ i → i < 50688 → goodGap i=true := batchCheck_ok _ 50624 64 (by decide +kernel)
theorem PredecessorsAt50688 : ∀ i, 50688 ≤ i → i < 50752 → goodGap i=true := batchCheck_ok _ 50688 64 (by decide +kernel)
theorem PredecessorsAt50752 : ∀ i, 50752 ≤ i → i < 50816 → goodGap i=true := batchCheck_ok _ 50752 64 (by decide +kernel)
theorem PredecessorsAt50816 : ∀ i, 50816 ≤ i → i < 50880 → goodGap i=true := batchCheck_ok _ 50816 64 (by decide +kernel)
theorem PredecessorsAt50880 : ∀ i, 50880 ≤ i → i < 50944 → goodGap i=true := batchCheck_ok _ 50880 64 (by decide +kernel)
theorem PredecessorsAt50944 : ∀ i, 50944 ≤ i → i < 51008 → goodGap i=true := batchCheck_ok _ 50944 64 (by decide +kernel)
theorem PredecessorsAt51008 : ∀ i, 51008 ≤ i → i < 51072 → goodGap i=true := batchCheck_ok _ 51008 64 (by decide +kernel)
theorem PredecessorsAt51072 : ∀ i, 51072 ≤ i → i < 51136 → goodGap i=true := batchCheck_ok _ 51072 64 (by decide +kernel)
theorem PredecessorsAt51136 : ∀ i, 51136 ≤ i → i < 51200 → goodGap i=true := batchCheck_ok _ 51136 64 (by decide +kernel)
theorem PredecessorsAt49152To49280 : ∀ i, 49152 ≤ i → i < 49280 → goodGap i=true := check_join PredecessorsAt49152 PredecessorsAt49216
theorem PredecessorsAt49280To49408 : ∀ i, 49280 ≤ i → i < 49408 → goodGap i=true := check_join PredecessorsAt49280 PredecessorsAt49344
theorem PredecessorsAt49152To49408 : ∀ i, 49152 ≤ i → i < 49408 → goodGap i=true := check_join PredecessorsAt49152To49280 PredecessorsAt49280To49408
theorem PredecessorsAt49408To49536 : ∀ i, 49408 ≤ i → i < 49536 → goodGap i=true := check_join PredecessorsAt49408 PredecessorsAt49472
theorem PredecessorsAt49536To49664 : ∀ i, 49536 ≤ i → i < 49664 → goodGap i=true := check_join PredecessorsAt49536 PredecessorsAt49600
theorem PredecessorsAt49408To49664 : ∀ i, 49408 ≤ i → i < 49664 → goodGap i=true := check_join PredecessorsAt49408To49536 PredecessorsAt49536To49664
theorem PredecessorsAt49152To49664 : ∀ i, 49152 ≤ i → i < 49664 → goodGap i=true := check_join PredecessorsAt49152To49408 PredecessorsAt49408To49664
theorem PredecessorsAt49664To49792 : ∀ i, 49664 ≤ i → i < 49792 → goodGap i=true := check_join PredecessorsAt49664 PredecessorsAt49728
theorem PredecessorsAt49792To49920 : ∀ i, 49792 ≤ i → i < 49920 → goodGap i=true := check_join PredecessorsAt49792 PredecessorsAt49856
theorem PredecessorsAt49664To49920 : ∀ i, 49664 ≤ i → i < 49920 → goodGap i=true := check_join PredecessorsAt49664To49792 PredecessorsAt49792To49920
theorem PredecessorsAt49920To50048 : ∀ i, 49920 ≤ i → i < 50048 → goodGap i=true := check_join PredecessorsAt49920 PredecessorsAt49984
theorem PredecessorsAt50048To50176 : ∀ i, 50048 ≤ i → i < 50176 → goodGap i=true := check_join PredecessorsAt50048 PredecessorsAt50112
theorem PredecessorsAt49920To50176 : ∀ i, 49920 ≤ i → i < 50176 → goodGap i=true := check_join PredecessorsAt49920To50048 PredecessorsAt50048To50176
theorem PredecessorsAt49664To50176 : ∀ i, 49664 ≤ i → i < 50176 → goodGap i=true := check_join PredecessorsAt49664To49920 PredecessorsAt49920To50176
theorem PredecessorsAt49152To50176 : ∀ i, 49152 ≤ i → i < 50176 → goodGap i=true := check_join PredecessorsAt49152To49664 PredecessorsAt49664To50176
theorem PredecessorsAt50176To50304 : ∀ i, 50176 ≤ i → i < 50304 → goodGap i=true := check_join PredecessorsAt50176 PredecessorsAt50240
theorem PredecessorsAt50304To50432 : ∀ i, 50304 ≤ i → i < 50432 → goodGap i=true := check_join PredecessorsAt50304 PredecessorsAt50368
theorem PredecessorsAt50176To50432 : ∀ i, 50176 ≤ i → i < 50432 → goodGap i=true := check_join PredecessorsAt50176To50304 PredecessorsAt50304To50432
theorem PredecessorsAt50432To50560 : ∀ i, 50432 ≤ i → i < 50560 → goodGap i=true := check_join PredecessorsAt50432 PredecessorsAt50496
theorem PredecessorsAt50560To50688 : ∀ i, 50560 ≤ i → i < 50688 → goodGap i=true := check_join PredecessorsAt50560 PredecessorsAt50624
theorem PredecessorsAt50432To50688 : ∀ i, 50432 ≤ i → i < 50688 → goodGap i=true := check_join PredecessorsAt50432To50560 PredecessorsAt50560To50688
theorem PredecessorsAt50176To50688 : ∀ i, 50176 ≤ i → i < 50688 → goodGap i=true := check_join PredecessorsAt50176To50432 PredecessorsAt50432To50688
theorem PredecessorsAt50688To50816 : ∀ i, 50688 ≤ i → i < 50816 → goodGap i=true := check_join PredecessorsAt50688 PredecessorsAt50752
theorem PredecessorsAt50816To50944 : ∀ i, 50816 ≤ i → i < 50944 → goodGap i=true := check_join PredecessorsAt50816 PredecessorsAt50880
theorem PredecessorsAt50688To50944 : ∀ i, 50688 ≤ i → i < 50944 → goodGap i=true := check_join PredecessorsAt50688To50816 PredecessorsAt50816To50944
theorem PredecessorsAt50944To51072 : ∀ i, 50944 ≤ i → i < 51072 → goodGap i=true := check_join PredecessorsAt50944 PredecessorsAt51008
theorem PredecessorsAt51072To51200 : ∀ i, 51072 ≤ i → i < 51200 → goodGap i=true := check_join PredecessorsAt51072 PredecessorsAt51136
theorem PredecessorsAt50944To51200 : ∀ i, 50944 ≤ i → i < 51200 → goodGap i=true := check_join PredecessorsAt50944To51072 PredecessorsAt51072To51200
theorem PredecessorsAt50688To51200 : ∀ i, 50688 ≤ i → i < 51200 → goodGap i=true := check_join PredecessorsAt50688To50944 PredecessorsAt50944To51200
theorem PredecessorsAt50176To51200 : ∀ i, 50176 ≤ i → i < 51200 → goodGap i=true := check_join PredecessorsAt50176To50688 PredecessorsAt50688To51200
theorem PredecessorsAt49152To51200 : ∀ i, 49152 ≤ i → i < 51200 → goodGap i=true := check_join PredecessorsAt49152To50176 PredecessorsAt50176To51200
end FiroozCount.BaseLookups15
