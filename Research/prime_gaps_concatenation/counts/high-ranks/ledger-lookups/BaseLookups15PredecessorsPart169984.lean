import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt169984 : ∀ i, 169984 ≤ i → i < 170048 → goodGap i=true := batchCheck_ok _ 169984 64 (by decide +kernel)
theorem PredecessorsAt170048 : ∀ i, 170048 ≤ i → i < 170112 → goodGap i=true := batchCheck_ok _ 170048 64 (by decide +kernel)
theorem PredecessorsAt170112 : ∀ i, 170112 ≤ i → i < 170176 → goodGap i=true := batchCheck_ok _ 170112 64 (by decide +kernel)
theorem PredecessorsAt170176 : ∀ i, 170176 ≤ i → i < 170240 → goodGap i=true := batchCheck_ok _ 170176 64 (by decide +kernel)
theorem PredecessorsAt170240 : ∀ i, 170240 ≤ i → i < 170304 → goodGap i=true := batchCheck_ok _ 170240 64 (by decide +kernel)
theorem PredecessorsAt170304 : ∀ i, 170304 ≤ i → i < 170368 → goodGap i=true := batchCheck_ok _ 170304 64 (by decide +kernel)
theorem PredecessorsAt170368 : ∀ i, 170368 ≤ i → i < 170432 → goodGap i=true := batchCheck_ok _ 170368 64 (by decide +kernel)
theorem PredecessorsAt170432 : ∀ i, 170432 ≤ i → i < 170496 → goodGap i=true := batchCheck_ok _ 170432 64 (by decide +kernel)
theorem PredecessorsAt170496 : ∀ i, 170496 ≤ i → i < 170560 → goodGap i=true := batchCheck_ok _ 170496 64 (by decide +kernel)
theorem PredecessorsAt170560 : ∀ i, 170560 ≤ i → i < 170624 → goodGap i=true := batchCheck_ok _ 170560 64 (by decide +kernel)
theorem PredecessorsAt170624 : ∀ i, 170624 ≤ i → i < 170688 → goodGap i=true := batchCheck_ok _ 170624 64 (by decide +kernel)
theorem PredecessorsAt170688 : ∀ i, 170688 ≤ i → i < 170752 → goodGap i=true := batchCheck_ok _ 170688 64 (by decide +kernel)
theorem PredecessorsAt170752 : ∀ i, 170752 ≤ i → i < 170816 → goodGap i=true := batchCheck_ok _ 170752 64 (by decide +kernel)
theorem PredecessorsAt170816 : ∀ i, 170816 ≤ i → i < 170880 → goodGap i=true := batchCheck_ok _ 170816 64 (by decide +kernel)
theorem PredecessorsAt170880 : ∀ i, 170880 ≤ i → i < 170944 → goodGap i=true := batchCheck_ok _ 170880 64 (by decide +kernel)
theorem PredecessorsAt170944 : ∀ i, 170944 ≤ i → i < 171008 → goodGap i=true := batchCheck_ok _ 170944 64 (by decide +kernel)
theorem PredecessorsAt171008 : ∀ i, 171008 ≤ i → i < 171072 → goodGap i=true := batchCheck_ok _ 171008 64 (by decide +kernel)
theorem PredecessorsAt171072 : ∀ i, 171072 ≤ i → i < 171136 → goodGap i=true := batchCheck_ok _ 171072 64 (by decide +kernel)
theorem PredecessorsAt171136 : ∀ i, 171136 ≤ i → i < 171200 → goodGap i=true := batchCheck_ok _ 171136 64 (by decide +kernel)
theorem PredecessorsAt171200 : ∀ i, 171200 ≤ i → i < 171264 → goodGap i=true := batchCheck_ok _ 171200 64 (by decide +kernel)
theorem PredecessorsAt171264 : ∀ i, 171264 ≤ i → i < 171328 → goodGap i=true := batchCheck_ok _ 171264 64 (by decide +kernel)
theorem PredecessorsAt171328 : ∀ i, 171328 ≤ i → i < 171392 → goodGap i=true := batchCheck_ok _ 171328 64 (by decide +kernel)
theorem PredecessorsAt171392 : ∀ i, 171392 ≤ i → i < 171456 → goodGap i=true := batchCheck_ok _ 171392 64 (by decide +kernel)
theorem PredecessorsAt171456 : ∀ i, 171456 ≤ i → i < 171520 → goodGap i=true := batchCheck_ok _ 171456 64 (by decide +kernel)
theorem PredecessorsAt171520 : ∀ i, 171520 ≤ i → i < 171584 → goodGap i=true := batchCheck_ok _ 171520 64 (by decide +kernel)
theorem PredecessorsAt171584 : ∀ i, 171584 ≤ i → i < 171648 → goodGap i=true := batchCheck_ok _ 171584 64 (by decide +kernel)
theorem PredecessorsAt171648 : ∀ i, 171648 ≤ i → i < 171712 → goodGap i=true := batchCheck_ok _ 171648 64 (by decide +kernel)
theorem PredecessorsAt171712 : ∀ i, 171712 ≤ i → i < 171776 → goodGap i=true := batchCheck_ok _ 171712 64 (by decide +kernel)
theorem PredecessorsAt171776 : ∀ i, 171776 ≤ i → i < 171840 → goodGap i=true := batchCheck_ok _ 171776 64 (by decide +kernel)
theorem PredecessorsAt171840 : ∀ i, 171840 ≤ i → i < 171904 → goodGap i=true := batchCheck_ok _ 171840 64 (by decide +kernel)
theorem PredecessorsAt171904 : ∀ i, 171904 ≤ i → i < 171968 → goodGap i=true := batchCheck_ok _ 171904 64 (by decide +kernel)
theorem PredecessorsAt171968 : ∀ i, 171968 ≤ i → i < 172032 → goodGap i=true := batchCheck_ok _ 171968 64 (by decide +kernel)
theorem PredecessorsAt169984To170112 : ∀ i, 169984 ≤ i → i < 170112 → goodGap i=true := check_join PredecessorsAt169984 PredecessorsAt170048
theorem PredecessorsAt170112To170240 : ∀ i, 170112 ≤ i → i < 170240 → goodGap i=true := check_join PredecessorsAt170112 PredecessorsAt170176
theorem PredecessorsAt169984To170240 : ∀ i, 169984 ≤ i → i < 170240 → goodGap i=true := check_join PredecessorsAt169984To170112 PredecessorsAt170112To170240
theorem PredecessorsAt170240To170368 : ∀ i, 170240 ≤ i → i < 170368 → goodGap i=true := check_join PredecessorsAt170240 PredecessorsAt170304
theorem PredecessorsAt170368To170496 : ∀ i, 170368 ≤ i → i < 170496 → goodGap i=true := check_join PredecessorsAt170368 PredecessorsAt170432
theorem PredecessorsAt170240To170496 : ∀ i, 170240 ≤ i → i < 170496 → goodGap i=true := check_join PredecessorsAt170240To170368 PredecessorsAt170368To170496
theorem PredecessorsAt169984To170496 : ∀ i, 169984 ≤ i → i < 170496 → goodGap i=true := check_join PredecessorsAt169984To170240 PredecessorsAt170240To170496
theorem PredecessorsAt170496To170624 : ∀ i, 170496 ≤ i → i < 170624 → goodGap i=true := check_join PredecessorsAt170496 PredecessorsAt170560
theorem PredecessorsAt170624To170752 : ∀ i, 170624 ≤ i → i < 170752 → goodGap i=true := check_join PredecessorsAt170624 PredecessorsAt170688
theorem PredecessorsAt170496To170752 : ∀ i, 170496 ≤ i → i < 170752 → goodGap i=true := check_join PredecessorsAt170496To170624 PredecessorsAt170624To170752
theorem PredecessorsAt170752To170880 : ∀ i, 170752 ≤ i → i < 170880 → goodGap i=true := check_join PredecessorsAt170752 PredecessorsAt170816
theorem PredecessorsAt170880To171008 : ∀ i, 170880 ≤ i → i < 171008 → goodGap i=true := check_join PredecessorsAt170880 PredecessorsAt170944
theorem PredecessorsAt170752To171008 : ∀ i, 170752 ≤ i → i < 171008 → goodGap i=true := check_join PredecessorsAt170752To170880 PredecessorsAt170880To171008
theorem PredecessorsAt170496To171008 : ∀ i, 170496 ≤ i → i < 171008 → goodGap i=true := check_join PredecessorsAt170496To170752 PredecessorsAt170752To171008
theorem PredecessorsAt169984To171008 : ∀ i, 169984 ≤ i → i < 171008 → goodGap i=true := check_join PredecessorsAt169984To170496 PredecessorsAt170496To171008
theorem PredecessorsAt171008To171136 : ∀ i, 171008 ≤ i → i < 171136 → goodGap i=true := check_join PredecessorsAt171008 PredecessorsAt171072
theorem PredecessorsAt171136To171264 : ∀ i, 171136 ≤ i → i < 171264 → goodGap i=true := check_join PredecessorsAt171136 PredecessorsAt171200
theorem PredecessorsAt171008To171264 : ∀ i, 171008 ≤ i → i < 171264 → goodGap i=true := check_join PredecessorsAt171008To171136 PredecessorsAt171136To171264
theorem PredecessorsAt171264To171392 : ∀ i, 171264 ≤ i → i < 171392 → goodGap i=true := check_join PredecessorsAt171264 PredecessorsAt171328
theorem PredecessorsAt171392To171520 : ∀ i, 171392 ≤ i → i < 171520 → goodGap i=true := check_join PredecessorsAt171392 PredecessorsAt171456
theorem PredecessorsAt171264To171520 : ∀ i, 171264 ≤ i → i < 171520 → goodGap i=true := check_join PredecessorsAt171264To171392 PredecessorsAt171392To171520
theorem PredecessorsAt171008To171520 : ∀ i, 171008 ≤ i → i < 171520 → goodGap i=true := check_join PredecessorsAt171008To171264 PredecessorsAt171264To171520
theorem PredecessorsAt171520To171648 : ∀ i, 171520 ≤ i → i < 171648 → goodGap i=true := check_join PredecessorsAt171520 PredecessorsAt171584
theorem PredecessorsAt171648To171776 : ∀ i, 171648 ≤ i → i < 171776 → goodGap i=true := check_join PredecessorsAt171648 PredecessorsAt171712
theorem PredecessorsAt171520To171776 : ∀ i, 171520 ≤ i → i < 171776 → goodGap i=true := check_join PredecessorsAt171520To171648 PredecessorsAt171648To171776
theorem PredecessorsAt171776To171904 : ∀ i, 171776 ≤ i → i < 171904 → goodGap i=true := check_join PredecessorsAt171776 PredecessorsAt171840
theorem PredecessorsAt171904To172032 : ∀ i, 171904 ≤ i → i < 172032 → goodGap i=true := check_join PredecessorsAt171904 PredecessorsAt171968
theorem PredecessorsAt171776To172032 : ∀ i, 171776 ≤ i → i < 172032 → goodGap i=true := check_join PredecessorsAt171776To171904 PredecessorsAt171904To172032
theorem PredecessorsAt171520To172032 : ∀ i, 171520 ≤ i → i < 172032 → goodGap i=true := check_join PredecessorsAt171520To171776 PredecessorsAt171776To172032
theorem PredecessorsAt171008To172032 : ∀ i, 171008 ≤ i → i < 172032 → goodGap i=true := check_join PredecessorsAt171008To171520 PredecessorsAt171520To172032
theorem PredecessorsAt169984To172032 : ∀ i, 169984 ≤ i → i < 172032 → goodGap i=true := check_join PredecessorsAt169984To171008 PredecessorsAt171008To172032
end FiroozCount.BaseLookups15
