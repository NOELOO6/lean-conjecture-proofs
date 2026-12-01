import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt59392 : ∀ i, 59392 ≤ i → i < 59456 → goodGap i=true := batchCheck_ok _ 59392 64 (by decide +kernel)
theorem PredecessorsAt59456 : ∀ i, 59456 ≤ i → i < 59520 → goodGap i=true := batchCheck_ok _ 59456 64 (by decide +kernel)
theorem PredecessorsAt59520 : ∀ i, 59520 ≤ i → i < 59584 → goodGap i=true := batchCheck_ok _ 59520 64 (by decide +kernel)
theorem PredecessorsAt59584 : ∀ i, 59584 ≤ i → i < 59648 → goodGap i=true := batchCheck_ok _ 59584 64 (by decide +kernel)
theorem PredecessorsAt59648 : ∀ i, 59648 ≤ i → i < 59712 → goodGap i=true := batchCheck_ok _ 59648 64 (by decide +kernel)
theorem PredecessorsAt59712 : ∀ i, 59712 ≤ i → i < 59776 → goodGap i=true := batchCheck_ok _ 59712 64 (by decide +kernel)
theorem PredecessorsAt59776 : ∀ i, 59776 ≤ i → i < 59840 → goodGap i=true := batchCheck_ok _ 59776 64 (by decide +kernel)
theorem PredecessorsAt59840 : ∀ i, 59840 ≤ i → i < 59904 → goodGap i=true := batchCheck_ok _ 59840 64 (by decide +kernel)
theorem PredecessorsAt59904 : ∀ i, 59904 ≤ i → i < 59968 → goodGap i=true := batchCheck_ok _ 59904 64 (by decide +kernel)
theorem PredecessorsAt59968 : ∀ i, 59968 ≤ i → i < 60032 → goodGap i=true := batchCheck_ok _ 59968 64 (by decide +kernel)
theorem PredecessorsAt60032 : ∀ i, 60032 ≤ i → i < 60096 → goodGap i=true := batchCheck_ok _ 60032 64 (by decide +kernel)
theorem PredecessorsAt60096 : ∀ i, 60096 ≤ i → i < 60160 → goodGap i=true := batchCheck_ok _ 60096 64 (by decide +kernel)
theorem PredecessorsAt60160 : ∀ i, 60160 ≤ i → i < 60224 → goodGap i=true := batchCheck_ok _ 60160 64 (by decide +kernel)
theorem PredecessorsAt60224 : ∀ i, 60224 ≤ i → i < 60288 → goodGap i=true := batchCheck_ok _ 60224 64 (by decide +kernel)
theorem PredecessorsAt60288 : ∀ i, 60288 ≤ i → i < 60352 → goodGap i=true := batchCheck_ok _ 60288 64 (by decide +kernel)
theorem PredecessorsAt60352 : ∀ i, 60352 ≤ i → i < 60416 → goodGap i=true := batchCheck_ok _ 60352 64 (by decide +kernel)
theorem PredecessorsAt60416 : ∀ i, 60416 ≤ i → i < 60480 → goodGap i=true := batchCheck_ok _ 60416 64 (by decide +kernel)
theorem PredecessorsAt60480 : ∀ i, 60480 ≤ i → i < 60544 → goodGap i=true := batchCheck_ok _ 60480 64 (by decide +kernel)
theorem PredecessorsAt60544 : ∀ i, 60544 ≤ i → i < 60608 → goodGap i=true := batchCheck_ok _ 60544 64 (by decide +kernel)
theorem PredecessorsAt60608 : ∀ i, 60608 ≤ i → i < 60672 → goodGap i=true := batchCheck_ok _ 60608 64 (by decide +kernel)
theorem PredecessorsAt60672 : ∀ i, 60672 ≤ i → i < 60736 → goodGap i=true := batchCheck_ok _ 60672 64 (by decide +kernel)
theorem PredecessorsAt60736 : ∀ i, 60736 ≤ i → i < 60800 → goodGap i=true := batchCheck_ok _ 60736 64 (by decide +kernel)
theorem PredecessorsAt60800 : ∀ i, 60800 ≤ i → i < 60864 → goodGap i=true := batchCheck_ok _ 60800 64 (by decide +kernel)
theorem PredecessorsAt60864 : ∀ i, 60864 ≤ i → i < 60928 → goodGap i=true := batchCheck_ok _ 60864 64 (by decide +kernel)
theorem PredecessorsAt60928 : ∀ i, 60928 ≤ i → i < 60992 → goodGap i=true := batchCheck_ok _ 60928 64 (by decide +kernel)
theorem PredecessorsAt60992 : ∀ i, 60992 ≤ i → i < 61056 → goodGap i=true := batchCheck_ok _ 60992 64 (by decide +kernel)
theorem PredecessorsAt61056 : ∀ i, 61056 ≤ i → i < 61120 → goodGap i=true := batchCheck_ok _ 61056 64 (by decide +kernel)
theorem PredecessorsAt61120 : ∀ i, 61120 ≤ i → i < 61184 → goodGap i=true := batchCheck_ok _ 61120 64 (by decide +kernel)
theorem PredecessorsAt61184 : ∀ i, 61184 ≤ i → i < 61248 → goodGap i=true := batchCheck_ok _ 61184 64 (by decide +kernel)
theorem PredecessorsAt61248 : ∀ i, 61248 ≤ i → i < 61312 → goodGap i=true := batchCheck_ok _ 61248 64 (by decide +kernel)
theorem PredecessorsAt61312 : ∀ i, 61312 ≤ i → i < 61376 → goodGap i=true := batchCheck_ok _ 61312 64 (by decide +kernel)
theorem PredecessorsAt61376 : ∀ i, 61376 ≤ i → i < 61440 → goodGap i=true := batchCheck_ok _ 61376 64 (by decide +kernel)
theorem PredecessorsAt59392To59520 : ∀ i, 59392 ≤ i → i < 59520 → goodGap i=true := check_join PredecessorsAt59392 PredecessorsAt59456
theorem PredecessorsAt59520To59648 : ∀ i, 59520 ≤ i → i < 59648 → goodGap i=true := check_join PredecessorsAt59520 PredecessorsAt59584
theorem PredecessorsAt59392To59648 : ∀ i, 59392 ≤ i → i < 59648 → goodGap i=true := check_join PredecessorsAt59392To59520 PredecessorsAt59520To59648
theorem PredecessorsAt59648To59776 : ∀ i, 59648 ≤ i → i < 59776 → goodGap i=true := check_join PredecessorsAt59648 PredecessorsAt59712
theorem PredecessorsAt59776To59904 : ∀ i, 59776 ≤ i → i < 59904 → goodGap i=true := check_join PredecessorsAt59776 PredecessorsAt59840
theorem PredecessorsAt59648To59904 : ∀ i, 59648 ≤ i → i < 59904 → goodGap i=true := check_join PredecessorsAt59648To59776 PredecessorsAt59776To59904
theorem PredecessorsAt59392To59904 : ∀ i, 59392 ≤ i → i < 59904 → goodGap i=true := check_join PredecessorsAt59392To59648 PredecessorsAt59648To59904
theorem PredecessorsAt59904To60032 : ∀ i, 59904 ≤ i → i < 60032 → goodGap i=true := check_join PredecessorsAt59904 PredecessorsAt59968
theorem PredecessorsAt60032To60160 : ∀ i, 60032 ≤ i → i < 60160 → goodGap i=true := check_join PredecessorsAt60032 PredecessorsAt60096
theorem PredecessorsAt59904To60160 : ∀ i, 59904 ≤ i → i < 60160 → goodGap i=true := check_join PredecessorsAt59904To60032 PredecessorsAt60032To60160
theorem PredecessorsAt60160To60288 : ∀ i, 60160 ≤ i → i < 60288 → goodGap i=true := check_join PredecessorsAt60160 PredecessorsAt60224
theorem PredecessorsAt60288To60416 : ∀ i, 60288 ≤ i → i < 60416 → goodGap i=true := check_join PredecessorsAt60288 PredecessorsAt60352
theorem PredecessorsAt60160To60416 : ∀ i, 60160 ≤ i → i < 60416 → goodGap i=true := check_join PredecessorsAt60160To60288 PredecessorsAt60288To60416
theorem PredecessorsAt59904To60416 : ∀ i, 59904 ≤ i → i < 60416 → goodGap i=true := check_join PredecessorsAt59904To60160 PredecessorsAt60160To60416
theorem PredecessorsAt59392To60416 : ∀ i, 59392 ≤ i → i < 60416 → goodGap i=true := check_join PredecessorsAt59392To59904 PredecessorsAt59904To60416
theorem PredecessorsAt60416To60544 : ∀ i, 60416 ≤ i → i < 60544 → goodGap i=true := check_join PredecessorsAt60416 PredecessorsAt60480
theorem PredecessorsAt60544To60672 : ∀ i, 60544 ≤ i → i < 60672 → goodGap i=true := check_join PredecessorsAt60544 PredecessorsAt60608
theorem PredecessorsAt60416To60672 : ∀ i, 60416 ≤ i → i < 60672 → goodGap i=true := check_join PredecessorsAt60416To60544 PredecessorsAt60544To60672
theorem PredecessorsAt60672To60800 : ∀ i, 60672 ≤ i → i < 60800 → goodGap i=true := check_join PredecessorsAt60672 PredecessorsAt60736
theorem PredecessorsAt60800To60928 : ∀ i, 60800 ≤ i → i < 60928 → goodGap i=true := check_join PredecessorsAt60800 PredecessorsAt60864
theorem PredecessorsAt60672To60928 : ∀ i, 60672 ≤ i → i < 60928 → goodGap i=true := check_join PredecessorsAt60672To60800 PredecessorsAt60800To60928
theorem PredecessorsAt60416To60928 : ∀ i, 60416 ≤ i → i < 60928 → goodGap i=true := check_join PredecessorsAt60416To60672 PredecessorsAt60672To60928
theorem PredecessorsAt60928To61056 : ∀ i, 60928 ≤ i → i < 61056 → goodGap i=true := check_join PredecessorsAt60928 PredecessorsAt60992
theorem PredecessorsAt61056To61184 : ∀ i, 61056 ≤ i → i < 61184 → goodGap i=true := check_join PredecessorsAt61056 PredecessorsAt61120
theorem PredecessorsAt60928To61184 : ∀ i, 60928 ≤ i → i < 61184 → goodGap i=true := check_join PredecessorsAt60928To61056 PredecessorsAt61056To61184
theorem PredecessorsAt61184To61312 : ∀ i, 61184 ≤ i → i < 61312 → goodGap i=true := check_join PredecessorsAt61184 PredecessorsAt61248
theorem PredecessorsAt61312To61440 : ∀ i, 61312 ≤ i → i < 61440 → goodGap i=true := check_join PredecessorsAt61312 PredecessorsAt61376
theorem PredecessorsAt61184To61440 : ∀ i, 61184 ≤ i → i < 61440 → goodGap i=true := check_join PredecessorsAt61184To61312 PredecessorsAt61312To61440
theorem PredecessorsAt60928To61440 : ∀ i, 60928 ≤ i → i < 61440 → goodGap i=true := check_join PredecessorsAt60928To61184 PredecessorsAt61184To61440
theorem PredecessorsAt60416To61440 : ∀ i, 60416 ≤ i → i < 61440 → goodGap i=true := check_join PredecessorsAt60416To60928 PredecessorsAt60928To61440
theorem PredecessorsAt59392To61440 : ∀ i, 59392 ≤ i → i < 61440 → goodGap i=true := check_join PredecessorsAt59392To60416 PredecessorsAt60416To61440
end FiroozCount.BaseLookups15
