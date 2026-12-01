import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt98304 : ∀ i, 98304 ≤ i → i < 98368 → goodGap i=true := batchCheck_ok _ 98304 64 (by decide +kernel)
theorem PredecessorsAt98368 : ∀ i, 98368 ≤ i → i < 98432 → goodGap i=true := batchCheck_ok _ 98368 64 (by decide +kernel)
theorem PredecessorsAt98432 : ∀ i, 98432 ≤ i → i < 98496 → goodGap i=true := batchCheck_ok _ 98432 64 (by decide +kernel)
theorem PredecessorsAt98496 : ∀ i, 98496 ≤ i → i < 98560 → goodGap i=true := batchCheck_ok _ 98496 64 (by decide +kernel)
theorem PredecessorsAt98560 : ∀ i, 98560 ≤ i → i < 98624 → goodGap i=true := batchCheck_ok _ 98560 64 (by decide +kernel)
theorem PredecessorsAt98624 : ∀ i, 98624 ≤ i → i < 98688 → goodGap i=true := batchCheck_ok _ 98624 64 (by decide +kernel)
theorem PredecessorsAt98688 : ∀ i, 98688 ≤ i → i < 98752 → goodGap i=true := batchCheck_ok _ 98688 64 (by decide +kernel)
theorem PredecessorsAt98752 : ∀ i, 98752 ≤ i → i < 98816 → goodGap i=true := batchCheck_ok _ 98752 64 (by decide +kernel)
theorem PredecessorsAt98816 : ∀ i, 98816 ≤ i → i < 98880 → goodGap i=true := batchCheck_ok _ 98816 64 (by decide +kernel)
theorem PredecessorsAt98880 : ∀ i, 98880 ≤ i → i < 98944 → goodGap i=true := batchCheck_ok _ 98880 64 (by decide +kernel)
theorem PredecessorsAt98944 : ∀ i, 98944 ≤ i → i < 99008 → goodGap i=true := batchCheck_ok _ 98944 64 (by decide +kernel)
theorem PredecessorsAt99008 : ∀ i, 99008 ≤ i → i < 99072 → goodGap i=true := batchCheck_ok _ 99008 64 (by decide +kernel)
theorem PredecessorsAt99072 : ∀ i, 99072 ≤ i → i < 99136 → goodGap i=true := batchCheck_ok _ 99072 64 (by decide +kernel)
theorem PredecessorsAt99136 : ∀ i, 99136 ≤ i → i < 99200 → goodGap i=true := batchCheck_ok _ 99136 64 (by decide +kernel)
theorem PredecessorsAt99200 : ∀ i, 99200 ≤ i → i < 99264 → goodGap i=true := batchCheck_ok _ 99200 64 (by decide +kernel)
theorem PredecessorsAt99264 : ∀ i, 99264 ≤ i → i < 99328 → goodGap i=true := batchCheck_ok _ 99264 64 (by decide +kernel)
theorem PredecessorsAt99328 : ∀ i, 99328 ≤ i → i < 99392 → goodGap i=true := batchCheck_ok _ 99328 64 (by decide +kernel)
theorem PredecessorsAt99392 : ∀ i, 99392 ≤ i → i < 99456 → goodGap i=true := batchCheck_ok _ 99392 64 (by decide +kernel)
theorem PredecessorsAt99456 : ∀ i, 99456 ≤ i → i < 99520 → goodGap i=true := batchCheck_ok _ 99456 64 (by decide +kernel)
theorem PredecessorsAt99520 : ∀ i, 99520 ≤ i → i < 99584 → goodGap i=true := batchCheck_ok _ 99520 64 (by decide +kernel)
theorem PredecessorsAt99584 : ∀ i, 99584 ≤ i → i < 99648 → goodGap i=true := batchCheck_ok _ 99584 64 (by decide +kernel)
theorem PredecessorsAt99648 : ∀ i, 99648 ≤ i → i < 99712 → goodGap i=true := batchCheck_ok _ 99648 64 (by decide +kernel)
theorem PredecessorsAt99712 : ∀ i, 99712 ≤ i → i < 99776 → goodGap i=true := batchCheck_ok _ 99712 64 (by decide +kernel)
theorem PredecessorsAt99776 : ∀ i, 99776 ≤ i → i < 99840 → goodGap i=true := batchCheck_ok _ 99776 64 (by decide +kernel)
theorem PredecessorsAt99840 : ∀ i, 99840 ≤ i → i < 99904 → goodGap i=true := batchCheck_ok _ 99840 64 (by decide +kernel)
theorem PredecessorsAt99904 : ∀ i, 99904 ≤ i → i < 99968 → goodGap i=true := batchCheck_ok _ 99904 64 (by decide +kernel)
theorem PredecessorsAt99968 : ∀ i, 99968 ≤ i → i < 100032 → goodGap i=true := batchCheck_ok _ 99968 64 (by decide +kernel)
theorem PredecessorsAt100032 : ∀ i, 100032 ≤ i → i < 100096 → goodGap i=true := batchCheck_ok _ 100032 64 (by decide +kernel)
theorem PredecessorsAt100096 : ∀ i, 100096 ≤ i → i < 100160 → goodGap i=true := batchCheck_ok _ 100096 64 (by decide +kernel)
theorem PredecessorsAt100160 : ∀ i, 100160 ≤ i → i < 100224 → goodGap i=true := batchCheck_ok _ 100160 64 (by decide +kernel)
theorem PredecessorsAt100224 : ∀ i, 100224 ≤ i → i < 100288 → goodGap i=true := batchCheck_ok _ 100224 64 (by decide +kernel)
theorem PredecessorsAt100288 : ∀ i, 100288 ≤ i → i < 100352 → goodGap i=true := batchCheck_ok _ 100288 64 (by decide +kernel)
theorem PredecessorsAt98304To98432 : ∀ i, 98304 ≤ i → i < 98432 → goodGap i=true := check_join PredecessorsAt98304 PredecessorsAt98368
theorem PredecessorsAt98432To98560 : ∀ i, 98432 ≤ i → i < 98560 → goodGap i=true := check_join PredecessorsAt98432 PredecessorsAt98496
theorem PredecessorsAt98304To98560 : ∀ i, 98304 ≤ i → i < 98560 → goodGap i=true := check_join PredecessorsAt98304To98432 PredecessorsAt98432To98560
theorem PredecessorsAt98560To98688 : ∀ i, 98560 ≤ i → i < 98688 → goodGap i=true := check_join PredecessorsAt98560 PredecessorsAt98624
theorem PredecessorsAt98688To98816 : ∀ i, 98688 ≤ i → i < 98816 → goodGap i=true := check_join PredecessorsAt98688 PredecessorsAt98752
theorem PredecessorsAt98560To98816 : ∀ i, 98560 ≤ i → i < 98816 → goodGap i=true := check_join PredecessorsAt98560To98688 PredecessorsAt98688To98816
theorem PredecessorsAt98304To98816 : ∀ i, 98304 ≤ i → i < 98816 → goodGap i=true := check_join PredecessorsAt98304To98560 PredecessorsAt98560To98816
theorem PredecessorsAt98816To98944 : ∀ i, 98816 ≤ i → i < 98944 → goodGap i=true := check_join PredecessorsAt98816 PredecessorsAt98880
theorem PredecessorsAt98944To99072 : ∀ i, 98944 ≤ i → i < 99072 → goodGap i=true := check_join PredecessorsAt98944 PredecessorsAt99008
theorem PredecessorsAt98816To99072 : ∀ i, 98816 ≤ i → i < 99072 → goodGap i=true := check_join PredecessorsAt98816To98944 PredecessorsAt98944To99072
theorem PredecessorsAt99072To99200 : ∀ i, 99072 ≤ i → i < 99200 → goodGap i=true := check_join PredecessorsAt99072 PredecessorsAt99136
theorem PredecessorsAt99200To99328 : ∀ i, 99200 ≤ i → i < 99328 → goodGap i=true := check_join PredecessorsAt99200 PredecessorsAt99264
theorem PredecessorsAt99072To99328 : ∀ i, 99072 ≤ i → i < 99328 → goodGap i=true := check_join PredecessorsAt99072To99200 PredecessorsAt99200To99328
theorem PredecessorsAt98816To99328 : ∀ i, 98816 ≤ i → i < 99328 → goodGap i=true := check_join PredecessorsAt98816To99072 PredecessorsAt99072To99328
theorem PredecessorsAt98304To99328 : ∀ i, 98304 ≤ i → i < 99328 → goodGap i=true := check_join PredecessorsAt98304To98816 PredecessorsAt98816To99328
theorem PredecessorsAt99328To99456 : ∀ i, 99328 ≤ i → i < 99456 → goodGap i=true := check_join PredecessorsAt99328 PredecessorsAt99392
theorem PredecessorsAt99456To99584 : ∀ i, 99456 ≤ i → i < 99584 → goodGap i=true := check_join PredecessorsAt99456 PredecessorsAt99520
theorem PredecessorsAt99328To99584 : ∀ i, 99328 ≤ i → i < 99584 → goodGap i=true := check_join PredecessorsAt99328To99456 PredecessorsAt99456To99584
theorem PredecessorsAt99584To99712 : ∀ i, 99584 ≤ i → i < 99712 → goodGap i=true := check_join PredecessorsAt99584 PredecessorsAt99648
theorem PredecessorsAt99712To99840 : ∀ i, 99712 ≤ i → i < 99840 → goodGap i=true := check_join PredecessorsAt99712 PredecessorsAt99776
theorem PredecessorsAt99584To99840 : ∀ i, 99584 ≤ i → i < 99840 → goodGap i=true := check_join PredecessorsAt99584To99712 PredecessorsAt99712To99840
theorem PredecessorsAt99328To99840 : ∀ i, 99328 ≤ i → i < 99840 → goodGap i=true := check_join PredecessorsAt99328To99584 PredecessorsAt99584To99840
theorem PredecessorsAt99840To99968 : ∀ i, 99840 ≤ i → i < 99968 → goodGap i=true := check_join PredecessorsAt99840 PredecessorsAt99904
theorem PredecessorsAt99968To100096 : ∀ i, 99968 ≤ i → i < 100096 → goodGap i=true := check_join PredecessorsAt99968 PredecessorsAt100032
theorem PredecessorsAt99840To100096 : ∀ i, 99840 ≤ i → i < 100096 → goodGap i=true := check_join PredecessorsAt99840To99968 PredecessorsAt99968To100096
theorem PredecessorsAt100096To100224 : ∀ i, 100096 ≤ i → i < 100224 → goodGap i=true := check_join PredecessorsAt100096 PredecessorsAt100160
theorem PredecessorsAt100224To100352 : ∀ i, 100224 ≤ i → i < 100352 → goodGap i=true := check_join PredecessorsAt100224 PredecessorsAt100288
theorem PredecessorsAt100096To100352 : ∀ i, 100096 ≤ i → i < 100352 → goodGap i=true := check_join PredecessorsAt100096To100224 PredecessorsAt100224To100352
theorem PredecessorsAt99840To100352 : ∀ i, 99840 ≤ i → i < 100352 → goodGap i=true := check_join PredecessorsAt99840To100096 PredecessorsAt100096To100352
theorem PredecessorsAt99328To100352 : ∀ i, 99328 ≤ i → i < 100352 → goodGap i=true := check_join PredecessorsAt99328To99840 PredecessorsAt99840To100352
theorem PredecessorsAt98304To100352 : ∀ i, 98304 ≤ i → i < 100352 → goodGap i=true := check_join PredecessorsAt98304To99328 PredecessorsAt99328To100352
end FiroozCount.BaseLookups15
