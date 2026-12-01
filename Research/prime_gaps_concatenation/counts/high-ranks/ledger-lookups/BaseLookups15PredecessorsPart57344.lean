import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt57344 : ∀ i, 57344 ≤ i → i < 57408 → goodGap i=true := batchCheck_ok _ 57344 64 (by decide +kernel)
theorem PredecessorsAt57408 : ∀ i, 57408 ≤ i → i < 57472 → goodGap i=true := batchCheck_ok _ 57408 64 (by decide +kernel)
theorem PredecessorsAt57472 : ∀ i, 57472 ≤ i → i < 57536 → goodGap i=true := batchCheck_ok _ 57472 64 (by decide +kernel)
theorem PredecessorsAt57536 : ∀ i, 57536 ≤ i → i < 57600 → goodGap i=true := batchCheck_ok _ 57536 64 (by decide +kernel)
theorem PredecessorsAt57600 : ∀ i, 57600 ≤ i → i < 57664 → goodGap i=true := batchCheck_ok _ 57600 64 (by decide +kernel)
theorem PredecessorsAt57664 : ∀ i, 57664 ≤ i → i < 57728 → goodGap i=true := batchCheck_ok _ 57664 64 (by decide +kernel)
theorem PredecessorsAt57728 : ∀ i, 57728 ≤ i → i < 57792 → goodGap i=true := batchCheck_ok _ 57728 64 (by decide +kernel)
theorem PredecessorsAt57792 : ∀ i, 57792 ≤ i → i < 57856 → goodGap i=true := batchCheck_ok _ 57792 64 (by decide +kernel)
theorem PredecessorsAt57856 : ∀ i, 57856 ≤ i → i < 57920 → goodGap i=true := batchCheck_ok _ 57856 64 (by decide +kernel)
theorem PredecessorsAt57920 : ∀ i, 57920 ≤ i → i < 57984 → goodGap i=true := batchCheck_ok _ 57920 64 (by decide +kernel)
theorem PredecessorsAt57984 : ∀ i, 57984 ≤ i → i < 58048 → goodGap i=true := batchCheck_ok _ 57984 64 (by decide +kernel)
theorem PredecessorsAt58048 : ∀ i, 58048 ≤ i → i < 58112 → goodGap i=true := batchCheck_ok _ 58048 64 (by decide +kernel)
theorem PredecessorsAt58112 : ∀ i, 58112 ≤ i → i < 58176 → goodGap i=true := batchCheck_ok _ 58112 64 (by decide +kernel)
theorem PredecessorsAt58176 : ∀ i, 58176 ≤ i → i < 58240 → goodGap i=true := batchCheck_ok _ 58176 64 (by decide +kernel)
theorem PredecessorsAt58240 : ∀ i, 58240 ≤ i → i < 58304 → goodGap i=true := batchCheck_ok _ 58240 64 (by decide +kernel)
theorem PredecessorsAt58304 : ∀ i, 58304 ≤ i → i < 58368 → goodGap i=true := batchCheck_ok _ 58304 64 (by decide +kernel)
theorem PredecessorsAt58368 : ∀ i, 58368 ≤ i → i < 58432 → goodGap i=true := batchCheck_ok _ 58368 64 (by decide +kernel)
theorem PredecessorsAt58432 : ∀ i, 58432 ≤ i → i < 58496 → goodGap i=true := batchCheck_ok _ 58432 64 (by decide +kernel)
theorem PredecessorsAt58496 : ∀ i, 58496 ≤ i → i < 58560 → goodGap i=true := batchCheck_ok _ 58496 64 (by decide +kernel)
theorem PredecessorsAt58560 : ∀ i, 58560 ≤ i → i < 58624 → goodGap i=true := batchCheck_ok _ 58560 64 (by decide +kernel)
theorem PredecessorsAt58624 : ∀ i, 58624 ≤ i → i < 58688 → goodGap i=true := batchCheck_ok _ 58624 64 (by decide +kernel)
theorem PredecessorsAt58688 : ∀ i, 58688 ≤ i → i < 58752 → goodGap i=true := batchCheck_ok _ 58688 64 (by decide +kernel)
theorem PredecessorsAt58752 : ∀ i, 58752 ≤ i → i < 58816 → goodGap i=true := batchCheck_ok _ 58752 64 (by decide +kernel)
theorem PredecessorsAt58816 : ∀ i, 58816 ≤ i → i < 58880 → goodGap i=true := batchCheck_ok _ 58816 64 (by decide +kernel)
theorem PredecessorsAt58880 : ∀ i, 58880 ≤ i → i < 58944 → goodGap i=true := batchCheck_ok _ 58880 64 (by decide +kernel)
theorem PredecessorsAt58944 : ∀ i, 58944 ≤ i → i < 59008 → goodGap i=true := batchCheck_ok _ 58944 64 (by decide +kernel)
theorem PredecessorsAt59008 : ∀ i, 59008 ≤ i → i < 59072 → goodGap i=true := batchCheck_ok _ 59008 64 (by decide +kernel)
theorem PredecessorsAt59072 : ∀ i, 59072 ≤ i → i < 59136 → goodGap i=true := batchCheck_ok _ 59072 64 (by decide +kernel)
theorem PredecessorsAt59136 : ∀ i, 59136 ≤ i → i < 59200 → goodGap i=true := batchCheck_ok _ 59136 64 (by decide +kernel)
theorem PredecessorsAt59200 : ∀ i, 59200 ≤ i → i < 59264 → goodGap i=true := batchCheck_ok _ 59200 64 (by decide +kernel)
theorem PredecessorsAt59264 : ∀ i, 59264 ≤ i → i < 59328 → goodGap i=true := batchCheck_ok _ 59264 64 (by decide +kernel)
theorem PredecessorsAt59328 : ∀ i, 59328 ≤ i → i < 59392 → goodGap i=true := batchCheck_ok _ 59328 64 (by decide +kernel)
theorem PredecessorsAt57344To57472 : ∀ i, 57344 ≤ i → i < 57472 → goodGap i=true := check_join PredecessorsAt57344 PredecessorsAt57408
theorem PredecessorsAt57472To57600 : ∀ i, 57472 ≤ i → i < 57600 → goodGap i=true := check_join PredecessorsAt57472 PredecessorsAt57536
theorem PredecessorsAt57344To57600 : ∀ i, 57344 ≤ i → i < 57600 → goodGap i=true := check_join PredecessorsAt57344To57472 PredecessorsAt57472To57600
theorem PredecessorsAt57600To57728 : ∀ i, 57600 ≤ i → i < 57728 → goodGap i=true := check_join PredecessorsAt57600 PredecessorsAt57664
theorem PredecessorsAt57728To57856 : ∀ i, 57728 ≤ i → i < 57856 → goodGap i=true := check_join PredecessorsAt57728 PredecessorsAt57792
theorem PredecessorsAt57600To57856 : ∀ i, 57600 ≤ i → i < 57856 → goodGap i=true := check_join PredecessorsAt57600To57728 PredecessorsAt57728To57856
theorem PredecessorsAt57344To57856 : ∀ i, 57344 ≤ i → i < 57856 → goodGap i=true := check_join PredecessorsAt57344To57600 PredecessorsAt57600To57856
theorem PredecessorsAt57856To57984 : ∀ i, 57856 ≤ i → i < 57984 → goodGap i=true := check_join PredecessorsAt57856 PredecessorsAt57920
theorem PredecessorsAt57984To58112 : ∀ i, 57984 ≤ i → i < 58112 → goodGap i=true := check_join PredecessorsAt57984 PredecessorsAt58048
theorem PredecessorsAt57856To58112 : ∀ i, 57856 ≤ i → i < 58112 → goodGap i=true := check_join PredecessorsAt57856To57984 PredecessorsAt57984To58112
theorem PredecessorsAt58112To58240 : ∀ i, 58112 ≤ i → i < 58240 → goodGap i=true := check_join PredecessorsAt58112 PredecessorsAt58176
theorem PredecessorsAt58240To58368 : ∀ i, 58240 ≤ i → i < 58368 → goodGap i=true := check_join PredecessorsAt58240 PredecessorsAt58304
theorem PredecessorsAt58112To58368 : ∀ i, 58112 ≤ i → i < 58368 → goodGap i=true := check_join PredecessorsAt58112To58240 PredecessorsAt58240To58368
theorem PredecessorsAt57856To58368 : ∀ i, 57856 ≤ i → i < 58368 → goodGap i=true := check_join PredecessorsAt57856To58112 PredecessorsAt58112To58368
theorem PredecessorsAt57344To58368 : ∀ i, 57344 ≤ i → i < 58368 → goodGap i=true := check_join PredecessorsAt57344To57856 PredecessorsAt57856To58368
theorem PredecessorsAt58368To58496 : ∀ i, 58368 ≤ i → i < 58496 → goodGap i=true := check_join PredecessorsAt58368 PredecessorsAt58432
theorem PredecessorsAt58496To58624 : ∀ i, 58496 ≤ i → i < 58624 → goodGap i=true := check_join PredecessorsAt58496 PredecessorsAt58560
theorem PredecessorsAt58368To58624 : ∀ i, 58368 ≤ i → i < 58624 → goodGap i=true := check_join PredecessorsAt58368To58496 PredecessorsAt58496To58624
theorem PredecessorsAt58624To58752 : ∀ i, 58624 ≤ i → i < 58752 → goodGap i=true := check_join PredecessorsAt58624 PredecessorsAt58688
theorem PredecessorsAt58752To58880 : ∀ i, 58752 ≤ i → i < 58880 → goodGap i=true := check_join PredecessorsAt58752 PredecessorsAt58816
theorem PredecessorsAt58624To58880 : ∀ i, 58624 ≤ i → i < 58880 → goodGap i=true := check_join PredecessorsAt58624To58752 PredecessorsAt58752To58880
theorem PredecessorsAt58368To58880 : ∀ i, 58368 ≤ i → i < 58880 → goodGap i=true := check_join PredecessorsAt58368To58624 PredecessorsAt58624To58880
theorem PredecessorsAt58880To59008 : ∀ i, 58880 ≤ i → i < 59008 → goodGap i=true := check_join PredecessorsAt58880 PredecessorsAt58944
theorem PredecessorsAt59008To59136 : ∀ i, 59008 ≤ i → i < 59136 → goodGap i=true := check_join PredecessorsAt59008 PredecessorsAt59072
theorem PredecessorsAt58880To59136 : ∀ i, 58880 ≤ i → i < 59136 → goodGap i=true := check_join PredecessorsAt58880To59008 PredecessorsAt59008To59136
theorem PredecessorsAt59136To59264 : ∀ i, 59136 ≤ i → i < 59264 → goodGap i=true := check_join PredecessorsAt59136 PredecessorsAt59200
theorem PredecessorsAt59264To59392 : ∀ i, 59264 ≤ i → i < 59392 → goodGap i=true := check_join PredecessorsAt59264 PredecessorsAt59328
theorem PredecessorsAt59136To59392 : ∀ i, 59136 ≤ i → i < 59392 → goodGap i=true := check_join PredecessorsAt59136To59264 PredecessorsAt59264To59392
theorem PredecessorsAt58880To59392 : ∀ i, 58880 ≤ i → i < 59392 → goodGap i=true := check_join PredecessorsAt58880To59136 PredecessorsAt59136To59392
theorem PredecessorsAt58368To59392 : ∀ i, 58368 ≤ i → i < 59392 → goodGap i=true := check_join PredecessorsAt58368To58880 PredecessorsAt58880To59392
theorem PredecessorsAt57344To59392 : ∀ i, 57344 ≤ i → i < 59392 → goodGap i=true := check_join PredecessorsAt57344To58368 PredecessorsAt58368To59392
end FiroozCount.BaseLookups15
