import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt294912 : ∀ i, 294912 ≤ i → i < 294976 → goodGap i=true := batchCheck_ok _ 294912 64 (by decide +kernel)
theorem PredecessorsAt294976 : ∀ i, 294976 ≤ i → i < 295040 → goodGap i=true := batchCheck_ok _ 294976 64 (by decide +kernel)
theorem PredecessorsAt295040 : ∀ i, 295040 ≤ i → i < 295104 → goodGap i=true := batchCheck_ok _ 295040 64 (by decide +kernel)
theorem PredecessorsAt295104 : ∀ i, 295104 ≤ i → i < 295168 → goodGap i=true := batchCheck_ok _ 295104 64 (by decide +kernel)
theorem PredecessorsAt295168 : ∀ i, 295168 ≤ i → i < 295232 → goodGap i=true := batchCheck_ok _ 295168 64 (by decide +kernel)
theorem PredecessorsAt295232 : ∀ i, 295232 ≤ i → i < 295296 → goodGap i=true := batchCheck_ok _ 295232 64 (by decide +kernel)
theorem PredecessorsAt295296 : ∀ i, 295296 ≤ i → i < 295360 → goodGap i=true := batchCheck_ok _ 295296 64 (by decide +kernel)
theorem PredecessorsAt295360 : ∀ i, 295360 ≤ i → i < 295424 → goodGap i=true := batchCheck_ok _ 295360 64 (by decide +kernel)
theorem PredecessorsAt295424 : ∀ i, 295424 ≤ i → i < 295488 → goodGap i=true := batchCheck_ok _ 295424 64 (by decide +kernel)
theorem PredecessorsAt295488 : ∀ i, 295488 ≤ i → i < 295552 → goodGap i=true := batchCheck_ok _ 295488 64 (by decide +kernel)
theorem PredecessorsAt295552 : ∀ i, 295552 ≤ i → i < 295616 → goodGap i=true := batchCheck_ok _ 295552 64 (by decide +kernel)
theorem PredecessorsAt295616 : ∀ i, 295616 ≤ i → i < 295680 → goodGap i=true := batchCheck_ok _ 295616 64 (by decide +kernel)
theorem PredecessorsAt295680 : ∀ i, 295680 ≤ i → i < 295744 → goodGap i=true := batchCheck_ok _ 295680 64 (by decide +kernel)
theorem PredecessorsAt295744 : ∀ i, 295744 ≤ i → i < 295808 → goodGap i=true := batchCheck_ok _ 295744 64 (by decide +kernel)
theorem PredecessorsAt295808 : ∀ i, 295808 ≤ i → i < 295872 → goodGap i=true := batchCheck_ok _ 295808 64 (by decide +kernel)
theorem PredecessorsAt295872 : ∀ i, 295872 ≤ i → i < 295936 → goodGap i=true := batchCheck_ok _ 295872 64 (by decide +kernel)
theorem PredecessorsAt295936 : ∀ i, 295936 ≤ i → i < 296000 → goodGap i=true := batchCheck_ok _ 295936 64 (by decide +kernel)
theorem PredecessorsAt296000 : ∀ i, 296000 ≤ i → i < 296064 → goodGap i=true := batchCheck_ok _ 296000 64 (by decide +kernel)
theorem PredecessorsAt296064 : ∀ i, 296064 ≤ i → i < 296128 → goodGap i=true := batchCheck_ok _ 296064 64 (by decide +kernel)
theorem PredecessorsAt296128 : ∀ i, 296128 ≤ i → i < 296192 → goodGap i=true := batchCheck_ok _ 296128 64 (by decide +kernel)
theorem PredecessorsAt296192 : ∀ i, 296192 ≤ i → i < 296256 → goodGap i=true := batchCheck_ok _ 296192 64 (by decide +kernel)
theorem PredecessorsAt296256 : ∀ i, 296256 ≤ i → i < 296320 → goodGap i=true := batchCheck_ok _ 296256 64 (by decide +kernel)
theorem PredecessorsAt296320 : ∀ i, 296320 ≤ i → i < 296384 → goodGap i=true := batchCheck_ok _ 296320 64 (by decide +kernel)
theorem PredecessorsAt296384 : ∀ i, 296384 ≤ i → i < 296448 → goodGap i=true := batchCheck_ok _ 296384 64 (by decide +kernel)
theorem PredecessorsAt296448 : ∀ i, 296448 ≤ i → i < 296512 → goodGap i=true := batchCheck_ok _ 296448 64 (by decide +kernel)
theorem PredecessorsAt296512 : ∀ i, 296512 ≤ i → i < 296576 → goodGap i=true := batchCheck_ok _ 296512 64 (by decide +kernel)
theorem PredecessorsAt296576 : ∀ i, 296576 ≤ i → i < 296640 → goodGap i=true := batchCheck_ok _ 296576 64 (by decide +kernel)
theorem PredecessorsAt296640 : ∀ i, 296640 ≤ i → i < 296704 → goodGap i=true := batchCheck_ok _ 296640 64 (by decide +kernel)
theorem PredecessorsAt296704 : ∀ i, 296704 ≤ i → i < 296768 → goodGap i=true := batchCheck_ok _ 296704 64 (by decide +kernel)
theorem PredecessorsAt296768 : ∀ i, 296768 ≤ i → i < 296832 → goodGap i=true := batchCheck_ok _ 296768 64 (by decide +kernel)
theorem PredecessorsAt296832 : ∀ i, 296832 ≤ i → i < 296896 → goodGap i=true := batchCheck_ok _ 296832 64 (by decide +kernel)
theorem PredecessorsAt296896 : ∀ i, 296896 ≤ i → i < 296960 → goodGap i=true := batchCheck_ok _ 296896 64 (by decide +kernel)
theorem PredecessorsAt294912To295040 : ∀ i, 294912 ≤ i → i < 295040 → goodGap i=true := check_join PredecessorsAt294912 PredecessorsAt294976
theorem PredecessorsAt295040To295168 : ∀ i, 295040 ≤ i → i < 295168 → goodGap i=true := check_join PredecessorsAt295040 PredecessorsAt295104
theorem PredecessorsAt294912To295168 : ∀ i, 294912 ≤ i → i < 295168 → goodGap i=true := check_join PredecessorsAt294912To295040 PredecessorsAt295040To295168
theorem PredecessorsAt295168To295296 : ∀ i, 295168 ≤ i → i < 295296 → goodGap i=true := check_join PredecessorsAt295168 PredecessorsAt295232
theorem PredecessorsAt295296To295424 : ∀ i, 295296 ≤ i → i < 295424 → goodGap i=true := check_join PredecessorsAt295296 PredecessorsAt295360
theorem PredecessorsAt295168To295424 : ∀ i, 295168 ≤ i → i < 295424 → goodGap i=true := check_join PredecessorsAt295168To295296 PredecessorsAt295296To295424
theorem PredecessorsAt294912To295424 : ∀ i, 294912 ≤ i → i < 295424 → goodGap i=true := check_join PredecessorsAt294912To295168 PredecessorsAt295168To295424
theorem PredecessorsAt295424To295552 : ∀ i, 295424 ≤ i → i < 295552 → goodGap i=true := check_join PredecessorsAt295424 PredecessorsAt295488
theorem PredecessorsAt295552To295680 : ∀ i, 295552 ≤ i → i < 295680 → goodGap i=true := check_join PredecessorsAt295552 PredecessorsAt295616
theorem PredecessorsAt295424To295680 : ∀ i, 295424 ≤ i → i < 295680 → goodGap i=true := check_join PredecessorsAt295424To295552 PredecessorsAt295552To295680
theorem PredecessorsAt295680To295808 : ∀ i, 295680 ≤ i → i < 295808 → goodGap i=true := check_join PredecessorsAt295680 PredecessorsAt295744
theorem PredecessorsAt295808To295936 : ∀ i, 295808 ≤ i → i < 295936 → goodGap i=true := check_join PredecessorsAt295808 PredecessorsAt295872
theorem PredecessorsAt295680To295936 : ∀ i, 295680 ≤ i → i < 295936 → goodGap i=true := check_join PredecessorsAt295680To295808 PredecessorsAt295808To295936
theorem PredecessorsAt295424To295936 : ∀ i, 295424 ≤ i → i < 295936 → goodGap i=true := check_join PredecessorsAt295424To295680 PredecessorsAt295680To295936
theorem PredecessorsAt294912To295936 : ∀ i, 294912 ≤ i → i < 295936 → goodGap i=true := check_join PredecessorsAt294912To295424 PredecessorsAt295424To295936
theorem PredecessorsAt295936To296064 : ∀ i, 295936 ≤ i → i < 296064 → goodGap i=true := check_join PredecessorsAt295936 PredecessorsAt296000
theorem PredecessorsAt296064To296192 : ∀ i, 296064 ≤ i → i < 296192 → goodGap i=true := check_join PredecessorsAt296064 PredecessorsAt296128
theorem PredecessorsAt295936To296192 : ∀ i, 295936 ≤ i → i < 296192 → goodGap i=true := check_join PredecessorsAt295936To296064 PredecessorsAt296064To296192
theorem PredecessorsAt296192To296320 : ∀ i, 296192 ≤ i → i < 296320 → goodGap i=true := check_join PredecessorsAt296192 PredecessorsAt296256
theorem PredecessorsAt296320To296448 : ∀ i, 296320 ≤ i → i < 296448 → goodGap i=true := check_join PredecessorsAt296320 PredecessorsAt296384
theorem PredecessorsAt296192To296448 : ∀ i, 296192 ≤ i → i < 296448 → goodGap i=true := check_join PredecessorsAt296192To296320 PredecessorsAt296320To296448
theorem PredecessorsAt295936To296448 : ∀ i, 295936 ≤ i → i < 296448 → goodGap i=true := check_join PredecessorsAt295936To296192 PredecessorsAt296192To296448
theorem PredecessorsAt296448To296576 : ∀ i, 296448 ≤ i → i < 296576 → goodGap i=true := check_join PredecessorsAt296448 PredecessorsAt296512
theorem PredecessorsAt296576To296704 : ∀ i, 296576 ≤ i → i < 296704 → goodGap i=true := check_join PredecessorsAt296576 PredecessorsAt296640
theorem PredecessorsAt296448To296704 : ∀ i, 296448 ≤ i → i < 296704 → goodGap i=true := check_join PredecessorsAt296448To296576 PredecessorsAt296576To296704
theorem PredecessorsAt296704To296832 : ∀ i, 296704 ≤ i → i < 296832 → goodGap i=true := check_join PredecessorsAt296704 PredecessorsAt296768
theorem PredecessorsAt296832To296960 : ∀ i, 296832 ≤ i → i < 296960 → goodGap i=true := check_join PredecessorsAt296832 PredecessorsAt296896
theorem PredecessorsAt296704To296960 : ∀ i, 296704 ≤ i → i < 296960 → goodGap i=true := check_join PredecessorsAt296704To296832 PredecessorsAt296832To296960
theorem PredecessorsAt296448To296960 : ∀ i, 296448 ≤ i → i < 296960 → goodGap i=true := check_join PredecessorsAt296448To296704 PredecessorsAt296704To296960
theorem PredecessorsAt295936To296960 : ∀ i, 295936 ≤ i → i < 296960 → goodGap i=true := check_join PredecessorsAt295936To296448 PredecessorsAt296448To296960
theorem PredecessorsAt294912To296960 : ∀ i, 294912 ≤ i → i < 296960 → goodGap i=true := check_join PredecessorsAt294912To295936 PredecessorsAt295936To296960
end FiroozCount.BaseLookups15
