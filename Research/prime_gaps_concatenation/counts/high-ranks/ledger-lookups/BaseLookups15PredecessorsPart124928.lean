import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt124928 : ∀ i, 124928 ≤ i → i < 124992 → goodGap i=true := batchCheck_ok _ 124928 64 (by decide +kernel)
theorem PredecessorsAt124992 : ∀ i, 124992 ≤ i → i < 125056 → goodGap i=true := batchCheck_ok _ 124992 64 (by decide +kernel)
theorem PredecessorsAt125056 : ∀ i, 125056 ≤ i → i < 125120 → goodGap i=true := batchCheck_ok _ 125056 64 (by decide +kernel)
theorem PredecessorsAt125120 : ∀ i, 125120 ≤ i → i < 125184 → goodGap i=true := batchCheck_ok _ 125120 64 (by decide +kernel)
theorem PredecessorsAt125184 : ∀ i, 125184 ≤ i → i < 125248 → goodGap i=true := batchCheck_ok _ 125184 64 (by decide +kernel)
theorem PredecessorsAt125248 : ∀ i, 125248 ≤ i → i < 125312 → goodGap i=true := batchCheck_ok _ 125248 64 (by decide +kernel)
theorem PredecessorsAt125312 : ∀ i, 125312 ≤ i → i < 125376 → goodGap i=true := batchCheck_ok _ 125312 64 (by decide +kernel)
theorem PredecessorsAt125376 : ∀ i, 125376 ≤ i → i < 125440 → goodGap i=true := batchCheck_ok _ 125376 64 (by decide +kernel)
theorem PredecessorsAt125440 : ∀ i, 125440 ≤ i → i < 125504 → goodGap i=true := batchCheck_ok _ 125440 64 (by decide +kernel)
theorem PredecessorsAt125504 : ∀ i, 125504 ≤ i → i < 125568 → goodGap i=true := batchCheck_ok _ 125504 64 (by decide +kernel)
theorem PredecessorsAt125568 : ∀ i, 125568 ≤ i → i < 125632 → goodGap i=true := batchCheck_ok _ 125568 64 (by decide +kernel)
theorem PredecessorsAt125632 : ∀ i, 125632 ≤ i → i < 125696 → goodGap i=true := batchCheck_ok _ 125632 64 (by decide +kernel)
theorem PredecessorsAt125696 : ∀ i, 125696 ≤ i → i < 125760 → goodGap i=true := batchCheck_ok _ 125696 64 (by decide +kernel)
theorem PredecessorsAt125760 : ∀ i, 125760 ≤ i → i < 125824 → goodGap i=true := batchCheck_ok _ 125760 64 (by decide +kernel)
theorem PredecessorsAt125824 : ∀ i, 125824 ≤ i → i < 125888 → goodGap i=true := batchCheck_ok _ 125824 64 (by decide +kernel)
theorem PredecessorsAt125888 : ∀ i, 125888 ≤ i → i < 125952 → goodGap i=true := batchCheck_ok _ 125888 64 (by decide +kernel)
theorem PredecessorsAt125952 : ∀ i, 125952 ≤ i → i < 126016 → goodGap i=true := batchCheck_ok _ 125952 64 (by decide +kernel)
theorem PredecessorsAt126016 : ∀ i, 126016 ≤ i → i < 126080 → goodGap i=true := batchCheck_ok _ 126016 64 (by decide +kernel)
theorem PredecessorsAt126080 : ∀ i, 126080 ≤ i → i < 126144 → goodGap i=true := batchCheck_ok _ 126080 64 (by decide +kernel)
theorem PredecessorsAt126144 : ∀ i, 126144 ≤ i → i < 126208 → goodGap i=true := batchCheck_ok _ 126144 64 (by decide +kernel)
theorem PredecessorsAt126208 : ∀ i, 126208 ≤ i → i < 126272 → goodGap i=true := batchCheck_ok _ 126208 64 (by decide +kernel)
theorem PredecessorsAt126272 : ∀ i, 126272 ≤ i → i < 126336 → goodGap i=true := batchCheck_ok _ 126272 64 (by decide +kernel)
theorem PredecessorsAt126336 : ∀ i, 126336 ≤ i → i < 126400 → goodGap i=true := batchCheck_ok _ 126336 64 (by decide +kernel)
theorem PredecessorsAt126400 : ∀ i, 126400 ≤ i → i < 126464 → goodGap i=true := batchCheck_ok _ 126400 64 (by decide +kernel)
theorem PredecessorsAt126464 : ∀ i, 126464 ≤ i → i < 126528 → goodGap i=true := batchCheck_ok _ 126464 64 (by decide +kernel)
theorem PredecessorsAt126528 : ∀ i, 126528 ≤ i → i < 126592 → goodGap i=true := batchCheck_ok _ 126528 64 (by decide +kernel)
theorem PredecessorsAt126592 : ∀ i, 126592 ≤ i → i < 126656 → goodGap i=true := batchCheck_ok _ 126592 64 (by decide +kernel)
theorem PredecessorsAt126656 : ∀ i, 126656 ≤ i → i < 126720 → goodGap i=true := batchCheck_ok _ 126656 64 (by decide +kernel)
theorem PredecessorsAt126720 : ∀ i, 126720 ≤ i → i < 126784 → goodGap i=true := batchCheck_ok _ 126720 64 (by decide +kernel)
theorem PredecessorsAt126784 : ∀ i, 126784 ≤ i → i < 126848 → goodGap i=true := batchCheck_ok _ 126784 64 (by decide +kernel)
theorem PredecessorsAt126848 : ∀ i, 126848 ≤ i → i < 126912 → goodGap i=true := batchCheck_ok _ 126848 64 (by decide +kernel)
theorem PredecessorsAt126912 : ∀ i, 126912 ≤ i → i < 126976 → goodGap i=true := batchCheck_ok _ 126912 64 (by decide +kernel)
theorem PredecessorsAt124928To125056 : ∀ i, 124928 ≤ i → i < 125056 → goodGap i=true := check_join PredecessorsAt124928 PredecessorsAt124992
theorem PredecessorsAt125056To125184 : ∀ i, 125056 ≤ i → i < 125184 → goodGap i=true := check_join PredecessorsAt125056 PredecessorsAt125120
theorem PredecessorsAt124928To125184 : ∀ i, 124928 ≤ i → i < 125184 → goodGap i=true := check_join PredecessorsAt124928To125056 PredecessorsAt125056To125184
theorem PredecessorsAt125184To125312 : ∀ i, 125184 ≤ i → i < 125312 → goodGap i=true := check_join PredecessorsAt125184 PredecessorsAt125248
theorem PredecessorsAt125312To125440 : ∀ i, 125312 ≤ i → i < 125440 → goodGap i=true := check_join PredecessorsAt125312 PredecessorsAt125376
theorem PredecessorsAt125184To125440 : ∀ i, 125184 ≤ i → i < 125440 → goodGap i=true := check_join PredecessorsAt125184To125312 PredecessorsAt125312To125440
theorem PredecessorsAt124928To125440 : ∀ i, 124928 ≤ i → i < 125440 → goodGap i=true := check_join PredecessorsAt124928To125184 PredecessorsAt125184To125440
theorem PredecessorsAt125440To125568 : ∀ i, 125440 ≤ i → i < 125568 → goodGap i=true := check_join PredecessorsAt125440 PredecessorsAt125504
theorem PredecessorsAt125568To125696 : ∀ i, 125568 ≤ i → i < 125696 → goodGap i=true := check_join PredecessorsAt125568 PredecessorsAt125632
theorem PredecessorsAt125440To125696 : ∀ i, 125440 ≤ i → i < 125696 → goodGap i=true := check_join PredecessorsAt125440To125568 PredecessorsAt125568To125696
theorem PredecessorsAt125696To125824 : ∀ i, 125696 ≤ i → i < 125824 → goodGap i=true := check_join PredecessorsAt125696 PredecessorsAt125760
theorem PredecessorsAt125824To125952 : ∀ i, 125824 ≤ i → i < 125952 → goodGap i=true := check_join PredecessorsAt125824 PredecessorsAt125888
theorem PredecessorsAt125696To125952 : ∀ i, 125696 ≤ i → i < 125952 → goodGap i=true := check_join PredecessorsAt125696To125824 PredecessorsAt125824To125952
theorem PredecessorsAt125440To125952 : ∀ i, 125440 ≤ i → i < 125952 → goodGap i=true := check_join PredecessorsAt125440To125696 PredecessorsAt125696To125952
theorem PredecessorsAt124928To125952 : ∀ i, 124928 ≤ i → i < 125952 → goodGap i=true := check_join PredecessorsAt124928To125440 PredecessorsAt125440To125952
theorem PredecessorsAt125952To126080 : ∀ i, 125952 ≤ i → i < 126080 → goodGap i=true := check_join PredecessorsAt125952 PredecessorsAt126016
theorem PredecessorsAt126080To126208 : ∀ i, 126080 ≤ i → i < 126208 → goodGap i=true := check_join PredecessorsAt126080 PredecessorsAt126144
theorem PredecessorsAt125952To126208 : ∀ i, 125952 ≤ i → i < 126208 → goodGap i=true := check_join PredecessorsAt125952To126080 PredecessorsAt126080To126208
theorem PredecessorsAt126208To126336 : ∀ i, 126208 ≤ i → i < 126336 → goodGap i=true := check_join PredecessorsAt126208 PredecessorsAt126272
theorem PredecessorsAt126336To126464 : ∀ i, 126336 ≤ i → i < 126464 → goodGap i=true := check_join PredecessorsAt126336 PredecessorsAt126400
theorem PredecessorsAt126208To126464 : ∀ i, 126208 ≤ i → i < 126464 → goodGap i=true := check_join PredecessorsAt126208To126336 PredecessorsAt126336To126464
theorem PredecessorsAt125952To126464 : ∀ i, 125952 ≤ i → i < 126464 → goodGap i=true := check_join PredecessorsAt125952To126208 PredecessorsAt126208To126464
theorem PredecessorsAt126464To126592 : ∀ i, 126464 ≤ i → i < 126592 → goodGap i=true := check_join PredecessorsAt126464 PredecessorsAt126528
theorem PredecessorsAt126592To126720 : ∀ i, 126592 ≤ i → i < 126720 → goodGap i=true := check_join PredecessorsAt126592 PredecessorsAt126656
theorem PredecessorsAt126464To126720 : ∀ i, 126464 ≤ i → i < 126720 → goodGap i=true := check_join PredecessorsAt126464To126592 PredecessorsAt126592To126720
theorem PredecessorsAt126720To126848 : ∀ i, 126720 ≤ i → i < 126848 → goodGap i=true := check_join PredecessorsAt126720 PredecessorsAt126784
theorem PredecessorsAt126848To126976 : ∀ i, 126848 ≤ i → i < 126976 → goodGap i=true := check_join PredecessorsAt126848 PredecessorsAt126912
theorem PredecessorsAt126720To126976 : ∀ i, 126720 ≤ i → i < 126976 → goodGap i=true := check_join PredecessorsAt126720To126848 PredecessorsAt126848To126976
theorem PredecessorsAt126464To126976 : ∀ i, 126464 ≤ i → i < 126976 → goodGap i=true := check_join PredecessorsAt126464To126720 PredecessorsAt126720To126976
theorem PredecessorsAt125952To126976 : ∀ i, 125952 ≤ i → i < 126976 → goodGap i=true := check_join PredecessorsAt125952To126464 PredecessorsAt126464To126976
theorem PredecessorsAt124928To126976 : ∀ i, 124928 ≤ i → i < 126976 → goodGap i=true := check_join PredecessorsAt124928To125952 PredecessorsAt125952To126976
end FiroozCount.BaseLookups15
