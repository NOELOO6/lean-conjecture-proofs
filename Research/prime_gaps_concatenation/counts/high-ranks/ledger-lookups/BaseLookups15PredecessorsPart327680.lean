import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt327680 : ∀ i, 327680 ≤ i → i < 327744 → goodGap i=true := batchCheck_ok _ 327680 64 (by decide +kernel)
theorem PredecessorsAt327744 : ∀ i, 327744 ≤ i → i < 327808 → goodGap i=true := batchCheck_ok _ 327744 64 (by decide +kernel)
theorem PredecessorsAt327808 : ∀ i, 327808 ≤ i → i < 327872 → goodGap i=true := batchCheck_ok _ 327808 64 (by decide +kernel)
theorem PredecessorsAt327872 : ∀ i, 327872 ≤ i → i < 327936 → goodGap i=true := batchCheck_ok _ 327872 64 (by decide +kernel)
theorem PredecessorsAt327936 : ∀ i, 327936 ≤ i → i < 328000 → goodGap i=true := batchCheck_ok _ 327936 64 (by decide +kernel)
theorem PredecessorsAt328000 : ∀ i, 328000 ≤ i → i < 328064 → goodGap i=true := batchCheck_ok _ 328000 64 (by decide +kernel)
theorem PredecessorsAt328064 : ∀ i, 328064 ≤ i → i < 328128 → goodGap i=true := batchCheck_ok _ 328064 64 (by decide +kernel)
theorem PredecessorsAt328128 : ∀ i, 328128 ≤ i → i < 328192 → goodGap i=true := batchCheck_ok _ 328128 64 (by decide +kernel)
theorem PredecessorsAt328192 : ∀ i, 328192 ≤ i → i < 328256 → goodGap i=true := batchCheck_ok _ 328192 64 (by decide +kernel)
theorem PredecessorsAt328256 : ∀ i, 328256 ≤ i → i < 328320 → goodGap i=true := batchCheck_ok _ 328256 64 (by decide +kernel)
theorem PredecessorsAt328320 : ∀ i, 328320 ≤ i → i < 328384 → goodGap i=true := batchCheck_ok _ 328320 64 (by decide +kernel)
theorem PredecessorsAt328384 : ∀ i, 328384 ≤ i → i < 328448 → goodGap i=true := batchCheck_ok _ 328384 64 (by decide +kernel)
theorem PredecessorsAt328448 : ∀ i, 328448 ≤ i → i < 328512 → goodGap i=true := batchCheck_ok _ 328448 64 (by decide +kernel)
theorem PredecessorsAt328512 : ∀ i, 328512 ≤ i → i < 328576 → goodGap i=true := batchCheck_ok _ 328512 64 (by decide +kernel)
theorem PredecessorsAt328576 : ∀ i, 328576 ≤ i → i < 328640 → goodGap i=true := batchCheck_ok _ 328576 64 (by decide +kernel)
theorem PredecessorsAt328640 : ∀ i, 328640 ≤ i → i < 328704 → goodGap i=true := batchCheck_ok _ 328640 64 (by decide +kernel)
theorem PredecessorsAt328704 : ∀ i, 328704 ≤ i → i < 328768 → goodGap i=true := batchCheck_ok _ 328704 64 (by decide +kernel)
theorem PredecessorsAt328768 : ∀ i, 328768 ≤ i → i < 328832 → goodGap i=true := batchCheck_ok _ 328768 64 (by decide +kernel)
theorem PredecessorsAt328832 : ∀ i, 328832 ≤ i → i < 328896 → goodGap i=true := batchCheck_ok _ 328832 64 (by decide +kernel)
theorem PredecessorsAt328896 : ∀ i, 328896 ≤ i → i < 328960 → goodGap i=true := batchCheck_ok _ 328896 64 (by decide +kernel)
theorem PredecessorsAt328960 : ∀ i, 328960 ≤ i → i < 329024 → goodGap i=true := batchCheck_ok _ 328960 64 (by decide +kernel)
theorem PredecessorsAt329024 : ∀ i, 329024 ≤ i → i < 329088 → goodGap i=true := batchCheck_ok _ 329024 64 (by decide +kernel)
theorem PredecessorsAt329088 : ∀ i, 329088 ≤ i → i < 329152 → goodGap i=true := batchCheck_ok _ 329088 64 (by decide +kernel)
theorem PredecessorsAt329152 : ∀ i, 329152 ≤ i → i < 329216 → goodGap i=true := batchCheck_ok _ 329152 64 (by decide +kernel)
theorem PredecessorsAt329216 : ∀ i, 329216 ≤ i → i < 329280 → goodGap i=true := batchCheck_ok _ 329216 64 (by decide +kernel)
theorem PredecessorsAt329280 : ∀ i, 329280 ≤ i → i < 329344 → goodGap i=true := batchCheck_ok _ 329280 64 (by decide +kernel)
theorem PredecessorsAt329344 : ∀ i, 329344 ≤ i → i < 329408 → goodGap i=true := batchCheck_ok _ 329344 64 (by decide +kernel)
theorem PredecessorsAt329408 : ∀ i, 329408 ≤ i → i < 329472 → goodGap i=true := batchCheck_ok _ 329408 64 (by decide +kernel)
theorem PredecessorsAt329472 : ∀ i, 329472 ≤ i → i < 329536 → goodGap i=true := batchCheck_ok _ 329472 64 (by decide +kernel)
theorem PredecessorsAt329536 : ∀ i, 329536 ≤ i → i < 329600 → goodGap i=true := batchCheck_ok _ 329536 64 (by decide +kernel)
theorem PredecessorsAt329600 : ∀ i, 329600 ≤ i → i < 329664 → goodGap i=true := batchCheck_ok _ 329600 64 (by decide +kernel)
theorem PredecessorsAt329664 : ∀ i, 329664 ≤ i → i < 329728 → goodGap i=true := batchCheck_ok _ 329664 64 (by decide +kernel)
theorem PredecessorsAt327680To327808 : ∀ i, 327680 ≤ i → i < 327808 → goodGap i=true := check_join PredecessorsAt327680 PredecessorsAt327744
theorem PredecessorsAt327808To327936 : ∀ i, 327808 ≤ i → i < 327936 → goodGap i=true := check_join PredecessorsAt327808 PredecessorsAt327872
theorem PredecessorsAt327680To327936 : ∀ i, 327680 ≤ i → i < 327936 → goodGap i=true := check_join PredecessorsAt327680To327808 PredecessorsAt327808To327936
theorem PredecessorsAt327936To328064 : ∀ i, 327936 ≤ i → i < 328064 → goodGap i=true := check_join PredecessorsAt327936 PredecessorsAt328000
theorem PredecessorsAt328064To328192 : ∀ i, 328064 ≤ i → i < 328192 → goodGap i=true := check_join PredecessorsAt328064 PredecessorsAt328128
theorem PredecessorsAt327936To328192 : ∀ i, 327936 ≤ i → i < 328192 → goodGap i=true := check_join PredecessorsAt327936To328064 PredecessorsAt328064To328192
theorem PredecessorsAt327680To328192 : ∀ i, 327680 ≤ i → i < 328192 → goodGap i=true := check_join PredecessorsAt327680To327936 PredecessorsAt327936To328192
theorem PredecessorsAt328192To328320 : ∀ i, 328192 ≤ i → i < 328320 → goodGap i=true := check_join PredecessorsAt328192 PredecessorsAt328256
theorem PredecessorsAt328320To328448 : ∀ i, 328320 ≤ i → i < 328448 → goodGap i=true := check_join PredecessorsAt328320 PredecessorsAt328384
theorem PredecessorsAt328192To328448 : ∀ i, 328192 ≤ i → i < 328448 → goodGap i=true := check_join PredecessorsAt328192To328320 PredecessorsAt328320To328448
theorem PredecessorsAt328448To328576 : ∀ i, 328448 ≤ i → i < 328576 → goodGap i=true := check_join PredecessorsAt328448 PredecessorsAt328512
theorem PredecessorsAt328576To328704 : ∀ i, 328576 ≤ i → i < 328704 → goodGap i=true := check_join PredecessorsAt328576 PredecessorsAt328640
theorem PredecessorsAt328448To328704 : ∀ i, 328448 ≤ i → i < 328704 → goodGap i=true := check_join PredecessorsAt328448To328576 PredecessorsAt328576To328704
theorem PredecessorsAt328192To328704 : ∀ i, 328192 ≤ i → i < 328704 → goodGap i=true := check_join PredecessorsAt328192To328448 PredecessorsAt328448To328704
theorem PredecessorsAt327680To328704 : ∀ i, 327680 ≤ i → i < 328704 → goodGap i=true := check_join PredecessorsAt327680To328192 PredecessorsAt328192To328704
theorem PredecessorsAt328704To328832 : ∀ i, 328704 ≤ i → i < 328832 → goodGap i=true := check_join PredecessorsAt328704 PredecessorsAt328768
theorem PredecessorsAt328832To328960 : ∀ i, 328832 ≤ i → i < 328960 → goodGap i=true := check_join PredecessorsAt328832 PredecessorsAt328896
theorem PredecessorsAt328704To328960 : ∀ i, 328704 ≤ i → i < 328960 → goodGap i=true := check_join PredecessorsAt328704To328832 PredecessorsAt328832To328960
theorem PredecessorsAt328960To329088 : ∀ i, 328960 ≤ i → i < 329088 → goodGap i=true := check_join PredecessorsAt328960 PredecessorsAt329024
theorem PredecessorsAt329088To329216 : ∀ i, 329088 ≤ i → i < 329216 → goodGap i=true := check_join PredecessorsAt329088 PredecessorsAt329152
theorem PredecessorsAt328960To329216 : ∀ i, 328960 ≤ i → i < 329216 → goodGap i=true := check_join PredecessorsAt328960To329088 PredecessorsAt329088To329216
theorem PredecessorsAt328704To329216 : ∀ i, 328704 ≤ i → i < 329216 → goodGap i=true := check_join PredecessorsAt328704To328960 PredecessorsAt328960To329216
theorem PredecessorsAt329216To329344 : ∀ i, 329216 ≤ i → i < 329344 → goodGap i=true := check_join PredecessorsAt329216 PredecessorsAt329280
theorem PredecessorsAt329344To329472 : ∀ i, 329344 ≤ i → i < 329472 → goodGap i=true := check_join PredecessorsAt329344 PredecessorsAt329408
theorem PredecessorsAt329216To329472 : ∀ i, 329216 ≤ i → i < 329472 → goodGap i=true := check_join PredecessorsAt329216To329344 PredecessorsAt329344To329472
theorem PredecessorsAt329472To329600 : ∀ i, 329472 ≤ i → i < 329600 → goodGap i=true := check_join PredecessorsAt329472 PredecessorsAt329536
theorem PredecessorsAt329600To329728 : ∀ i, 329600 ≤ i → i < 329728 → goodGap i=true := check_join PredecessorsAt329600 PredecessorsAt329664
theorem PredecessorsAt329472To329728 : ∀ i, 329472 ≤ i → i < 329728 → goodGap i=true := check_join PredecessorsAt329472To329600 PredecessorsAt329600To329728
theorem PredecessorsAt329216To329728 : ∀ i, 329216 ≤ i → i < 329728 → goodGap i=true := check_join PredecessorsAt329216To329472 PredecessorsAt329472To329728
theorem PredecessorsAt328704To329728 : ∀ i, 328704 ≤ i → i < 329728 → goodGap i=true := check_join PredecessorsAt328704To329216 PredecessorsAt329216To329728
theorem PredecessorsAt327680To329728 : ∀ i, 327680 ≤ i → i < 329728 → goodGap i=true := check_join PredecessorsAt327680To328704 PredecessorsAt328704To329728
end FiroozCount.BaseLookups15
