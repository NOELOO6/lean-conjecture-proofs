import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt147456 : ∀ i, 147456 ≤ i → i < 147520 → goodGap i=true := batchCheck_ok _ 147456 64 (by decide +kernel)
theorem PredecessorsAt147520 : ∀ i, 147520 ≤ i → i < 147584 → goodGap i=true := batchCheck_ok _ 147520 64 (by decide +kernel)
theorem PredecessorsAt147584 : ∀ i, 147584 ≤ i → i < 147648 → goodGap i=true := batchCheck_ok _ 147584 64 (by decide +kernel)
theorem PredecessorsAt147648 : ∀ i, 147648 ≤ i → i < 147712 → goodGap i=true := batchCheck_ok _ 147648 64 (by decide +kernel)
theorem PredecessorsAt147712 : ∀ i, 147712 ≤ i → i < 147776 → goodGap i=true := batchCheck_ok _ 147712 64 (by decide +kernel)
theorem PredecessorsAt147776 : ∀ i, 147776 ≤ i → i < 147840 → goodGap i=true := batchCheck_ok _ 147776 64 (by decide +kernel)
theorem PredecessorsAt147840 : ∀ i, 147840 ≤ i → i < 147904 → goodGap i=true := batchCheck_ok _ 147840 64 (by decide +kernel)
theorem PredecessorsAt147904 : ∀ i, 147904 ≤ i → i < 147968 → goodGap i=true := batchCheck_ok _ 147904 64 (by decide +kernel)
theorem PredecessorsAt147968 : ∀ i, 147968 ≤ i → i < 148032 → goodGap i=true := batchCheck_ok _ 147968 64 (by decide +kernel)
theorem PredecessorsAt148032 : ∀ i, 148032 ≤ i → i < 148096 → goodGap i=true := batchCheck_ok _ 148032 64 (by decide +kernel)
theorem PredecessorsAt148096 : ∀ i, 148096 ≤ i → i < 148160 → goodGap i=true := batchCheck_ok _ 148096 64 (by decide +kernel)
theorem PredecessorsAt148160 : ∀ i, 148160 ≤ i → i < 148224 → goodGap i=true := batchCheck_ok _ 148160 64 (by decide +kernel)
theorem PredecessorsAt148224 : ∀ i, 148224 ≤ i → i < 148288 → goodGap i=true := batchCheck_ok _ 148224 64 (by decide +kernel)
theorem PredecessorsAt148288 : ∀ i, 148288 ≤ i → i < 148352 → goodGap i=true := batchCheck_ok _ 148288 64 (by decide +kernel)
theorem PredecessorsAt148352 : ∀ i, 148352 ≤ i → i < 148416 → goodGap i=true := batchCheck_ok _ 148352 64 (by decide +kernel)
theorem PredecessorsAt148416 : ∀ i, 148416 ≤ i → i < 148480 → goodGap i=true := batchCheck_ok _ 148416 64 (by decide +kernel)
theorem PredecessorsAt148480 : ∀ i, 148480 ≤ i → i < 148544 → goodGap i=true := batchCheck_ok _ 148480 64 (by decide +kernel)
theorem PredecessorsAt148544 : ∀ i, 148544 ≤ i → i < 148608 → goodGap i=true := batchCheck_ok _ 148544 64 (by decide +kernel)
theorem PredecessorsAt148608 : ∀ i, 148608 ≤ i → i < 148672 → goodGap i=true := batchCheck_ok _ 148608 64 (by decide +kernel)
theorem PredecessorsAt148672 : ∀ i, 148672 ≤ i → i < 148736 → goodGap i=true := batchCheck_ok _ 148672 64 (by decide +kernel)
theorem PredecessorsAt148736 : ∀ i, 148736 ≤ i → i < 148800 → goodGap i=true := batchCheck_ok _ 148736 64 (by decide +kernel)
theorem PredecessorsAt148800 : ∀ i, 148800 ≤ i → i < 148864 → goodGap i=true := batchCheck_ok _ 148800 64 (by decide +kernel)
theorem PredecessorsAt148864 : ∀ i, 148864 ≤ i → i < 148928 → goodGap i=true := batchCheck_ok _ 148864 64 (by decide +kernel)
theorem PredecessorsAt148928 : ∀ i, 148928 ≤ i → i < 148992 → goodGap i=true := batchCheck_ok _ 148928 64 (by decide +kernel)
theorem PredecessorsAt148992 : ∀ i, 148992 ≤ i → i < 149056 → goodGap i=true := batchCheck_ok _ 148992 64 (by decide +kernel)
theorem PredecessorsAt149056 : ∀ i, 149056 ≤ i → i < 149120 → goodGap i=true := batchCheck_ok _ 149056 64 (by decide +kernel)
theorem PredecessorsAt149120 : ∀ i, 149120 ≤ i → i < 149184 → goodGap i=true := batchCheck_ok _ 149120 64 (by decide +kernel)
theorem PredecessorsAt149184 : ∀ i, 149184 ≤ i → i < 149248 → goodGap i=true := batchCheck_ok _ 149184 64 (by decide +kernel)
theorem PredecessorsAt149248 : ∀ i, 149248 ≤ i → i < 149312 → goodGap i=true := batchCheck_ok _ 149248 64 (by decide +kernel)
theorem PredecessorsAt149312 : ∀ i, 149312 ≤ i → i < 149376 → goodGap i=true := batchCheck_ok _ 149312 64 (by decide +kernel)
theorem PredecessorsAt149376 : ∀ i, 149376 ≤ i → i < 149440 → goodGap i=true := batchCheck_ok _ 149376 64 (by decide +kernel)
theorem PredecessorsAt149440 : ∀ i, 149440 ≤ i → i < 149504 → goodGap i=true := batchCheck_ok _ 149440 64 (by decide +kernel)
theorem PredecessorsAt147456To147584 : ∀ i, 147456 ≤ i → i < 147584 → goodGap i=true := check_join PredecessorsAt147456 PredecessorsAt147520
theorem PredecessorsAt147584To147712 : ∀ i, 147584 ≤ i → i < 147712 → goodGap i=true := check_join PredecessorsAt147584 PredecessorsAt147648
theorem PredecessorsAt147456To147712 : ∀ i, 147456 ≤ i → i < 147712 → goodGap i=true := check_join PredecessorsAt147456To147584 PredecessorsAt147584To147712
theorem PredecessorsAt147712To147840 : ∀ i, 147712 ≤ i → i < 147840 → goodGap i=true := check_join PredecessorsAt147712 PredecessorsAt147776
theorem PredecessorsAt147840To147968 : ∀ i, 147840 ≤ i → i < 147968 → goodGap i=true := check_join PredecessorsAt147840 PredecessorsAt147904
theorem PredecessorsAt147712To147968 : ∀ i, 147712 ≤ i → i < 147968 → goodGap i=true := check_join PredecessorsAt147712To147840 PredecessorsAt147840To147968
theorem PredecessorsAt147456To147968 : ∀ i, 147456 ≤ i → i < 147968 → goodGap i=true := check_join PredecessorsAt147456To147712 PredecessorsAt147712To147968
theorem PredecessorsAt147968To148096 : ∀ i, 147968 ≤ i → i < 148096 → goodGap i=true := check_join PredecessorsAt147968 PredecessorsAt148032
theorem PredecessorsAt148096To148224 : ∀ i, 148096 ≤ i → i < 148224 → goodGap i=true := check_join PredecessorsAt148096 PredecessorsAt148160
theorem PredecessorsAt147968To148224 : ∀ i, 147968 ≤ i → i < 148224 → goodGap i=true := check_join PredecessorsAt147968To148096 PredecessorsAt148096To148224
theorem PredecessorsAt148224To148352 : ∀ i, 148224 ≤ i → i < 148352 → goodGap i=true := check_join PredecessorsAt148224 PredecessorsAt148288
theorem PredecessorsAt148352To148480 : ∀ i, 148352 ≤ i → i < 148480 → goodGap i=true := check_join PredecessorsAt148352 PredecessorsAt148416
theorem PredecessorsAt148224To148480 : ∀ i, 148224 ≤ i → i < 148480 → goodGap i=true := check_join PredecessorsAt148224To148352 PredecessorsAt148352To148480
theorem PredecessorsAt147968To148480 : ∀ i, 147968 ≤ i → i < 148480 → goodGap i=true := check_join PredecessorsAt147968To148224 PredecessorsAt148224To148480
theorem PredecessorsAt147456To148480 : ∀ i, 147456 ≤ i → i < 148480 → goodGap i=true := check_join PredecessorsAt147456To147968 PredecessorsAt147968To148480
theorem PredecessorsAt148480To148608 : ∀ i, 148480 ≤ i → i < 148608 → goodGap i=true := check_join PredecessorsAt148480 PredecessorsAt148544
theorem PredecessorsAt148608To148736 : ∀ i, 148608 ≤ i → i < 148736 → goodGap i=true := check_join PredecessorsAt148608 PredecessorsAt148672
theorem PredecessorsAt148480To148736 : ∀ i, 148480 ≤ i → i < 148736 → goodGap i=true := check_join PredecessorsAt148480To148608 PredecessorsAt148608To148736
theorem PredecessorsAt148736To148864 : ∀ i, 148736 ≤ i → i < 148864 → goodGap i=true := check_join PredecessorsAt148736 PredecessorsAt148800
theorem PredecessorsAt148864To148992 : ∀ i, 148864 ≤ i → i < 148992 → goodGap i=true := check_join PredecessorsAt148864 PredecessorsAt148928
theorem PredecessorsAt148736To148992 : ∀ i, 148736 ≤ i → i < 148992 → goodGap i=true := check_join PredecessorsAt148736To148864 PredecessorsAt148864To148992
theorem PredecessorsAt148480To148992 : ∀ i, 148480 ≤ i → i < 148992 → goodGap i=true := check_join PredecessorsAt148480To148736 PredecessorsAt148736To148992
theorem PredecessorsAt148992To149120 : ∀ i, 148992 ≤ i → i < 149120 → goodGap i=true := check_join PredecessorsAt148992 PredecessorsAt149056
theorem PredecessorsAt149120To149248 : ∀ i, 149120 ≤ i → i < 149248 → goodGap i=true := check_join PredecessorsAt149120 PredecessorsAt149184
theorem PredecessorsAt148992To149248 : ∀ i, 148992 ≤ i → i < 149248 → goodGap i=true := check_join PredecessorsAt148992To149120 PredecessorsAt149120To149248
theorem PredecessorsAt149248To149376 : ∀ i, 149248 ≤ i → i < 149376 → goodGap i=true := check_join PredecessorsAt149248 PredecessorsAt149312
theorem PredecessorsAt149376To149504 : ∀ i, 149376 ≤ i → i < 149504 → goodGap i=true := check_join PredecessorsAt149376 PredecessorsAt149440
theorem PredecessorsAt149248To149504 : ∀ i, 149248 ≤ i → i < 149504 → goodGap i=true := check_join PredecessorsAt149248To149376 PredecessorsAt149376To149504
theorem PredecessorsAt148992To149504 : ∀ i, 148992 ≤ i → i < 149504 → goodGap i=true := check_join PredecessorsAt148992To149248 PredecessorsAt149248To149504
theorem PredecessorsAt148480To149504 : ∀ i, 148480 ≤ i → i < 149504 → goodGap i=true := check_join PredecessorsAt148480To148992 PredecessorsAt148992To149504
theorem PredecessorsAt147456To149504 : ∀ i, 147456 ≤ i → i < 149504 → goodGap i=true := check_join PredecessorsAt147456To148480 PredecessorsAt148480To149504
end FiroozCount.BaseLookups15
