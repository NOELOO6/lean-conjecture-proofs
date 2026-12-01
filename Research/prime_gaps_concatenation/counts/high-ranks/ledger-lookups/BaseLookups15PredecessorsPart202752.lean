import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt202752 : ∀ i, 202752 ≤ i → i < 202816 → goodGap i=true := batchCheck_ok _ 202752 64 (by decide +kernel)
theorem PredecessorsAt202816 : ∀ i, 202816 ≤ i → i < 202880 → goodGap i=true := batchCheck_ok _ 202816 64 (by decide +kernel)
theorem PredecessorsAt202880 : ∀ i, 202880 ≤ i → i < 202944 → goodGap i=true := batchCheck_ok _ 202880 64 (by decide +kernel)
theorem PredecessorsAt202944 : ∀ i, 202944 ≤ i → i < 203008 → goodGap i=true := batchCheck_ok _ 202944 64 (by decide +kernel)
theorem PredecessorsAt203008 : ∀ i, 203008 ≤ i → i < 203072 → goodGap i=true := batchCheck_ok _ 203008 64 (by decide +kernel)
theorem PredecessorsAt203072 : ∀ i, 203072 ≤ i → i < 203136 → goodGap i=true := batchCheck_ok _ 203072 64 (by decide +kernel)
theorem PredecessorsAt203136 : ∀ i, 203136 ≤ i → i < 203200 → goodGap i=true := batchCheck_ok _ 203136 64 (by decide +kernel)
theorem PredecessorsAt203200 : ∀ i, 203200 ≤ i → i < 203264 → goodGap i=true := batchCheck_ok _ 203200 64 (by decide +kernel)
theorem PredecessorsAt203264 : ∀ i, 203264 ≤ i → i < 203328 → goodGap i=true := batchCheck_ok _ 203264 64 (by decide +kernel)
theorem PredecessorsAt203328 : ∀ i, 203328 ≤ i → i < 203392 → goodGap i=true := batchCheck_ok _ 203328 64 (by decide +kernel)
theorem PredecessorsAt203392 : ∀ i, 203392 ≤ i → i < 203456 → goodGap i=true := batchCheck_ok _ 203392 64 (by decide +kernel)
theorem PredecessorsAt203456 : ∀ i, 203456 ≤ i → i < 203520 → goodGap i=true := batchCheck_ok _ 203456 64 (by decide +kernel)
theorem PredecessorsAt203520 : ∀ i, 203520 ≤ i → i < 203584 → goodGap i=true := batchCheck_ok _ 203520 64 (by decide +kernel)
theorem PredecessorsAt203584 : ∀ i, 203584 ≤ i → i < 203648 → goodGap i=true := batchCheck_ok _ 203584 64 (by decide +kernel)
theorem PredecessorsAt203648 : ∀ i, 203648 ≤ i → i < 203712 → goodGap i=true := batchCheck_ok _ 203648 64 (by decide +kernel)
theorem PredecessorsAt203712 : ∀ i, 203712 ≤ i → i < 203776 → goodGap i=true := batchCheck_ok _ 203712 64 (by decide +kernel)
theorem PredecessorsAt203776 : ∀ i, 203776 ≤ i → i < 203840 → goodGap i=true := batchCheck_ok _ 203776 64 (by decide +kernel)
theorem PredecessorsAt203840 : ∀ i, 203840 ≤ i → i < 203904 → goodGap i=true := batchCheck_ok _ 203840 64 (by decide +kernel)
theorem PredecessorsAt203904 : ∀ i, 203904 ≤ i → i < 203968 → goodGap i=true := batchCheck_ok _ 203904 64 (by decide +kernel)
theorem PredecessorsAt203968 : ∀ i, 203968 ≤ i → i < 204032 → goodGap i=true := batchCheck_ok _ 203968 64 (by decide +kernel)
theorem PredecessorsAt204032 : ∀ i, 204032 ≤ i → i < 204096 → goodGap i=true := batchCheck_ok _ 204032 64 (by decide +kernel)
theorem PredecessorsAt204096 : ∀ i, 204096 ≤ i → i < 204160 → goodGap i=true := batchCheck_ok _ 204096 64 (by decide +kernel)
theorem PredecessorsAt204160 : ∀ i, 204160 ≤ i → i < 204224 → goodGap i=true := batchCheck_ok _ 204160 64 (by decide +kernel)
theorem PredecessorsAt204224 : ∀ i, 204224 ≤ i → i < 204288 → goodGap i=true := batchCheck_ok _ 204224 64 (by decide +kernel)
theorem PredecessorsAt204288 : ∀ i, 204288 ≤ i → i < 204352 → goodGap i=true := batchCheck_ok _ 204288 64 (by decide +kernel)
theorem PredecessorsAt204352 : ∀ i, 204352 ≤ i → i < 204416 → goodGap i=true := batchCheck_ok _ 204352 64 (by decide +kernel)
theorem PredecessorsAt204416 : ∀ i, 204416 ≤ i → i < 204480 → goodGap i=true := batchCheck_ok _ 204416 64 (by decide +kernel)
theorem PredecessorsAt204480 : ∀ i, 204480 ≤ i → i < 204544 → goodGap i=true := batchCheck_ok _ 204480 64 (by decide +kernel)
theorem PredecessorsAt204544 : ∀ i, 204544 ≤ i → i < 204608 → goodGap i=true := batchCheck_ok _ 204544 64 (by decide +kernel)
theorem PredecessorsAt204608 : ∀ i, 204608 ≤ i → i < 204672 → goodGap i=true := batchCheck_ok _ 204608 64 (by decide +kernel)
theorem PredecessorsAt204672 : ∀ i, 204672 ≤ i → i < 204736 → goodGap i=true := batchCheck_ok _ 204672 64 (by decide +kernel)
theorem PredecessorsAt204736 : ∀ i, 204736 ≤ i → i < 204800 → goodGap i=true := batchCheck_ok _ 204736 64 (by decide +kernel)
theorem PredecessorsAt202752To202880 : ∀ i, 202752 ≤ i → i < 202880 → goodGap i=true := check_join PredecessorsAt202752 PredecessorsAt202816
theorem PredecessorsAt202880To203008 : ∀ i, 202880 ≤ i → i < 203008 → goodGap i=true := check_join PredecessorsAt202880 PredecessorsAt202944
theorem PredecessorsAt202752To203008 : ∀ i, 202752 ≤ i → i < 203008 → goodGap i=true := check_join PredecessorsAt202752To202880 PredecessorsAt202880To203008
theorem PredecessorsAt203008To203136 : ∀ i, 203008 ≤ i → i < 203136 → goodGap i=true := check_join PredecessorsAt203008 PredecessorsAt203072
theorem PredecessorsAt203136To203264 : ∀ i, 203136 ≤ i → i < 203264 → goodGap i=true := check_join PredecessorsAt203136 PredecessorsAt203200
theorem PredecessorsAt203008To203264 : ∀ i, 203008 ≤ i → i < 203264 → goodGap i=true := check_join PredecessorsAt203008To203136 PredecessorsAt203136To203264
theorem PredecessorsAt202752To203264 : ∀ i, 202752 ≤ i → i < 203264 → goodGap i=true := check_join PredecessorsAt202752To203008 PredecessorsAt203008To203264
theorem PredecessorsAt203264To203392 : ∀ i, 203264 ≤ i → i < 203392 → goodGap i=true := check_join PredecessorsAt203264 PredecessorsAt203328
theorem PredecessorsAt203392To203520 : ∀ i, 203392 ≤ i → i < 203520 → goodGap i=true := check_join PredecessorsAt203392 PredecessorsAt203456
theorem PredecessorsAt203264To203520 : ∀ i, 203264 ≤ i → i < 203520 → goodGap i=true := check_join PredecessorsAt203264To203392 PredecessorsAt203392To203520
theorem PredecessorsAt203520To203648 : ∀ i, 203520 ≤ i → i < 203648 → goodGap i=true := check_join PredecessorsAt203520 PredecessorsAt203584
theorem PredecessorsAt203648To203776 : ∀ i, 203648 ≤ i → i < 203776 → goodGap i=true := check_join PredecessorsAt203648 PredecessorsAt203712
theorem PredecessorsAt203520To203776 : ∀ i, 203520 ≤ i → i < 203776 → goodGap i=true := check_join PredecessorsAt203520To203648 PredecessorsAt203648To203776
theorem PredecessorsAt203264To203776 : ∀ i, 203264 ≤ i → i < 203776 → goodGap i=true := check_join PredecessorsAt203264To203520 PredecessorsAt203520To203776
theorem PredecessorsAt202752To203776 : ∀ i, 202752 ≤ i → i < 203776 → goodGap i=true := check_join PredecessorsAt202752To203264 PredecessorsAt203264To203776
theorem PredecessorsAt203776To203904 : ∀ i, 203776 ≤ i → i < 203904 → goodGap i=true := check_join PredecessorsAt203776 PredecessorsAt203840
theorem PredecessorsAt203904To204032 : ∀ i, 203904 ≤ i → i < 204032 → goodGap i=true := check_join PredecessorsAt203904 PredecessorsAt203968
theorem PredecessorsAt203776To204032 : ∀ i, 203776 ≤ i → i < 204032 → goodGap i=true := check_join PredecessorsAt203776To203904 PredecessorsAt203904To204032
theorem PredecessorsAt204032To204160 : ∀ i, 204032 ≤ i → i < 204160 → goodGap i=true := check_join PredecessorsAt204032 PredecessorsAt204096
theorem PredecessorsAt204160To204288 : ∀ i, 204160 ≤ i → i < 204288 → goodGap i=true := check_join PredecessorsAt204160 PredecessorsAt204224
theorem PredecessorsAt204032To204288 : ∀ i, 204032 ≤ i → i < 204288 → goodGap i=true := check_join PredecessorsAt204032To204160 PredecessorsAt204160To204288
theorem PredecessorsAt203776To204288 : ∀ i, 203776 ≤ i → i < 204288 → goodGap i=true := check_join PredecessorsAt203776To204032 PredecessorsAt204032To204288
theorem PredecessorsAt204288To204416 : ∀ i, 204288 ≤ i → i < 204416 → goodGap i=true := check_join PredecessorsAt204288 PredecessorsAt204352
theorem PredecessorsAt204416To204544 : ∀ i, 204416 ≤ i → i < 204544 → goodGap i=true := check_join PredecessorsAt204416 PredecessorsAt204480
theorem PredecessorsAt204288To204544 : ∀ i, 204288 ≤ i → i < 204544 → goodGap i=true := check_join PredecessorsAt204288To204416 PredecessorsAt204416To204544
theorem PredecessorsAt204544To204672 : ∀ i, 204544 ≤ i → i < 204672 → goodGap i=true := check_join PredecessorsAt204544 PredecessorsAt204608
theorem PredecessorsAt204672To204800 : ∀ i, 204672 ≤ i → i < 204800 → goodGap i=true := check_join PredecessorsAt204672 PredecessorsAt204736
theorem PredecessorsAt204544To204800 : ∀ i, 204544 ≤ i → i < 204800 → goodGap i=true := check_join PredecessorsAt204544To204672 PredecessorsAt204672To204800
theorem PredecessorsAt204288To204800 : ∀ i, 204288 ≤ i → i < 204800 → goodGap i=true := check_join PredecessorsAt204288To204544 PredecessorsAt204544To204800
theorem PredecessorsAt203776To204800 : ∀ i, 203776 ≤ i → i < 204800 → goodGap i=true := check_join PredecessorsAt203776To204288 PredecessorsAt204288To204800
theorem PredecessorsAt202752To204800 : ∀ i, 202752 ≤ i → i < 204800 → goodGap i=true := check_join PredecessorsAt202752To203776 PredecessorsAt203776To204800
end FiroozCount.BaseLookups15
