import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt92160 : ∀ i, 92160 ≤ i → i < 92224 → goodGap i=true := batchCheck_ok _ 92160 64 (by decide +kernel)
theorem PredecessorsAt92224 : ∀ i, 92224 ≤ i → i < 92288 → goodGap i=true := batchCheck_ok _ 92224 64 (by decide +kernel)
theorem PredecessorsAt92288 : ∀ i, 92288 ≤ i → i < 92352 → goodGap i=true := batchCheck_ok _ 92288 64 (by decide +kernel)
theorem PredecessorsAt92352 : ∀ i, 92352 ≤ i → i < 92416 → goodGap i=true := batchCheck_ok _ 92352 64 (by decide +kernel)
theorem PredecessorsAt92416 : ∀ i, 92416 ≤ i → i < 92480 → goodGap i=true := batchCheck_ok _ 92416 64 (by decide +kernel)
theorem PredecessorsAt92480 : ∀ i, 92480 ≤ i → i < 92544 → goodGap i=true := batchCheck_ok _ 92480 64 (by decide +kernel)
theorem PredecessorsAt92544 : ∀ i, 92544 ≤ i → i < 92608 → goodGap i=true := batchCheck_ok _ 92544 64 (by decide +kernel)
theorem PredecessorsAt92608 : ∀ i, 92608 ≤ i → i < 92672 → goodGap i=true := batchCheck_ok _ 92608 64 (by decide +kernel)
theorem PredecessorsAt92672 : ∀ i, 92672 ≤ i → i < 92736 → goodGap i=true := batchCheck_ok _ 92672 64 (by decide +kernel)
theorem PredecessorsAt92736 : ∀ i, 92736 ≤ i → i < 92800 → goodGap i=true := batchCheck_ok _ 92736 64 (by decide +kernel)
theorem PredecessorsAt92800 : ∀ i, 92800 ≤ i → i < 92864 → goodGap i=true := batchCheck_ok _ 92800 64 (by decide +kernel)
theorem PredecessorsAt92864 : ∀ i, 92864 ≤ i → i < 92928 → goodGap i=true := batchCheck_ok _ 92864 64 (by decide +kernel)
theorem PredecessorsAt92928 : ∀ i, 92928 ≤ i → i < 92992 → goodGap i=true := batchCheck_ok _ 92928 64 (by decide +kernel)
theorem PredecessorsAt92992 : ∀ i, 92992 ≤ i → i < 93056 → goodGap i=true := batchCheck_ok _ 92992 64 (by decide +kernel)
theorem PredecessorsAt93056 : ∀ i, 93056 ≤ i → i < 93120 → goodGap i=true := batchCheck_ok _ 93056 64 (by decide +kernel)
theorem PredecessorsAt93120 : ∀ i, 93120 ≤ i → i < 93184 → goodGap i=true := batchCheck_ok _ 93120 64 (by decide +kernel)
theorem PredecessorsAt93184 : ∀ i, 93184 ≤ i → i < 93248 → goodGap i=true := batchCheck_ok _ 93184 64 (by decide +kernel)
theorem PredecessorsAt93248 : ∀ i, 93248 ≤ i → i < 93312 → goodGap i=true := batchCheck_ok _ 93248 64 (by decide +kernel)
theorem PredecessorsAt93312 : ∀ i, 93312 ≤ i → i < 93376 → goodGap i=true := batchCheck_ok _ 93312 64 (by decide +kernel)
theorem PredecessorsAt93376 : ∀ i, 93376 ≤ i → i < 93440 → goodGap i=true := batchCheck_ok _ 93376 64 (by decide +kernel)
theorem PredecessorsAt93440 : ∀ i, 93440 ≤ i → i < 93504 → goodGap i=true := batchCheck_ok _ 93440 64 (by decide +kernel)
theorem PredecessorsAt93504 : ∀ i, 93504 ≤ i → i < 93568 → goodGap i=true := batchCheck_ok _ 93504 64 (by decide +kernel)
theorem PredecessorsAt93568 : ∀ i, 93568 ≤ i → i < 93632 → goodGap i=true := batchCheck_ok _ 93568 64 (by decide +kernel)
theorem PredecessorsAt93632 : ∀ i, 93632 ≤ i → i < 93696 → goodGap i=true := batchCheck_ok _ 93632 64 (by decide +kernel)
theorem PredecessorsAt93696 : ∀ i, 93696 ≤ i → i < 93760 → goodGap i=true := batchCheck_ok _ 93696 64 (by decide +kernel)
theorem PredecessorsAt93760 : ∀ i, 93760 ≤ i → i < 93824 → goodGap i=true := batchCheck_ok _ 93760 64 (by decide +kernel)
theorem PredecessorsAt93824 : ∀ i, 93824 ≤ i → i < 93888 → goodGap i=true := batchCheck_ok _ 93824 64 (by decide +kernel)
theorem PredecessorsAt93888 : ∀ i, 93888 ≤ i → i < 93952 → goodGap i=true := batchCheck_ok _ 93888 64 (by decide +kernel)
theorem PredecessorsAt93952 : ∀ i, 93952 ≤ i → i < 94016 → goodGap i=true := batchCheck_ok _ 93952 64 (by decide +kernel)
theorem PredecessorsAt94016 : ∀ i, 94016 ≤ i → i < 94080 → goodGap i=true := batchCheck_ok _ 94016 64 (by decide +kernel)
theorem PredecessorsAt94080 : ∀ i, 94080 ≤ i → i < 94144 → goodGap i=true := batchCheck_ok _ 94080 64 (by decide +kernel)
theorem PredecessorsAt94144 : ∀ i, 94144 ≤ i → i < 94208 → goodGap i=true := batchCheck_ok _ 94144 64 (by decide +kernel)
theorem PredecessorsAt92160To92288 : ∀ i, 92160 ≤ i → i < 92288 → goodGap i=true := check_join PredecessorsAt92160 PredecessorsAt92224
theorem PredecessorsAt92288To92416 : ∀ i, 92288 ≤ i → i < 92416 → goodGap i=true := check_join PredecessorsAt92288 PredecessorsAt92352
theorem PredecessorsAt92160To92416 : ∀ i, 92160 ≤ i → i < 92416 → goodGap i=true := check_join PredecessorsAt92160To92288 PredecessorsAt92288To92416
theorem PredecessorsAt92416To92544 : ∀ i, 92416 ≤ i → i < 92544 → goodGap i=true := check_join PredecessorsAt92416 PredecessorsAt92480
theorem PredecessorsAt92544To92672 : ∀ i, 92544 ≤ i → i < 92672 → goodGap i=true := check_join PredecessorsAt92544 PredecessorsAt92608
theorem PredecessorsAt92416To92672 : ∀ i, 92416 ≤ i → i < 92672 → goodGap i=true := check_join PredecessorsAt92416To92544 PredecessorsAt92544To92672
theorem PredecessorsAt92160To92672 : ∀ i, 92160 ≤ i → i < 92672 → goodGap i=true := check_join PredecessorsAt92160To92416 PredecessorsAt92416To92672
theorem PredecessorsAt92672To92800 : ∀ i, 92672 ≤ i → i < 92800 → goodGap i=true := check_join PredecessorsAt92672 PredecessorsAt92736
theorem PredecessorsAt92800To92928 : ∀ i, 92800 ≤ i → i < 92928 → goodGap i=true := check_join PredecessorsAt92800 PredecessorsAt92864
theorem PredecessorsAt92672To92928 : ∀ i, 92672 ≤ i → i < 92928 → goodGap i=true := check_join PredecessorsAt92672To92800 PredecessorsAt92800To92928
theorem PredecessorsAt92928To93056 : ∀ i, 92928 ≤ i → i < 93056 → goodGap i=true := check_join PredecessorsAt92928 PredecessorsAt92992
theorem PredecessorsAt93056To93184 : ∀ i, 93056 ≤ i → i < 93184 → goodGap i=true := check_join PredecessorsAt93056 PredecessorsAt93120
theorem PredecessorsAt92928To93184 : ∀ i, 92928 ≤ i → i < 93184 → goodGap i=true := check_join PredecessorsAt92928To93056 PredecessorsAt93056To93184
theorem PredecessorsAt92672To93184 : ∀ i, 92672 ≤ i → i < 93184 → goodGap i=true := check_join PredecessorsAt92672To92928 PredecessorsAt92928To93184
theorem PredecessorsAt92160To93184 : ∀ i, 92160 ≤ i → i < 93184 → goodGap i=true := check_join PredecessorsAt92160To92672 PredecessorsAt92672To93184
theorem PredecessorsAt93184To93312 : ∀ i, 93184 ≤ i → i < 93312 → goodGap i=true := check_join PredecessorsAt93184 PredecessorsAt93248
theorem PredecessorsAt93312To93440 : ∀ i, 93312 ≤ i → i < 93440 → goodGap i=true := check_join PredecessorsAt93312 PredecessorsAt93376
theorem PredecessorsAt93184To93440 : ∀ i, 93184 ≤ i → i < 93440 → goodGap i=true := check_join PredecessorsAt93184To93312 PredecessorsAt93312To93440
theorem PredecessorsAt93440To93568 : ∀ i, 93440 ≤ i → i < 93568 → goodGap i=true := check_join PredecessorsAt93440 PredecessorsAt93504
theorem PredecessorsAt93568To93696 : ∀ i, 93568 ≤ i → i < 93696 → goodGap i=true := check_join PredecessorsAt93568 PredecessorsAt93632
theorem PredecessorsAt93440To93696 : ∀ i, 93440 ≤ i → i < 93696 → goodGap i=true := check_join PredecessorsAt93440To93568 PredecessorsAt93568To93696
theorem PredecessorsAt93184To93696 : ∀ i, 93184 ≤ i → i < 93696 → goodGap i=true := check_join PredecessorsAt93184To93440 PredecessorsAt93440To93696
theorem PredecessorsAt93696To93824 : ∀ i, 93696 ≤ i → i < 93824 → goodGap i=true := check_join PredecessorsAt93696 PredecessorsAt93760
theorem PredecessorsAt93824To93952 : ∀ i, 93824 ≤ i → i < 93952 → goodGap i=true := check_join PredecessorsAt93824 PredecessorsAt93888
theorem PredecessorsAt93696To93952 : ∀ i, 93696 ≤ i → i < 93952 → goodGap i=true := check_join PredecessorsAt93696To93824 PredecessorsAt93824To93952
theorem PredecessorsAt93952To94080 : ∀ i, 93952 ≤ i → i < 94080 → goodGap i=true := check_join PredecessorsAt93952 PredecessorsAt94016
theorem PredecessorsAt94080To94208 : ∀ i, 94080 ≤ i → i < 94208 → goodGap i=true := check_join PredecessorsAt94080 PredecessorsAt94144
theorem PredecessorsAt93952To94208 : ∀ i, 93952 ≤ i → i < 94208 → goodGap i=true := check_join PredecessorsAt93952To94080 PredecessorsAt94080To94208
theorem PredecessorsAt93696To94208 : ∀ i, 93696 ≤ i → i < 94208 → goodGap i=true := check_join PredecessorsAt93696To93952 PredecessorsAt93952To94208
theorem PredecessorsAt93184To94208 : ∀ i, 93184 ≤ i → i < 94208 → goodGap i=true := check_join PredecessorsAt93184To93696 PredecessorsAt93696To94208
theorem PredecessorsAt92160To94208 : ∀ i, 92160 ≤ i → i < 94208 → goodGap i=true := check_join PredecessorsAt92160To93184 PredecessorsAt93184To94208
end FiroozCount.BaseLookups15
