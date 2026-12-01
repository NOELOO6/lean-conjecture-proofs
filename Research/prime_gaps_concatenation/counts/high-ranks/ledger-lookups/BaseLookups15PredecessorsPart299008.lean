import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt299008 : ∀ i, 299008 ≤ i → i < 299072 → goodGap i=true := batchCheck_ok _ 299008 64 (by decide +kernel)
theorem PredecessorsAt299072 : ∀ i, 299072 ≤ i → i < 299136 → goodGap i=true := batchCheck_ok _ 299072 64 (by decide +kernel)
theorem PredecessorsAt299136 : ∀ i, 299136 ≤ i → i < 299200 → goodGap i=true := batchCheck_ok _ 299136 64 (by decide +kernel)
theorem PredecessorsAt299200 : ∀ i, 299200 ≤ i → i < 299264 → goodGap i=true := batchCheck_ok _ 299200 64 (by decide +kernel)
theorem PredecessorsAt299264 : ∀ i, 299264 ≤ i → i < 299328 → goodGap i=true := batchCheck_ok _ 299264 64 (by decide +kernel)
theorem PredecessorsAt299328 : ∀ i, 299328 ≤ i → i < 299392 → goodGap i=true := batchCheck_ok _ 299328 64 (by decide +kernel)
theorem PredecessorsAt299392 : ∀ i, 299392 ≤ i → i < 299456 → goodGap i=true := batchCheck_ok _ 299392 64 (by decide +kernel)
theorem PredecessorsAt299456 : ∀ i, 299456 ≤ i → i < 299520 → goodGap i=true := batchCheck_ok _ 299456 64 (by decide +kernel)
theorem PredecessorsAt299520 : ∀ i, 299520 ≤ i → i < 299584 → goodGap i=true := batchCheck_ok _ 299520 64 (by decide +kernel)
theorem PredecessorsAt299584 : ∀ i, 299584 ≤ i → i < 299648 → goodGap i=true := batchCheck_ok _ 299584 64 (by decide +kernel)
theorem PredecessorsAt299648 : ∀ i, 299648 ≤ i → i < 299712 → goodGap i=true := batchCheck_ok _ 299648 64 (by decide +kernel)
theorem PredecessorsAt299712 : ∀ i, 299712 ≤ i → i < 299776 → goodGap i=true := batchCheck_ok _ 299712 64 (by decide +kernel)
theorem PredecessorsAt299776 : ∀ i, 299776 ≤ i → i < 299840 → goodGap i=true := batchCheck_ok _ 299776 64 (by decide +kernel)
theorem PredecessorsAt299840 : ∀ i, 299840 ≤ i → i < 299904 → goodGap i=true := batchCheck_ok _ 299840 64 (by decide +kernel)
theorem PredecessorsAt299904 : ∀ i, 299904 ≤ i → i < 299968 → goodGap i=true := batchCheck_ok _ 299904 64 (by decide +kernel)
theorem PredecessorsAt299968 : ∀ i, 299968 ≤ i → i < 300032 → goodGap i=true := batchCheck_ok _ 299968 64 (by decide +kernel)
theorem PredecessorsAt300032 : ∀ i, 300032 ≤ i → i < 300096 → goodGap i=true := batchCheck_ok _ 300032 64 (by decide +kernel)
theorem PredecessorsAt300096 : ∀ i, 300096 ≤ i → i < 300160 → goodGap i=true := batchCheck_ok _ 300096 64 (by decide +kernel)
theorem PredecessorsAt300160 : ∀ i, 300160 ≤ i → i < 300224 → goodGap i=true := batchCheck_ok _ 300160 64 (by decide +kernel)
theorem PredecessorsAt300224 : ∀ i, 300224 ≤ i → i < 300288 → goodGap i=true := batchCheck_ok _ 300224 64 (by decide +kernel)
theorem PredecessorsAt300288 : ∀ i, 300288 ≤ i → i < 300352 → goodGap i=true := batchCheck_ok _ 300288 64 (by decide +kernel)
theorem PredecessorsAt300352 : ∀ i, 300352 ≤ i → i < 300416 → goodGap i=true := batchCheck_ok _ 300352 64 (by decide +kernel)
theorem PredecessorsAt300416 : ∀ i, 300416 ≤ i → i < 300480 → goodGap i=true := batchCheck_ok _ 300416 64 (by decide +kernel)
theorem PredecessorsAt300480 : ∀ i, 300480 ≤ i → i < 300544 → goodGap i=true := batchCheck_ok _ 300480 64 (by decide +kernel)
theorem PredecessorsAt300544 : ∀ i, 300544 ≤ i → i < 300608 → goodGap i=true := batchCheck_ok _ 300544 64 (by decide +kernel)
theorem PredecessorsAt300608 : ∀ i, 300608 ≤ i → i < 300672 → goodGap i=true := batchCheck_ok _ 300608 64 (by decide +kernel)
theorem PredecessorsAt300672 : ∀ i, 300672 ≤ i → i < 300736 → goodGap i=true := batchCheck_ok _ 300672 64 (by decide +kernel)
theorem PredecessorsAt300736 : ∀ i, 300736 ≤ i → i < 300800 → goodGap i=true := batchCheck_ok _ 300736 64 (by decide +kernel)
theorem PredecessorsAt300800 : ∀ i, 300800 ≤ i → i < 300864 → goodGap i=true := batchCheck_ok _ 300800 64 (by decide +kernel)
theorem PredecessorsAt300864 : ∀ i, 300864 ≤ i → i < 300928 → goodGap i=true := batchCheck_ok _ 300864 64 (by decide +kernel)
theorem PredecessorsAt300928 : ∀ i, 300928 ≤ i → i < 300992 → goodGap i=true := batchCheck_ok _ 300928 64 (by decide +kernel)
theorem PredecessorsAt300992 : ∀ i, 300992 ≤ i → i < 301056 → goodGap i=true := batchCheck_ok _ 300992 64 (by decide +kernel)
theorem PredecessorsAt299008To299136 : ∀ i, 299008 ≤ i → i < 299136 → goodGap i=true := check_join PredecessorsAt299008 PredecessorsAt299072
theorem PredecessorsAt299136To299264 : ∀ i, 299136 ≤ i → i < 299264 → goodGap i=true := check_join PredecessorsAt299136 PredecessorsAt299200
theorem PredecessorsAt299008To299264 : ∀ i, 299008 ≤ i → i < 299264 → goodGap i=true := check_join PredecessorsAt299008To299136 PredecessorsAt299136To299264
theorem PredecessorsAt299264To299392 : ∀ i, 299264 ≤ i → i < 299392 → goodGap i=true := check_join PredecessorsAt299264 PredecessorsAt299328
theorem PredecessorsAt299392To299520 : ∀ i, 299392 ≤ i → i < 299520 → goodGap i=true := check_join PredecessorsAt299392 PredecessorsAt299456
theorem PredecessorsAt299264To299520 : ∀ i, 299264 ≤ i → i < 299520 → goodGap i=true := check_join PredecessorsAt299264To299392 PredecessorsAt299392To299520
theorem PredecessorsAt299008To299520 : ∀ i, 299008 ≤ i → i < 299520 → goodGap i=true := check_join PredecessorsAt299008To299264 PredecessorsAt299264To299520
theorem PredecessorsAt299520To299648 : ∀ i, 299520 ≤ i → i < 299648 → goodGap i=true := check_join PredecessorsAt299520 PredecessorsAt299584
theorem PredecessorsAt299648To299776 : ∀ i, 299648 ≤ i → i < 299776 → goodGap i=true := check_join PredecessorsAt299648 PredecessorsAt299712
theorem PredecessorsAt299520To299776 : ∀ i, 299520 ≤ i → i < 299776 → goodGap i=true := check_join PredecessorsAt299520To299648 PredecessorsAt299648To299776
theorem PredecessorsAt299776To299904 : ∀ i, 299776 ≤ i → i < 299904 → goodGap i=true := check_join PredecessorsAt299776 PredecessorsAt299840
theorem PredecessorsAt299904To300032 : ∀ i, 299904 ≤ i → i < 300032 → goodGap i=true := check_join PredecessorsAt299904 PredecessorsAt299968
theorem PredecessorsAt299776To300032 : ∀ i, 299776 ≤ i → i < 300032 → goodGap i=true := check_join PredecessorsAt299776To299904 PredecessorsAt299904To300032
theorem PredecessorsAt299520To300032 : ∀ i, 299520 ≤ i → i < 300032 → goodGap i=true := check_join PredecessorsAt299520To299776 PredecessorsAt299776To300032
theorem PredecessorsAt299008To300032 : ∀ i, 299008 ≤ i → i < 300032 → goodGap i=true := check_join PredecessorsAt299008To299520 PredecessorsAt299520To300032
theorem PredecessorsAt300032To300160 : ∀ i, 300032 ≤ i → i < 300160 → goodGap i=true := check_join PredecessorsAt300032 PredecessorsAt300096
theorem PredecessorsAt300160To300288 : ∀ i, 300160 ≤ i → i < 300288 → goodGap i=true := check_join PredecessorsAt300160 PredecessorsAt300224
theorem PredecessorsAt300032To300288 : ∀ i, 300032 ≤ i → i < 300288 → goodGap i=true := check_join PredecessorsAt300032To300160 PredecessorsAt300160To300288
theorem PredecessorsAt300288To300416 : ∀ i, 300288 ≤ i → i < 300416 → goodGap i=true := check_join PredecessorsAt300288 PredecessorsAt300352
theorem PredecessorsAt300416To300544 : ∀ i, 300416 ≤ i → i < 300544 → goodGap i=true := check_join PredecessorsAt300416 PredecessorsAt300480
theorem PredecessorsAt300288To300544 : ∀ i, 300288 ≤ i → i < 300544 → goodGap i=true := check_join PredecessorsAt300288To300416 PredecessorsAt300416To300544
theorem PredecessorsAt300032To300544 : ∀ i, 300032 ≤ i → i < 300544 → goodGap i=true := check_join PredecessorsAt300032To300288 PredecessorsAt300288To300544
theorem PredecessorsAt300544To300672 : ∀ i, 300544 ≤ i → i < 300672 → goodGap i=true := check_join PredecessorsAt300544 PredecessorsAt300608
theorem PredecessorsAt300672To300800 : ∀ i, 300672 ≤ i → i < 300800 → goodGap i=true := check_join PredecessorsAt300672 PredecessorsAt300736
theorem PredecessorsAt300544To300800 : ∀ i, 300544 ≤ i → i < 300800 → goodGap i=true := check_join PredecessorsAt300544To300672 PredecessorsAt300672To300800
theorem PredecessorsAt300800To300928 : ∀ i, 300800 ≤ i → i < 300928 → goodGap i=true := check_join PredecessorsAt300800 PredecessorsAt300864
theorem PredecessorsAt300928To301056 : ∀ i, 300928 ≤ i → i < 301056 → goodGap i=true := check_join PredecessorsAt300928 PredecessorsAt300992
theorem PredecessorsAt300800To301056 : ∀ i, 300800 ≤ i → i < 301056 → goodGap i=true := check_join PredecessorsAt300800To300928 PredecessorsAt300928To301056
theorem PredecessorsAt300544To301056 : ∀ i, 300544 ≤ i → i < 301056 → goodGap i=true := check_join PredecessorsAt300544To300800 PredecessorsAt300800To301056
theorem PredecessorsAt300032To301056 : ∀ i, 300032 ≤ i → i < 301056 → goodGap i=true := check_join PredecessorsAt300032To300544 PredecessorsAt300544To301056
theorem PredecessorsAt299008To301056 : ∀ i, 299008 ≤ i → i < 301056 → goodGap i=true := check_join PredecessorsAt299008To300032 PredecessorsAt300032To301056
end FiroozCount.BaseLookups15
