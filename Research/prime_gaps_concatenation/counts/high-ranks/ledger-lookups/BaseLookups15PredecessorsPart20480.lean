import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt20480 : ∀ i, 20480 ≤ i → i < 20544 → goodGap i=true := batchCheck_ok _ 20480 64 (by decide +kernel)
theorem PredecessorsAt20544 : ∀ i, 20544 ≤ i → i < 20608 → goodGap i=true := batchCheck_ok _ 20544 64 (by decide +kernel)
theorem PredecessorsAt20608 : ∀ i, 20608 ≤ i → i < 20672 → goodGap i=true := batchCheck_ok _ 20608 64 (by decide +kernel)
theorem PredecessorsAt20672 : ∀ i, 20672 ≤ i → i < 20736 → goodGap i=true := batchCheck_ok _ 20672 64 (by decide +kernel)
theorem PredecessorsAt20736 : ∀ i, 20736 ≤ i → i < 20800 → goodGap i=true := batchCheck_ok _ 20736 64 (by decide +kernel)
theorem PredecessorsAt20800 : ∀ i, 20800 ≤ i → i < 20864 → goodGap i=true := batchCheck_ok _ 20800 64 (by decide +kernel)
theorem PredecessorsAt20864 : ∀ i, 20864 ≤ i → i < 20928 → goodGap i=true := batchCheck_ok _ 20864 64 (by decide +kernel)
theorem PredecessorsAt20928 : ∀ i, 20928 ≤ i → i < 20992 → goodGap i=true := batchCheck_ok _ 20928 64 (by decide +kernel)
theorem PredecessorsAt20992 : ∀ i, 20992 ≤ i → i < 21056 → goodGap i=true := batchCheck_ok _ 20992 64 (by decide +kernel)
theorem PredecessorsAt21056 : ∀ i, 21056 ≤ i → i < 21120 → goodGap i=true := batchCheck_ok _ 21056 64 (by decide +kernel)
theorem PredecessorsAt21120 : ∀ i, 21120 ≤ i → i < 21184 → goodGap i=true := batchCheck_ok _ 21120 64 (by decide +kernel)
theorem PredecessorsAt21184 : ∀ i, 21184 ≤ i → i < 21248 → goodGap i=true := batchCheck_ok _ 21184 64 (by decide +kernel)
theorem PredecessorsAt21248 : ∀ i, 21248 ≤ i → i < 21312 → goodGap i=true := batchCheck_ok _ 21248 64 (by decide +kernel)
theorem PredecessorsAt21312 : ∀ i, 21312 ≤ i → i < 21376 → goodGap i=true := batchCheck_ok _ 21312 64 (by decide +kernel)
theorem PredecessorsAt21376 : ∀ i, 21376 ≤ i → i < 21440 → goodGap i=true := batchCheck_ok _ 21376 64 (by decide +kernel)
theorem PredecessorsAt21440 : ∀ i, 21440 ≤ i → i < 21504 → goodGap i=true := batchCheck_ok _ 21440 64 (by decide +kernel)
theorem PredecessorsAt21504 : ∀ i, 21504 ≤ i → i < 21568 → goodGap i=true := batchCheck_ok _ 21504 64 (by decide +kernel)
theorem PredecessorsAt21568 : ∀ i, 21568 ≤ i → i < 21632 → goodGap i=true := batchCheck_ok _ 21568 64 (by decide +kernel)
theorem PredecessorsAt21632 : ∀ i, 21632 ≤ i → i < 21696 → goodGap i=true := batchCheck_ok _ 21632 64 (by decide +kernel)
theorem PredecessorsAt21696 : ∀ i, 21696 ≤ i → i < 21760 → goodGap i=true := batchCheck_ok _ 21696 64 (by decide +kernel)
theorem PredecessorsAt21760 : ∀ i, 21760 ≤ i → i < 21824 → goodGap i=true := batchCheck_ok _ 21760 64 (by decide +kernel)
theorem PredecessorsAt21824 : ∀ i, 21824 ≤ i → i < 21888 → goodGap i=true := batchCheck_ok _ 21824 64 (by decide +kernel)
theorem PredecessorsAt21888 : ∀ i, 21888 ≤ i → i < 21952 → goodGap i=true := batchCheck_ok _ 21888 64 (by decide +kernel)
theorem PredecessorsAt21952 : ∀ i, 21952 ≤ i → i < 22016 → goodGap i=true := batchCheck_ok _ 21952 64 (by decide +kernel)
theorem PredecessorsAt22016 : ∀ i, 22016 ≤ i → i < 22080 → goodGap i=true := batchCheck_ok _ 22016 64 (by decide +kernel)
theorem PredecessorsAt22080 : ∀ i, 22080 ≤ i → i < 22144 → goodGap i=true := batchCheck_ok _ 22080 64 (by decide +kernel)
theorem PredecessorsAt22144 : ∀ i, 22144 ≤ i → i < 22208 → goodGap i=true := batchCheck_ok _ 22144 64 (by decide +kernel)
theorem PredecessorsAt22208 : ∀ i, 22208 ≤ i → i < 22272 → goodGap i=true := batchCheck_ok _ 22208 64 (by decide +kernel)
theorem PredecessorsAt22272 : ∀ i, 22272 ≤ i → i < 22336 → goodGap i=true := batchCheck_ok _ 22272 64 (by decide +kernel)
theorem PredecessorsAt22336 : ∀ i, 22336 ≤ i → i < 22400 → goodGap i=true := batchCheck_ok _ 22336 64 (by decide +kernel)
theorem PredecessorsAt22400 : ∀ i, 22400 ≤ i → i < 22464 → goodGap i=true := batchCheck_ok _ 22400 64 (by decide +kernel)
theorem PredecessorsAt22464 : ∀ i, 22464 ≤ i → i < 22528 → goodGap i=true := batchCheck_ok _ 22464 64 (by decide +kernel)
theorem PredecessorsAt20480To20608 : ∀ i, 20480 ≤ i → i < 20608 → goodGap i=true := check_join PredecessorsAt20480 PredecessorsAt20544
theorem PredecessorsAt20608To20736 : ∀ i, 20608 ≤ i → i < 20736 → goodGap i=true := check_join PredecessorsAt20608 PredecessorsAt20672
theorem PredecessorsAt20480To20736 : ∀ i, 20480 ≤ i → i < 20736 → goodGap i=true := check_join PredecessorsAt20480To20608 PredecessorsAt20608To20736
theorem PredecessorsAt20736To20864 : ∀ i, 20736 ≤ i → i < 20864 → goodGap i=true := check_join PredecessorsAt20736 PredecessorsAt20800
theorem PredecessorsAt20864To20992 : ∀ i, 20864 ≤ i → i < 20992 → goodGap i=true := check_join PredecessorsAt20864 PredecessorsAt20928
theorem PredecessorsAt20736To20992 : ∀ i, 20736 ≤ i → i < 20992 → goodGap i=true := check_join PredecessorsAt20736To20864 PredecessorsAt20864To20992
theorem PredecessorsAt20480To20992 : ∀ i, 20480 ≤ i → i < 20992 → goodGap i=true := check_join PredecessorsAt20480To20736 PredecessorsAt20736To20992
theorem PredecessorsAt20992To21120 : ∀ i, 20992 ≤ i → i < 21120 → goodGap i=true := check_join PredecessorsAt20992 PredecessorsAt21056
theorem PredecessorsAt21120To21248 : ∀ i, 21120 ≤ i → i < 21248 → goodGap i=true := check_join PredecessorsAt21120 PredecessorsAt21184
theorem PredecessorsAt20992To21248 : ∀ i, 20992 ≤ i → i < 21248 → goodGap i=true := check_join PredecessorsAt20992To21120 PredecessorsAt21120To21248
theorem PredecessorsAt21248To21376 : ∀ i, 21248 ≤ i → i < 21376 → goodGap i=true := check_join PredecessorsAt21248 PredecessorsAt21312
theorem PredecessorsAt21376To21504 : ∀ i, 21376 ≤ i → i < 21504 → goodGap i=true := check_join PredecessorsAt21376 PredecessorsAt21440
theorem PredecessorsAt21248To21504 : ∀ i, 21248 ≤ i → i < 21504 → goodGap i=true := check_join PredecessorsAt21248To21376 PredecessorsAt21376To21504
theorem PredecessorsAt20992To21504 : ∀ i, 20992 ≤ i → i < 21504 → goodGap i=true := check_join PredecessorsAt20992To21248 PredecessorsAt21248To21504
theorem PredecessorsAt20480To21504 : ∀ i, 20480 ≤ i → i < 21504 → goodGap i=true := check_join PredecessorsAt20480To20992 PredecessorsAt20992To21504
theorem PredecessorsAt21504To21632 : ∀ i, 21504 ≤ i → i < 21632 → goodGap i=true := check_join PredecessorsAt21504 PredecessorsAt21568
theorem PredecessorsAt21632To21760 : ∀ i, 21632 ≤ i → i < 21760 → goodGap i=true := check_join PredecessorsAt21632 PredecessorsAt21696
theorem PredecessorsAt21504To21760 : ∀ i, 21504 ≤ i → i < 21760 → goodGap i=true := check_join PredecessorsAt21504To21632 PredecessorsAt21632To21760
theorem PredecessorsAt21760To21888 : ∀ i, 21760 ≤ i → i < 21888 → goodGap i=true := check_join PredecessorsAt21760 PredecessorsAt21824
theorem PredecessorsAt21888To22016 : ∀ i, 21888 ≤ i → i < 22016 → goodGap i=true := check_join PredecessorsAt21888 PredecessorsAt21952
theorem PredecessorsAt21760To22016 : ∀ i, 21760 ≤ i → i < 22016 → goodGap i=true := check_join PredecessorsAt21760To21888 PredecessorsAt21888To22016
theorem PredecessorsAt21504To22016 : ∀ i, 21504 ≤ i → i < 22016 → goodGap i=true := check_join PredecessorsAt21504To21760 PredecessorsAt21760To22016
theorem PredecessorsAt22016To22144 : ∀ i, 22016 ≤ i → i < 22144 → goodGap i=true := check_join PredecessorsAt22016 PredecessorsAt22080
theorem PredecessorsAt22144To22272 : ∀ i, 22144 ≤ i → i < 22272 → goodGap i=true := check_join PredecessorsAt22144 PredecessorsAt22208
theorem PredecessorsAt22016To22272 : ∀ i, 22016 ≤ i → i < 22272 → goodGap i=true := check_join PredecessorsAt22016To22144 PredecessorsAt22144To22272
theorem PredecessorsAt22272To22400 : ∀ i, 22272 ≤ i → i < 22400 → goodGap i=true := check_join PredecessorsAt22272 PredecessorsAt22336
theorem PredecessorsAt22400To22528 : ∀ i, 22400 ≤ i → i < 22528 → goodGap i=true := check_join PredecessorsAt22400 PredecessorsAt22464
theorem PredecessorsAt22272To22528 : ∀ i, 22272 ≤ i → i < 22528 → goodGap i=true := check_join PredecessorsAt22272To22400 PredecessorsAt22400To22528
theorem PredecessorsAt22016To22528 : ∀ i, 22016 ≤ i → i < 22528 → goodGap i=true := check_join PredecessorsAt22016To22272 PredecessorsAt22272To22528
theorem PredecessorsAt21504To22528 : ∀ i, 21504 ≤ i → i < 22528 → goodGap i=true := check_join PredecessorsAt21504To22016 PredecessorsAt22016To22528
theorem PredecessorsAt20480To22528 : ∀ i, 20480 ≤ i → i < 22528 → goodGap i=true := check_join PredecessorsAt20480To21504 PredecessorsAt21504To22528
end FiroozCount.BaseLookups15
