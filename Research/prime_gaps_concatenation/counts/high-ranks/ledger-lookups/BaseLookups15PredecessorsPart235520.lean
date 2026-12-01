import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt235520 : ∀ i, 235520 ≤ i → i < 235584 → goodGap i=true := batchCheck_ok _ 235520 64 (by decide +kernel)
theorem PredecessorsAt235584 : ∀ i, 235584 ≤ i → i < 235648 → goodGap i=true := batchCheck_ok _ 235584 64 (by decide +kernel)
theorem PredecessorsAt235648 : ∀ i, 235648 ≤ i → i < 235712 → goodGap i=true := batchCheck_ok _ 235648 64 (by decide +kernel)
theorem PredecessorsAt235712 : ∀ i, 235712 ≤ i → i < 235776 → goodGap i=true := batchCheck_ok _ 235712 64 (by decide +kernel)
theorem PredecessorsAt235776 : ∀ i, 235776 ≤ i → i < 235840 → goodGap i=true := batchCheck_ok _ 235776 64 (by decide +kernel)
theorem PredecessorsAt235840 : ∀ i, 235840 ≤ i → i < 235904 → goodGap i=true := batchCheck_ok _ 235840 64 (by decide +kernel)
theorem PredecessorsAt235904 : ∀ i, 235904 ≤ i → i < 235968 → goodGap i=true := batchCheck_ok _ 235904 64 (by decide +kernel)
theorem PredecessorsAt235968 : ∀ i, 235968 ≤ i → i < 236032 → goodGap i=true := batchCheck_ok _ 235968 64 (by decide +kernel)
theorem PredecessorsAt236032 : ∀ i, 236032 ≤ i → i < 236096 → goodGap i=true := batchCheck_ok _ 236032 64 (by decide +kernel)
theorem PredecessorsAt236096 : ∀ i, 236096 ≤ i → i < 236160 → goodGap i=true := batchCheck_ok _ 236096 64 (by decide +kernel)
theorem PredecessorsAt236160 : ∀ i, 236160 ≤ i → i < 236224 → goodGap i=true := batchCheck_ok _ 236160 64 (by decide +kernel)
theorem PredecessorsAt236224 : ∀ i, 236224 ≤ i → i < 236288 → goodGap i=true := batchCheck_ok _ 236224 64 (by decide +kernel)
theorem PredecessorsAt236288 : ∀ i, 236288 ≤ i → i < 236352 → goodGap i=true := batchCheck_ok _ 236288 64 (by decide +kernel)
theorem PredecessorsAt236352 : ∀ i, 236352 ≤ i → i < 236416 → goodGap i=true := batchCheck_ok _ 236352 64 (by decide +kernel)
theorem PredecessorsAt236416 : ∀ i, 236416 ≤ i → i < 236480 → goodGap i=true := batchCheck_ok _ 236416 64 (by decide +kernel)
theorem PredecessorsAt236480 : ∀ i, 236480 ≤ i → i < 236544 → goodGap i=true := batchCheck_ok _ 236480 64 (by decide +kernel)
theorem PredecessorsAt236544 : ∀ i, 236544 ≤ i → i < 236608 → goodGap i=true := batchCheck_ok _ 236544 64 (by decide +kernel)
theorem PredecessorsAt236608 : ∀ i, 236608 ≤ i → i < 236672 → goodGap i=true := batchCheck_ok _ 236608 64 (by decide +kernel)
theorem PredecessorsAt236672 : ∀ i, 236672 ≤ i → i < 236736 → goodGap i=true := batchCheck_ok _ 236672 64 (by decide +kernel)
theorem PredecessorsAt236736 : ∀ i, 236736 ≤ i → i < 236800 → goodGap i=true := batchCheck_ok _ 236736 64 (by decide +kernel)
theorem PredecessorsAt236800 : ∀ i, 236800 ≤ i → i < 236864 → goodGap i=true := batchCheck_ok _ 236800 64 (by decide +kernel)
theorem PredecessorsAt236864 : ∀ i, 236864 ≤ i → i < 236928 → goodGap i=true := batchCheck_ok _ 236864 64 (by decide +kernel)
theorem PredecessorsAt236928 : ∀ i, 236928 ≤ i → i < 236992 → goodGap i=true := batchCheck_ok _ 236928 64 (by decide +kernel)
theorem PredecessorsAt236992 : ∀ i, 236992 ≤ i → i < 237056 → goodGap i=true := batchCheck_ok _ 236992 64 (by decide +kernel)
theorem PredecessorsAt237056 : ∀ i, 237056 ≤ i → i < 237120 → goodGap i=true := batchCheck_ok _ 237056 64 (by decide +kernel)
theorem PredecessorsAt237120 : ∀ i, 237120 ≤ i → i < 237184 → goodGap i=true := batchCheck_ok _ 237120 64 (by decide +kernel)
theorem PredecessorsAt237184 : ∀ i, 237184 ≤ i → i < 237248 → goodGap i=true := batchCheck_ok _ 237184 64 (by decide +kernel)
theorem PredecessorsAt237248 : ∀ i, 237248 ≤ i → i < 237312 → goodGap i=true := batchCheck_ok _ 237248 64 (by decide +kernel)
theorem PredecessorsAt237312 : ∀ i, 237312 ≤ i → i < 237376 → goodGap i=true := batchCheck_ok _ 237312 64 (by decide +kernel)
theorem PredecessorsAt237376 : ∀ i, 237376 ≤ i → i < 237440 → goodGap i=true := batchCheck_ok _ 237376 64 (by decide +kernel)
theorem PredecessorsAt237440 : ∀ i, 237440 ≤ i → i < 237504 → goodGap i=true := batchCheck_ok _ 237440 64 (by decide +kernel)
theorem PredecessorsAt237504 : ∀ i, 237504 ≤ i → i < 237568 → goodGap i=true := batchCheck_ok _ 237504 64 (by decide +kernel)
theorem PredecessorsAt235520To235648 : ∀ i, 235520 ≤ i → i < 235648 → goodGap i=true := check_join PredecessorsAt235520 PredecessorsAt235584
theorem PredecessorsAt235648To235776 : ∀ i, 235648 ≤ i → i < 235776 → goodGap i=true := check_join PredecessorsAt235648 PredecessorsAt235712
theorem PredecessorsAt235520To235776 : ∀ i, 235520 ≤ i → i < 235776 → goodGap i=true := check_join PredecessorsAt235520To235648 PredecessorsAt235648To235776
theorem PredecessorsAt235776To235904 : ∀ i, 235776 ≤ i → i < 235904 → goodGap i=true := check_join PredecessorsAt235776 PredecessorsAt235840
theorem PredecessorsAt235904To236032 : ∀ i, 235904 ≤ i → i < 236032 → goodGap i=true := check_join PredecessorsAt235904 PredecessorsAt235968
theorem PredecessorsAt235776To236032 : ∀ i, 235776 ≤ i → i < 236032 → goodGap i=true := check_join PredecessorsAt235776To235904 PredecessorsAt235904To236032
theorem PredecessorsAt235520To236032 : ∀ i, 235520 ≤ i → i < 236032 → goodGap i=true := check_join PredecessorsAt235520To235776 PredecessorsAt235776To236032
theorem PredecessorsAt236032To236160 : ∀ i, 236032 ≤ i → i < 236160 → goodGap i=true := check_join PredecessorsAt236032 PredecessorsAt236096
theorem PredecessorsAt236160To236288 : ∀ i, 236160 ≤ i → i < 236288 → goodGap i=true := check_join PredecessorsAt236160 PredecessorsAt236224
theorem PredecessorsAt236032To236288 : ∀ i, 236032 ≤ i → i < 236288 → goodGap i=true := check_join PredecessorsAt236032To236160 PredecessorsAt236160To236288
theorem PredecessorsAt236288To236416 : ∀ i, 236288 ≤ i → i < 236416 → goodGap i=true := check_join PredecessorsAt236288 PredecessorsAt236352
theorem PredecessorsAt236416To236544 : ∀ i, 236416 ≤ i → i < 236544 → goodGap i=true := check_join PredecessorsAt236416 PredecessorsAt236480
theorem PredecessorsAt236288To236544 : ∀ i, 236288 ≤ i → i < 236544 → goodGap i=true := check_join PredecessorsAt236288To236416 PredecessorsAt236416To236544
theorem PredecessorsAt236032To236544 : ∀ i, 236032 ≤ i → i < 236544 → goodGap i=true := check_join PredecessorsAt236032To236288 PredecessorsAt236288To236544
theorem PredecessorsAt235520To236544 : ∀ i, 235520 ≤ i → i < 236544 → goodGap i=true := check_join PredecessorsAt235520To236032 PredecessorsAt236032To236544
theorem PredecessorsAt236544To236672 : ∀ i, 236544 ≤ i → i < 236672 → goodGap i=true := check_join PredecessorsAt236544 PredecessorsAt236608
theorem PredecessorsAt236672To236800 : ∀ i, 236672 ≤ i → i < 236800 → goodGap i=true := check_join PredecessorsAt236672 PredecessorsAt236736
theorem PredecessorsAt236544To236800 : ∀ i, 236544 ≤ i → i < 236800 → goodGap i=true := check_join PredecessorsAt236544To236672 PredecessorsAt236672To236800
theorem PredecessorsAt236800To236928 : ∀ i, 236800 ≤ i → i < 236928 → goodGap i=true := check_join PredecessorsAt236800 PredecessorsAt236864
theorem PredecessorsAt236928To237056 : ∀ i, 236928 ≤ i → i < 237056 → goodGap i=true := check_join PredecessorsAt236928 PredecessorsAt236992
theorem PredecessorsAt236800To237056 : ∀ i, 236800 ≤ i → i < 237056 → goodGap i=true := check_join PredecessorsAt236800To236928 PredecessorsAt236928To237056
theorem PredecessorsAt236544To237056 : ∀ i, 236544 ≤ i → i < 237056 → goodGap i=true := check_join PredecessorsAt236544To236800 PredecessorsAt236800To237056
theorem PredecessorsAt237056To237184 : ∀ i, 237056 ≤ i → i < 237184 → goodGap i=true := check_join PredecessorsAt237056 PredecessorsAt237120
theorem PredecessorsAt237184To237312 : ∀ i, 237184 ≤ i → i < 237312 → goodGap i=true := check_join PredecessorsAt237184 PredecessorsAt237248
theorem PredecessorsAt237056To237312 : ∀ i, 237056 ≤ i → i < 237312 → goodGap i=true := check_join PredecessorsAt237056To237184 PredecessorsAt237184To237312
theorem PredecessorsAt237312To237440 : ∀ i, 237312 ≤ i → i < 237440 → goodGap i=true := check_join PredecessorsAt237312 PredecessorsAt237376
theorem PredecessorsAt237440To237568 : ∀ i, 237440 ≤ i → i < 237568 → goodGap i=true := check_join PredecessorsAt237440 PredecessorsAt237504
theorem PredecessorsAt237312To237568 : ∀ i, 237312 ≤ i → i < 237568 → goodGap i=true := check_join PredecessorsAt237312To237440 PredecessorsAt237440To237568
theorem PredecessorsAt237056To237568 : ∀ i, 237056 ≤ i → i < 237568 → goodGap i=true := check_join PredecessorsAt237056To237312 PredecessorsAt237312To237568
theorem PredecessorsAt236544To237568 : ∀ i, 236544 ≤ i → i < 237568 → goodGap i=true := check_join PredecessorsAt236544To237056 PredecessorsAt237056To237568
theorem PredecessorsAt235520To237568 : ∀ i, 235520 ≤ i → i < 237568 → goodGap i=true := check_join PredecessorsAt235520To236544 PredecessorsAt236544To237568
end FiroozCount.BaseLookups15
