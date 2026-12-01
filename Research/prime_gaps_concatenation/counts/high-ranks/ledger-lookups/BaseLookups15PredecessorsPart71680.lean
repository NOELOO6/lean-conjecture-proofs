import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt71680 : ∀ i, 71680 ≤ i → i < 71744 → goodGap i=true := batchCheck_ok _ 71680 64 (by decide +kernel)
theorem PredecessorsAt71744 : ∀ i, 71744 ≤ i → i < 71808 → goodGap i=true := batchCheck_ok _ 71744 64 (by decide +kernel)
theorem PredecessorsAt71808 : ∀ i, 71808 ≤ i → i < 71872 → goodGap i=true := batchCheck_ok _ 71808 64 (by decide +kernel)
theorem PredecessorsAt71872 : ∀ i, 71872 ≤ i → i < 71936 → goodGap i=true := batchCheck_ok _ 71872 64 (by decide +kernel)
theorem PredecessorsAt71936 : ∀ i, 71936 ≤ i → i < 72000 → goodGap i=true := batchCheck_ok _ 71936 64 (by decide +kernel)
theorem PredecessorsAt72000 : ∀ i, 72000 ≤ i → i < 72064 → goodGap i=true := batchCheck_ok _ 72000 64 (by decide +kernel)
theorem PredecessorsAt72064 : ∀ i, 72064 ≤ i → i < 72128 → goodGap i=true := batchCheck_ok _ 72064 64 (by decide +kernel)
theorem PredecessorsAt72128 : ∀ i, 72128 ≤ i → i < 72192 → goodGap i=true := batchCheck_ok _ 72128 64 (by decide +kernel)
theorem PredecessorsAt72192 : ∀ i, 72192 ≤ i → i < 72256 → goodGap i=true := batchCheck_ok _ 72192 64 (by decide +kernel)
theorem PredecessorsAt72256 : ∀ i, 72256 ≤ i → i < 72320 → goodGap i=true := batchCheck_ok _ 72256 64 (by decide +kernel)
theorem PredecessorsAt72320 : ∀ i, 72320 ≤ i → i < 72384 → goodGap i=true := batchCheck_ok _ 72320 64 (by decide +kernel)
theorem PredecessorsAt72384 : ∀ i, 72384 ≤ i → i < 72448 → goodGap i=true := batchCheck_ok _ 72384 64 (by decide +kernel)
theorem PredecessorsAt72448 : ∀ i, 72448 ≤ i → i < 72512 → goodGap i=true := batchCheck_ok _ 72448 64 (by decide +kernel)
theorem PredecessorsAt72512 : ∀ i, 72512 ≤ i → i < 72576 → goodGap i=true := batchCheck_ok _ 72512 64 (by decide +kernel)
theorem PredecessorsAt72576 : ∀ i, 72576 ≤ i → i < 72640 → goodGap i=true := batchCheck_ok _ 72576 64 (by decide +kernel)
theorem PredecessorsAt72640 : ∀ i, 72640 ≤ i → i < 72704 → goodGap i=true := batchCheck_ok _ 72640 64 (by decide +kernel)
theorem PredecessorsAt72704 : ∀ i, 72704 ≤ i → i < 72768 → goodGap i=true := batchCheck_ok _ 72704 64 (by decide +kernel)
theorem PredecessorsAt72768 : ∀ i, 72768 ≤ i → i < 72832 → goodGap i=true := batchCheck_ok _ 72768 64 (by decide +kernel)
theorem PredecessorsAt72832 : ∀ i, 72832 ≤ i → i < 72896 → goodGap i=true := batchCheck_ok _ 72832 64 (by decide +kernel)
theorem PredecessorsAt72896 : ∀ i, 72896 ≤ i → i < 72960 → goodGap i=true := batchCheck_ok _ 72896 64 (by decide +kernel)
theorem PredecessorsAt72960 : ∀ i, 72960 ≤ i → i < 73024 → goodGap i=true := batchCheck_ok _ 72960 64 (by decide +kernel)
theorem PredecessorsAt73024 : ∀ i, 73024 ≤ i → i < 73088 → goodGap i=true := batchCheck_ok _ 73024 64 (by decide +kernel)
theorem PredecessorsAt73088 : ∀ i, 73088 ≤ i → i < 73152 → goodGap i=true := batchCheck_ok _ 73088 64 (by decide +kernel)
theorem PredecessorsAt73152 : ∀ i, 73152 ≤ i → i < 73216 → goodGap i=true := batchCheck_ok _ 73152 64 (by decide +kernel)
theorem PredecessorsAt73216 : ∀ i, 73216 ≤ i → i < 73280 → goodGap i=true := batchCheck_ok _ 73216 64 (by decide +kernel)
theorem PredecessorsAt73280 : ∀ i, 73280 ≤ i → i < 73344 → goodGap i=true := batchCheck_ok _ 73280 64 (by decide +kernel)
theorem PredecessorsAt73344 : ∀ i, 73344 ≤ i → i < 73408 → goodGap i=true := batchCheck_ok _ 73344 64 (by decide +kernel)
theorem PredecessorsAt73408 : ∀ i, 73408 ≤ i → i < 73472 → goodGap i=true := batchCheck_ok _ 73408 64 (by decide +kernel)
theorem PredecessorsAt73472 : ∀ i, 73472 ≤ i → i < 73536 → goodGap i=true := batchCheck_ok _ 73472 64 (by decide +kernel)
theorem PredecessorsAt73536 : ∀ i, 73536 ≤ i → i < 73600 → goodGap i=true := batchCheck_ok _ 73536 64 (by decide +kernel)
theorem PredecessorsAt73600 : ∀ i, 73600 ≤ i → i < 73664 → goodGap i=true := batchCheck_ok _ 73600 64 (by decide +kernel)
theorem PredecessorsAt73664 : ∀ i, 73664 ≤ i → i < 73728 → goodGap i=true := batchCheck_ok _ 73664 64 (by decide +kernel)
theorem PredecessorsAt71680To71808 : ∀ i, 71680 ≤ i → i < 71808 → goodGap i=true := check_join PredecessorsAt71680 PredecessorsAt71744
theorem PredecessorsAt71808To71936 : ∀ i, 71808 ≤ i → i < 71936 → goodGap i=true := check_join PredecessorsAt71808 PredecessorsAt71872
theorem PredecessorsAt71680To71936 : ∀ i, 71680 ≤ i → i < 71936 → goodGap i=true := check_join PredecessorsAt71680To71808 PredecessorsAt71808To71936
theorem PredecessorsAt71936To72064 : ∀ i, 71936 ≤ i → i < 72064 → goodGap i=true := check_join PredecessorsAt71936 PredecessorsAt72000
theorem PredecessorsAt72064To72192 : ∀ i, 72064 ≤ i → i < 72192 → goodGap i=true := check_join PredecessorsAt72064 PredecessorsAt72128
theorem PredecessorsAt71936To72192 : ∀ i, 71936 ≤ i → i < 72192 → goodGap i=true := check_join PredecessorsAt71936To72064 PredecessorsAt72064To72192
theorem PredecessorsAt71680To72192 : ∀ i, 71680 ≤ i → i < 72192 → goodGap i=true := check_join PredecessorsAt71680To71936 PredecessorsAt71936To72192
theorem PredecessorsAt72192To72320 : ∀ i, 72192 ≤ i → i < 72320 → goodGap i=true := check_join PredecessorsAt72192 PredecessorsAt72256
theorem PredecessorsAt72320To72448 : ∀ i, 72320 ≤ i → i < 72448 → goodGap i=true := check_join PredecessorsAt72320 PredecessorsAt72384
theorem PredecessorsAt72192To72448 : ∀ i, 72192 ≤ i → i < 72448 → goodGap i=true := check_join PredecessorsAt72192To72320 PredecessorsAt72320To72448
theorem PredecessorsAt72448To72576 : ∀ i, 72448 ≤ i → i < 72576 → goodGap i=true := check_join PredecessorsAt72448 PredecessorsAt72512
theorem PredecessorsAt72576To72704 : ∀ i, 72576 ≤ i → i < 72704 → goodGap i=true := check_join PredecessorsAt72576 PredecessorsAt72640
theorem PredecessorsAt72448To72704 : ∀ i, 72448 ≤ i → i < 72704 → goodGap i=true := check_join PredecessorsAt72448To72576 PredecessorsAt72576To72704
theorem PredecessorsAt72192To72704 : ∀ i, 72192 ≤ i → i < 72704 → goodGap i=true := check_join PredecessorsAt72192To72448 PredecessorsAt72448To72704
theorem PredecessorsAt71680To72704 : ∀ i, 71680 ≤ i → i < 72704 → goodGap i=true := check_join PredecessorsAt71680To72192 PredecessorsAt72192To72704
theorem PredecessorsAt72704To72832 : ∀ i, 72704 ≤ i → i < 72832 → goodGap i=true := check_join PredecessorsAt72704 PredecessorsAt72768
theorem PredecessorsAt72832To72960 : ∀ i, 72832 ≤ i → i < 72960 → goodGap i=true := check_join PredecessorsAt72832 PredecessorsAt72896
theorem PredecessorsAt72704To72960 : ∀ i, 72704 ≤ i → i < 72960 → goodGap i=true := check_join PredecessorsAt72704To72832 PredecessorsAt72832To72960
theorem PredecessorsAt72960To73088 : ∀ i, 72960 ≤ i → i < 73088 → goodGap i=true := check_join PredecessorsAt72960 PredecessorsAt73024
theorem PredecessorsAt73088To73216 : ∀ i, 73088 ≤ i → i < 73216 → goodGap i=true := check_join PredecessorsAt73088 PredecessorsAt73152
theorem PredecessorsAt72960To73216 : ∀ i, 72960 ≤ i → i < 73216 → goodGap i=true := check_join PredecessorsAt72960To73088 PredecessorsAt73088To73216
theorem PredecessorsAt72704To73216 : ∀ i, 72704 ≤ i → i < 73216 → goodGap i=true := check_join PredecessorsAt72704To72960 PredecessorsAt72960To73216
theorem PredecessorsAt73216To73344 : ∀ i, 73216 ≤ i → i < 73344 → goodGap i=true := check_join PredecessorsAt73216 PredecessorsAt73280
theorem PredecessorsAt73344To73472 : ∀ i, 73344 ≤ i → i < 73472 → goodGap i=true := check_join PredecessorsAt73344 PredecessorsAt73408
theorem PredecessorsAt73216To73472 : ∀ i, 73216 ≤ i → i < 73472 → goodGap i=true := check_join PredecessorsAt73216To73344 PredecessorsAt73344To73472
theorem PredecessorsAt73472To73600 : ∀ i, 73472 ≤ i → i < 73600 → goodGap i=true := check_join PredecessorsAt73472 PredecessorsAt73536
theorem PredecessorsAt73600To73728 : ∀ i, 73600 ≤ i → i < 73728 → goodGap i=true := check_join PredecessorsAt73600 PredecessorsAt73664
theorem PredecessorsAt73472To73728 : ∀ i, 73472 ≤ i → i < 73728 → goodGap i=true := check_join PredecessorsAt73472To73600 PredecessorsAt73600To73728
theorem PredecessorsAt73216To73728 : ∀ i, 73216 ≤ i → i < 73728 → goodGap i=true := check_join PredecessorsAt73216To73472 PredecessorsAt73472To73728
theorem PredecessorsAt72704To73728 : ∀ i, 72704 ≤ i → i < 73728 → goodGap i=true := check_join PredecessorsAt72704To73216 PredecessorsAt73216To73728
theorem PredecessorsAt71680To73728 : ∀ i, 71680 ≤ i → i < 73728 → goodGap i=true := check_join PredecessorsAt71680To72704 PredecessorsAt72704To73728
end FiroozCount.BaseLookups15
