import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt364544 : ∀ i, 364544 ≤ i → i < 364608 → goodGap i=true := batchCheck_ok _ 364544 64 (by decide +kernel)
theorem PredecessorsAt364608 : ∀ i, 364608 ≤ i → i < 364672 → goodGap i=true := batchCheck_ok _ 364608 64 (by decide +kernel)
theorem PredecessorsAt364672 : ∀ i, 364672 ≤ i → i < 364736 → goodGap i=true := batchCheck_ok _ 364672 64 (by decide +kernel)
theorem PredecessorsAt364736 : ∀ i, 364736 ≤ i → i < 364800 → goodGap i=true := batchCheck_ok _ 364736 64 (by decide +kernel)
theorem PredecessorsAt364800 : ∀ i, 364800 ≤ i → i < 364864 → goodGap i=true := batchCheck_ok _ 364800 64 (by decide +kernel)
theorem PredecessorsAt364864 : ∀ i, 364864 ≤ i → i < 364928 → goodGap i=true := batchCheck_ok _ 364864 64 (by decide +kernel)
theorem PredecessorsAt364928 : ∀ i, 364928 ≤ i → i < 364992 → goodGap i=true := batchCheck_ok _ 364928 64 (by decide +kernel)
theorem PredecessorsAt364992 : ∀ i, 364992 ≤ i → i < 365056 → goodGap i=true := batchCheck_ok _ 364992 64 (by decide +kernel)
theorem PredecessorsAt365056 : ∀ i, 365056 ≤ i → i < 365120 → goodGap i=true := batchCheck_ok _ 365056 64 (by decide +kernel)
theorem PredecessorsAt365120 : ∀ i, 365120 ≤ i → i < 365184 → goodGap i=true := batchCheck_ok _ 365120 64 (by decide +kernel)
theorem PredecessorsAt365184 : ∀ i, 365184 ≤ i → i < 365248 → goodGap i=true := batchCheck_ok _ 365184 64 (by decide +kernel)
theorem PredecessorsAt365248 : ∀ i, 365248 ≤ i → i < 365312 → goodGap i=true := batchCheck_ok _ 365248 64 (by decide +kernel)
theorem PredecessorsAt365312 : ∀ i, 365312 ≤ i → i < 365376 → goodGap i=true := batchCheck_ok _ 365312 64 (by decide +kernel)
theorem PredecessorsAt365376 : ∀ i, 365376 ≤ i → i < 365440 → goodGap i=true := batchCheck_ok _ 365376 64 (by decide +kernel)
theorem PredecessorsAt365440 : ∀ i, 365440 ≤ i → i < 365504 → goodGap i=true := batchCheck_ok _ 365440 64 (by decide +kernel)
theorem PredecessorsAt365504 : ∀ i, 365504 ≤ i → i < 365568 → goodGap i=true := batchCheck_ok _ 365504 64 (by decide +kernel)
theorem PredecessorsAt365568 : ∀ i, 365568 ≤ i → i < 365632 → goodGap i=true := batchCheck_ok _ 365568 64 (by decide +kernel)
theorem PredecessorsAt365632 : ∀ i, 365632 ≤ i → i < 365696 → goodGap i=true := batchCheck_ok _ 365632 64 (by decide +kernel)
theorem PredecessorsAt365696 : ∀ i, 365696 ≤ i → i < 365760 → goodGap i=true := batchCheck_ok _ 365696 64 (by decide +kernel)
theorem PredecessorsAt365760 : ∀ i, 365760 ≤ i → i < 365824 → goodGap i=true := batchCheck_ok _ 365760 64 (by decide +kernel)
theorem PredecessorsAt365824 : ∀ i, 365824 ≤ i → i < 365888 → goodGap i=true := batchCheck_ok _ 365824 64 (by decide +kernel)
theorem PredecessorsAt365888 : ∀ i, 365888 ≤ i → i < 365952 → goodGap i=true := batchCheck_ok _ 365888 64 (by decide +kernel)
theorem PredecessorsAt365952 : ∀ i, 365952 ≤ i → i < 366016 → goodGap i=true := batchCheck_ok _ 365952 64 (by decide +kernel)
theorem PredecessorsAt366016 : ∀ i, 366016 ≤ i → i < 366080 → goodGap i=true := batchCheck_ok _ 366016 64 (by decide +kernel)
theorem PredecessorsAt366080 : ∀ i, 366080 ≤ i → i < 366144 → goodGap i=true := batchCheck_ok _ 366080 64 (by decide +kernel)
theorem PredecessorsAt366144 : ∀ i, 366144 ≤ i → i < 366208 → goodGap i=true := batchCheck_ok _ 366144 64 (by decide +kernel)
theorem PredecessorsAt366208 : ∀ i, 366208 ≤ i → i < 366272 → goodGap i=true := batchCheck_ok _ 366208 64 (by decide +kernel)
theorem PredecessorsAt366272 : ∀ i, 366272 ≤ i → i < 366336 → goodGap i=true := batchCheck_ok _ 366272 64 (by decide +kernel)
theorem PredecessorsAt366336 : ∀ i, 366336 ≤ i → i < 366400 → goodGap i=true := batchCheck_ok _ 366336 64 (by decide +kernel)
theorem PredecessorsAt366400 : ∀ i, 366400 ≤ i → i < 366464 → goodGap i=true := batchCheck_ok _ 366400 64 (by decide +kernel)
theorem PredecessorsAt366464 : ∀ i, 366464 ≤ i → i < 366528 → goodGap i=true := batchCheck_ok _ 366464 64 (by decide +kernel)
theorem PredecessorsAt366528 : ∀ i, 366528 ≤ i → i < 366592 → goodGap i=true := batchCheck_ok _ 366528 64 (by decide +kernel)
theorem PredecessorsAt364544To364672 : ∀ i, 364544 ≤ i → i < 364672 → goodGap i=true := check_join PredecessorsAt364544 PredecessorsAt364608
theorem PredecessorsAt364672To364800 : ∀ i, 364672 ≤ i → i < 364800 → goodGap i=true := check_join PredecessorsAt364672 PredecessorsAt364736
theorem PredecessorsAt364544To364800 : ∀ i, 364544 ≤ i → i < 364800 → goodGap i=true := check_join PredecessorsAt364544To364672 PredecessorsAt364672To364800
theorem PredecessorsAt364800To364928 : ∀ i, 364800 ≤ i → i < 364928 → goodGap i=true := check_join PredecessorsAt364800 PredecessorsAt364864
theorem PredecessorsAt364928To365056 : ∀ i, 364928 ≤ i → i < 365056 → goodGap i=true := check_join PredecessorsAt364928 PredecessorsAt364992
theorem PredecessorsAt364800To365056 : ∀ i, 364800 ≤ i → i < 365056 → goodGap i=true := check_join PredecessorsAt364800To364928 PredecessorsAt364928To365056
theorem PredecessorsAt364544To365056 : ∀ i, 364544 ≤ i → i < 365056 → goodGap i=true := check_join PredecessorsAt364544To364800 PredecessorsAt364800To365056
theorem PredecessorsAt365056To365184 : ∀ i, 365056 ≤ i → i < 365184 → goodGap i=true := check_join PredecessorsAt365056 PredecessorsAt365120
theorem PredecessorsAt365184To365312 : ∀ i, 365184 ≤ i → i < 365312 → goodGap i=true := check_join PredecessorsAt365184 PredecessorsAt365248
theorem PredecessorsAt365056To365312 : ∀ i, 365056 ≤ i → i < 365312 → goodGap i=true := check_join PredecessorsAt365056To365184 PredecessorsAt365184To365312
theorem PredecessorsAt365312To365440 : ∀ i, 365312 ≤ i → i < 365440 → goodGap i=true := check_join PredecessorsAt365312 PredecessorsAt365376
theorem PredecessorsAt365440To365568 : ∀ i, 365440 ≤ i → i < 365568 → goodGap i=true := check_join PredecessorsAt365440 PredecessorsAt365504
theorem PredecessorsAt365312To365568 : ∀ i, 365312 ≤ i → i < 365568 → goodGap i=true := check_join PredecessorsAt365312To365440 PredecessorsAt365440To365568
theorem PredecessorsAt365056To365568 : ∀ i, 365056 ≤ i → i < 365568 → goodGap i=true := check_join PredecessorsAt365056To365312 PredecessorsAt365312To365568
theorem PredecessorsAt364544To365568 : ∀ i, 364544 ≤ i → i < 365568 → goodGap i=true := check_join PredecessorsAt364544To365056 PredecessorsAt365056To365568
theorem PredecessorsAt365568To365696 : ∀ i, 365568 ≤ i → i < 365696 → goodGap i=true := check_join PredecessorsAt365568 PredecessorsAt365632
theorem PredecessorsAt365696To365824 : ∀ i, 365696 ≤ i → i < 365824 → goodGap i=true := check_join PredecessorsAt365696 PredecessorsAt365760
theorem PredecessorsAt365568To365824 : ∀ i, 365568 ≤ i → i < 365824 → goodGap i=true := check_join PredecessorsAt365568To365696 PredecessorsAt365696To365824
theorem PredecessorsAt365824To365952 : ∀ i, 365824 ≤ i → i < 365952 → goodGap i=true := check_join PredecessorsAt365824 PredecessorsAt365888
theorem PredecessorsAt365952To366080 : ∀ i, 365952 ≤ i → i < 366080 → goodGap i=true := check_join PredecessorsAt365952 PredecessorsAt366016
theorem PredecessorsAt365824To366080 : ∀ i, 365824 ≤ i → i < 366080 → goodGap i=true := check_join PredecessorsAt365824To365952 PredecessorsAt365952To366080
theorem PredecessorsAt365568To366080 : ∀ i, 365568 ≤ i → i < 366080 → goodGap i=true := check_join PredecessorsAt365568To365824 PredecessorsAt365824To366080
theorem PredecessorsAt366080To366208 : ∀ i, 366080 ≤ i → i < 366208 → goodGap i=true := check_join PredecessorsAt366080 PredecessorsAt366144
theorem PredecessorsAt366208To366336 : ∀ i, 366208 ≤ i → i < 366336 → goodGap i=true := check_join PredecessorsAt366208 PredecessorsAt366272
theorem PredecessorsAt366080To366336 : ∀ i, 366080 ≤ i → i < 366336 → goodGap i=true := check_join PredecessorsAt366080To366208 PredecessorsAt366208To366336
theorem PredecessorsAt366336To366464 : ∀ i, 366336 ≤ i → i < 366464 → goodGap i=true := check_join PredecessorsAt366336 PredecessorsAt366400
theorem PredecessorsAt366464To366592 : ∀ i, 366464 ≤ i → i < 366592 → goodGap i=true := check_join PredecessorsAt366464 PredecessorsAt366528
theorem PredecessorsAt366336To366592 : ∀ i, 366336 ≤ i → i < 366592 → goodGap i=true := check_join PredecessorsAt366336To366464 PredecessorsAt366464To366592
theorem PredecessorsAt366080To366592 : ∀ i, 366080 ≤ i → i < 366592 → goodGap i=true := check_join PredecessorsAt366080To366336 PredecessorsAt366336To366592
theorem PredecessorsAt365568To366592 : ∀ i, 365568 ≤ i → i < 366592 → goodGap i=true := check_join PredecessorsAt365568To366080 PredecessorsAt366080To366592
theorem PredecessorsAt364544To366592 : ∀ i, 364544 ≤ i → i < 366592 → goodGap i=true := check_join PredecessorsAt364544To365568 PredecessorsAt365568To366592
end FiroozCount.BaseLookups15
