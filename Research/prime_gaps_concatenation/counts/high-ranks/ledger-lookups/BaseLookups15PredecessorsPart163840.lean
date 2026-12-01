import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt163840 : ∀ i, 163840 ≤ i → i < 163904 → goodGap i=true := batchCheck_ok _ 163840 64 (by decide +kernel)
theorem PredecessorsAt163904 : ∀ i, 163904 ≤ i → i < 163968 → goodGap i=true := batchCheck_ok _ 163904 64 (by decide +kernel)
theorem PredecessorsAt163968 : ∀ i, 163968 ≤ i → i < 164032 → goodGap i=true := batchCheck_ok _ 163968 64 (by decide +kernel)
theorem PredecessorsAt164032 : ∀ i, 164032 ≤ i → i < 164096 → goodGap i=true := batchCheck_ok _ 164032 64 (by decide +kernel)
theorem PredecessorsAt164096 : ∀ i, 164096 ≤ i → i < 164160 → goodGap i=true := batchCheck_ok _ 164096 64 (by decide +kernel)
theorem PredecessorsAt164160 : ∀ i, 164160 ≤ i → i < 164224 → goodGap i=true := batchCheck_ok _ 164160 64 (by decide +kernel)
theorem PredecessorsAt164224 : ∀ i, 164224 ≤ i → i < 164288 → goodGap i=true := batchCheck_ok _ 164224 64 (by decide +kernel)
theorem PredecessorsAt164288 : ∀ i, 164288 ≤ i → i < 164352 → goodGap i=true := batchCheck_ok _ 164288 64 (by decide +kernel)
theorem PredecessorsAt164352 : ∀ i, 164352 ≤ i → i < 164416 → goodGap i=true := batchCheck_ok _ 164352 64 (by decide +kernel)
theorem PredecessorsAt164416 : ∀ i, 164416 ≤ i → i < 164480 → goodGap i=true := batchCheck_ok _ 164416 64 (by decide +kernel)
theorem PredecessorsAt164480 : ∀ i, 164480 ≤ i → i < 164544 → goodGap i=true := batchCheck_ok _ 164480 64 (by decide +kernel)
theorem PredecessorsAt164544 : ∀ i, 164544 ≤ i → i < 164608 → goodGap i=true := batchCheck_ok _ 164544 64 (by decide +kernel)
theorem PredecessorsAt164608 : ∀ i, 164608 ≤ i → i < 164672 → goodGap i=true := batchCheck_ok _ 164608 64 (by decide +kernel)
theorem PredecessorsAt164672 : ∀ i, 164672 ≤ i → i < 164736 → goodGap i=true := batchCheck_ok _ 164672 64 (by decide +kernel)
theorem PredecessorsAt164736 : ∀ i, 164736 ≤ i → i < 164800 → goodGap i=true := batchCheck_ok _ 164736 64 (by decide +kernel)
theorem PredecessorsAt164800 : ∀ i, 164800 ≤ i → i < 164864 → goodGap i=true := batchCheck_ok _ 164800 64 (by decide +kernel)
theorem PredecessorsAt164864 : ∀ i, 164864 ≤ i → i < 164928 → goodGap i=true := batchCheck_ok _ 164864 64 (by decide +kernel)
theorem PredecessorsAt164928 : ∀ i, 164928 ≤ i → i < 164992 → goodGap i=true := batchCheck_ok _ 164928 64 (by decide +kernel)
theorem PredecessorsAt164992 : ∀ i, 164992 ≤ i → i < 165056 → goodGap i=true := batchCheck_ok _ 164992 64 (by decide +kernel)
theorem PredecessorsAt165056 : ∀ i, 165056 ≤ i → i < 165120 → goodGap i=true := batchCheck_ok _ 165056 64 (by decide +kernel)
theorem PredecessorsAt165120 : ∀ i, 165120 ≤ i → i < 165184 → goodGap i=true := batchCheck_ok _ 165120 64 (by decide +kernel)
theorem PredecessorsAt165184 : ∀ i, 165184 ≤ i → i < 165248 → goodGap i=true := batchCheck_ok _ 165184 64 (by decide +kernel)
theorem PredecessorsAt165248 : ∀ i, 165248 ≤ i → i < 165312 → goodGap i=true := batchCheck_ok _ 165248 64 (by decide +kernel)
theorem PredecessorsAt165312 : ∀ i, 165312 ≤ i → i < 165376 → goodGap i=true := batchCheck_ok _ 165312 64 (by decide +kernel)
theorem PredecessorsAt165376 : ∀ i, 165376 ≤ i → i < 165440 → goodGap i=true := batchCheck_ok _ 165376 64 (by decide +kernel)
theorem PredecessorsAt165440 : ∀ i, 165440 ≤ i → i < 165504 → goodGap i=true := batchCheck_ok _ 165440 64 (by decide +kernel)
theorem PredecessorsAt165504 : ∀ i, 165504 ≤ i → i < 165568 → goodGap i=true := batchCheck_ok _ 165504 64 (by decide +kernel)
theorem PredecessorsAt165568 : ∀ i, 165568 ≤ i → i < 165632 → goodGap i=true := batchCheck_ok _ 165568 64 (by decide +kernel)
theorem PredecessorsAt165632 : ∀ i, 165632 ≤ i → i < 165696 → goodGap i=true := batchCheck_ok _ 165632 64 (by decide +kernel)
theorem PredecessorsAt165696 : ∀ i, 165696 ≤ i → i < 165760 → goodGap i=true := batchCheck_ok _ 165696 64 (by decide +kernel)
theorem PredecessorsAt165760 : ∀ i, 165760 ≤ i → i < 165824 → goodGap i=true := batchCheck_ok _ 165760 64 (by decide +kernel)
theorem PredecessorsAt165824 : ∀ i, 165824 ≤ i → i < 165888 → goodGap i=true := batchCheck_ok _ 165824 64 (by decide +kernel)
theorem PredecessorsAt163840To163968 : ∀ i, 163840 ≤ i → i < 163968 → goodGap i=true := check_join PredecessorsAt163840 PredecessorsAt163904
theorem PredecessorsAt163968To164096 : ∀ i, 163968 ≤ i → i < 164096 → goodGap i=true := check_join PredecessorsAt163968 PredecessorsAt164032
theorem PredecessorsAt163840To164096 : ∀ i, 163840 ≤ i → i < 164096 → goodGap i=true := check_join PredecessorsAt163840To163968 PredecessorsAt163968To164096
theorem PredecessorsAt164096To164224 : ∀ i, 164096 ≤ i → i < 164224 → goodGap i=true := check_join PredecessorsAt164096 PredecessorsAt164160
theorem PredecessorsAt164224To164352 : ∀ i, 164224 ≤ i → i < 164352 → goodGap i=true := check_join PredecessorsAt164224 PredecessorsAt164288
theorem PredecessorsAt164096To164352 : ∀ i, 164096 ≤ i → i < 164352 → goodGap i=true := check_join PredecessorsAt164096To164224 PredecessorsAt164224To164352
theorem PredecessorsAt163840To164352 : ∀ i, 163840 ≤ i → i < 164352 → goodGap i=true := check_join PredecessorsAt163840To164096 PredecessorsAt164096To164352
theorem PredecessorsAt164352To164480 : ∀ i, 164352 ≤ i → i < 164480 → goodGap i=true := check_join PredecessorsAt164352 PredecessorsAt164416
theorem PredecessorsAt164480To164608 : ∀ i, 164480 ≤ i → i < 164608 → goodGap i=true := check_join PredecessorsAt164480 PredecessorsAt164544
theorem PredecessorsAt164352To164608 : ∀ i, 164352 ≤ i → i < 164608 → goodGap i=true := check_join PredecessorsAt164352To164480 PredecessorsAt164480To164608
theorem PredecessorsAt164608To164736 : ∀ i, 164608 ≤ i → i < 164736 → goodGap i=true := check_join PredecessorsAt164608 PredecessorsAt164672
theorem PredecessorsAt164736To164864 : ∀ i, 164736 ≤ i → i < 164864 → goodGap i=true := check_join PredecessorsAt164736 PredecessorsAt164800
theorem PredecessorsAt164608To164864 : ∀ i, 164608 ≤ i → i < 164864 → goodGap i=true := check_join PredecessorsAt164608To164736 PredecessorsAt164736To164864
theorem PredecessorsAt164352To164864 : ∀ i, 164352 ≤ i → i < 164864 → goodGap i=true := check_join PredecessorsAt164352To164608 PredecessorsAt164608To164864
theorem PredecessorsAt163840To164864 : ∀ i, 163840 ≤ i → i < 164864 → goodGap i=true := check_join PredecessorsAt163840To164352 PredecessorsAt164352To164864
theorem PredecessorsAt164864To164992 : ∀ i, 164864 ≤ i → i < 164992 → goodGap i=true := check_join PredecessorsAt164864 PredecessorsAt164928
theorem PredecessorsAt164992To165120 : ∀ i, 164992 ≤ i → i < 165120 → goodGap i=true := check_join PredecessorsAt164992 PredecessorsAt165056
theorem PredecessorsAt164864To165120 : ∀ i, 164864 ≤ i → i < 165120 → goodGap i=true := check_join PredecessorsAt164864To164992 PredecessorsAt164992To165120
theorem PredecessorsAt165120To165248 : ∀ i, 165120 ≤ i → i < 165248 → goodGap i=true := check_join PredecessorsAt165120 PredecessorsAt165184
theorem PredecessorsAt165248To165376 : ∀ i, 165248 ≤ i → i < 165376 → goodGap i=true := check_join PredecessorsAt165248 PredecessorsAt165312
theorem PredecessorsAt165120To165376 : ∀ i, 165120 ≤ i → i < 165376 → goodGap i=true := check_join PredecessorsAt165120To165248 PredecessorsAt165248To165376
theorem PredecessorsAt164864To165376 : ∀ i, 164864 ≤ i → i < 165376 → goodGap i=true := check_join PredecessorsAt164864To165120 PredecessorsAt165120To165376
theorem PredecessorsAt165376To165504 : ∀ i, 165376 ≤ i → i < 165504 → goodGap i=true := check_join PredecessorsAt165376 PredecessorsAt165440
theorem PredecessorsAt165504To165632 : ∀ i, 165504 ≤ i → i < 165632 → goodGap i=true := check_join PredecessorsAt165504 PredecessorsAt165568
theorem PredecessorsAt165376To165632 : ∀ i, 165376 ≤ i → i < 165632 → goodGap i=true := check_join PredecessorsAt165376To165504 PredecessorsAt165504To165632
theorem PredecessorsAt165632To165760 : ∀ i, 165632 ≤ i → i < 165760 → goodGap i=true := check_join PredecessorsAt165632 PredecessorsAt165696
theorem PredecessorsAt165760To165888 : ∀ i, 165760 ≤ i → i < 165888 → goodGap i=true := check_join PredecessorsAt165760 PredecessorsAt165824
theorem PredecessorsAt165632To165888 : ∀ i, 165632 ≤ i → i < 165888 → goodGap i=true := check_join PredecessorsAt165632To165760 PredecessorsAt165760To165888
theorem PredecessorsAt165376To165888 : ∀ i, 165376 ≤ i → i < 165888 → goodGap i=true := check_join PredecessorsAt165376To165632 PredecessorsAt165632To165888
theorem PredecessorsAt164864To165888 : ∀ i, 164864 ≤ i → i < 165888 → goodGap i=true := check_join PredecessorsAt164864To165376 PredecessorsAt165376To165888
theorem PredecessorsAt163840To165888 : ∀ i, 163840 ≤ i → i < 165888 → goodGap i=true := check_join PredecessorsAt163840To164864 PredecessorsAt164864To165888
end FiroozCount.BaseLookups15
