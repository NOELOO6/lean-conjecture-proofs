import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt231424 : ∀ i, 231424 ≤ i → i < 231488 → goodGap i=true := batchCheck_ok _ 231424 64 (by decide +kernel)
theorem PredecessorsAt231488 : ∀ i, 231488 ≤ i → i < 231552 → goodGap i=true := batchCheck_ok _ 231488 64 (by decide +kernel)
theorem PredecessorsAt231552 : ∀ i, 231552 ≤ i → i < 231616 → goodGap i=true := batchCheck_ok _ 231552 64 (by decide +kernel)
theorem PredecessorsAt231616 : ∀ i, 231616 ≤ i → i < 231680 → goodGap i=true := batchCheck_ok _ 231616 64 (by decide +kernel)
theorem PredecessorsAt231680 : ∀ i, 231680 ≤ i → i < 231744 → goodGap i=true := batchCheck_ok _ 231680 64 (by decide +kernel)
theorem PredecessorsAt231744 : ∀ i, 231744 ≤ i → i < 231808 → goodGap i=true := batchCheck_ok _ 231744 64 (by decide +kernel)
theorem PredecessorsAt231808 : ∀ i, 231808 ≤ i → i < 231872 → goodGap i=true := batchCheck_ok _ 231808 64 (by decide +kernel)
theorem PredecessorsAt231872 : ∀ i, 231872 ≤ i → i < 231936 → goodGap i=true := batchCheck_ok _ 231872 64 (by decide +kernel)
theorem PredecessorsAt231936 : ∀ i, 231936 ≤ i → i < 232000 → goodGap i=true := batchCheck_ok _ 231936 64 (by decide +kernel)
theorem PredecessorsAt232000 : ∀ i, 232000 ≤ i → i < 232064 → goodGap i=true := batchCheck_ok _ 232000 64 (by decide +kernel)
theorem PredecessorsAt232064 : ∀ i, 232064 ≤ i → i < 232128 → goodGap i=true := batchCheck_ok _ 232064 64 (by decide +kernel)
theorem PredecessorsAt232128 : ∀ i, 232128 ≤ i → i < 232192 → goodGap i=true := batchCheck_ok _ 232128 64 (by decide +kernel)
theorem PredecessorsAt232192 : ∀ i, 232192 ≤ i → i < 232256 → goodGap i=true := batchCheck_ok _ 232192 64 (by decide +kernel)
theorem PredecessorsAt232256 : ∀ i, 232256 ≤ i → i < 232320 → goodGap i=true := batchCheck_ok _ 232256 64 (by decide +kernel)
theorem PredecessorsAt232320 : ∀ i, 232320 ≤ i → i < 232384 → goodGap i=true := batchCheck_ok _ 232320 64 (by decide +kernel)
theorem PredecessorsAt232384 : ∀ i, 232384 ≤ i → i < 232448 → goodGap i=true := batchCheck_ok _ 232384 64 (by decide +kernel)
theorem PredecessorsAt232448 : ∀ i, 232448 ≤ i → i < 232512 → goodGap i=true := batchCheck_ok _ 232448 64 (by decide +kernel)
theorem PredecessorsAt232512 : ∀ i, 232512 ≤ i → i < 232576 → goodGap i=true := batchCheck_ok _ 232512 64 (by decide +kernel)
theorem PredecessorsAt232576 : ∀ i, 232576 ≤ i → i < 232640 → goodGap i=true := batchCheck_ok _ 232576 64 (by decide +kernel)
theorem PredecessorsAt232640 : ∀ i, 232640 ≤ i → i < 232704 → goodGap i=true := batchCheck_ok _ 232640 64 (by decide +kernel)
theorem PredecessorsAt232704 : ∀ i, 232704 ≤ i → i < 232768 → goodGap i=true := batchCheck_ok _ 232704 64 (by decide +kernel)
theorem PredecessorsAt232768 : ∀ i, 232768 ≤ i → i < 232832 → goodGap i=true := batchCheck_ok _ 232768 64 (by decide +kernel)
theorem PredecessorsAt232832 : ∀ i, 232832 ≤ i → i < 232896 → goodGap i=true := batchCheck_ok _ 232832 64 (by decide +kernel)
theorem PredecessorsAt232896 : ∀ i, 232896 ≤ i → i < 232960 → goodGap i=true := batchCheck_ok _ 232896 64 (by decide +kernel)
theorem PredecessorsAt232960 : ∀ i, 232960 ≤ i → i < 233024 → goodGap i=true := batchCheck_ok _ 232960 64 (by decide +kernel)
theorem PredecessorsAt233024 : ∀ i, 233024 ≤ i → i < 233088 → goodGap i=true := batchCheck_ok _ 233024 64 (by decide +kernel)
theorem PredecessorsAt233088 : ∀ i, 233088 ≤ i → i < 233152 → goodGap i=true := batchCheck_ok _ 233088 64 (by decide +kernel)
theorem PredecessorsAt233152 : ∀ i, 233152 ≤ i → i < 233216 → goodGap i=true := batchCheck_ok _ 233152 64 (by decide +kernel)
theorem PredecessorsAt233216 : ∀ i, 233216 ≤ i → i < 233280 → goodGap i=true := batchCheck_ok _ 233216 64 (by decide +kernel)
theorem PredecessorsAt233280 : ∀ i, 233280 ≤ i → i < 233344 → goodGap i=true := batchCheck_ok _ 233280 64 (by decide +kernel)
theorem PredecessorsAt233344 : ∀ i, 233344 ≤ i → i < 233408 → goodGap i=true := batchCheck_ok _ 233344 64 (by decide +kernel)
theorem PredecessorsAt233408 : ∀ i, 233408 ≤ i → i < 233472 → goodGap i=true := batchCheck_ok _ 233408 64 (by decide +kernel)
theorem PredecessorsAt231424To231552 : ∀ i, 231424 ≤ i → i < 231552 → goodGap i=true := check_join PredecessorsAt231424 PredecessorsAt231488
theorem PredecessorsAt231552To231680 : ∀ i, 231552 ≤ i → i < 231680 → goodGap i=true := check_join PredecessorsAt231552 PredecessorsAt231616
theorem PredecessorsAt231424To231680 : ∀ i, 231424 ≤ i → i < 231680 → goodGap i=true := check_join PredecessorsAt231424To231552 PredecessorsAt231552To231680
theorem PredecessorsAt231680To231808 : ∀ i, 231680 ≤ i → i < 231808 → goodGap i=true := check_join PredecessorsAt231680 PredecessorsAt231744
theorem PredecessorsAt231808To231936 : ∀ i, 231808 ≤ i → i < 231936 → goodGap i=true := check_join PredecessorsAt231808 PredecessorsAt231872
theorem PredecessorsAt231680To231936 : ∀ i, 231680 ≤ i → i < 231936 → goodGap i=true := check_join PredecessorsAt231680To231808 PredecessorsAt231808To231936
theorem PredecessorsAt231424To231936 : ∀ i, 231424 ≤ i → i < 231936 → goodGap i=true := check_join PredecessorsAt231424To231680 PredecessorsAt231680To231936
theorem PredecessorsAt231936To232064 : ∀ i, 231936 ≤ i → i < 232064 → goodGap i=true := check_join PredecessorsAt231936 PredecessorsAt232000
theorem PredecessorsAt232064To232192 : ∀ i, 232064 ≤ i → i < 232192 → goodGap i=true := check_join PredecessorsAt232064 PredecessorsAt232128
theorem PredecessorsAt231936To232192 : ∀ i, 231936 ≤ i → i < 232192 → goodGap i=true := check_join PredecessorsAt231936To232064 PredecessorsAt232064To232192
theorem PredecessorsAt232192To232320 : ∀ i, 232192 ≤ i → i < 232320 → goodGap i=true := check_join PredecessorsAt232192 PredecessorsAt232256
theorem PredecessorsAt232320To232448 : ∀ i, 232320 ≤ i → i < 232448 → goodGap i=true := check_join PredecessorsAt232320 PredecessorsAt232384
theorem PredecessorsAt232192To232448 : ∀ i, 232192 ≤ i → i < 232448 → goodGap i=true := check_join PredecessorsAt232192To232320 PredecessorsAt232320To232448
theorem PredecessorsAt231936To232448 : ∀ i, 231936 ≤ i → i < 232448 → goodGap i=true := check_join PredecessorsAt231936To232192 PredecessorsAt232192To232448
theorem PredecessorsAt231424To232448 : ∀ i, 231424 ≤ i → i < 232448 → goodGap i=true := check_join PredecessorsAt231424To231936 PredecessorsAt231936To232448
theorem PredecessorsAt232448To232576 : ∀ i, 232448 ≤ i → i < 232576 → goodGap i=true := check_join PredecessorsAt232448 PredecessorsAt232512
theorem PredecessorsAt232576To232704 : ∀ i, 232576 ≤ i → i < 232704 → goodGap i=true := check_join PredecessorsAt232576 PredecessorsAt232640
theorem PredecessorsAt232448To232704 : ∀ i, 232448 ≤ i → i < 232704 → goodGap i=true := check_join PredecessorsAt232448To232576 PredecessorsAt232576To232704
theorem PredecessorsAt232704To232832 : ∀ i, 232704 ≤ i → i < 232832 → goodGap i=true := check_join PredecessorsAt232704 PredecessorsAt232768
theorem PredecessorsAt232832To232960 : ∀ i, 232832 ≤ i → i < 232960 → goodGap i=true := check_join PredecessorsAt232832 PredecessorsAt232896
theorem PredecessorsAt232704To232960 : ∀ i, 232704 ≤ i → i < 232960 → goodGap i=true := check_join PredecessorsAt232704To232832 PredecessorsAt232832To232960
theorem PredecessorsAt232448To232960 : ∀ i, 232448 ≤ i → i < 232960 → goodGap i=true := check_join PredecessorsAt232448To232704 PredecessorsAt232704To232960
theorem PredecessorsAt232960To233088 : ∀ i, 232960 ≤ i → i < 233088 → goodGap i=true := check_join PredecessorsAt232960 PredecessorsAt233024
theorem PredecessorsAt233088To233216 : ∀ i, 233088 ≤ i → i < 233216 → goodGap i=true := check_join PredecessorsAt233088 PredecessorsAt233152
theorem PredecessorsAt232960To233216 : ∀ i, 232960 ≤ i → i < 233216 → goodGap i=true := check_join PredecessorsAt232960To233088 PredecessorsAt233088To233216
theorem PredecessorsAt233216To233344 : ∀ i, 233216 ≤ i → i < 233344 → goodGap i=true := check_join PredecessorsAt233216 PredecessorsAt233280
theorem PredecessorsAt233344To233472 : ∀ i, 233344 ≤ i → i < 233472 → goodGap i=true := check_join PredecessorsAt233344 PredecessorsAt233408
theorem PredecessorsAt233216To233472 : ∀ i, 233216 ≤ i → i < 233472 → goodGap i=true := check_join PredecessorsAt233216To233344 PredecessorsAt233344To233472
theorem PredecessorsAt232960To233472 : ∀ i, 232960 ≤ i → i < 233472 → goodGap i=true := check_join PredecessorsAt232960To233216 PredecessorsAt233216To233472
theorem PredecessorsAt232448To233472 : ∀ i, 232448 ≤ i → i < 233472 → goodGap i=true := check_join PredecessorsAt232448To232960 PredecessorsAt232960To233472
theorem PredecessorsAt231424To233472 : ∀ i, 231424 ≤ i → i < 233472 → goodGap i=true := check_join PredecessorsAt231424To232448 PredecessorsAt232448To233472
end FiroozCount.BaseLookups15
