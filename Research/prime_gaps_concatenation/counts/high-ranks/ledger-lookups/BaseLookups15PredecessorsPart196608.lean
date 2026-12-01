import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt196608 : ∀ i, 196608 ≤ i → i < 196672 → goodGap i=true := batchCheck_ok _ 196608 64 (by decide +kernel)
theorem PredecessorsAt196672 : ∀ i, 196672 ≤ i → i < 196736 → goodGap i=true := batchCheck_ok _ 196672 64 (by decide +kernel)
theorem PredecessorsAt196736 : ∀ i, 196736 ≤ i → i < 196800 → goodGap i=true := batchCheck_ok _ 196736 64 (by decide +kernel)
theorem PredecessorsAt196800 : ∀ i, 196800 ≤ i → i < 196864 → goodGap i=true := batchCheck_ok _ 196800 64 (by decide +kernel)
theorem PredecessorsAt196864 : ∀ i, 196864 ≤ i → i < 196928 → goodGap i=true := batchCheck_ok _ 196864 64 (by decide +kernel)
theorem PredecessorsAt196928 : ∀ i, 196928 ≤ i → i < 196992 → goodGap i=true := batchCheck_ok _ 196928 64 (by decide +kernel)
theorem PredecessorsAt196992 : ∀ i, 196992 ≤ i → i < 197056 → goodGap i=true := batchCheck_ok _ 196992 64 (by decide +kernel)
theorem PredecessorsAt197056 : ∀ i, 197056 ≤ i → i < 197120 → goodGap i=true := batchCheck_ok _ 197056 64 (by decide +kernel)
theorem PredecessorsAt197120 : ∀ i, 197120 ≤ i → i < 197184 → goodGap i=true := batchCheck_ok _ 197120 64 (by decide +kernel)
theorem PredecessorsAt197184 : ∀ i, 197184 ≤ i → i < 197248 → goodGap i=true := batchCheck_ok _ 197184 64 (by decide +kernel)
theorem PredecessorsAt197248 : ∀ i, 197248 ≤ i → i < 197312 → goodGap i=true := batchCheck_ok _ 197248 64 (by decide +kernel)
theorem PredecessorsAt197312 : ∀ i, 197312 ≤ i → i < 197376 → goodGap i=true := batchCheck_ok _ 197312 64 (by decide +kernel)
theorem PredecessorsAt197376 : ∀ i, 197376 ≤ i → i < 197440 → goodGap i=true := batchCheck_ok _ 197376 64 (by decide +kernel)
theorem PredecessorsAt197440 : ∀ i, 197440 ≤ i → i < 197504 → goodGap i=true := batchCheck_ok _ 197440 64 (by decide +kernel)
theorem PredecessorsAt197504 : ∀ i, 197504 ≤ i → i < 197568 → goodGap i=true := batchCheck_ok _ 197504 64 (by decide +kernel)
theorem PredecessorsAt197568 : ∀ i, 197568 ≤ i → i < 197632 → goodGap i=true := batchCheck_ok _ 197568 64 (by decide +kernel)
theorem PredecessorsAt197632 : ∀ i, 197632 ≤ i → i < 197696 → goodGap i=true := batchCheck_ok _ 197632 64 (by decide +kernel)
theorem PredecessorsAt197696 : ∀ i, 197696 ≤ i → i < 197760 → goodGap i=true := batchCheck_ok _ 197696 64 (by decide +kernel)
theorem PredecessorsAt197760 : ∀ i, 197760 ≤ i → i < 197824 → goodGap i=true := batchCheck_ok _ 197760 64 (by decide +kernel)
theorem PredecessorsAt197824 : ∀ i, 197824 ≤ i → i < 197888 → goodGap i=true := batchCheck_ok _ 197824 64 (by decide +kernel)
theorem PredecessorsAt197888 : ∀ i, 197888 ≤ i → i < 197952 → goodGap i=true := batchCheck_ok _ 197888 64 (by decide +kernel)
theorem PredecessorsAt197952 : ∀ i, 197952 ≤ i → i < 198016 → goodGap i=true := batchCheck_ok _ 197952 64 (by decide +kernel)
theorem PredecessorsAt198016 : ∀ i, 198016 ≤ i → i < 198080 → goodGap i=true := batchCheck_ok _ 198016 64 (by decide +kernel)
theorem PredecessorsAt198080 : ∀ i, 198080 ≤ i → i < 198144 → goodGap i=true := batchCheck_ok _ 198080 64 (by decide +kernel)
theorem PredecessorsAt198144 : ∀ i, 198144 ≤ i → i < 198208 → goodGap i=true := batchCheck_ok _ 198144 64 (by decide +kernel)
theorem PredecessorsAt198208 : ∀ i, 198208 ≤ i → i < 198272 → goodGap i=true := batchCheck_ok _ 198208 64 (by decide +kernel)
theorem PredecessorsAt198272 : ∀ i, 198272 ≤ i → i < 198336 → goodGap i=true := batchCheck_ok _ 198272 64 (by decide +kernel)
theorem PredecessorsAt198336 : ∀ i, 198336 ≤ i → i < 198400 → goodGap i=true := batchCheck_ok _ 198336 64 (by decide +kernel)
theorem PredecessorsAt198400 : ∀ i, 198400 ≤ i → i < 198464 → goodGap i=true := batchCheck_ok _ 198400 64 (by decide +kernel)
theorem PredecessorsAt198464 : ∀ i, 198464 ≤ i → i < 198528 → goodGap i=true := batchCheck_ok _ 198464 64 (by decide +kernel)
theorem PredecessorsAt198528 : ∀ i, 198528 ≤ i → i < 198592 → goodGap i=true := batchCheck_ok _ 198528 64 (by decide +kernel)
theorem PredecessorsAt198592 : ∀ i, 198592 ≤ i → i < 198656 → goodGap i=true := batchCheck_ok _ 198592 64 (by decide +kernel)
theorem PredecessorsAt196608To196736 : ∀ i, 196608 ≤ i → i < 196736 → goodGap i=true := check_join PredecessorsAt196608 PredecessorsAt196672
theorem PredecessorsAt196736To196864 : ∀ i, 196736 ≤ i → i < 196864 → goodGap i=true := check_join PredecessorsAt196736 PredecessorsAt196800
theorem PredecessorsAt196608To196864 : ∀ i, 196608 ≤ i → i < 196864 → goodGap i=true := check_join PredecessorsAt196608To196736 PredecessorsAt196736To196864
theorem PredecessorsAt196864To196992 : ∀ i, 196864 ≤ i → i < 196992 → goodGap i=true := check_join PredecessorsAt196864 PredecessorsAt196928
theorem PredecessorsAt196992To197120 : ∀ i, 196992 ≤ i → i < 197120 → goodGap i=true := check_join PredecessorsAt196992 PredecessorsAt197056
theorem PredecessorsAt196864To197120 : ∀ i, 196864 ≤ i → i < 197120 → goodGap i=true := check_join PredecessorsAt196864To196992 PredecessorsAt196992To197120
theorem PredecessorsAt196608To197120 : ∀ i, 196608 ≤ i → i < 197120 → goodGap i=true := check_join PredecessorsAt196608To196864 PredecessorsAt196864To197120
theorem PredecessorsAt197120To197248 : ∀ i, 197120 ≤ i → i < 197248 → goodGap i=true := check_join PredecessorsAt197120 PredecessorsAt197184
theorem PredecessorsAt197248To197376 : ∀ i, 197248 ≤ i → i < 197376 → goodGap i=true := check_join PredecessorsAt197248 PredecessorsAt197312
theorem PredecessorsAt197120To197376 : ∀ i, 197120 ≤ i → i < 197376 → goodGap i=true := check_join PredecessorsAt197120To197248 PredecessorsAt197248To197376
theorem PredecessorsAt197376To197504 : ∀ i, 197376 ≤ i → i < 197504 → goodGap i=true := check_join PredecessorsAt197376 PredecessorsAt197440
theorem PredecessorsAt197504To197632 : ∀ i, 197504 ≤ i → i < 197632 → goodGap i=true := check_join PredecessorsAt197504 PredecessorsAt197568
theorem PredecessorsAt197376To197632 : ∀ i, 197376 ≤ i → i < 197632 → goodGap i=true := check_join PredecessorsAt197376To197504 PredecessorsAt197504To197632
theorem PredecessorsAt197120To197632 : ∀ i, 197120 ≤ i → i < 197632 → goodGap i=true := check_join PredecessorsAt197120To197376 PredecessorsAt197376To197632
theorem PredecessorsAt196608To197632 : ∀ i, 196608 ≤ i → i < 197632 → goodGap i=true := check_join PredecessorsAt196608To197120 PredecessorsAt197120To197632
theorem PredecessorsAt197632To197760 : ∀ i, 197632 ≤ i → i < 197760 → goodGap i=true := check_join PredecessorsAt197632 PredecessorsAt197696
theorem PredecessorsAt197760To197888 : ∀ i, 197760 ≤ i → i < 197888 → goodGap i=true := check_join PredecessorsAt197760 PredecessorsAt197824
theorem PredecessorsAt197632To197888 : ∀ i, 197632 ≤ i → i < 197888 → goodGap i=true := check_join PredecessorsAt197632To197760 PredecessorsAt197760To197888
theorem PredecessorsAt197888To198016 : ∀ i, 197888 ≤ i → i < 198016 → goodGap i=true := check_join PredecessorsAt197888 PredecessorsAt197952
theorem PredecessorsAt198016To198144 : ∀ i, 198016 ≤ i → i < 198144 → goodGap i=true := check_join PredecessorsAt198016 PredecessorsAt198080
theorem PredecessorsAt197888To198144 : ∀ i, 197888 ≤ i → i < 198144 → goodGap i=true := check_join PredecessorsAt197888To198016 PredecessorsAt198016To198144
theorem PredecessorsAt197632To198144 : ∀ i, 197632 ≤ i → i < 198144 → goodGap i=true := check_join PredecessorsAt197632To197888 PredecessorsAt197888To198144
theorem PredecessorsAt198144To198272 : ∀ i, 198144 ≤ i → i < 198272 → goodGap i=true := check_join PredecessorsAt198144 PredecessorsAt198208
theorem PredecessorsAt198272To198400 : ∀ i, 198272 ≤ i → i < 198400 → goodGap i=true := check_join PredecessorsAt198272 PredecessorsAt198336
theorem PredecessorsAt198144To198400 : ∀ i, 198144 ≤ i → i < 198400 → goodGap i=true := check_join PredecessorsAt198144To198272 PredecessorsAt198272To198400
theorem PredecessorsAt198400To198528 : ∀ i, 198400 ≤ i → i < 198528 → goodGap i=true := check_join PredecessorsAt198400 PredecessorsAt198464
theorem PredecessorsAt198528To198656 : ∀ i, 198528 ≤ i → i < 198656 → goodGap i=true := check_join PredecessorsAt198528 PredecessorsAt198592
theorem PredecessorsAt198400To198656 : ∀ i, 198400 ≤ i → i < 198656 → goodGap i=true := check_join PredecessorsAt198400To198528 PredecessorsAt198528To198656
theorem PredecessorsAt198144To198656 : ∀ i, 198144 ≤ i → i < 198656 → goodGap i=true := check_join PredecessorsAt198144To198400 PredecessorsAt198400To198656
theorem PredecessorsAt197632To198656 : ∀ i, 197632 ≤ i → i < 198656 → goodGap i=true := check_join PredecessorsAt197632To198144 PredecessorsAt198144To198656
theorem PredecessorsAt196608To198656 : ∀ i, 196608 ≤ i → i < 198656 → goodGap i=true := check_join PredecessorsAt196608To197632 PredecessorsAt197632To198656
end FiroozCount.BaseLookups15
