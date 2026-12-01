import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt262144 : ∀ i, 262144 ≤ i → i < 262208 → goodGap i=true := batchCheck_ok _ 262144 64 (by decide +kernel)
theorem PredecessorsAt262208 : ∀ i, 262208 ≤ i → i < 262272 → goodGap i=true := batchCheck_ok _ 262208 64 (by decide +kernel)
theorem PredecessorsAt262272 : ∀ i, 262272 ≤ i → i < 262336 → goodGap i=true := batchCheck_ok _ 262272 64 (by decide +kernel)
theorem PredecessorsAt262336 : ∀ i, 262336 ≤ i → i < 262400 → goodGap i=true := batchCheck_ok _ 262336 64 (by decide +kernel)
theorem PredecessorsAt262400 : ∀ i, 262400 ≤ i → i < 262464 → goodGap i=true := batchCheck_ok _ 262400 64 (by decide +kernel)
theorem PredecessorsAt262464 : ∀ i, 262464 ≤ i → i < 262528 → goodGap i=true := batchCheck_ok _ 262464 64 (by decide +kernel)
theorem PredecessorsAt262528 : ∀ i, 262528 ≤ i → i < 262592 → goodGap i=true := batchCheck_ok _ 262528 64 (by decide +kernel)
theorem PredecessorsAt262592 : ∀ i, 262592 ≤ i → i < 262656 → goodGap i=true := batchCheck_ok _ 262592 64 (by decide +kernel)
theorem PredecessorsAt262656 : ∀ i, 262656 ≤ i → i < 262720 → goodGap i=true := batchCheck_ok _ 262656 64 (by decide +kernel)
theorem PredecessorsAt262720 : ∀ i, 262720 ≤ i → i < 262784 → goodGap i=true := batchCheck_ok _ 262720 64 (by decide +kernel)
theorem PredecessorsAt262784 : ∀ i, 262784 ≤ i → i < 262848 → goodGap i=true := batchCheck_ok _ 262784 64 (by decide +kernel)
theorem PredecessorsAt262848 : ∀ i, 262848 ≤ i → i < 262912 → goodGap i=true := batchCheck_ok _ 262848 64 (by decide +kernel)
theorem PredecessorsAt262912 : ∀ i, 262912 ≤ i → i < 262976 → goodGap i=true := batchCheck_ok _ 262912 64 (by decide +kernel)
theorem PredecessorsAt262976 : ∀ i, 262976 ≤ i → i < 263040 → goodGap i=true := batchCheck_ok _ 262976 64 (by decide +kernel)
theorem PredecessorsAt263040 : ∀ i, 263040 ≤ i → i < 263104 → goodGap i=true := batchCheck_ok _ 263040 64 (by decide +kernel)
theorem PredecessorsAt263104 : ∀ i, 263104 ≤ i → i < 263168 → goodGap i=true := batchCheck_ok _ 263104 64 (by decide +kernel)
theorem PredecessorsAt263168 : ∀ i, 263168 ≤ i → i < 263232 → goodGap i=true := batchCheck_ok _ 263168 64 (by decide +kernel)
theorem PredecessorsAt263232 : ∀ i, 263232 ≤ i → i < 263296 → goodGap i=true := batchCheck_ok _ 263232 64 (by decide +kernel)
theorem PredecessorsAt263296 : ∀ i, 263296 ≤ i → i < 263360 → goodGap i=true := batchCheck_ok _ 263296 64 (by decide +kernel)
theorem PredecessorsAt263360 : ∀ i, 263360 ≤ i → i < 263424 → goodGap i=true := batchCheck_ok _ 263360 64 (by decide +kernel)
theorem PredecessorsAt263424 : ∀ i, 263424 ≤ i → i < 263488 → goodGap i=true := batchCheck_ok _ 263424 64 (by decide +kernel)
theorem PredecessorsAt263488 : ∀ i, 263488 ≤ i → i < 263552 → goodGap i=true := batchCheck_ok _ 263488 64 (by decide +kernel)
theorem PredecessorsAt263552 : ∀ i, 263552 ≤ i → i < 263616 → goodGap i=true := batchCheck_ok _ 263552 64 (by decide +kernel)
theorem PredecessorsAt263616 : ∀ i, 263616 ≤ i → i < 263680 → goodGap i=true := batchCheck_ok _ 263616 64 (by decide +kernel)
theorem PredecessorsAt263680 : ∀ i, 263680 ≤ i → i < 263744 → goodGap i=true := batchCheck_ok _ 263680 64 (by decide +kernel)
theorem PredecessorsAt263744 : ∀ i, 263744 ≤ i → i < 263808 → goodGap i=true := batchCheck_ok _ 263744 64 (by decide +kernel)
theorem PredecessorsAt263808 : ∀ i, 263808 ≤ i → i < 263872 → goodGap i=true := batchCheck_ok _ 263808 64 (by decide +kernel)
theorem PredecessorsAt263872 : ∀ i, 263872 ≤ i → i < 263936 → goodGap i=true := batchCheck_ok _ 263872 64 (by decide +kernel)
theorem PredecessorsAt263936 : ∀ i, 263936 ≤ i → i < 264000 → goodGap i=true := batchCheck_ok _ 263936 64 (by decide +kernel)
theorem PredecessorsAt264000 : ∀ i, 264000 ≤ i → i < 264064 → goodGap i=true := batchCheck_ok _ 264000 64 (by decide +kernel)
theorem PredecessorsAt264064 : ∀ i, 264064 ≤ i → i < 264128 → goodGap i=true := batchCheck_ok _ 264064 64 (by decide +kernel)
theorem PredecessorsAt264128 : ∀ i, 264128 ≤ i → i < 264192 → goodGap i=true := batchCheck_ok _ 264128 64 (by decide +kernel)
theorem PredecessorsAt262144To262272 : ∀ i, 262144 ≤ i → i < 262272 → goodGap i=true := check_join PredecessorsAt262144 PredecessorsAt262208
theorem PredecessorsAt262272To262400 : ∀ i, 262272 ≤ i → i < 262400 → goodGap i=true := check_join PredecessorsAt262272 PredecessorsAt262336
theorem PredecessorsAt262144To262400 : ∀ i, 262144 ≤ i → i < 262400 → goodGap i=true := check_join PredecessorsAt262144To262272 PredecessorsAt262272To262400
theorem PredecessorsAt262400To262528 : ∀ i, 262400 ≤ i → i < 262528 → goodGap i=true := check_join PredecessorsAt262400 PredecessorsAt262464
theorem PredecessorsAt262528To262656 : ∀ i, 262528 ≤ i → i < 262656 → goodGap i=true := check_join PredecessorsAt262528 PredecessorsAt262592
theorem PredecessorsAt262400To262656 : ∀ i, 262400 ≤ i → i < 262656 → goodGap i=true := check_join PredecessorsAt262400To262528 PredecessorsAt262528To262656
theorem PredecessorsAt262144To262656 : ∀ i, 262144 ≤ i → i < 262656 → goodGap i=true := check_join PredecessorsAt262144To262400 PredecessorsAt262400To262656
theorem PredecessorsAt262656To262784 : ∀ i, 262656 ≤ i → i < 262784 → goodGap i=true := check_join PredecessorsAt262656 PredecessorsAt262720
theorem PredecessorsAt262784To262912 : ∀ i, 262784 ≤ i → i < 262912 → goodGap i=true := check_join PredecessorsAt262784 PredecessorsAt262848
theorem PredecessorsAt262656To262912 : ∀ i, 262656 ≤ i → i < 262912 → goodGap i=true := check_join PredecessorsAt262656To262784 PredecessorsAt262784To262912
theorem PredecessorsAt262912To263040 : ∀ i, 262912 ≤ i → i < 263040 → goodGap i=true := check_join PredecessorsAt262912 PredecessorsAt262976
theorem PredecessorsAt263040To263168 : ∀ i, 263040 ≤ i → i < 263168 → goodGap i=true := check_join PredecessorsAt263040 PredecessorsAt263104
theorem PredecessorsAt262912To263168 : ∀ i, 262912 ≤ i → i < 263168 → goodGap i=true := check_join PredecessorsAt262912To263040 PredecessorsAt263040To263168
theorem PredecessorsAt262656To263168 : ∀ i, 262656 ≤ i → i < 263168 → goodGap i=true := check_join PredecessorsAt262656To262912 PredecessorsAt262912To263168
theorem PredecessorsAt262144To263168 : ∀ i, 262144 ≤ i → i < 263168 → goodGap i=true := check_join PredecessorsAt262144To262656 PredecessorsAt262656To263168
theorem PredecessorsAt263168To263296 : ∀ i, 263168 ≤ i → i < 263296 → goodGap i=true := check_join PredecessorsAt263168 PredecessorsAt263232
theorem PredecessorsAt263296To263424 : ∀ i, 263296 ≤ i → i < 263424 → goodGap i=true := check_join PredecessorsAt263296 PredecessorsAt263360
theorem PredecessorsAt263168To263424 : ∀ i, 263168 ≤ i → i < 263424 → goodGap i=true := check_join PredecessorsAt263168To263296 PredecessorsAt263296To263424
theorem PredecessorsAt263424To263552 : ∀ i, 263424 ≤ i → i < 263552 → goodGap i=true := check_join PredecessorsAt263424 PredecessorsAt263488
theorem PredecessorsAt263552To263680 : ∀ i, 263552 ≤ i → i < 263680 → goodGap i=true := check_join PredecessorsAt263552 PredecessorsAt263616
theorem PredecessorsAt263424To263680 : ∀ i, 263424 ≤ i → i < 263680 → goodGap i=true := check_join PredecessorsAt263424To263552 PredecessorsAt263552To263680
theorem PredecessorsAt263168To263680 : ∀ i, 263168 ≤ i → i < 263680 → goodGap i=true := check_join PredecessorsAt263168To263424 PredecessorsAt263424To263680
theorem PredecessorsAt263680To263808 : ∀ i, 263680 ≤ i → i < 263808 → goodGap i=true := check_join PredecessorsAt263680 PredecessorsAt263744
theorem PredecessorsAt263808To263936 : ∀ i, 263808 ≤ i → i < 263936 → goodGap i=true := check_join PredecessorsAt263808 PredecessorsAt263872
theorem PredecessorsAt263680To263936 : ∀ i, 263680 ≤ i → i < 263936 → goodGap i=true := check_join PredecessorsAt263680To263808 PredecessorsAt263808To263936
theorem PredecessorsAt263936To264064 : ∀ i, 263936 ≤ i → i < 264064 → goodGap i=true := check_join PredecessorsAt263936 PredecessorsAt264000
theorem PredecessorsAt264064To264192 : ∀ i, 264064 ≤ i → i < 264192 → goodGap i=true := check_join PredecessorsAt264064 PredecessorsAt264128
theorem PredecessorsAt263936To264192 : ∀ i, 263936 ≤ i → i < 264192 → goodGap i=true := check_join PredecessorsAt263936To264064 PredecessorsAt264064To264192
theorem PredecessorsAt263680To264192 : ∀ i, 263680 ≤ i → i < 264192 → goodGap i=true := check_join PredecessorsAt263680To263936 PredecessorsAt263936To264192
theorem PredecessorsAt263168To264192 : ∀ i, 263168 ≤ i → i < 264192 → goodGap i=true := check_join PredecessorsAt263168To263680 PredecessorsAt263680To264192
theorem PredecessorsAt262144To264192 : ∀ i, 262144 ≤ i → i < 264192 → goodGap i=true := check_join PredecessorsAt262144To263168 PredecessorsAt263168To264192
end FiroozCount.BaseLookups15
