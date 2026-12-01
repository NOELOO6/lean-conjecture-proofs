import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt28672 : ∀ i, 28672 ≤ i → i < 28736 → goodGap i=true := batchCheck_ok _ 28672 64 (by decide +kernel)
theorem PredecessorsAt28736 : ∀ i, 28736 ≤ i → i < 28800 → goodGap i=true := batchCheck_ok _ 28736 64 (by decide +kernel)
theorem PredecessorsAt28800 : ∀ i, 28800 ≤ i → i < 28864 → goodGap i=true := batchCheck_ok _ 28800 64 (by decide +kernel)
theorem PredecessorsAt28864 : ∀ i, 28864 ≤ i → i < 28928 → goodGap i=true := batchCheck_ok _ 28864 64 (by decide +kernel)
theorem PredecessorsAt28928 : ∀ i, 28928 ≤ i → i < 28992 → goodGap i=true := batchCheck_ok _ 28928 64 (by decide +kernel)
theorem PredecessorsAt28992 : ∀ i, 28992 ≤ i → i < 29056 → goodGap i=true := batchCheck_ok _ 28992 64 (by decide +kernel)
theorem PredecessorsAt29056 : ∀ i, 29056 ≤ i → i < 29120 → goodGap i=true := batchCheck_ok _ 29056 64 (by decide +kernel)
theorem PredecessorsAt29120 : ∀ i, 29120 ≤ i → i < 29184 → goodGap i=true := batchCheck_ok _ 29120 64 (by decide +kernel)
theorem PredecessorsAt29184 : ∀ i, 29184 ≤ i → i < 29248 → goodGap i=true := batchCheck_ok _ 29184 64 (by decide +kernel)
theorem PredecessorsAt29248 : ∀ i, 29248 ≤ i → i < 29312 → goodGap i=true := batchCheck_ok _ 29248 64 (by decide +kernel)
theorem PredecessorsAt29312 : ∀ i, 29312 ≤ i → i < 29376 → goodGap i=true := batchCheck_ok _ 29312 64 (by decide +kernel)
theorem PredecessorsAt29376 : ∀ i, 29376 ≤ i → i < 29440 → goodGap i=true := batchCheck_ok _ 29376 64 (by decide +kernel)
theorem PredecessorsAt29440 : ∀ i, 29440 ≤ i → i < 29504 → goodGap i=true := batchCheck_ok _ 29440 64 (by decide +kernel)
theorem PredecessorsAt29504 : ∀ i, 29504 ≤ i → i < 29568 → goodGap i=true := batchCheck_ok _ 29504 64 (by decide +kernel)
theorem PredecessorsAt29568 : ∀ i, 29568 ≤ i → i < 29632 → goodGap i=true := batchCheck_ok _ 29568 64 (by decide +kernel)
theorem PredecessorsAt29632 : ∀ i, 29632 ≤ i → i < 29696 → goodGap i=true := batchCheck_ok _ 29632 64 (by decide +kernel)
theorem PredecessorsAt29696 : ∀ i, 29696 ≤ i → i < 29760 → goodGap i=true := batchCheck_ok _ 29696 64 (by decide +kernel)
theorem PredecessorsAt29760 : ∀ i, 29760 ≤ i → i < 29824 → goodGap i=true := batchCheck_ok _ 29760 64 (by decide +kernel)
theorem PredecessorsAt29824 : ∀ i, 29824 ≤ i → i < 29888 → goodGap i=true := batchCheck_ok _ 29824 64 (by decide +kernel)
theorem PredecessorsAt29888 : ∀ i, 29888 ≤ i → i < 29952 → goodGap i=true := batchCheck_ok _ 29888 64 (by decide +kernel)
theorem PredecessorsAt29952 : ∀ i, 29952 ≤ i → i < 30016 → goodGap i=true := batchCheck_ok _ 29952 64 (by decide +kernel)
theorem PredecessorsAt30016 : ∀ i, 30016 ≤ i → i < 30080 → goodGap i=true := batchCheck_ok _ 30016 64 (by decide +kernel)
theorem PredecessorsAt30080 : ∀ i, 30080 ≤ i → i < 30144 → goodGap i=true := batchCheck_ok _ 30080 64 (by decide +kernel)
theorem PredecessorsAt30144 : ∀ i, 30144 ≤ i → i < 30208 → goodGap i=true := batchCheck_ok _ 30144 64 (by decide +kernel)
theorem PredecessorsAt30208 : ∀ i, 30208 ≤ i → i < 30272 → goodGap i=true := batchCheck_ok _ 30208 64 (by decide +kernel)
theorem PredecessorsAt30272 : ∀ i, 30272 ≤ i → i < 30336 → goodGap i=true := batchCheck_ok _ 30272 64 (by decide +kernel)
theorem PredecessorsAt30336 : ∀ i, 30336 ≤ i → i < 30400 → goodGap i=true := batchCheck_ok _ 30336 64 (by decide +kernel)
theorem PredecessorsAt30400 : ∀ i, 30400 ≤ i → i < 30464 → goodGap i=true := batchCheck_ok _ 30400 64 (by decide +kernel)
theorem PredecessorsAt30464 : ∀ i, 30464 ≤ i → i < 30528 → goodGap i=true := batchCheck_ok _ 30464 64 (by decide +kernel)
theorem PredecessorsAt30528 : ∀ i, 30528 ≤ i → i < 30592 → goodGap i=true := batchCheck_ok _ 30528 64 (by decide +kernel)
theorem PredecessorsAt30592 : ∀ i, 30592 ≤ i → i < 30656 → goodGap i=true := batchCheck_ok _ 30592 64 (by decide +kernel)
theorem PredecessorsAt30656 : ∀ i, 30656 ≤ i → i < 30720 → goodGap i=true := batchCheck_ok _ 30656 64 (by decide +kernel)
theorem PredecessorsAt28672To28800 : ∀ i, 28672 ≤ i → i < 28800 → goodGap i=true := check_join PredecessorsAt28672 PredecessorsAt28736
theorem PredecessorsAt28800To28928 : ∀ i, 28800 ≤ i → i < 28928 → goodGap i=true := check_join PredecessorsAt28800 PredecessorsAt28864
theorem PredecessorsAt28672To28928 : ∀ i, 28672 ≤ i → i < 28928 → goodGap i=true := check_join PredecessorsAt28672To28800 PredecessorsAt28800To28928
theorem PredecessorsAt28928To29056 : ∀ i, 28928 ≤ i → i < 29056 → goodGap i=true := check_join PredecessorsAt28928 PredecessorsAt28992
theorem PredecessorsAt29056To29184 : ∀ i, 29056 ≤ i → i < 29184 → goodGap i=true := check_join PredecessorsAt29056 PredecessorsAt29120
theorem PredecessorsAt28928To29184 : ∀ i, 28928 ≤ i → i < 29184 → goodGap i=true := check_join PredecessorsAt28928To29056 PredecessorsAt29056To29184
theorem PredecessorsAt28672To29184 : ∀ i, 28672 ≤ i → i < 29184 → goodGap i=true := check_join PredecessorsAt28672To28928 PredecessorsAt28928To29184
theorem PredecessorsAt29184To29312 : ∀ i, 29184 ≤ i → i < 29312 → goodGap i=true := check_join PredecessorsAt29184 PredecessorsAt29248
theorem PredecessorsAt29312To29440 : ∀ i, 29312 ≤ i → i < 29440 → goodGap i=true := check_join PredecessorsAt29312 PredecessorsAt29376
theorem PredecessorsAt29184To29440 : ∀ i, 29184 ≤ i → i < 29440 → goodGap i=true := check_join PredecessorsAt29184To29312 PredecessorsAt29312To29440
theorem PredecessorsAt29440To29568 : ∀ i, 29440 ≤ i → i < 29568 → goodGap i=true := check_join PredecessorsAt29440 PredecessorsAt29504
theorem PredecessorsAt29568To29696 : ∀ i, 29568 ≤ i → i < 29696 → goodGap i=true := check_join PredecessorsAt29568 PredecessorsAt29632
theorem PredecessorsAt29440To29696 : ∀ i, 29440 ≤ i → i < 29696 → goodGap i=true := check_join PredecessorsAt29440To29568 PredecessorsAt29568To29696
theorem PredecessorsAt29184To29696 : ∀ i, 29184 ≤ i → i < 29696 → goodGap i=true := check_join PredecessorsAt29184To29440 PredecessorsAt29440To29696
theorem PredecessorsAt28672To29696 : ∀ i, 28672 ≤ i → i < 29696 → goodGap i=true := check_join PredecessorsAt28672To29184 PredecessorsAt29184To29696
theorem PredecessorsAt29696To29824 : ∀ i, 29696 ≤ i → i < 29824 → goodGap i=true := check_join PredecessorsAt29696 PredecessorsAt29760
theorem PredecessorsAt29824To29952 : ∀ i, 29824 ≤ i → i < 29952 → goodGap i=true := check_join PredecessorsAt29824 PredecessorsAt29888
theorem PredecessorsAt29696To29952 : ∀ i, 29696 ≤ i → i < 29952 → goodGap i=true := check_join PredecessorsAt29696To29824 PredecessorsAt29824To29952
theorem PredecessorsAt29952To30080 : ∀ i, 29952 ≤ i → i < 30080 → goodGap i=true := check_join PredecessorsAt29952 PredecessorsAt30016
theorem PredecessorsAt30080To30208 : ∀ i, 30080 ≤ i → i < 30208 → goodGap i=true := check_join PredecessorsAt30080 PredecessorsAt30144
theorem PredecessorsAt29952To30208 : ∀ i, 29952 ≤ i → i < 30208 → goodGap i=true := check_join PredecessorsAt29952To30080 PredecessorsAt30080To30208
theorem PredecessorsAt29696To30208 : ∀ i, 29696 ≤ i → i < 30208 → goodGap i=true := check_join PredecessorsAt29696To29952 PredecessorsAt29952To30208
theorem PredecessorsAt30208To30336 : ∀ i, 30208 ≤ i → i < 30336 → goodGap i=true := check_join PredecessorsAt30208 PredecessorsAt30272
theorem PredecessorsAt30336To30464 : ∀ i, 30336 ≤ i → i < 30464 → goodGap i=true := check_join PredecessorsAt30336 PredecessorsAt30400
theorem PredecessorsAt30208To30464 : ∀ i, 30208 ≤ i → i < 30464 → goodGap i=true := check_join PredecessorsAt30208To30336 PredecessorsAt30336To30464
theorem PredecessorsAt30464To30592 : ∀ i, 30464 ≤ i → i < 30592 → goodGap i=true := check_join PredecessorsAt30464 PredecessorsAt30528
theorem PredecessorsAt30592To30720 : ∀ i, 30592 ≤ i → i < 30720 → goodGap i=true := check_join PredecessorsAt30592 PredecessorsAt30656
theorem PredecessorsAt30464To30720 : ∀ i, 30464 ≤ i → i < 30720 → goodGap i=true := check_join PredecessorsAt30464To30592 PredecessorsAt30592To30720
theorem PredecessorsAt30208To30720 : ∀ i, 30208 ≤ i → i < 30720 → goodGap i=true := check_join PredecessorsAt30208To30464 PredecessorsAt30464To30720
theorem PredecessorsAt29696To30720 : ∀ i, 29696 ≤ i → i < 30720 → goodGap i=true := check_join PredecessorsAt29696To30208 PredecessorsAt30208To30720
theorem PredecessorsAt28672To30720 : ∀ i, 28672 ≤ i → i < 30720 → goodGap i=true := check_join PredecessorsAt28672To29696 PredecessorsAt29696To30720
end FiroozCount.BaseLookups15
