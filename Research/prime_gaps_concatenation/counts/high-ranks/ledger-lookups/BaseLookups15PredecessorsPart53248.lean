import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt53248 : ∀ i, 53248 ≤ i → i < 53312 → goodGap i=true := batchCheck_ok _ 53248 64 (by decide +kernel)
theorem PredecessorsAt53312 : ∀ i, 53312 ≤ i → i < 53376 → goodGap i=true := batchCheck_ok _ 53312 64 (by decide +kernel)
theorem PredecessorsAt53376 : ∀ i, 53376 ≤ i → i < 53440 → goodGap i=true := batchCheck_ok _ 53376 64 (by decide +kernel)
theorem PredecessorsAt53440 : ∀ i, 53440 ≤ i → i < 53504 → goodGap i=true := batchCheck_ok _ 53440 64 (by decide +kernel)
theorem PredecessorsAt53504 : ∀ i, 53504 ≤ i → i < 53568 → goodGap i=true := batchCheck_ok _ 53504 64 (by decide +kernel)
theorem PredecessorsAt53568 : ∀ i, 53568 ≤ i → i < 53632 → goodGap i=true := batchCheck_ok _ 53568 64 (by decide +kernel)
theorem PredecessorsAt53632 : ∀ i, 53632 ≤ i → i < 53696 → goodGap i=true := batchCheck_ok _ 53632 64 (by decide +kernel)
theorem PredecessorsAt53696 : ∀ i, 53696 ≤ i → i < 53760 → goodGap i=true := batchCheck_ok _ 53696 64 (by decide +kernel)
theorem PredecessorsAt53760 : ∀ i, 53760 ≤ i → i < 53824 → goodGap i=true := batchCheck_ok _ 53760 64 (by decide +kernel)
theorem PredecessorsAt53824 : ∀ i, 53824 ≤ i → i < 53888 → goodGap i=true := batchCheck_ok _ 53824 64 (by decide +kernel)
theorem PredecessorsAt53888 : ∀ i, 53888 ≤ i → i < 53952 → goodGap i=true := batchCheck_ok _ 53888 64 (by decide +kernel)
theorem PredecessorsAt53952 : ∀ i, 53952 ≤ i → i < 54016 → goodGap i=true := batchCheck_ok _ 53952 64 (by decide +kernel)
theorem PredecessorsAt54016 : ∀ i, 54016 ≤ i → i < 54080 → goodGap i=true := batchCheck_ok _ 54016 64 (by decide +kernel)
theorem PredecessorsAt54080 : ∀ i, 54080 ≤ i → i < 54144 → goodGap i=true := batchCheck_ok _ 54080 64 (by decide +kernel)
theorem PredecessorsAt54144 : ∀ i, 54144 ≤ i → i < 54208 → goodGap i=true := batchCheck_ok _ 54144 64 (by decide +kernel)
theorem PredecessorsAt54208 : ∀ i, 54208 ≤ i → i < 54272 → goodGap i=true := batchCheck_ok _ 54208 64 (by decide +kernel)
theorem PredecessorsAt54272 : ∀ i, 54272 ≤ i → i < 54336 → goodGap i=true := batchCheck_ok _ 54272 64 (by decide +kernel)
theorem PredecessorsAt54336 : ∀ i, 54336 ≤ i → i < 54400 → goodGap i=true := batchCheck_ok _ 54336 64 (by decide +kernel)
theorem PredecessorsAt54400 : ∀ i, 54400 ≤ i → i < 54464 → goodGap i=true := batchCheck_ok _ 54400 64 (by decide +kernel)
theorem PredecessorsAt54464 : ∀ i, 54464 ≤ i → i < 54528 → goodGap i=true := batchCheck_ok _ 54464 64 (by decide +kernel)
theorem PredecessorsAt54528 : ∀ i, 54528 ≤ i → i < 54592 → goodGap i=true := batchCheck_ok _ 54528 64 (by decide +kernel)
theorem PredecessorsAt54592 : ∀ i, 54592 ≤ i → i < 54656 → goodGap i=true := batchCheck_ok _ 54592 64 (by decide +kernel)
theorem PredecessorsAt54656 : ∀ i, 54656 ≤ i → i < 54720 → goodGap i=true := batchCheck_ok _ 54656 64 (by decide +kernel)
theorem PredecessorsAt54720 : ∀ i, 54720 ≤ i → i < 54784 → goodGap i=true := batchCheck_ok _ 54720 64 (by decide +kernel)
theorem PredecessorsAt54784 : ∀ i, 54784 ≤ i → i < 54848 → goodGap i=true := batchCheck_ok _ 54784 64 (by decide +kernel)
theorem PredecessorsAt54848 : ∀ i, 54848 ≤ i → i < 54912 → goodGap i=true := batchCheck_ok _ 54848 64 (by decide +kernel)
theorem PredecessorsAt54912 : ∀ i, 54912 ≤ i → i < 54976 → goodGap i=true := batchCheck_ok _ 54912 64 (by decide +kernel)
theorem PredecessorsAt54976 : ∀ i, 54976 ≤ i → i < 55040 → goodGap i=true := batchCheck_ok _ 54976 64 (by decide +kernel)
theorem PredecessorsAt55040 : ∀ i, 55040 ≤ i → i < 55104 → goodGap i=true := batchCheck_ok _ 55040 64 (by decide +kernel)
theorem PredecessorsAt55104 : ∀ i, 55104 ≤ i → i < 55168 → goodGap i=true := batchCheck_ok _ 55104 64 (by decide +kernel)
theorem PredecessorsAt55168 : ∀ i, 55168 ≤ i → i < 55232 → goodGap i=true := batchCheck_ok _ 55168 64 (by decide +kernel)
theorem PredecessorsAt55232 : ∀ i, 55232 ≤ i → i < 55296 → goodGap i=true := batchCheck_ok _ 55232 64 (by decide +kernel)
theorem PredecessorsAt53248To53376 : ∀ i, 53248 ≤ i → i < 53376 → goodGap i=true := check_join PredecessorsAt53248 PredecessorsAt53312
theorem PredecessorsAt53376To53504 : ∀ i, 53376 ≤ i → i < 53504 → goodGap i=true := check_join PredecessorsAt53376 PredecessorsAt53440
theorem PredecessorsAt53248To53504 : ∀ i, 53248 ≤ i → i < 53504 → goodGap i=true := check_join PredecessorsAt53248To53376 PredecessorsAt53376To53504
theorem PredecessorsAt53504To53632 : ∀ i, 53504 ≤ i → i < 53632 → goodGap i=true := check_join PredecessorsAt53504 PredecessorsAt53568
theorem PredecessorsAt53632To53760 : ∀ i, 53632 ≤ i → i < 53760 → goodGap i=true := check_join PredecessorsAt53632 PredecessorsAt53696
theorem PredecessorsAt53504To53760 : ∀ i, 53504 ≤ i → i < 53760 → goodGap i=true := check_join PredecessorsAt53504To53632 PredecessorsAt53632To53760
theorem PredecessorsAt53248To53760 : ∀ i, 53248 ≤ i → i < 53760 → goodGap i=true := check_join PredecessorsAt53248To53504 PredecessorsAt53504To53760
theorem PredecessorsAt53760To53888 : ∀ i, 53760 ≤ i → i < 53888 → goodGap i=true := check_join PredecessorsAt53760 PredecessorsAt53824
theorem PredecessorsAt53888To54016 : ∀ i, 53888 ≤ i → i < 54016 → goodGap i=true := check_join PredecessorsAt53888 PredecessorsAt53952
theorem PredecessorsAt53760To54016 : ∀ i, 53760 ≤ i → i < 54016 → goodGap i=true := check_join PredecessorsAt53760To53888 PredecessorsAt53888To54016
theorem PredecessorsAt54016To54144 : ∀ i, 54016 ≤ i → i < 54144 → goodGap i=true := check_join PredecessorsAt54016 PredecessorsAt54080
theorem PredecessorsAt54144To54272 : ∀ i, 54144 ≤ i → i < 54272 → goodGap i=true := check_join PredecessorsAt54144 PredecessorsAt54208
theorem PredecessorsAt54016To54272 : ∀ i, 54016 ≤ i → i < 54272 → goodGap i=true := check_join PredecessorsAt54016To54144 PredecessorsAt54144To54272
theorem PredecessorsAt53760To54272 : ∀ i, 53760 ≤ i → i < 54272 → goodGap i=true := check_join PredecessorsAt53760To54016 PredecessorsAt54016To54272
theorem PredecessorsAt53248To54272 : ∀ i, 53248 ≤ i → i < 54272 → goodGap i=true := check_join PredecessorsAt53248To53760 PredecessorsAt53760To54272
theorem PredecessorsAt54272To54400 : ∀ i, 54272 ≤ i → i < 54400 → goodGap i=true := check_join PredecessorsAt54272 PredecessorsAt54336
theorem PredecessorsAt54400To54528 : ∀ i, 54400 ≤ i → i < 54528 → goodGap i=true := check_join PredecessorsAt54400 PredecessorsAt54464
theorem PredecessorsAt54272To54528 : ∀ i, 54272 ≤ i → i < 54528 → goodGap i=true := check_join PredecessorsAt54272To54400 PredecessorsAt54400To54528
theorem PredecessorsAt54528To54656 : ∀ i, 54528 ≤ i → i < 54656 → goodGap i=true := check_join PredecessorsAt54528 PredecessorsAt54592
theorem PredecessorsAt54656To54784 : ∀ i, 54656 ≤ i → i < 54784 → goodGap i=true := check_join PredecessorsAt54656 PredecessorsAt54720
theorem PredecessorsAt54528To54784 : ∀ i, 54528 ≤ i → i < 54784 → goodGap i=true := check_join PredecessorsAt54528To54656 PredecessorsAt54656To54784
theorem PredecessorsAt54272To54784 : ∀ i, 54272 ≤ i → i < 54784 → goodGap i=true := check_join PredecessorsAt54272To54528 PredecessorsAt54528To54784
theorem PredecessorsAt54784To54912 : ∀ i, 54784 ≤ i → i < 54912 → goodGap i=true := check_join PredecessorsAt54784 PredecessorsAt54848
theorem PredecessorsAt54912To55040 : ∀ i, 54912 ≤ i → i < 55040 → goodGap i=true := check_join PredecessorsAt54912 PredecessorsAt54976
theorem PredecessorsAt54784To55040 : ∀ i, 54784 ≤ i → i < 55040 → goodGap i=true := check_join PredecessorsAt54784To54912 PredecessorsAt54912To55040
theorem PredecessorsAt55040To55168 : ∀ i, 55040 ≤ i → i < 55168 → goodGap i=true := check_join PredecessorsAt55040 PredecessorsAt55104
theorem PredecessorsAt55168To55296 : ∀ i, 55168 ≤ i → i < 55296 → goodGap i=true := check_join PredecessorsAt55168 PredecessorsAt55232
theorem PredecessorsAt55040To55296 : ∀ i, 55040 ≤ i → i < 55296 → goodGap i=true := check_join PredecessorsAt55040To55168 PredecessorsAt55168To55296
theorem PredecessorsAt54784To55296 : ∀ i, 54784 ≤ i → i < 55296 → goodGap i=true := check_join PredecessorsAt54784To55040 PredecessorsAt55040To55296
theorem PredecessorsAt54272To55296 : ∀ i, 54272 ≤ i → i < 55296 → goodGap i=true := check_join PredecessorsAt54272To54784 PredecessorsAt54784To55296
theorem PredecessorsAt53248To55296 : ∀ i, 53248 ≤ i → i < 55296 → goodGap i=true := check_join PredecessorsAt53248To54272 PredecessorsAt54272To55296
end FiroozCount.BaseLookups15
