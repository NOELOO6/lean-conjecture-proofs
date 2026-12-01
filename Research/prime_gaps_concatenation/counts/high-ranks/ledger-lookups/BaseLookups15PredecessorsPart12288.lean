import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt12288 : ∀ i, 12288 ≤ i → i < 12352 → goodGap i=true := batchCheck_ok _ 12288 64 (by decide +kernel)
theorem PredecessorsAt12352 : ∀ i, 12352 ≤ i → i < 12416 → goodGap i=true := batchCheck_ok _ 12352 64 (by decide +kernel)
theorem PredecessorsAt12416 : ∀ i, 12416 ≤ i → i < 12480 → goodGap i=true := batchCheck_ok _ 12416 64 (by decide +kernel)
theorem PredecessorsAt12480 : ∀ i, 12480 ≤ i → i < 12544 → goodGap i=true := batchCheck_ok _ 12480 64 (by decide +kernel)
theorem PredecessorsAt12544 : ∀ i, 12544 ≤ i → i < 12608 → goodGap i=true := batchCheck_ok _ 12544 64 (by decide +kernel)
theorem PredecessorsAt12608 : ∀ i, 12608 ≤ i → i < 12672 → goodGap i=true := batchCheck_ok _ 12608 64 (by decide +kernel)
theorem PredecessorsAt12672 : ∀ i, 12672 ≤ i → i < 12736 → goodGap i=true := batchCheck_ok _ 12672 64 (by decide +kernel)
theorem PredecessorsAt12736 : ∀ i, 12736 ≤ i → i < 12800 → goodGap i=true := batchCheck_ok _ 12736 64 (by decide +kernel)
theorem PredecessorsAt12800 : ∀ i, 12800 ≤ i → i < 12864 → goodGap i=true := batchCheck_ok _ 12800 64 (by decide +kernel)
theorem PredecessorsAt12864 : ∀ i, 12864 ≤ i → i < 12928 → goodGap i=true := batchCheck_ok _ 12864 64 (by decide +kernel)
theorem PredecessorsAt12928 : ∀ i, 12928 ≤ i → i < 12992 → goodGap i=true := batchCheck_ok _ 12928 64 (by decide +kernel)
theorem PredecessorsAt12992 : ∀ i, 12992 ≤ i → i < 13056 → goodGap i=true := batchCheck_ok _ 12992 64 (by decide +kernel)
theorem PredecessorsAt13056 : ∀ i, 13056 ≤ i → i < 13120 → goodGap i=true := batchCheck_ok _ 13056 64 (by decide +kernel)
theorem PredecessorsAt13120 : ∀ i, 13120 ≤ i → i < 13184 → goodGap i=true := batchCheck_ok _ 13120 64 (by decide +kernel)
theorem PredecessorsAt13184 : ∀ i, 13184 ≤ i → i < 13248 → goodGap i=true := batchCheck_ok _ 13184 64 (by decide +kernel)
theorem PredecessorsAt13248 : ∀ i, 13248 ≤ i → i < 13312 → goodGap i=true := batchCheck_ok _ 13248 64 (by decide +kernel)
theorem PredecessorsAt13312 : ∀ i, 13312 ≤ i → i < 13376 → goodGap i=true := batchCheck_ok _ 13312 64 (by decide +kernel)
theorem PredecessorsAt13376 : ∀ i, 13376 ≤ i → i < 13440 → goodGap i=true := batchCheck_ok _ 13376 64 (by decide +kernel)
theorem PredecessorsAt13440 : ∀ i, 13440 ≤ i → i < 13504 → goodGap i=true := batchCheck_ok _ 13440 64 (by decide +kernel)
theorem PredecessorsAt13504 : ∀ i, 13504 ≤ i → i < 13568 → goodGap i=true := batchCheck_ok _ 13504 64 (by decide +kernel)
theorem PredecessorsAt13568 : ∀ i, 13568 ≤ i → i < 13632 → goodGap i=true := batchCheck_ok _ 13568 64 (by decide +kernel)
theorem PredecessorsAt13632 : ∀ i, 13632 ≤ i → i < 13696 → goodGap i=true := batchCheck_ok _ 13632 64 (by decide +kernel)
theorem PredecessorsAt13696 : ∀ i, 13696 ≤ i → i < 13760 → goodGap i=true := batchCheck_ok _ 13696 64 (by decide +kernel)
theorem PredecessorsAt13760 : ∀ i, 13760 ≤ i → i < 13824 → goodGap i=true := batchCheck_ok _ 13760 64 (by decide +kernel)
theorem PredecessorsAt13824 : ∀ i, 13824 ≤ i → i < 13888 → goodGap i=true := batchCheck_ok _ 13824 64 (by decide +kernel)
theorem PredecessorsAt13888 : ∀ i, 13888 ≤ i → i < 13952 → goodGap i=true := batchCheck_ok _ 13888 64 (by decide +kernel)
theorem PredecessorsAt13952 : ∀ i, 13952 ≤ i → i < 14016 → goodGap i=true := batchCheck_ok _ 13952 64 (by decide +kernel)
theorem PredecessorsAt14016 : ∀ i, 14016 ≤ i → i < 14080 → goodGap i=true := batchCheck_ok _ 14016 64 (by decide +kernel)
theorem PredecessorsAt14080 : ∀ i, 14080 ≤ i → i < 14144 → goodGap i=true := batchCheck_ok _ 14080 64 (by decide +kernel)
theorem PredecessorsAt14144 : ∀ i, 14144 ≤ i → i < 14208 → goodGap i=true := batchCheck_ok _ 14144 64 (by decide +kernel)
theorem PredecessorsAt14208 : ∀ i, 14208 ≤ i → i < 14272 → goodGap i=true := batchCheck_ok _ 14208 64 (by decide +kernel)
theorem PredecessorsAt14272 : ∀ i, 14272 ≤ i → i < 14336 → goodGap i=true := batchCheck_ok _ 14272 64 (by decide +kernel)
theorem PredecessorsAt12288To12416 : ∀ i, 12288 ≤ i → i < 12416 → goodGap i=true := check_join PredecessorsAt12288 PredecessorsAt12352
theorem PredecessorsAt12416To12544 : ∀ i, 12416 ≤ i → i < 12544 → goodGap i=true := check_join PredecessorsAt12416 PredecessorsAt12480
theorem PredecessorsAt12288To12544 : ∀ i, 12288 ≤ i → i < 12544 → goodGap i=true := check_join PredecessorsAt12288To12416 PredecessorsAt12416To12544
theorem PredecessorsAt12544To12672 : ∀ i, 12544 ≤ i → i < 12672 → goodGap i=true := check_join PredecessorsAt12544 PredecessorsAt12608
theorem PredecessorsAt12672To12800 : ∀ i, 12672 ≤ i → i < 12800 → goodGap i=true := check_join PredecessorsAt12672 PredecessorsAt12736
theorem PredecessorsAt12544To12800 : ∀ i, 12544 ≤ i → i < 12800 → goodGap i=true := check_join PredecessorsAt12544To12672 PredecessorsAt12672To12800
theorem PredecessorsAt12288To12800 : ∀ i, 12288 ≤ i → i < 12800 → goodGap i=true := check_join PredecessorsAt12288To12544 PredecessorsAt12544To12800
theorem PredecessorsAt12800To12928 : ∀ i, 12800 ≤ i → i < 12928 → goodGap i=true := check_join PredecessorsAt12800 PredecessorsAt12864
theorem PredecessorsAt12928To13056 : ∀ i, 12928 ≤ i → i < 13056 → goodGap i=true := check_join PredecessorsAt12928 PredecessorsAt12992
theorem PredecessorsAt12800To13056 : ∀ i, 12800 ≤ i → i < 13056 → goodGap i=true := check_join PredecessorsAt12800To12928 PredecessorsAt12928To13056
theorem PredecessorsAt13056To13184 : ∀ i, 13056 ≤ i → i < 13184 → goodGap i=true := check_join PredecessorsAt13056 PredecessorsAt13120
theorem PredecessorsAt13184To13312 : ∀ i, 13184 ≤ i → i < 13312 → goodGap i=true := check_join PredecessorsAt13184 PredecessorsAt13248
theorem PredecessorsAt13056To13312 : ∀ i, 13056 ≤ i → i < 13312 → goodGap i=true := check_join PredecessorsAt13056To13184 PredecessorsAt13184To13312
theorem PredecessorsAt12800To13312 : ∀ i, 12800 ≤ i → i < 13312 → goodGap i=true := check_join PredecessorsAt12800To13056 PredecessorsAt13056To13312
theorem PredecessorsAt12288To13312 : ∀ i, 12288 ≤ i → i < 13312 → goodGap i=true := check_join PredecessorsAt12288To12800 PredecessorsAt12800To13312
theorem PredecessorsAt13312To13440 : ∀ i, 13312 ≤ i → i < 13440 → goodGap i=true := check_join PredecessorsAt13312 PredecessorsAt13376
theorem PredecessorsAt13440To13568 : ∀ i, 13440 ≤ i → i < 13568 → goodGap i=true := check_join PredecessorsAt13440 PredecessorsAt13504
theorem PredecessorsAt13312To13568 : ∀ i, 13312 ≤ i → i < 13568 → goodGap i=true := check_join PredecessorsAt13312To13440 PredecessorsAt13440To13568
theorem PredecessorsAt13568To13696 : ∀ i, 13568 ≤ i → i < 13696 → goodGap i=true := check_join PredecessorsAt13568 PredecessorsAt13632
theorem PredecessorsAt13696To13824 : ∀ i, 13696 ≤ i → i < 13824 → goodGap i=true := check_join PredecessorsAt13696 PredecessorsAt13760
theorem PredecessorsAt13568To13824 : ∀ i, 13568 ≤ i → i < 13824 → goodGap i=true := check_join PredecessorsAt13568To13696 PredecessorsAt13696To13824
theorem PredecessorsAt13312To13824 : ∀ i, 13312 ≤ i → i < 13824 → goodGap i=true := check_join PredecessorsAt13312To13568 PredecessorsAt13568To13824
theorem PredecessorsAt13824To13952 : ∀ i, 13824 ≤ i → i < 13952 → goodGap i=true := check_join PredecessorsAt13824 PredecessorsAt13888
theorem PredecessorsAt13952To14080 : ∀ i, 13952 ≤ i → i < 14080 → goodGap i=true := check_join PredecessorsAt13952 PredecessorsAt14016
theorem PredecessorsAt13824To14080 : ∀ i, 13824 ≤ i → i < 14080 → goodGap i=true := check_join PredecessorsAt13824To13952 PredecessorsAt13952To14080
theorem PredecessorsAt14080To14208 : ∀ i, 14080 ≤ i → i < 14208 → goodGap i=true := check_join PredecessorsAt14080 PredecessorsAt14144
theorem PredecessorsAt14208To14336 : ∀ i, 14208 ≤ i → i < 14336 → goodGap i=true := check_join PredecessorsAt14208 PredecessorsAt14272
theorem PredecessorsAt14080To14336 : ∀ i, 14080 ≤ i → i < 14336 → goodGap i=true := check_join PredecessorsAt14080To14208 PredecessorsAt14208To14336
theorem PredecessorsAt13824To14336 : ∀ i, 13824 ≤ i → i < 14336 → goodGap i=true := check_join PredecessorsAt13824To14080 PredecessorsAt14080To14336
theorem PredecessorsAt13312To14336 : ∀ i, 13312 ≤ i → i < 14336 → goodGap i=true := check_join PredecessorsAt13312To13824 PredecessorsAt13824To14336
theorem PredecessorsAt12288To14336 : ∀ i, 12288 ≤ i → i < 14336 → goodGap i=true := check_join PredecessorsAt12288To13312 PredecessorsAt13312To14336
end FiroozCount.BaseLookups15
