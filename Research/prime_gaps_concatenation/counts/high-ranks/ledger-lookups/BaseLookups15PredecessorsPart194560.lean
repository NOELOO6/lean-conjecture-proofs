import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt194560 : ∀ i, 194560 ≤ i → i < 194624 → goodGap i=true := batchCheck_ok _ 194560 64 (by decide +kernel)
theorem PredecessorsAt194624 : ∀ i, 194624 ≤ i → i < 194688 → goodGap i=true := batchCheck_ok _ 194624 64 (by decide +kernel)
theorem PredecessorsAt194688 : ∀ i, 194688 ≤ i → i < 194752 → goodGap i=true := batchCheck_ok _ 194688 64 (by decide +kernel)
theorem PredecessorsAt194752 : ∀ i, 194752 ≤ i → i < 194816 → goodGap i=true := batchCheck_ok _ 194752 64 (by decide +kernel)
theorem PredecessorsAt194816 : ∀ i, 194816 ≤ i → i < 194880 → goodGap i=true := batchCheck_ok _ 194816 64 (by decide +kernel)
theorem PredecessorsAt194880 : ∀ i, 194880 ≤ i → i < 194944 → goodGap i=true := batchCheck_ok _ 194880 64 (by decide +kernel)
theorem PredecessorsAt194944 : ∀ i, 194944 ≤ i → i < 195008 → goodGap i=true := batchCheck_ok _ 194944 64 (by decide +kernel)
theorem PredecessorsAt195008 : ∀ i, 195008 ≤ i → i < 195072 → goodGap i=true := batchCheck_ok _ 195008 64 (by decide +kernel)
theorem PredecessorsAt195072 : ∀ i, 195072 ≤ i → i < 195136 → goodGap i=true := batchCheck_ok _ 195072 64 (by decide +kernel)
theorem PredecessorsAt195136 : ∀ i, 195136 ≤ i → i < 195200 → goodGap i=true := batchCheck_ok _ 195136 64 (by decide +kernel)
theorem PredecessorsAt195200 : ∀ i, 195200 ≤ i → i < 195264 → goodGap i=true := batchCheck_ok _ 195200 64 (by decide +kernel)
theorem PredecessorsAt195264 : ∀ i, 195264 ≤ i → i < 195328 → goodGap i=true := batchCheck_ok _ 195264 64 (by decide +kernel)
theorem PredecessorsAt195328 : ∀ i, 195328 ≤ i → i < 195392 → goodGap i=true := batchCheck_ok _ 195328 64 (by decide +kernel)
theorem PredecessorsAt195392 : ∀ i, 195392 ≤ i → i < 195456 → goodGap i=true := batchCheck_ok _ 195392 64 (by decide +kernel)
theorem PredecessorsAt195456 : ∀ i, 195456 ≤ i → i < 195520 → goodGap i=true := batchCheck_ok _ 195456 64 (by decide +kernel)
theorem PredecessorsAt195520 : ∀ i, 195520 ≤ i → i < 195584 → goodGap i=true := batchCheck_ok _ 195520 64 (by decide +kernel)
theorem PredecessorsAt195584 : ∀ i, 195584 ≤ i → i < 195648 → goodGap i=true := batchCheck_ok _ 195584 64 (by decide +kernel)
theorem PredecessorsAt195648 : ∀ i, 195648 ≤ i → i < 195712 → goodGap i=true := batchCheck_ok _ 195648 64 (by decide +kernel)
theorem PredecessorsAt195712 : ∀ i, 195712 ≤ i → i < 195776 → goodGap i=true := batchCheck_ok _ 195712 64 (by decide +kernel)
theorem PredecessorsAt195776 : ∀ i, 195776 ≤ i → i < 195840 → goodGap i=true := batchCheck_ok _ 195776 64 (by decide +kernel)
theorem PredecessorsAt195840 : ∀ i, 195840 ≤ i → i < 195904 → goodGap i=true := batchCheck_ok _ 195840 64 (by decide +kernel)
theorem PredecessorsAt195904 : ∀ i, 195904 ≤ i → i < 195968 → goodGap i=true := batchCheck_ok _ 195904 64 (by decide +kernel)
theorem PredecessorsAt195968 : ∀ i, 195968 ≤ i → i < 196032 → goodGap i=true := batchCheck_ok _ 195968 64 (by decide +kernel)
theorem PredecessorsAt196032 : ∀ i, 196032 ≤ i → i < 196096 → goodGap i=true := batchCheck_ok _ 196032 64 (by decide +kernel)
theorem PredecessorsAt196096 : ∀ i, 196096 ≤ i → i < 196160 → goodGap i=true := batchCheck_ok _ 196096 64 (by decide +kernel)
theorem PredecessorsAt196160 : ∀ i, 196160 ≤ i → i < 196224 → goodGap i=true := batchCheck_ok _ 196160 64 (by decide +kernel)
theorem PredecessorsAt196224 : ∀ i, 196224 ≤ i → i < 196288 → goodGap i=true := batchCheck_ok _ 196224 64 (by decide +kernel)
theorem PredecessorsAt196288 : ∀ i, 196288 ≤ i → i < 196352 → goodGap i=true := batchCheck_ok _ 196288 64 (by decide +kernel)
theorem PredecessorsAt196352 : ∀ i, 196352 ≤ i → i < 196416 → goodGap i=true := batchCheck_ok _ 196352 64 (by decide +kernel)
theorem PredecessorsAt196416 : ∀ i, 196416 ≤ i → i < 196480 → goodGap i=true := batchCheck_ok _ 196416 64 (by decide +kernel)
theorem PredecessorsAt196480 : ∀ i, 196480 ≤ i → i < 196544 → goodGap i=true := batchCheck_ok _ 196480 64 (by decide +kernel)
theorem PredecessorsAt196544 : ∀ i, 196544 ≤ i → i < 196608 → goodGap i=true := batchCheck_ok _ 196544 64 (by decide +kernel)
theorem PredecessorsAt194560To194688 : ∀ i, 194560 ≤ i → i < 194688 → goodGap i=true := check_join PredecessorsAt194560 PredecessorsAt194624
theorem PredecessorsAt194688To194816 : ∀ i, 194688 ≤ i → i < 194816 → goodGap i=true := check_join PredecessorsAt194688 PredecessorsAt194752
theorem PredecessorsAt194560To194816 : ∀ i, 194560 ≤ i → i < 194816 → goodGap i=true := check_join PredecessorsAt194560To194688 PredecessorsAt194688To194816
theorem PredecessorsAt194816To194944 : ∀ i, 194816 ≤ i → i < 194944 → goodGap i=true := check_join PredecessorsAt194816 PredecessorsAt194880
theorem PredecessorsAt194944To195072 : ∀ i, 194944 ≤ i → i < 195072 → goodGap i=true := check_join PredecessorsAt194944 PredecessorsAt195008
theorem PredecessorsAt194816To195072 : ∀ i, 194816 ≤ i → i < 195072 → goodGap i=true := check_join PredecessorsAt194816To194944 PredecessorsAt194944To195072
theorem PredecessorsAt194560To195072 : ∀ i, 194560 ≤ i → i < 195072 → goodGap i=true := check_join PredecessorsAt194560To194816 PredecessorsAt194816To195072
theorem PredecessorsAt195072To195200 : ∀ i, 195072 ≤ i → i < 195200 → goodGap i=true := check_join PredecessorsAt195072 PredecessorsAt195136
theorem PredecessorsAt195200To195328 : ∀ i, 195200 ≤ i → i < 195328 → goodGap i=true := check_join PredecessorsAt195200 PredecessorsAt195264
theorem PredecessorsAt195072To195328 : ∀ i, 195072 ≤ i → i < 195328 → goodGap i=true := check_join PredecessorsAt195072To195200 PredecessorsAt195200To195328
theorem PredecessorsAt195328To195456 : ∀ i, 195328 ≤ i → i < 195456 → goodGap i=true := check_join PredecessorsAt195328 PredecessorsAt195392
theorem PredecessorsAt195456To195584 : ∀ i, 195456 ≤ i → i < 195584 → goodGap i=true := check_join PredecessorsAt195456 PredecessorsAt195520
theorem PredecessorsAt195328To195584 : ∀ i, 195328 ≤ i → i < 195584 → goodGap i=true := check_join PredecessorsAt195328To195456 PredecessorsAt195456To195584
theorem PredecessorsAt195072To195584 : ∀ i, 195072 ≤ i → i < 195584 → goodGap i=true := check_join PredecessorsAt195072To195328 PredecessorsAt195328To195584
theorem PredecessorsAt194560To195584 : ∀ i, 194560 ≤ i → i < 195584 → goodGap i=true := check_join PredecessorsAt194560To195072 PredecessorsAt195072To195584
theorem PredecessorsAt195584To195712 : ∀ i, 195584 ≤ i → i < 195712 → goodGap i=true := check_join PredecessorsAt195584 PredecessorsAt195648
theorem PredecessorsAt195712To195840 : ∀ i, 195712 ≤ i → i < 195840 → goodGap i=true := check_join PredecessorsAt195712 PredecessorsAt195776
theorem PredecessorsAt195584To195840 : ∀ i, 195584 ≤ i → i < 195840 → goodGap i=true := check_join PredecessorsAt195584To195712 PredecessorsAt195712To195840
theorem PredecessorsAt195840To195968 : ∀ i, 195840 ≤ i → i < 195968 → goodGap i=true := check_join PredecessorsAt195840 PredecessorsAt195904
theorem PredecessorsAt195968To196096 : ∀ i, 195968 ≤ i → i < 196096 → goodGap i=true := check_join PredecessorsAt195968 PredecessorsAt196032
theorem PredecessorsAt195840To196096 : ∀ i, 195840 ≤ i → i < 196096 → goodGap i=true := check_join PredecessorsAt195840To195968 PredecessorsAt195968To196096
theorem PredecessorsAt195584To196096 : ∀ i, 195584 ≤ i → i < 196096 → goodGap i=true := check_join PredecessorsAt195584To195840 PredecessorsAt195840To196096
theorem PredecessorsAt196096To196224 : ∀ i, 196096 ≤ i → i < 196224 → goodGap i=true := check_join PredecessorsAt196096 PredecessorsAt196160
theorem PredecessorsAt196224To196352 : ∀ i, 196224 ≤ i → i < 196352 → goodGap i=true := check_join PredecessorsAt196224 PredecessorsAt196288
theorem PredecessorsAt196096To196352 : ∀ i, 196096 ≤ i → i < 196352 → goodGap i=true := check_join PredecessorsAt196096To196224 PredecessorsAt196224To196352
theorem PredecessorsAt196352To196480 : ∀ i, 196352 ≤ i → i < 196480 → goodGap i=true := check_join PredecessorsAt196352 PredecessorsAt196416
theorem PredecessorsAt196480To196608 : ∀ i, 196480 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt196480 PredecessorsAt196544
theorem PredecessorsAt196352To196608 : ∀ i, 196352 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt196352To196480 PredecessorsAt196480To196608
theorem PredecessorsAt196096To196608 : ∀ i, 196096 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt196096To196352 PredecessorsAt196352To196608
theorem PredecessorsAt195584To196608 : ∀ i, 195584 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt195584To196096 PredecessorsAt196096To196608
theorem PredecessorsAt194560To196608 : ∀ i, 194560 ≤ i → i < 196608 → goodGap i=true := check_join PredecessorsAt194560To195584 PredecessorsAt195584To196608
end FiroozCount.BaseLookups15
