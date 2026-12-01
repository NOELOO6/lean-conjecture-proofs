import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt83968 : ∀ i, 83968 ≤ i → i < 84032 → goodGap i=true := batchCheck_ok _ 83968 64 (by decide +kernel)
theorem PredecessorsAt84032 : ∀ i, 84032 ≤ i → i < 84096 → goodGap i=true := batchCheck_ok _ 84032 64 (by decide +kernel)
theorem PredecessorsAt84096 : ∀ i, 84096 ≤ i → i < 84160 → goodGap i=true := batchCheck_ok _ 84096 64 (by decide +kernel)
theorem PredecessorsAt84160 : ∀ i, 84160 ≤ i → i < 84224 → goodGap i=true := batchCheck_ok _ 84160 64 (by decide +kernel)
theorem PredecessorsAt84224 : ∀ i, 84224 ≤ i → i < 84288 → goodGap i=true := batchCheck_ok _ 84224 64 (by decide +kernel)
theorem PredecessorsAt84288 : ∀ i, 84288 ≤ i → i < 84352 → goodGap i=true := batchCheck_ok _ 84288 64 (by decide +kernel)
theorem PredecessorsAt84352 : ∀ i, 84352 ≤ i → i < 84416 → goodGap i=true := batchCheck_ok _ 84352 64 (by decide +kernel)
theorem PredecessorsAt84416 : ∀ i, 84416 ≤ i → i < 84480 → goodGap i=true := batchCheck_ok _ 84416 64 (by decide +kernel)
theorem PredecessorsAt84480 : ∀ i, 84480 ≤ i → i < 84544 → goodGap i=true := batchCheck_ok _ 84480 64 (by decide +kernel)
theorem PredecessorsAt84544 : ∀ i, 84544 ≤ i → i < 84608 → goodGap i=true := batchCheck_ok _ 84544 64 (by decide +kernel)
theorem PredecessorsAt84608 : ∀ i, 84608 ≤ i → i < 84672 → goodGap i=true := batchCheck_ok _ 84608 64 (by decide +kernel)
theorem PredecessorsAt84672 : ∀ i, 84672 ≤ i → i < 84736 → goodGap i=true := batchCheck_ok _ 84672 64 (by decide +kernel)
theorem PredecessorsAt84736 : ∀ i, 84736 ≤ i → i < 84800 → goodGap i=true := batchCheck_ok _ 84736 64 (by decide +kernel)
theorem PredecessorsAt84800 : ∀ i, 84800 ≤ i → i < 84864 → goodGap i=true := batchCheck_ok _ 84800 64 (by decide +kernel)
theorem PredecessorsAt84864 : ∀ i, 84864 ≤ i → i < 84928 → goodGap i=true := batchCheck_ok _ 84864 64 (by decide +kernel)
theorem PredecessorsAt84928 : ∀ i, 84928 ≤ i → i < 84992 → goodGap i=true := batchCheck_ok _ 84928 64 (by decide +kernel)
theorem PredecessorsAt84992 : ∀ i, 84992 ≤ i → i < 85056 → goodGap i=true := batchCheck_ok _ 84992 64 (by decide +kernel)
theorem PredecessorsAt85056 : ∀ i, 85056 ≤ i → i < 85120 → goodGap i=true := batchCheck_ok _ 85056 64 (by decide +kernel)
theorem PredecessorsAt85120 : ∀ i, 85120 ≤ i → i < 85184 → goodGap i=true := batchCheck_ok _ 85120 64 (by decide +kernel)
theorem PredecessorsAt85184 : ∀ i, 85184 ≤ i → i < 85248 → goodGap i=true := batchCheck_ok _ 85184 64 (by decide +kernel)
theorem PredecessorsAt85248 : ∀ i, 85248 ≤ i → i < 85312 → goodGap i=true := batchCheck_ok _ 85248 64 (by decide +kernel)
theorem PredecessorsAt85312 : ∀ i, 85312 ≤ i → i < 85376 → goodGap i=true := batchCheck_ok _ 85312 64 (by decide +kernel)
theorem PredecessorsAt85376 : ∀ i, 85376 ≤ i → i < 85440 → goodGap i=true := batchCheck_ok _ 85376 64 (by decide +kernel)
theorem PredecessorsAt85440 : ∀ i, 85440 ≤ i → i < 85504 → goodGap i=true := batchCheck_ok _ 85440 64 (by decide +kernel)
theorem PredecessorsAt85504 : ∀ i, 85504 ≤ i → i < 85568 → goodGap i=true := batchCheck_ok _ 85504 64 (by decide +kernel)
theorem PredecessorsAt85568 : ∀ i, 85568 ≤ i → i < 85632 → goodGap i=true := batchCheck_ok _ 85568 64 (by decide +kernel)
theorem PredecessorsAt85632 : ∀ i, 85632 ≤ i → i < 85696 → goodGap i=true := batchCheck_ok _ 85632 64 (by decide +kernel)
theorem PredecessorsAt85696 : ∀ i, 85696 ≤ i → i < 85760 → goodGap i=true := batchCheck_ok _ 85696 64 (by decide +kernel)
theorem PredecessorsAt85760 : ∀ i, 85760 ≤ i → i < 85824 → goodGap i=true := batchCheck_ok _ 85760 64 (by decide +kernel)
theorem PredecessorsAt85824 : ∀ i, 85824 ≤ i → i < 85888 → goodGap i=true := batchCheck_ok _ 85824 64 (by decide +kernel)
theorem PredecessorsAt85888 : ∀ i, 85888 ≤ i → i < 85952 → goodGap i=true := batchCheck_ok _ 85888 64 (by decide +kernel)
theorem PredecessorsAt85952 : ∀ i, 85952 ≤ i → i < 86016 → goodGap i=true := batchCheck_ok _ 85952 64 (by decide +kernel)
theorem PredecessorsAt83968To84096 : ∀ i, 83968 ≤ i → i < 84096 → goodGap i=true := check_join PredecessorsAt83968 PredecessorsAt84032
theorem PredecessorsAt84096To84224 : ∀ i, 84096 ≤ i → i < 84224 → goodGap i=true := check_join PredecessorsAt84096 PredecessorsAt84160
theorem PredecessorsAt83968To84224 : ∀ i, 83968 ≤ i → i < 84224 → goodGap i=true := check_join PredecessorsAt83968To84096 PredecessorsAt84096To84224
theorem PredecessorsAt84224To84352 : ∀ i, 84224 ≤ i → i < 84352 → goodGap i=true := check_join PredecessorsAt84224 PredecessorsAt84288
theorem PredecessorsAt84352To84480 : ∀ i, 84352 ≤ i → i < 84480 → goodGap i=true := check_join PredecessorsAt84352 PredecessorsAt84416
theorem PredecessorsAt84224To84480 : ∀ i, 84224 ≤ i → i < 84480 → goodGap i=true := check_join PredecessorsAt84224To84352 PredecessorsAt84352To84480
theorem PredecessorsAt83968To84480 : ∀ i, 83968 ≤ i → i < 84480 → goodGap i=true := check_join PredecessorsAt83968To84224 PredecessorsAt84224To84480
theorem PredecessorsAt84480To84608 : ∀ i, 84480 ≤ i → i < 84608 → goodGap i=true := check_join PredecessorsAt84480 PredecessorsAt84544
theorem PredecessorsAt84608To84736 : ∀ i, 84608 ≤ i → i < 84736 → goodGap i=true := check_join PredecessorsAt84608 PredecessorsAt84672
theorem PredecessorsAt84480To84736 : ∀ i, 84480 ≤ i → i < 84736 → goodGap i=true := check_join PredecessorsAt84480To84608 PredecessorsAt84608To84736
theorem PredecessorsAt84736To84864 : ∀ i, 84736 ≤ i → i < 84864 → goodGap i=true := check_join PredecessorsAt84736 PredecessorsAt84800
theorem PredecessorsAt84864To84992 : ∀ i, 84864 ≤ i → i < 84992 → goodGap i=true := check_join PredecessorsAt84864 PredecessorsAt84928
theorem PredecessorsAt84736To84992 : ∀ i, 84736 ≤ i → i < 84992 → goodGap i=true := check_join PredecessorsAt84736To84864 PredecessorsAt84864To84992
theorem PredecessorsAt84480To84992 : ∀ i, 84480 ≤ i → i < 84992 → goodGap i=true := check_join PredecessorsAt84480To84736 PredecessorsAt84736To84992
theorem PredecessorsAt83968To84992 : ∀ i, 83968 ≤ i → i < 84992 → goodGap i=true := check_join PredecessorsAt83968To84480 PredecessorsAt84480To84992
theorem PredecessorsAt84992To85120 : ∀ i, 84992 ≤ i → i < 85120 → goodGap i=true := check_join PredecessorsAt84992 PredecessorsAt85056
theorem PredecessorsAt85120To85248 : ∀ i, 85120 ≤ i → i < 85248 → goodGap i=true := check_join PredecessorsAt85120 PredecessorsAt85184
theorem PredecessorsAt84992To85248 : ∀ i, 84992 ≤ i → i < 85248 → goodGap i=true := check_join PredecessorsAt84992To85120 PredecessorsAt85120To85248
theorem PredecessorsAt85248To85376 : ∀ i, 85248 ≤ i → i < 85376 → goodGap i=true := check_join PredecessorsAt85248 PredecessorsAt85312
theorem PredecessorsAt85376To85504 : ∀ i, 85376 ≤ i → i < 85504 → goodGap i=true := check_join PredecessorsAt85376 PredecessorsAt85440
theorem PredecessorsAt85248To85504 : ∀ i, 85248 ≤ i → i < 85504 → goodGap i=true := check_join PredecessorsAt85248To85376 PredecessorsAt85376To85504
theorem PredecessorsAt84992To85504 : ∀ i, 84992 ≤ i → i < 85504 → goodGap i=true := check_join PredecessorsAt84992To85248 PredecessorsAt85248To85504
theorem PredecessorsAt85504To85632 : ∀ i, 85504 ≤ i → i < 85632 → goodGap i=true := check_join PredecessorsAt85504 PredecessorsAt85568
theorem PredecessorsAt85632To85760 : ∀ i, 85632 ≤ i → i < 85760 → goodGap i=true := check_join PredecessorsAt85632 PredecessorsAt85696
theorem PredecessorsAt85504To85760 : ∀ i, 85504 ≤ i → i < 85760 → goodGap i=true := check_join PredecessorsAt85504To85632 PredecessorsAt85632To85760
theorem PredecessorsAt85760To85888 : ∀ i, 85760 ≤ i → i < 85888 → goodGap i=true := check_join PredecessorsAt85760 PredecessorsAt85824
theorem PredecessorsAt85888To86016 : ∀ i, 85888 ≤ i → i < 86016 → goodGap i=true := check_join PredecessorsAt85888 PredecessorsAt85952
theorem PredecessorsAt85760To86016 : ∀ i, 85760 ≤ i → i < 86016 → goodGap i=true := check_join PredecessorsAt85760To85888 PredecessorsAt85888To86016
theorem PredecessorsAt85504To86016 : ∀ i, 85504 ≤ i → i < 86016 → goodGap i=true := check_join PredecessorsAt85504To85760 PredecessorsAt85760To86016
theorem PredecessorsAt84992To86016 : ∀ i, 84992 ≤ i → i < 86016 → goodGap i=true := check_join PredecessorsAt84992To85504 PredecessorsAt85504To86016
theorem PredecessorsAt83968To86016 : ∀ i, 83968 ≤ i → i < 86016 → goodGap i=true := check_join PredecessorsAt83968To84992 PredecessorsAt84992To86016
end FiroozCount.BaseLookups15
