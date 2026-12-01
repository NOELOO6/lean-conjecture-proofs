import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt10240 : ∀ i, 10240 ≤ i → i < 10304 → goodGap i=true := batchCheck_ok _ 10240 64 (by decide +kernel)
theorem PredecessorsAt10304 : ∀ i, 10304 ≤ i → i < 10368 → goodGap i=true := batchCheck_ok _ 10304 64 (by decide +kernel)
theorem PredecessorsAt10368 : ∀ i, 10368 ≤ i → i < 10432 → goodGap i=true := batchCheck_ok _ 10368 64 (by decide +kernel)
theorem PredecessorsAt10432 : ∀ i, 10432 ≤ i → i < 10496 → goodGap i=true := batchCheck_ok _ 10432 64 (by decide +kernel)
theorem PredecessorsAt10496 : ∀ i, 10496 ≤ i → i < 10560 → goodGap i=true := batchCheck_ok _ 10496 64 (by decide +kernel)
theorem PredecessorsAt10560 : ∀ i, 10560 ≤ i → i < 10624 → goodGap i=true := batchCheck_ok _ 10560 64 (by decide +kernel)
theorem PredecessorsAt10624 : ∀ i, 10624 ≤ i → i < 10688 → goodGap i=true := batchCheck_ok _ 10624 64 (by decide +kernel)
theorem PredecessorsAt10688 : ∀ i, 10688 ≤ i → i < 10752 → goodGap i=true := batchCheck_ok _ 10688 64 (by decide +kernel)
theorem PredecessorsAt10752 : ∀ i, 10752 ≤ i → i < 10816 → goodGap i=true := batchCheck_ok _ 10752 64 (by decide +kernel)
theorem PredecessorsAt10816 : ∀ i, 10816 ≤ i → i < 10880 → goodGap i=true := batchCheck_ok _ 10816 64 (by decide +kernel)
theorem PredecessorsAt10880 : ∀ i, 10880 ≤ i → i < 10944 → goodGap i=true := batchCheck_ok _ 10880 64 (by decide +kernel)
theorem PredecessorsAt10944 : ∀ i, 10944 ≤ i → i < 11008 → goodGap i=true := batchCheck_ok _ 10944 64 (by decide +kernel)
theorem PredecessorsAt11008 : ∀ i, 11008 ≤ i → i < 11072 → goodGap i=true := batchCheck_ok _ 11008 64 (by decide +kernel)
theorem PredecessorsAt11072 : ∀ i, 11072 ≤ i → i < 11136 → goodGap i=true := batchCheck_ok _ 11072 64 (by decide +kernel)
theorem PredecessorsAt11136 : ∀ i, 11136 ≤ i → i < 11200 → goodGap i=true := batchCheck_ok _ 11136 64 (by decide +kernel)
theorem PredecessorsAt11200 : ∀ i, 11200 ≤ i → i < 11264 → goodGap i=true := batchCheck_ok _ 11200 64 (by decide +kernel)
theorem PredecessorsAt11264 : ∀ i, 11264 ≤ i → i < 11328 → goodGap i=true := batchCheck_ok _ 11264 64 (by decide +kernel)
theorem PredecessorsAt11328 : ∀ i, 11328 ≤ i → i < 11392 → goodGap i=true := batchCheck_ok _ 11328 64 (by decide +kernel)
theorem PredecessorsAt11392 : ∀ i, 11392 ≤ i → i < 11456 → goodGap i=true := batchCheck_ok _ 11392 64 (by decide +kernel)
theorem PredecessorsAt11456 : ∀ i, 11456 ≤ i → i < 11520 → goodGap i=true := batchCheck_ok _ 11456 64 (by decide +kernel)
theorem PredecessorsAt11520 : ∀ i, 11520 ≤ i → i < 11584 → goodGap i=true := batchCheck_ok _ 11520 64 (by decide +kernel)
theorem PredecessorsAt11584 : ∀ i, 11584 ≤ i → i < 11648 → goodGap i=true := batchCheck_ok _ 11584 64 (by decide +kernel)
theorem PredecessorsAt11648 : ∀ i, 11648 ≤ i → i < 11712 → goodGap i=true := batchCheck_ok _ 11648 64 (by decide +kernel)
theorem PredecessorsAt11712 : ∀ i, 11712 ≤ i → i < 11776 → goodGap i=true := batchCheck_ok _ 11712 64 (by decide +kernel)
theorem PredecessorsAt11776 : ∀ i, 11776 ≤ i → i < 11840 → goodGap i=true := batchCheck_ok _ 11776 64 (by decide +kernel)
theorem PredecessorsAt11840 : ∀ i, 11840 ≤ i → i < 11904 → goodGap i=true := batchCheck_ok _ 11840 64 (by decide +kernel)
theorem PredecessorsAt11904 : ∀ i, 11904 ≤ i → i < 11968 → goodGap i=true := batchCheck_ok _ 11904 64 (by decide +kernel)
theorem PredecessorsAt11968 : ∀ i, 11968 ≤ i → i < 12032 → goodGap i=true := batchCheck_ok _ 11968 64 (by decide +kernel)
theorem PredecessorsAt12032 : ∀ i, 12032 ≤ i → i < 12096 → goodGap i=true := batchCheck_ok _ 12032 64 (by decide +kernel)
theorem PredecessorsAt12096 : ∀ i, 12096 ≤ i → i < 12160 → goodGap i=true := batchCheck_ok _ 12096 64 (by decide +kernel)
theorem PredecessorsAt12160 : ∀ i, 12160 ≤ i → i < 12224 → goodGap i=true := batchCheck_ok _ 12160 64 (by decide +kernel)
theorem PredecessorsAt12224 : ∀ i, 12224 ≤ i → i < 12288 → goodGap i=true := batchCheck_ok _ 12224 64 (by decide +kernel)
theorem PredecessorsAt10240To10368 : ∀ i, 10240 ≤ i → i < 10368 → goodGap i=true := check_join PredecessorsAt10240 PredecessorsAt10304
theorem PredecessorsAt10368To10496 : ∀ i, 10368 ≤ i → i < 10496 → goodGap i=true := check_join PredecessorsAt10368 PredecessorsAt10432
theorem PredecessorsAt10240To10496 : ∀ i, 10240 ≤ i → i < 10496 → goodGap i=true := check_join PredecessorsAt10240To10368 PredecessorsAt10368To10496
theorem PredecessorsAt10496To10624 : ∀ i, 10496 ≤ i → i < 10624 → goodGap i=true := check_join PredecessorsAt10496 PredecessorsAt10560
theorem PredecessorsAt10624To10752 : ∀ i, 10624 ≤ i → i < 10752 → goodGap i=true := check_join PredecessorsAt10624 PredecessorsAt10688
theorem PredecessorsAt10496To10752 : ∀ i, 10496 ≤ i → i < 10752 → goodGap i=true := check_join PredecessorsAt10496To10624 PredecessorsAt10624To10752
theorem PredecessorsAt10240To10752 : ∀ i, 10240 ≤ i → i < 10752 → goodGap i=true := check_join PredecessorsAt10240To10496 PredecessorsAt10496To10752
theorem PredecessorsAt10752To10880 : ∀ i, 10752 ≤ i → i < 10880 → goodGap i=true := check_join PredecessorsAt10752 PredecessorsAt10816
theorem PredecessorsAt10880To11008 : ∀ i, 10880 ≤ i → i < 11008 → goodGap i=true := check_join PredecessorsAt10880 PredecessorsAt10944
theorem PredecessorsAt10752To11008 : ∀ i, 10752 ≤ i → i < 11008 → goodGap i=true := check_join PredecessorsAt10752To10880 PredecessorsAt10880To11008
theorem PredecessorsAt11008To11136 : ∀ i, 11008 ≤ i → i < 11136 → goodGap i=true := check_join PredecessorsAt11008 PredecessorsAt11072
theorem PredecessorsAt11136To11264 : ∀ i, 11136 ≤ i → i < 11264 → goodGap i=true := check_join PredecessorsAt11136 PredecessorsAt11200
theorem PredecessorsAt11008To11264 : ∀ i, 11008 ≤ i → i < 11264 → goodGap i=true := check_join PredecessorsAt11008To11136 PredecessorsAt11136To11264
theorem PredecessorsAt10752To11264 : ∀ i, 10752 ≤ i → i < 11264 → goodGap i=true := check_join PredecessorsAt10752To11008 PredecessorsAt11008To11264
theorem PredecessorsAt10240To11264 : ∀ i, 10240 ≤ i → i < 11264 → goodGap i=true := check_join PredecessorsAt10240To10752 PredecessorsAt10752To11264
theorem PredecessorsAt11264To11392 : ∀ i, 11264 ≤ i → i < 11392 → goodGap i=true := check_join PredecessorsAt11264 PredecessorsAt11328
theorem PredecessorsAt11392To11520 : ∀ i, 11392 ≤ i → i < 11520 → goodGap i=true := check_join PredecessorsAt11392 PredecessorsAt11456
theorem PredecessorsAt11264To11520 : ∀ i, 11264 ≤ i → i < 11520 → goodGap i=true := check_join PredecessorsAt11264To11392 PredecessorsAt11392To11520
theorem PredecessorsAt11520To11648 : ∀ i, 11520 ≤ i → i < 11648 → goodGap i=true := check_join PredecessorsAt11520 PredecessorsAt11584
theorem PredecessorsAt11648To11776 : ∀ i, 11648 ≤ i → i < 11776 → goodGap i=true := check_join PredecessorsAt11648 PredecessorsAt11712
theorem PredecessorsAt11520To11776 : ∀ i, 11520 ≤ i → i < 11776 → goodGap i=true := check_join PredecessorsAt11520To11648 PredecessorsAt11648To11776
theorem PredecessorsAt11264To11776 : ∀ i, 11264 ≤ i → i < 11776 → goodGap i=true := check_join PredecessorsAt11264To11520 PredecessorsAt11520To11776
theorem PredecessorsAt11776To11904 : ∀ i, 11776 ≤ i → i < 11904 → goodGap i=true := check_join PredecessorsAt11776 PredecessorsAt11840
theorem PredecessorsAt11904To12032 : ∀ i, 11904 ≤ i → i < 12032 → goodGap i=true := check_join PredecessorsAt11904 PredecessorsAt11968
theorem PredecessorsAt11776To12032 : ∀ i, 11776 ≤ i → i < 12032 → goodGap i=true := check_join PredecessorsAt11776To11904 PredecessorsAt11904To12032
theorem PredecessorsAt12032To12160 : ∀ i, 12032 ≤ i → i < 12160 → goodGap i=true := check_join PredecessorsAt12032 PredecessorsAt12096
theorem PredecessorsAt12160To12288 : ∀ i, 12160 ≤ i → i < 12288 → goodGap i=true := check_join PredecessorsAt12160 PredecessorsAt12224
theorem PredecessorsAt12032To12288 : ∀ i, 12032 ≤ i → i < 12288 → goodGap i=true := check_join PredecessorsAt12032To12160 PredecessorsAt12160To12288
theorem PredecessorsAt11776To12288 : ∀ i, 11776 ≤ i → i < 12288 → goodGap i=true := check_join PredecessorsAt11776To12032 PredecessorsAt12032To12288
theorem PredecessorsAt11264To12288 : ∀ i, 11264 ≤ i → i < 12288 → goodGap i=true := check_join PredecessorsAt11264To11776 PredecessorsAt11776To12288
theorem PredecessorsAt10240To12288 : ∀ i, 10240 ≤ i → i < 12288 → goodGap i=true := check_join PredecessorsAt10240To11264 PredecessorsAt11264To12288
end FiroozCount.BaseLookups15
