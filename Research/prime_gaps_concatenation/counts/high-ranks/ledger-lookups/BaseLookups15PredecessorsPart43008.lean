import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt43008 : ∀ i, 43008 ≤ i → i < 43072 → goodGap i=true := batchCheck_ok _ 43008 64 (by decide +kernel)
theorem PredecessorsAt43072 : ∀ i, 43072 ≤ i → i < 43136 → goodGap i=true := batchCheck_ok _ 43072 64 (by decide +kernel)
theorem PredecessorsAt43136 : ∀ i, 43136 ≤ i → i < 43200 → goodGap i=true := batchCheck_ok _ 43136 64 (by decide +kernel)
theorem PredecessorsAt43200 : ∀ i, 43200 ≤ i → i < 43264 → goodGap i=true := batchCheck_ok _ 43200 64 (by decide +kernel)
theorem PredecessorsAt43264 : ∀ i, 43264 ≤ i → i < 43328 → goodGap i=true := batchCheck_ok _ 43264 64 (by decide +kernel)
theorem PredecessorsAt43328 : ∀ i, 43328 ≤ i → i < 43392 → goodGap i=true := batchCheck_ok _ 43328 64 (by decide +kernel)
theorem PredecessorsAt43392 : ∀ i, 43392 ≤ i → i < 43456 → goodGap i=true := batchCheck_ok _ 43392 64 (by decide +kernel)
theorem PredecessorsAt43456 : ∀ i, 43456 ≤ i → i < 43520 → goodGap i=true := batchCheck_ok _ 43456 64 (by decide +kernel)
theorem PredecessorsAt43520 : ∀ i, 43520 ≤ i → i < 43584 → goodGap i=true := batchCheck_ok _ 43520 64 (by decide +kernel)
theorem PredecessorsAt43584 : ∀ i, 43584 ≤ i → i < 43648 → goodGap i=true := batchCheck_ok _ 43584 64 (by decide +kernel)
theorem PredecessorsAt43648 : ∀ i, 43648 ≤ i → i < 43712 → goodGap i=true := batchCheck_ok _ 43648 64 (by decide +kernel)
theorem PredecessorsAt43712 : ∀ i, 43712 ≤ i → i < 43776 → goodGap i=true := batchCheck_ok _ 43712 64 (by decide +kernel)
theorem PredecessorsAt43776 : ∀ i, 43776 ≤ i → i < 43840 → goodGap i=true := batchCheck_ok _ 43776 64 (by decide +kernel)
theorem PredecessorsAt43840 : ∀ i, 43840 ≤ i → i < 43904 → goodGap i=true := batchCheck_ok _ 43840 64 (by decide +kernel)
theorem PredecessorsAt43904 : ∀ i, 43904 ≤ i → i < 43968 → goodGap i=true := batchCheck_ok _ 43904 64 (by decide +kernel)
theorem PredecessorsAt43968 : ∀ i, 43968 ≤ i → i < 44032 → goodGap i=true := batchCheck_ok _ 43968 64 (by decide +kernel)
theorem PredecessorsAt44032 : ∀ i, 44032 ≤ i → i < 44096 → goodGap i=true := batchCheck_ok _ 44032 64 (by decide +kernel)
theorem PredecessorsAt44096 : ∀ i, 44096 ≤ i → i < 44160 → goodGap i=true := batchCheck_ok _ 44096 64 (by decide +kernel)
theorem PredecessorsAt44160 : ∀ i, 44160 ≤ i → i < 44224 → goodGap i=true := batchCheck_ok _ 44160 64 (by decide +kernel)
theorem PredecessorsAt44224 : ∀ i, 44224 ≤ i → i < 44288 → goodGap i=true := batchCheck_ok _ 44224 64 (by decide +kernel)
theorem PredecessorsAt44288 : ∀ i, 44288 ≤ i → i < 44352 → goodGap i=true := batchCheck_ok _ 44288 64 (by decide +kernel)
theorem PredecessorsAt44352 : ∀ i, 44352 ≤ i → i < 44416 → goodGap i=true := batchCheck_ok _ 44352 64 (by decide +kernel)
theorem PredecessorsAt44416 : ∀ i, 44416 ≤ i → i < 44480 → goodGap i=true := batchCheck_ok _ 44416 64 (by decide +kernel)
theorem PredecessorsAt44480 : ∀ i, 44480 ≤ i → i < 44544 → goodGap i=true := batchCheck_ok _ 44480 64 (by decide +kernel)
theorem PredecessorsAt44544 : ∀ i, 44544 ≤ i → i < 44608 → goodGap i=true := batchCheck_ok _ 44544 64 (by decide +kernel)
theorem PredecessorsAt44608 : ∀ i, 44608 ≤ i → i < 44672 → goodGap i=true := batchCheck_ok _ 44608 64 (by decide +kernel)
theorem PredecessorsAt44672 : ∀ i, 44672 ≤ i → i < 44736 → goodGap i=true := batchCheck_ok _ 44672 64 (by decide +kernel)
theorem PredecessorsAt44736 : ∀ i, 44736 ≤ i → i < 44800 → goodGap i=true := batchCheck_ok _ 44736 64 (by decide +kernel)
theorem PredecessorsAt44800 : ∀ i, 44800 ≤ i → i < 44864 → goodGap i=true := batchCheck_ok _ 44800 64 (by decide +kernel)
theorem PredecessorsAt44864 : ∀ i, 44864 ≤ i → i < 44928 → goodGap i=true := batchCheck_ok _ 44864 64 (by decide +kernel)
theorem PredecessorsAt44928 : ∀ i, 44928 ≤ i → i < 44992 → goodGap i=true := batchCheck_ok _ 44928 64 (by decide +kernel)
theorem PredecessorsAt44992 : ∀ i, 44992 ≤ i → i < 45056 → goodGap i=true := batchCheck_ok _ 44992 64 (by decide +kernel)
theorem PredecessorsAt43008To43136 : ∀ i, 43008 ≤ i → i < 43136 → goodGap i=true := check_join PredecessorsAt43008 PredecessorsAt43072
theorem PredecessorsAt43136To43264 : ∀ i, 43136 ≤ i → i < 43264 → goodGap i=true := check_join PredecessorsAt43136 PredecessorsAt43200
theorem PredecessorsAt43008To43264 : ∀ i, 43008 ≤ i → i < 43264 → goodGap i=true := check_join PredecessorsAt43008To43136 PredecessorsAt43136To43264
theorem PredecessorsAt43264To43392 : ∀ i, 43264 ≤ i → i < 43392 → goodGap i=true := check_join PredecessorsAt43264 PredecessorsAt43328
theorem PredecessorsAt43392To43520 : ∀ i, 43392 ≤ i → i < 43520 → goodGap i=true := check_join PredecessorsAt43392 PredecessorsAt43456
theorem PredecessorsAt43264To43520 : ∀ i, 43264 ≤ i → i < 43520 → goodGap i=true := check_join PredecessorsAt43264To43392 PredecessorsAt43392To43520
theorem PredecessorsAt43008To43520 : ∀ i, 43008 ≤ i → i < 43520 → goodGap i=true := check_join PredecessorsAt43008To43264 PredecessorsAt43264To43520
theorem PredecessorsAt43520To43648 : ∀ i, 43520 ≤ i → i < 43648 → goodGap i=true := check_join PredecessorsAt43520 PredecessorsAt43584
theorem PredecessorsAt43648To43776 : ∀ i, 43648 ≤ i → i < 43776 → goodGap i=true := check_join PredecessorsAt43648 PredecessorsAt43712
theorem PredecessorsAt43520To43776 : ∀ i, 43520 ≤ i → i < 43776 → goodGap i=true := check_join PredecessorsAt43520To43648 PredecessorsAt43648To43776
theorem PredecessorsAt43776To43904 : ∀ i, 43776 ≤ i → i < 43904 → goodGap i=true := check_join PredecessorsAt43776 PredecessorsAt43840
theorem PredecessorsAt43904To44032 : ∀ i, 43904 ≤ i → i < 44032 → goodGap i=true := check_join PredecessorsAt43904 PredecessorsAt43968
theorem PredecessorsAt43776To44032 : ∀ i, 43776 ≤ i → i < 44032 → goodGap i=true := check_join PredecessorsAt43776To43904 PredecessorsAt43904To44032
theorem PredecessorsAt43520To44032 : ∀ i, 43520 ≤ i → i < 44032 → goodGap i=true := check_join PredecessorsAt43520To43776 PredecessorsAt43776To44032
theorem PredecessorsAt43008To44032 : ∀ i, 43008 ≤ i → i < 44032 → goodGap i=true := check_join PredecessorsAt43008To43520 PredecessorsAt43520To44032
theorem PredecessorsAt44032To44160 : ∀ i, 44032 ≤ i → i < 44160 → goodGap i=true := check_join PredecessorsAt44032 PredecessorsAt44096
theorem PredecessorsAt44160To44288 : ∀ i, 44160 ≤ i → i < 44288 → goodGap i=true := check_join PredecessorsAt44160 PredecessorsAt44224
theorem PredecessorsAt44032To44288 : ∀ i, 44032 ≤ i → i < 44288 → goodGap i=true := check_join PredecessorsAt44032To44160 PredecessorsAt44160To44288
theorem PredecessorsAt44288To44416 : ∀ i, 44288 ≤ i → i < 44416 → goodGap i=true := check_join PredecessorsAt44288 PredecessorsAt44352
theorem PredecessorsAt44416To44544 : ∀ i, 44416 ≤ i → i < 44544 → goodGap i=true := check_join PredecessorsAt44416 PredecessorsAt44480
theorem PredecessorsAt44288To44544 : ∀ i, 44288 ≤ i → i < 44544 → goodGap i=true := check_join PredecessorsAt44288To44416 PredecessorsAt44416To44544
theorem PredecessorsAt44032To44544 : ∀ i, 44032 ≤ i → i < 44544 → goodGap i=true := check_join PredecessorsAt44032To44288 PredecessorsAt44288To44544
theorem PredecessorsAt44544To44672 : ∀ i, 44544 ≤ i → i < 44672 → goodGap i=true := check_join PredecessorsAt44544 PredecessorsAt44608
theorem PredecessorsAt44672To44800 : ∀ i, 44672 ≤ i → i < 44800 → goodGap i=true := check_join PredecessorsAt44672 PredecessorsAt44736
theorem PredecessorsAt44544To44800 : ∀ i, 44544 ≤ i → i < 44800 → goodGap i=true := check_join PredecessorsAt44544To44672 PredecessorsAt44672To44800
theorem PredecessorsAt44800To44928 : ∀ i, 44800 ≤ i → i < 44928 → goodGap i=true := check_join PredecessorsAt44800 PredecessorsAt44864
theorem PredecessorsAt44928To45056 : ∀ i, 44928 ≤ i → i < 45056 → goodGap i=true := check_join PredecessorsAt44928 PredecessorsAt44992
theorem PredecessorsAt44800To45056 : ∀ i, 44800 ≤ i → i < 45056 → goodGap i=true := check_join PredecessorsAt44800To44928 PredecessorsAt44928To45056
theorem PredecessorsAt44544To45056 : ∀ i, 44544 ≤ i → i < 45056 → goodGap i=true := check_join PredecessorsAt44544To44800 PredecessorsAt44800To45056
theorem PredecessorsAt44032To45056 : ∀ i, 44032 ≤ i → i < 45056 → goodGap i=true := check_join PredecessorsAt44032To44544 PredecessorsAt44544To45056
theorem PredecessorsAt43008To45056 : ∀ i, 43008 ≤ i → i < 45056 → goodGap i=true := check_join PredecessorsAt43008To44032 PredecessorsAt44032To45056
end FiroozCount.BaseLookups15
