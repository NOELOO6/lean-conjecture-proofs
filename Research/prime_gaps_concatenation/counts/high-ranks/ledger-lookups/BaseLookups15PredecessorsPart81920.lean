import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt81920 : ∀ i, 81920 ≤ i → i < 81984 → goodGap i=true := batchCheck_ok _ 81920 64 (by decide +kernel)
theorem PredecessorsAt81984 : ∀ i, 81984 ≤ i → i < 82048 → goodGap i=true := batchCheck_ok _ 81984 64 (by decide +kernel)
theorem PredecessorsAt82048 : ∀ i, 82048 ≤ i → i < 82112 → goodGap i=true := batchCheck_ok _ 82048 64 (by decide +kernel)
theorem PredecessorsAt82112 : ∀ i, 82112 ≤ i → i < 82176 → goodGap i=true := batchCheck_ok _ 82112 64 (by decide +kernel)
theorem PredecessorsAt82176 : ∀ i, 82176 ≤ i → i < 82240 → goodGap i=true := batchCheck_ok _ 82176 64 (by decide +kernel)
theorem PredecessorsAt82240 : ∀ i, 82240 ≤ i → i < 82304 → goodGap i=true := batchCheck_ok _ 82240 64 (by decide +kernel)
theorem PredecessorsAt82304 : ∀ i, 82304 ≤ i → i < 82368 → goodGap i=true := batchCheck_ok _ 82304 64 (by decide +kernel)
theorem PredecessorsAt82368 : ∀ i, 82368 ≤ i → i < 82432 → goodGap i=true := batchCheck_ok _ 82368 64 (by decide +kernel)
theorem PredecessorsAt82432 : ∀ i, 82432 ≤ i → i < 82496 → goodGap i=true := batchCheck_ok _ 82432 64 (by decide +kernel)
theorem PredecessorsAt82496 : ∀ i, 82496 ≤ i → i < 82560 → goodGap i=true := batchCheck_ok _ 82496 64 (by decide +kernel)
theorem PredecessorsAt82560 : ∀ i, 82560 ≤ i → i < 82624 → goodGap i=true := batchCheck_ok _ 82560 64 (by decide +kernel)
theorem PredecessorsAt82624 : ∀ i, 82624 ≤ i → i < 82688 → goodGap i=true := batchCheck_ok _ 82624 64 (by decide +kernel)
theorem PredecessorsAt82688 : ∀ i, 82688 ≤ i → i < 82752 → goodGap i=true := batchCheck_ok _ 82688 64 (by decide +kernel)
theorem PredecessorsAt82752 : ∀ i, 82752 ≤ i → i < 82816 → goodGap i=true := batchCheck_ok _ 82752 64 (by decide +kernel)
theorem PredecessorsAt82816 : ∀ i, 82816 ≤ i → i < 82880 → goodGap i=true := batchCheck_ok _ 82816 64 (by decide +kernel)
theorem PredecessorsAt82880 : ∀ i, 82880 ≤ i → i < 82944 → goodGap i=true := batchCheck_ok _ 82880 64 (by decide +kernel)
theorem PredecessorsAt82944 : ∀ i, 82944 ≤ i → i < 83008 → goodGap i=true := batchCheck_ok _ 82944 64 (by decide +kernel)
theorem PredecessorsAt83008 : ∀ i, 83008 ≤ i → i < 83072 → goodGap i=true := batchCheck_ok _ 83008 64 (by decide +kernel)
theorem PredecessorsAt83072 : ∀ i, 83072 ≤ i → i < 83136 → goodGap i=true := batchCheck_ok _ 83072 64 (by decide +kernel)
theorem PredecessorsAt83136 : ∀ i, 83136 ≤ i → i < 83200 → goodGap i=true := batchCheck_ok _ 83136 64 (by decide +kernel)
theorem PredecessorsAt83200 : ∀ i, 83200 ≤ i → i < 83264 → goodGap i=true := batchCheck_ok _ 83200 64 (by decide +kernel)
theorem PredecessorsAt83264 : ∀ i, 83264 ≤ i → i < 83328 → goodGap i=true := batchCheck_ok _ 83264 64 (by decide +kernel)
theorem PredecessorsAt83328 : ∀ i, 83328 ≤ i → i < 83392 → goodGap i=true := batchCheck_ok _ 83328 64 (by decide +kernel)
theorem PredecessorsAt83392 : ∀ i, 83392 ≤ i → i < 83456 → goodGap i=true := batchCheck_ok _ 83392 64 (by decide +kernel)
theorem PredecessorsAt83456 : ∀ i, 83456 ≤ i → i < 83520 → goodGap i=true := batchCheck_ok _ 83456 64 (by decide +kernel)
theorem PredecessorsAt83520 : ∀ i, 83520 ≤ i → i < 83584 → goodGap i=true := batchCheck_ok _ 83520 64 (by decide +kernel)
theorem PredecessorsAt83584 : ∀ i, 83584 ≤ i → i < 83648 → goodGap i=true := batchCheck_ok _ 83584 64 (by decide +kernel)
theorem PredecessorsAt83648 : ∀ i, 83648 ≤ i → i < 83712 → goodGap i=true := batchCheck_ok _ 83648 64 (by decide +kernel)
theorem PredecessorsAt83712 : ∀ i, 83712 ≤ i → i < 83776 → goodGap i=true := batchCheck_ok _ 83712 64 (by decide +kernel)
theorem PredecessorsAt83776 : ∀ i, 83776 ≤ i → i < 83840 → goodGap i=true := batchCheck_ok _ 83776 64 (by decide +kernel)
theorem PredecessorsAt83840 : ∀ i, 83840 ≤ i → i < 83904 → goodGap i=true := batchCheck_ok _ 83840 64 (by decide +kernel)
theorem PredecessorsAt83904 : ∀ i, 83904 ≤ i → i < 83968 → goodGap i=true := batchCheck_ok _ 83904 64 (by decide +kernel)
theorem PredecessorsAt81920To82048 : ∀ i, 81920 ≤ i → i < 82048 → goodGap i=true := check_join PredecessorsAt81920 PredecessorsAt81984
theorem PredecessorsAt82048To82176 : ∀ i, 82048 ≤ i → i < 82176 → goodGap i=true := check_join PredecessorsAt82048 PredecessorsAt82112
theorem PredecessorsAt81920To82176 : ∀ i, 81920 ≤ i → i < 82176 → goodGap i=true := check_join PredecessorsAt81920To82048 PredecessorsAt82048To82176
theorem PredecessorsAt82176To82304 : ∀ i, 82176 ≤ i → i < 82304 → goodGap i=true := check_join PredecessorsAt82176 PredecessorsAt82240
theorem PredecessorsAt82304To82432 : ∀ i, 82304 ≤ i → i < 82432 → goodGap i=true := check_join PredecessorsAt82304 PredecessorsAt82368
theorem PredecessorsAt82176To82432 : ∀ i, 82176 ≤ i → i < 82432 → goodGap i=true := check_join PredecessorsAt82176To82304 PredecessorsAt82304To82432
theorem PredecessorsAt81920To82432 : ∀ i, 81920 ≤ i → i < 82432 → goodGap i=true := check_join PredecessorsAt81920To82176 PredecessorsAt82176To82432
theorem PredecessorsAt82432To82560 : ∀ i, 82432 ≤ i → i < 82560 → goodGap i=true := check_join PredecessorsAt82432 PredecessorsAt82496
theorem PredecessorsAt82560To82688 : ∀ i, 82560 ≤ i → i < 82688 → goodGap i=true := check_join PredecessorsAt82560 PredecessorsAt82624
theorem PredecessorsAt82432To82688 : ∀ i, 82432 ≤ i → i < 82688 → goodGap i=true := check_join PredecessorsAt82432To82560 PredecessorsAt82560To82688
theorem PredecessorsAt82688To82816 : ∀ i, 82688 ≤ i → i < 82816 → goodGap i=true := check_join PredecessorsAt82688 PredecessorsAt82752
theorem PredecessorsAt82816To82944 : ∀ i, 82816 ≤ i → i < 82944 → goodGap i=true := check_join PredecessorsAt82816 PredecessorsAt82880
theorem PredecessorsAt82688To82944 : ∀ i, 82688 ≤ i → i < 82944 → goodGap i=true := check_join PredecessorsAt82688To82816 PredecessorsAt82816To82944
theorem PredecessorsAt82432To82944 : ∀ i, 82432 ≤ i → i < 82944 → goodGap i=true := check_join PredecessorsAt82432To82688 PredecessorsAt82688To82944
theorem PredecessorsAt81920To82944 : ∀ i, 81920 ≤ i → i < 82944 → goodGap i=true := check_join PredecessorsAt81920To82432 PredecessorsAt82432To82944
theorem PredecessorsAt82944To83072 : ∀ i, 82944 ≤ i → i < 83072 → goodGap i=true := check_join PredecessorsAt82944 PredecessorsAt83008
theorem PredecessorsAt83072To83200 : ∀ i, 83072 ≤ i → i < 83200 → goodGap i=true := check_join PredecessorsAt83072 PredecessorsAt83136
theorem PredecessorsAt82944To83200 : ∀ i, 82944 ≤ i → i < 83200 → goodGap i=true := check_join PredecessorsAt82944To83072 PredecessorsAt83072To83200
theorem PredecessorsAt83200To83328 : ∀ i, 83200 ≤ i → i < 83328 → goodGap i=true := check_join PredecessorsAt83200 PredecessorsAt83264
theorem PredecessorsAt83328To83456 : ∀ i, 83328 ≤ i → i < 83456 → goodGap i=true := check_join PredecessorsAt83328 PredecessorsAt83392
theorem PredecessorsAt83200To83456 : ∀ i, 83200 ≤ i → i < 83456 → goodGap i=true := check_join PredecessorsAt83200To83328 PredecessorsAt83328To83456
theorem PredecessorsAt82944To83456 : ∀ i, 82944 ≤ i → i < 83456 → goodGap i=true := check_join PredecessorsAt82944To83200 PredecessorsAt83200To83456
theorem PredecessorsAt83456To83584 : ∀ i, 83456 ≤ i → i < 83584 → goodGap i=true := check_join PredecessorsAt83456 PredecessorsAt83520
theorem PredecessorsAt83584To83712 : ∀ i, 83584 ≤ i → i < 83712 → goodGap i=true := check_join PredecessorsAt83584 PredecessorsAt83648
theorem PredecessorsAt83456To83712 : ∀ i, 83456 ≤ i → i < 83712 → goodGap i=true := check_join PredecessorsAt83456To83584 PredecessorsAt83584To83712
theorem PredecessorsAt83712To83840 : ∀ i, 83712 ≤ i → i < 83840 → goodGap i=true := check_join PredecessorsAt83712 PredecessorsAt83776
theorem PredecessorsAt83840To83968 : ∀ i, 83840 ≤ i → i < 83968 → goodGap i=true := check_join PredecessorsAt83840 PredecessorsAt83904
theorem PredecessorsAt83712To83968 : ∀ i, 83712 ≤ i → i < 83968 → goodGap i=true := check_join PredecessorsAt83712To83840 PredecessorsAt83840To83968
theorem PredecessorsAt83456To83968 : ∀ i, 83456 ≤ i → i < 83968 → goodGap i=true := check_join PredecessorsAt83456To83712 PredecessorsAt83712To83968
theorem PredecessorsAt82944To83968 : ∀ i, 82944 ≤ i → i < 83968 → goodGap i=true := check_join PredecessorsAt82944To83456 PredecessorsAt83456To83968
theorem PredecessorsAt81920To83968 : ∀ i, 81920 ≤ i → i < 83968 → goodGap i=true := check_join PredecessorsAt81920To82944 PredecessorsAt82944To83968
end FiroozCount.BaseLookups15
