import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt139264 : ∀ i, 139264 ≤ i → i < 139328 → goodGap i=true := batchCheck_ok _ 139264 64 (by decide +kernel)
theorem PredecessorsAt139328 : ∀ i, 139328 ≤ i → i < 139392 → goodGap i=true := batchCheck_ok _ 139328 64 (by decide +kernel)
theorem PredecessorsAt139392 : ∀ i, 139392 ≤ i → i < 139456 → goodGap i=true := batchCheck_ok _ 139392 64 (by decide +kernel)
theorem PredecessorsAt139456 : ∀ i, 139456 ≤ i → i < 139520 → goodGap i=true := batchCheck_ok _ 139456 64 (by decide +kernel)
theorem PredecessorsAt139520 : ∀ i, 139520 ≤ i → i < 139584 → goodGap i=true := batchCheck_ok _ 139520 64 (by decide +kernel)
theorem PredecessorsAt139584 : ∀ i, 139584 ≤ i → i < 139648 → goodGap i=true := batchCheck_ok _ 139584 64 (by decide +kernel)
theorem PredecessorsAt139648 : ∀ i, 139648 ≤ i → i < 139712 → goodGap i=true := batchCheck_ok _ 139648 64 (by decide +kernel)
theorem PredecessorsAt139712 : ∀ i, 139712 ≤ i → i < 139776 → goodGap i=true := batchCheck_ok _ 139712 64 (by decide +kernel)
theorem PredecessorsAt139776 : ∀ i, 139776 ≤ i → i < 139840 → goodGap i=true := batchCheck_ok _ 139776 64 (by decide +kernel)
theorem PredecessorsAt139840 : ∀ i, 139840 ≤ i → i < 139904 → goodGap i=true := batchCheck_ok _ 139840 64 (by decide +kernel)
theorem PredecessorsAt139904 : ∀ i, 139904 ≤ i → i < 139968 → goodGap i=true := batchCheck_ok _ 139904 64 (by decide +kernel)
theorem PredecessorsAt139968 : ∀ i, 139968 ≤ i → i < 140032 → goodGap i=true := batchCheck_ok _ 139968 64 (by decide +kernel)
theorem PredecessorsAt140032 : ∀ i, 140032 ≤ i → i < 140096 → goodGap i=true := batchCheck_ok _ 140032 64 (by decide +kernel)
theorem PredecessorsAt140096 : ∀ i, 140096 ≤ i → i < 140160 → goodGap i=true := batchCheck_ok _ 140096 64 (by decide +kernel)
theorem PredecessorsAt140160 : ∀ i, 140160 ≤ i → i < 140224 → goodGap i=true := batchCheck_ok _ 140160 64 (by decide +kernel)
theorem PredecessorsAt140224 : ∀ i, 140224 ≤ i → i < 140288 → goodGap i=true := batchCheck_ok _ 140224 64 (by decide +kernel)
theorem PredecessorsAt140288 : ∀ i, 140288 ≤ i → i < 140352 → goodGap i=true := batchCheck_ok _ 140288 64 (by decide +kernel)
theorem PredecessorsAt140352 : ∀ i, 140352 ≤ i → i < 140416 → goodGap i=true := batchCheck_ok _ 140352 64 (by decide +kernel)
theorem PredecessorsAt140416 : ∀ i, 140416 ≤ i → i < 140480 → goodGap i=true := batchCheck_ok _ 140416 64 (by decide +kernel)
theorem PredecessorsAt140480 : ∀ i, 140480 ≤ i → i < 140544 → goodGap i=true := batchCheck_ok _ 140480 64 (by decide +kernel)
theorem PredecessorsAt140544 : ∀ i, 140544 ≤ i → i < 140608 → goodGap i=true := batchCheck_ok _ 140544 64 (by decide +kernel)
theorem PredecessorsAt140608 : ∀ i, 140608 ≤ i → i < 140672 → goodGap i=true := batchCheck_ok _ 140608 64 (by decide +kernel)
theorem PredecessorsAt140672 : ∀ i, 140672 ≤ i → i < 140736 → goodGap i=true := batchCheck_ok _ 140672 64 (by decide +kernel)
theorem PredecessorsAt140736 : ∀ i, 140736 ≤ i → i < 140800 → goodGap i=true := batchCheck_ok _ 140736 64 (by decide +kernel)
theorem PredecessorsAt140800 : ∀ i, 140800 ≤ i → i < 140864 → goodGap i=true := batchCheck_ok _ 140800 64 (by decide +kernel)
theorem PredecessorsAt140864 : ∀ i, 140864 ≤ i → i < 140928 → goodGap i=true := batchCheck_ok _ 140864 64 (by decide +kernel)
theorem PredecessorsAt140928 : ∀ i, 140928 ≤ i → i < 140992 → goodGap i=true := batchCheck_ok _ 140928 64 (by decide +kernel)
theorem PredecessorsAt140992 : ∀ i, 140992 ≤ i → i < 141056 → goodGap i=true := batchCheck_ok _ 140992 64 (by decide +kernel)
theorem PredecessorsAt141056 : ∀ i, 141056 ≤ i → i < 141120 → goodGap i=true := batchCheck_ok _ 141056 64 (by decide +kernel)
theorem PredecessorsAt141120 : ∀ i, 141120 ≤ i → i < 141184 → goodGap i=true := batchCheck_ok _ 141120 64 (by decide +kernel)
theorem PredecessorsAt141184 : ∀ i, 141184 ≤ i → i < 141248 → goodGap i=true := batchCheck_ok _ 141184 64 (by decide +kernel)
theorem PredecessorsAt141248 : ∀ i, 141248 ≤ i → i < 141312 → goodGap i=true := batchCheck_ok _ 141248 64 (by decide +kernel)
theorem PredecessorsAt139264To139392 : ∀ i, 139264 ≤ i → i < 139392 → goodGap i=true := check_join PredecessorsAt139264 PredecessorsAt139328
theorem PredecessorsAt139392To139520 : ∀ i, 139392 ≤ i → i < 139520 → goodGap i=true := check_join PredecessorsAt139392 PredecessorsAt139456
theorem PredecessorsAt139264To139520 : ∀ i, 139264 ≤ i → i < 139520 → goodGap i=true := check_join PredecessorsAt139264To139392 PredecessorsAt139392To139520
theorem PredecessorsAt139520To139648 : ∀ i, 139520 ≤ i → i < 139648 → goodGap i=true := check_join PredecessorsAt139520 PredecessorsAt139584
theorem PredecessorsAt139648To139776 : ∀ i, 139648 ≤ i → i < 139776 → goodGap i=true := check_join PredecessorsAt139648 PredecessorsAt139712
theorem PredecessorsAt139520To139776 : ∀ i, 139520 ≤ i → i < 139776 → goodGap i=true := check_join PredecessorsAt139520To139648 PredecessorsAt139648To139776
theorem PredecessorsAt139264To139776 : ∀ i, 139264 ≤ i → i < 139776 → goodGap i=true := check_join PredecessorsAt139264To139520 PredecessorsAt139520To139776
theorem PredecessorsAt139776To139904 : ∀ i, 139776 ≤ i → i < 139904 → goodGap i=true := check_join PredecessorsAt139776 PredecessorsAt139840
theorem PredecessorsAt139904To140032 : ∀ i, 139904 ≤ i → i < 140032 → goodGap i=true := check_join PredecessorsAt139904 PredecessorsAt139968
theorem PredecessorsAt139776To140032 : ∀ i, 139776 ≤ i → i < 140032 → goodGap i=true := check_join PredecessorsAt139776To139904 PredecessorsAt139904To140032
theorem PredecessorsAt140032To140160 : ∀ i, 140032 ≤ i → i < 140160 → goodGap i=true := check_join PredecessorsAt140032 PredecessorsAt140096
theorem PredecessorsAt140160To140288 : ∀ i, 140160 ≤ i → i < 140288 → goodGap i=true := check_join PredecessorsAt140160 PredecessorsAt140224
theorem PredecessorsAt140032To140288 : ∀ i, 140032 ≤ i → i < 140288 → goodGap i=true := check_join PredecessorsAt140032To140160 PredecessorsAt140160To140288
theorem PredecessorsAt139776To140288 : ∀ i, 139776 ≤ i → i < 140288 → goodGap i=true := check_join PredecessorsAt139776To140032 PredecessorsAt140032To140288
theorem PredecessorsAt139264To140288 : ∀ i, 139264 ≤ i → i < 140288 → goodGap i=true := check_join PredecessorsAt139264To139776 PredecessorsAt139776To140288
theorem PredecessorsAt140288To140416 : ∀ i, 140288 ≤ i → i < 140416 → goodGap i=true := check_join PredecessorsAt140288 PredecessorsAt140352
theorem PredecessorsAt140416To140544 : ∀ i, 140416 ≤ i → i < 140544 → goodGap i=true := check_join PredecessorsAt140416 PredecessorsAt140480
theorem PredecessorsAt140288To140544 : ∀ i, 140288 ≤ i → i < 140544 → goodGap i=true := check_join PredecessorsAt140288To140416 PredecessorsAt140416To140544
theorem PredecessorsAt140544To140672 : ∀ i, 140544 ≤ i → i < 140672 → goodGap i=true := check_join PredecessorsAt140544 PredecessorsAt140608
theorem PredecessorsAt140672To140800 : ∀ i, 140672 ≤ i → i < 140800 → goodGap i=true := check_join PredecessorsAt140672 PredecessorsAt140736
theorem PredecessorsAt140544To140800 : ∀ i, 140544 ≤ i → i < 140800 → goodGap i=true := check_join PredecessorsAt140544To140672 PredecessorsAt140672To140800
theorem PredecessorsAt140288To140800 : ∀ i, 140288 ≤ i → i < 140800 → goodGap i=true := check_join PredecessorsAt140288To140544 PredecessorsAt140544To140800
theorem PredecessorsAt140800To140928 : ∀ i, 140800 ≤ i → i < 140928 → goodGap i=true := check_join PredecessorsAt140800 PredecessorsAt140864
theorem PredecessorsAt140928To141056 : ∀ i, 140928 ≤ i → i < 141056 → goodGap i=true := check_join PredecessorsAt140928 PredecessorsAt140992
theorem PredecessorsAt140800To141056 : ∀ i, 140800 ≤ i → i < 141056 → goodGap i=true := check_join PredecessorsAt140800To140928 PredecessorsAt140928To141056
theorem PredecessorsAt141056To141184 : ∀ i, 141056 ≤ i → i < 141184 → goodGap i=true := check_join PredecessorsAt141056 PredecessorsAt141120
theorem PredecessorsAt141184To141312 : ∀ i, 141184 ≤ i → i < 141312 → goodGap i=true := check_join PredecessorsAt141184 PredecessorsAt141248
theorem PredecessorsAt141056To141312 : ∀ i, 141056 ≤ i → i < 141312 → goodGap i=true := check_join PredecessorsAt141056To141184 PredecessorsAt141184To141312
theorem PredecessorsAt140800To141312 : ∀ i, 140800 ≤ i → i < 141312 → goodGap i=true := check_join PredecessorsAt140800To141056 PredecessorsAt141056To141312
theorem PredecessorsAt140288To141312 : ∀ i, 140288 ≤ i → i < 141312 → goodGap i=true := check_join PredecessorsAt140288To140800 PredecessorsAt140800To141312
theorem PredecessorsAt139264To141312 : ∀ i, 139264 ≤ i → i < 141312 → goodGap i=true := check_join PredecessorsAt139264To140288 PredecessorsAt140288To141312
end FiroozCount.BaseLookups15
