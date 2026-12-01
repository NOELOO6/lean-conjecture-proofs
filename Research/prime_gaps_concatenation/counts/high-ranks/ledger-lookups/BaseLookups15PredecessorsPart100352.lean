import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt100352 : ∀ i, 100352 ≤ i → i < 100416 → goodGap i=true := batchCheck_ok _ 100352 64 (by decide +kernel)
theorem PredecessorsAt100416 : ∀ i, 100416 ≤ i → i < 100480 → goodGap i=true := batchCheck_ok _ 100416 64 (by decide +kernel)
theorem PredecessorsAt100480 : ∀ i, 100480 ≤ i → i < 100544 → goodGap i=true := batchCheck_ok _ 100480 64 (by decide +kernel)
theorem PredecessorsAt100544 : ∀ i, 100544 ≤ i → i < 100608 → goodGap i=true := batchCheck_ok _ 100544 64 (by decide +kernel)
theorem PredecessorsAt100608 : ∀ i, 100608 ≤ i → i < 100672 → goodGap i=true := batchCheck_ok _ 100608 64 (by decide +kernel)
theorem PredecessorsAt100672 : ∀ i, 100672 ≤ i → i < 100736 → goodGap i=true := batchCheck_ok _ 100672 64 (by decide +kernel)
theorem PredecessorsAt100736 : ∀ i, 100736 ≤ i → i < 100800 → goodGap i=true := batchCheck_ok _ 100736 64 (by decide +kernel)
theorem PredecessorsAt100800 : ∀ i, 100800 ≤ i → i < 100864 → goodGap i=true := batchCheck_ok _ 100800 64 (by decide +kernel)
theorem PredecessorsAt100864 : ∀ i, 100864 ≤ i → i < 100928 → goodGap i=true := batchCheck_ok _ 100864 64 (by decide +kernel)
theorem PredecessorsAt100928 : ∀ i, 100928 ≤ i → i < 100992 → goodGap i=true := batchCheck_ok _ 100928 64 (by decide +kernel)
theorem PredecessorsAt100992 : ∀ i, 100992 ≤ i → i < 101056 → goodGap i=true := batchCheck_ok _ 100992 64 (by decide +kernel)
theorem PredecessorsAt101056 : ∀ i, 101056 ≤ i → i < 101120 → goodGap i=true := batchCheck_ok _ 101056 64 (by decide +kernel)
theorem PredecessorsAt101120 : ∀ i, 101120 ≤ i → i < 101184 → goodGap i=true := batchCheck_ok _ 101120 64 (by decide +kernel)
theorem PredecessorsAt101184 : ∀ i, 101184 ≤ i → i < 101248 → goodGap i=true := batchCheck_ok _ 101184 64 (by decide +kernel)
theorem PredecessorsAt101248 : ∀ i, 101248 ≤ i → i < 101312 → goodGap i=true := batchCheck_ok _ 101248 64 (by decide +kernel)
theorem PredecessorsAt101312 : ∀ i, 101312 ≤ i → i < 101376 → goodGap i=true := batchCheck_ok _ 101312 64 (by decide +kernel)
theorem PredecessorsAt101376 : ∀ i, 101376 ≤ i → i < 101440 → goodGap i=true := batchCheck_ok _ 101376 64 (by decide +kernel)
theorem PredecessorsAt101440 : ∀ i, 101440 ≤ i → i < 101504 → goodGap i=true := batchCheck_ok _ 101440 64 (by decide +kernel)
theorem PredecessorsAt101504 : ∀ i, 101504 ≤ i → i < 101568 → goodGap i=true := batchCheck_ok _ 101504 64 (by decide +kernel)
theorem PredecessorsAt101568 : ∀ i, 101568 ≤ i → i < 101632 → goodGap i=true := batchCheck_ok _ 101568 64 (by decide +kernel)
theorem PredecessorsAt101632 : ∀ i, 101632 ≤ i → i < 101696 → goodGap i=true := batchCheck_ok _ 101632 64 (by decide +kernel)
theorem PredecessorsAt101696 : ∀ i, 101696 ≤ i → i < 101760 → goodGap i=true := batchCheck_ok _ 101696 64 (by decide +kernel)
theorem PredecessorsAt101760 : ∀ i, 101760 ≤ i → i < 101824 → goodGap i=true := batchCheck_ok _ 101760 64 (by decide +kernel)
theorem PredecessorsAt101824 : ∀ i, 101824 ≤ i → i < 101888 → goodGap i=true := batchCheck_ok _ 101824 64 (by decide +kernel)
theorem PredecessorsAt101888 : ∀ i, 101888 ≤ i → i < 101952 → goodGap i=true := batchCheck_ok _ 101888 64 (by decide +kernel)
theorem PredecessorsAt101952 : ∀ i, 101952 ≤ i → i < 102016 → goodGap i=true := batchCheck_ok _ 101952 64 (by decide +kernel)
theorem PredecessorsAt102016 : ∀ i, 102016 ≤ i → i < 102080 → goodGap i=true := batchCheck_ok _ 102016 64 (by decide +kernel)
theorem PredecessorsAt102080 : ∀ i, 102080 ≤ i → i < 102144 → goodGap i=true := batchCheck_ok _ 102080 64 (by decide +kernel)
theorem PredecessorsAt102144 : ∀ i, 102144 ≤ i → i < 102208 → goodGap i=true := batchCheck_ok _ 102144 64 (by decide +kernel)
theorem PredecessorsAt102208 : ∀ i, 102208 ≤ i → i < 102272 → goodGap i=true := batchCheck_ok _ 102208 64 (by decide +kernel)
theorem PredecessorsAt102272 : ∀ i, 102272 ≤ i → i < 102336 → goodGap i=true := batchCheck_ok _ 102272 64 (by decide +kernel)
theorem PredecessorsAt102336 : ∀ i, 102336 ≤ i → i < 102400 → goodGap i=true := batchCheck_ok _ 102336 64 (by decide +kernel)
theorem PredecessorsAt100352To100480 : ∀ i, 100352 ≤ i → i < 100480 → goodGap i=true := check_join PredecessorsAt100352 PredecessorsAt100416
theorem PredecessorsAt100480To100608 : ∀ i, 100480 ≤ i → i < 100608 → goodGap i=true := check_join PredecessorsAt100480 PredecessorsAt100544
theorem PredecessorsAt100352To100608 : ∀ i, 100352 ≤ i → i < 100608 → goodGap i=true := check_join PredecessorsAt100352To100480 PredecessorsAt100480To100608
theorem PredecessorsAt100608To100736 : ∀ i, 100608 ≤ i → i < 100736 → goodGap i=true := check_join PredecessorsAt100608 PredecessorsAt100672
theorem PredecessorsAt100736To100864 : ∀ i, 100736 ≤ i → i < 100864 → goodGap i=true := check_join PredecessorsAt100736 PredecessorsAt100800
theorem PredecessorsAt100608To100864 : ∀ i, 100608 ≤ i → i < 100864 → goodGap i=true := check_join PredecessorsAt100608To100736 PredecessorsAt100736To100864
theorem PredecessorsAt100352To100864 : ∀ i, 100352 ≤ i → i < 100864 → goodGap i=true := check_join PredecessorsAt100352To100608 PredecessorsAt100608To100864
theorem PredecessorsAt100864To100992 : ∀ i, 100864 ≤ i → i < 100992 → goodGap i=true := check_join PredecessorsAt100864 PredecessorsAt100928
theorem PredecessorsAt100992To101120 : ∀ i, 100992 ≤ i → i < 101120 → goodGap i=true := check_join PredecessorsAt100992 PredecessorsAt101056
theorem PredecessorsAt100864To101120 : ∀ i, 100864 ≤ i → i < 101120 → goodGap i=true := check_join PredecessorsAt100864To100992 PredecessorsAt100992To101120
theorem PredecessorsAt101120To101248 : ∀ i, 101120 ≤ i → i < 101248 → goodGap i=true := check_join PredecessorsAt101120 PredecessorsAt101184
theorem PredecessorsAt101248To101376 : ∀ i, 101248 ≤ i → i < 101376 → goodGap i=true := check_join PredecessorsAt101248 PredecessorsAt101312
theorem PredecessorsAt101120To101376 : ∀ i, 101120 ≤ i → i < 101376 → goodGap i=true := check_join PredecessorsAt101120To101248 PredecessorsAt101248To101376
theorem PredecessorsAt100864To101376 : ∀ i, 100864 ≤ i → i < 101376 → goodGap i=true := check_join PredecessorsAt100864To101120 PredecessorsAt101120To101376
theorem PredecessorsAt100352To101376 : ∀ i, 100352 ≤ i → i < 101376 → goodGap i=true := check_join PredecessorsAt100352To100864 PredecessorsAt100864To101376
theorem PredecessorsAt101376To101504 : ∀ i, 101376 ≤ i → i < 101504 → goodGap i=true := check_join PredecessorsAt101376 PredecessorsAt101440
theorem PredecessorsAt101504To101632 : ∀ i, 101504 ≤ i → i < 101632 → goodGap i=true := check_join PredecessorsAt101504 PredecessorsAt101568
theorem PredecessorsAt101376To101632 : ∀ i, 101376 ≤ i → i < 101632 → goodGap i=true := check_join PredecessorsAt101376To101504 PredecessorsAt101504To101632
theorem PredecessorsAt101632To101760 : ∀ i, 101632 ≤ i → i < 101760 → goodGap i=true := check_join PredecessorsAt101632 PredecessorsAt101696
theorem PredecessorsAt101760To101888 : ∀ i, 101760 ≤ i → i < 101888 → goodGap i=true := check_join PredecessorsAt101760 PredecessorsAt101824
theorem PredecessorsAt101632To101888 : ∀ i, 101632 ≤ i → i < 101888 → goodGap i=true := check_join PredecessorsAt101632To101760 PredecessorsAt101760To101888
theorem PredecessorsAt101376To101888 : ∀ i, 101376 ≤ i → i < 101888 → goodGap i=true := check_join PredecessorsAt101376To101632 PredecessorsAt101632To101888
theorem PredecessorsAt101888To102016 : ∀ i, 101888 ≤ i → i < 102016 → goodGap i=true := check_join PredecessorsAt101888 PredecessorsAt101952
theorem PredecessorsAt102016To102144 : ∀ i, 102016 ≤ i → i < 102144 → goodGap i=true := check_join PredecessorsAt102016 PredecessorsAt102080
theorem PredecessorsAt101888To102144 : ∀ i, 101888 ≤ i → i < 102144 → goodGap i=true := check_join PredecessorsAt101888To102016 PredecessorsAt102016To102144
theorem PredecessorsAt102144To102272 : ∀ i, 102144 ≤ i → i < 102272 → goodGap i=true := check_join PredecessorsAt102144 PredecessorsAt102208
theorem PredecessorsAt102272To102400 : ∀ i, 102272 ≤ i → i < 102400 → goodGap i=true := check_join PredecessorsAt102272 PredecessorsAt102336
theorem PredecessorsAt102144To102400 : ∀ i, 102144 ≤ i → i < 102400 → goodGap i=true := check_join PredecessorsAt102144To102272 PredecessorsAt102272To102400
theorem PredecessorsAt101888To102400 : ∀ i, 101888 ≤ i → i < 102400 → goodGap i=true := check_join PredecessorsAt101888To102144 PredecessorsAt102144To102400
theorem PredecessorsAt101376To102400 : ∀ i, 101376 ≤ i → i < 102400 → goodGap i=true := check_join PredecessorsAt101376To101888 PredecessorsAt101888To102400
theorem PredecessorsAt100352To102400 : ∀ i, 100352 ≤ i → i < 102400 → goodGap i=true := check_join PredecessorsAt100352To101376 PredecessorsAt101376To102400
end FiroozCount.BaseLookups15
