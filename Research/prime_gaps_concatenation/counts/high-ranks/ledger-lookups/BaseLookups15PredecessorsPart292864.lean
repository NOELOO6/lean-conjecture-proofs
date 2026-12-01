import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt292864 : ∀ i, 292864 ≤ i → i < 292928 → goodGap i=true := batchCheck_ok _ 292864 64 (by decide +kernel)
theorem PredecessorsAt292928 : ∀ i, 292928 ≤ i → i < 292992 → goodGap i=true := batchCheck_ok _ 292928 64 (by decide +kernel)
theorem PredecessorsAt292992 : ∀ i, 292992 ≤ i → i < 293056 → goodGap i=true := batchCheck_ok _ 292992 64 (by decide +kernel)
theorem PredecessorsAt293056 : ∀ i, 293056 ≤ i → i < 293120 → goodGap i=true := batchCheck_ok _ 293056 64 (by decide +kernel)
theorem PredecessorsAt293120 : ∀ i, 293120 ≤ i → i < 293184 → goodGap i=true := batchCheck_ok _ 293120 64 (by decide +kernel)
theorem PredecessorsAt293184 : ∀ i, 293184 ≤ i → i < 293248 → goodGap i=true := batchCheck_ok _ 293184 64 (by decide +kernel)
theorem PredecessorsAt293248 : ∀ i, 293248 ≤ i → i < 293312 → goodGap i=true := batchCheck_ok _ 293248 64 (by decide +kernel)
theorem PredecessorsAt293312 : ∀ i, 293312 ≤ i → i < 293376 → goodGap i=true := batchCheck_ok _ 293312 64 (by decide +kernel)
theorem PredecessorsAt293376 : ∀ i, 293376 ≤ i → i < 293440 → goodGap i=true := batchCheck_ok _ 293376 64 (by decide +kernel)
theorem PredecessorsAt293440 : ∀ i, 293440 ≤ i → i < 293504 → goodGap i=true := batchCheck_ok _ 293440 64 (by decide +kernel)
theorem PredecessorsAt293504 : ∀ i, 293504 ≤ i → i < 293568 → goodGap i=true := batchCheck_ok _ 293504 64 (by decide +kernel)
theorem PredecessorsAt293568 : ∀ i, 293568 ≤ i → i < 293632 → goodGap i=true := batchCheck_ok _ 293568 64 (by decide +kernel)
theorem PredecessorsAt293632 : ∀ i, 293632 ≤ i → i < 293696 → goodGap i=true := batchCheck_ok _ 293632 64 (by decide +kernel)
theorem PredecessorsAt293696 : ∀ i, 293696 ≤ i → i < 293760 → goodGap i=true := batchCheck_ok _ 293696 64 (by decide +kernel)
theorem PredecessorsAt293760 : ∀ i, 293760 ≤ i → i < 293824 → goodGap i=true := batchCheck_ok _ 293760 64 (by decide +kernel)
theorem PredecessorsAt293824 : ∀ i, 293824 ≤ i → i < 293888 → goodGap i=true := batchCheck_ok _ 293824 64 (by decide +kernel)
theorem PredecessorsAt293888 : ∀ i, 293888 ≤ i → i < 293952 → goodGap i=true := batchCheck_ok _ 293888 64 (by decide +kernel)
theorem PredecessorsAt293952 : ∀ i, 293952 ≤ i → i < 294016 → goodGap i=true := batchCheck_ok _ 293952 64 (by decide +kernel)
theorem PredecessorsAt294016 : ∀ i, 294016 ≤ i → i < 294080 → goodGap i=true := batchCheck_ok _ 294016 64 (by decide +kernel)
theorem PredecessorsAt294080 : ∀ i, 294080 ≤ i → i < 294144 → goodGap i=true := batchCheck_ok _ 294080 64 (by decide +kernel)
theorem PredecessorsAt294144 : ∀ i, 294144 ≤ i → i < 294208 → goodGap i=true := batchCheck_ok _ 294144 64 (by decide +kernel)
theorem PredecessorsAt294208 : ∀ i, 294208 ≤ i → i < 294272 → goodGap i=true := batchCheck_ok _ 294208 64 (by decide +kernel)
theorem PredecessorsAt294272 : ∀ i, 294272 ≤ i → i < 294336 → goodGap i=true := batchCheck_ok _ 294272 64 (by decide +kernel)
theorem PredecessorsAt294336 : ∀ i, 294336 ≤ i → i < 294400 → goodGap i=true := batchCheck_ok _ 294336 64 (by decide +kernel)
theorem PredecessorsAt294400 : ∀ i, 294400 ≤ i → i < 294464 → goodGap i=true := batchCheck_ok _ 294400 64 (by decide +kernel)
theorem PredecessorsAt294464 : ∀ i, 294464 ≤ i → i < 294528 → goodGap i=true := batchCheck_ok _ 294464 64 (by decide +kernel)
theorem PredecessorsAt294528 : ∀ i, 294528 ≤ i → i < 294592 → goodGap i=true := batchCheck_ok _ 294528 64 (by decide +kernel)
theorem PredecessorsAt294592 : ∀ i, 294592 ≤ i → i < 294656 → goodGap i=true := batchCheck_ok _ 294592 64 (by decide +kernel)
theorem PredecessorsAt294656 : ∀ i, 294656 ≤ i → i < 294720 → goodGap i=true := batchCheck_ok _ 294656 64 (by decide +kernel)
theorem PredecessorsAt294720 : ∀ i, 294720 ≤ i → i < 294784 → goodGap i=true := batchCheck_ok _ 294720 64 (by decide +kernel)
theorem PredecessorsAt294784 : ∀ i, 294784 ≤ i → i < 294848 → goodGap i=true := batchCheck_ok _ 294784 64 (by decide +kernel)
theorem PredecessorsAt294848 : ∀ i, 294848 ≤ i → i < 294912 → goodGap i=true := batchCheck_ok _ 294848 64 (by decide +kernel)
theorem PredecessorsAt292864To292992 : ∀ i, 292864 ≤ i → i < 292992 → goodGap i=true := check_join PredecessorsAt292864 PredecessorsAt292928
theorem PredecessorsAt292992To293120 : ∀ i, 292992 ≤ i → i < 293120 → goodGap i=true := check_join PredecessorsAt292992 PredecessorsAt293056
theorem PredecessorsAt292864To293120 : ∀ i, 292864 ≤ i → i < 293120 → goodGap i=true := check_join PredecessorsAt292864To292992 PredecessorsAt292992To293120
theorem PredecessorsAt293120To293248 : ∀ i, 293120 ≤ i → i < 293248 → goodGap i=true := check_join PredecessorsAt293120 PredecessorsAt293184
theorem PredecessorsAt293248To293376 : ∀ i, 293248 ≤ i → i < 293376 → goodGap i=true := check_join PredecessorsAt293248 PredecessorsAt293312
theorem PredecessorsAt293120To293376 : ∀ i, 293120 ≤ i → i < 293376 → goodGap i=true := check_join PredecessorsAt293120To293248 PredecessorsAt293248To293376
theorem PredecessorsAt292864To293376 : ∀ i, 292864 ≤ i → i < 293376 → goodGap i=true := check_join PredecessorsAt292864To293120 PredecessorsAt293120To293376
theorem PredecessorsAt293376To293504 : ∀ i, 293376 ≤ i → i < 293504 → goodGap i=true := check_join PredecessorsAt293376 PredecessorsAt293440
theorem PredecessorsAt293504To293632 : ∀ i, 293504 ≤ i → i < 293632 → goodGap i=true := check_join PredecessorsAt293504 PredecessorsAt293568
theorem PredecessorsAt293376To293632 : ∀ i, 293376 ≤ i → i < 293632 → goodGap i=true := check_join PredecessorsAt293376To293504 PredecessorsAt293504To293632
theorem PredecessorsAt293632To293760 : ∀ i, 293632 ≤ i → i < 293760 → goodGap i=true := check_join PredecessorsAt293632 PredecessorsAt293696
theorem PredecessorsAt293760To293888 : ∀ i, 293760 ≤ i → i < 293888 → goodGap i=true := check_join PredecessorsAt293760 PredecessorsAt293824
theorem PredecessorsAt293632To293888 : ∀ i, 293632 ≤ i → i < 293888 → goodGap i=true := check_join PredecessorsAt293632To293760 PredecessorsAt293760To293888
theorem PredecessorsAt293376To293888 : ∀ i, 293376 ≤ i → i < 293888 → goodGap i=true := check_join PredecessorsAt293376To293632 PredecessorsAt293632To293888
theorem PredecessorsAt292864To293888 : ∀ i, 292864 ≤ i → i < 293888 → goodGap i=true := check_join PredecessorsAt292864To293376 PredecessorsAt293376To293888
theorem PredecessorsAt293888To294016 : ∀ i, 293888 ≤ i → i < 294016 → goodGap i=true := check_join PredecessorsAt293888 PredecessorsAt293952
theorem PredecessorsAt294016To294144 : ∀ i, 294016 ≤ i → i < 294144 → goodGap i=true := check_join PredecessorsAt294016 PredecessorsAt294080
theorem PredecessorsAt293888To294144 : ∀ i, 293888 ≤ i → i < 294144 → goodGap i=true := check_join PredecessorsAt293888To294016 PredecessorsAt294016To294144
theorem PredecessorsAt294144To294272 : ∀ i, 294144 ≤ i → i < 294272 → goodGap i=true := check_join PredecessorsAt294144 PredecessorsAt294208
theorem PredecessorsAt294272To294400 : ∀ i, 294272 ≤ i → i < 294400 → goodGap i=true := check_join PredecessorsAt294272 PredecessorsAt294336
theorem PredecessorsAt294144To294400 : ∀ i, 294144 ≤ i → i < 294400 → goodGap i=true := check_join PredecessorsAt294144To294272 PredecessorsAt294272To294400
theorem PredecessorsAt293888To294400 : ∀ i, 293888 ≤ i → i < 294400 → goodGap i=true := check_join PredecessorsAt293888To294144 PredecessorsAt294144To294400
theorem PredecessorsAt294400To294528 : ∀ i, 294400 ≤ i → i < 294528 → goodGap i=true := check_join PredecessorsAt294400 PredecessorsAt294464
theorem PredecessorsAt294528To294656 : ∀ i, 294528 ≤ i → i < 294656 → goodGap i=true := check_join PredecessorsAt294528 PredecessorsAt294592
theorem PredecessorsAt294400To294656 : ∀ i, 294400 ≤ i → i < 294656 → goodGap i=true := check_join PredecessorsAt294400To294528 PredecessorsAt294528To294656
theorem PredecessorsAt294656To294784 : ∀ i, 294656 ≤ i → i < 294784 → goodGap i=true := check_join PredecessorsAt294656 PredecessorsAt294720
theorem PredecessorsAt294784To294912 : ∀ i, 294784 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt294784 PredecessorsAt294848
theorem PredecessorsAt294656To294912 : ∀ i, 294656 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt294656To294784 PredecessorsAt294784To294912
theorem PredecessorsAt294400To294912 : ∀ i, 294400 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt294400To294656 PredecessorsAt294656To294912
theorem PredecessorsAt293888To294912 : ∀ i, 293888 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt293888To294400 PredecessorsAt294400To294912
theorem PredecessorsAt292864To294912 : ∀ i, 292864 ≤ i → i < 294912 → goodGap i=true := check_join PredecessorsAt292864To293888 PredecessorsAt293888To294912
end FiroozCount.BaseLookups15
