import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt36864 : ∀ i, 36864 ≤ i → i < 36928 → goodGap i=true := batchCheck_ok _ 36864 64 (by decide +kernel)
theorem PredecessorsAt36928 : ∀ i, 36928 ≤ i → i < 36992 → goodGap i=true := batchCheck_ok _ 36928 64 (by decide +kernel)
theorem PredecessorsAt36992 : ∀ i, 36992 ≤ i → i < 37056 → goodGap i=true := batchCheck_ok _ 36992 64 (by decide +kernel)
theorem PredecessorsAt37056 : ∀ i, 37056 ≤ i → i < 37120 → goodGap i=true := batchCheck_ok _ 37056 64 (by decide +kernel)
theorem PredecessorsAt37120 : ∀ i, 37120 ≤ i → i < 37184 → goodGap i=true := batchCheck_ok _ 37120 64 (by decide +kernel)
theorem PredecessorsAt37184 : ∀ i, 37184 ≤ i → i < 37248 → goodGap i=true := batchCheck_ok _ 37184 64 (by decide +kernel)
theorem PredecessorsAt37248 : ∀ i, 37248 ≤ i → i < 37312 → goodGap i=true := batchCheck_ok _ 37248 64 (by decide +kernel)
theorem PredecessorsAt37312 : ∀ i, 37312 ≤ i → i < 37376 → goodGap i=true := batchCheck_ok _ 37312 64 (by decide +kernel)
theorem PredecessorsAt37376 : ∀ i, 37376 ≤ i → i < 37440 → goodGap i=true := batchCheck_ok _ 37376 64 (by decide +kernel)
theorem PredecessorsAt37440 : ∀ i, 37440 ≤ i → i < 37504 → goodGap i=true := batchCheck_ok _ 37440 64 (by decide +kernel)
theorem PredecessorsAt37504 : ∀ i, 37504 ≤ i → i < 37568 → goodGap i=true := batchCheck_ok _ 37504 64 (by decide +kernel)
theorem PredecessorsAt37568 : ∀ i, 37568 ≤ i → i < 37632 → goodGap i=true := batchCheck_ok _ 37568 64 (by decide +kernel)
theorem PredecessorsAt37632 : ∀ i, 37632 ≤ i → i < 37696 → goodGap i=true := batchCheck_ok _ 37632 64 (by decide +kernel)
theorem PredecessorsAt37696 : ∀ i, 37696 ≤ i → i < 37760 → goodGap i=true := batchCheck_ok _ 37696 64 (by decide +kernel)
theorem PredecessorsAt37760 : ∀ i, 37760 ≤ i → i < 37824 → goodGap i=true := batchCheck_ok _ 37760 64 (by decide +kernel)
theorem PredecessorsAt37824 : ∀ i, 37824 ≤ i → i < 37888 → goodGap i=true := batchCheck_ok _ 37824 64 (by decide +kernel)
theorem PredecessorsAt37888 : ∀ i, 37888 ≤ i → i < 37952 → goodGap i=true := batchCheck_ok _ 37888 64 (by decide +kernel)
theorem PredecessorsAt37952 : ∀ i, 37952 ≤ i → i < 38016 → goodGap i=true := batchCheck_ok _ 37952 64 (by decide +kernel)
theorem PredecessorsAt38016 : ∀ i, 38016 ≤ i → i < 38080 → goodGap i=true := batchCheck_ok _ 38016 64 (by decide +kernel)
theorem PredecessorsAt38080 : ∀ i, 38080 ≤ i → i < 38144 → goodGap i=true := batchCheck_ok _ 38080 64 (by decide +kernel)
theorem PredecessorsAt38144 : ∀ i, 38144 ≤ i → i < 38208 → goodGap i=true := batchCheck_ok _ 38144 64 (by decide +kernel)
theorem PredecessorsAt38208 : ∀ i, 38208 ≤ i → i < 38272 → goodGap i=true := batchCheck_ok _ 38208 64 (by decide +kernel)
theorem PredecessorsAt38272 : ∀ i, 38272 ≤ i → i < 38336 → goodGap i=true := batchCheck_ok _ 38272 64 (by decide +kernel)
theorem PredecessorsAt38336 : ∀ i, 38336 ≤ i → i < 38400 → goodGap i=true := batchCheck_ok _ 38336 64 (by decide +kernel)
theorem PredecessorsAt38400 : ∀ i, 38400 ≤ i → i < 38464 → goodGap i=true := batchCheck_ok _ 38400 64 (by decide +kernel)
theorem PredecessorsAt38464 : ∀ i, 38464 ≤ i → i < 38528 → goodGap i=true := batchCheck_ok _ 38464 64 (by decide +kernel)
theorem PredecessorsAt38528 : ∀ i, 38528 ≤ i → i < 38592 → goodGap i=true := batchCheck_ok _ 38528 64 (by decide +kernel)
theorem PredecessorsAt38592 : ∀ i, 38592 ≤ i → i < 38656 → goodGap i=true := batchCheck_ok _ 38592 64 (by decide +kernel)
theorem PredecessorsAt38656 : ∀ i, 38656 ≤ i → i < 38720 → goodGap i=true := batchCheck_ok _ 38656 64 (by decide +kernel)
theorem PredecessorsAt38720 : ∀ i, 38720 ≤ i → i < 38784 → goodGap i=true := batchCheck_ok _ 38720 64 (by decide +kernel)
theorem PredecessorsAt38784 : ∀ i, 38784 ≤ i → i < 38848 → goodGap i=true := batchCheck_ok _ 38784 64 (by decide +kernel)
theorem PredecessorsAt38848 : ∀ i, 38848 ≤ i → i < 38912 → goodGap i=true := batchCheck_ok _ 38848 64 (by decide +kernel)
theorem PredecessorsAt36864To36992 : ∀ i, 36864 ≤ i → i < 36992 → goodGap i=true := check_join PredecessorsAt36864 PredecessorsAt36928
theorem PredecessorsAt36992To37120 : ∀ i, 36992 ≤ i → i < 37120 → goodGap i=true := check_join PredecessorsAt36992 PredecessorsAt37056
theorem PredecessorsAt36864To37120 : ∀ i, 36864 ≤ i → i < 37120 → goodGap i=true := check_join PredecessorsAt36864To36992 PredecessorsAt36992To37120
theorem PredecessorsAt37120To37248 : ∀ i, 37120 ≤ i → i < 37248 → goodGap i=true := check_join PredecessorsAt37120 PredecessorsAt37184
theorem PredecessorsAt37248To37376 : ∀ i, 37248 ≤ i → i < 37376 → goodGap i=true := check_join PredecessorsAt37248 PredecessorsAt37312
theorem PredecessorsAt37120To37376 : ∀ i, 37120 ≤ i → i < 37376 → goodGap i=true := check_join PredecessorsAt37120To37248 PredecessorsAt37248To37376
theorem PredecessorsAt36864To37376 : ∀ i, 36864 ≤ i → i < 37376 → goodGap i=true := check_join PredecessorsAt36864To37120 PredecessorsAt37120To37376
theorem PredecessorsAt37376To37504 : ∀ i, 37376 ≤ i → i < 37504 → goodGap i=true := check_join PredecessorsAt37376 PredecessorsAt37440
theorem PredecessorsAt37504To37632 : ∀ i, 37504 ≤ i → i < 37632 → goodGap i=true := check_join PredecessorsAt37504 PredecessorsAt37568
theorem PredecessorsAt37376To37632 : ∀ i, 37376 ≤ i → i < 37632 → goodGap i=true := check_join PredecessorsAt37376To37504 PredecessorsAt37504To37632
theorem PredecessorsAt37632To37760 : ∀ i, 37632 ≤ i → i < 37760 → goodGap i=true := check_join PredecessorsAt37632 PredecessorsAt37696
theorem PredecessorsAt37760To37888 : ∀ i, 37760 ≤ i → i < 37888 → goodGap i=true := check_join PredecessorsAt37760 PredecessorsAt37824
theorem PredecessorsAt37632To37888 : ∀ i, 37632 ≤ i → i < 37888 → goodGap i=true := check_join PredecessorsAt37632To37760 PredecessorsAt37760To37888
theorem PredecessorsAt37376To37888 : ∀ i, 37376 ≤ i → i < 37888 → goodGap i=true := check_join PredecessorsAt37376To37632 PredecessorsAt37632To37888
theorem PredecessorsAt36864To37888 : ∀ i, 36864 ≤ i → i < 37888 → goodGap i=true := check_join PredecessorsAt36864To37376 PredecessorsAt37376To37888
theorem PredecessorsAt37888To38016 : ∀ i, 37888 ≤ i → i < 38016 → goodGap i=true := check_join PredecessorsAt37888 PredecessorsAt37952
theorem PredecessorsAt38016To38144 : ∀ i, 38016 ≤ i → i < 38144 → goodGap i=true := check_join PredecessorsAt38016 PredecessorsAt38080
theorem PredecessorsAt37888To38144 : ∀ i, 37888 ≤ i → i < 38144 → goodGap i=true := check_join PredecessorsAt37888To38016 PredecessorsAt38016To38144
theorem PredecessorsAt38144To38272 : ∀ i, 38144 ≤ i → i < 38272 → goodGap i=true := check_join PredecessorsAt38144 PredecessorsAt38208
theorem PredecessorsAt38272To38400 : ∀ i, 38272 ≤ i → i < 38400 → goodGap i=true := check_join PredecessorsAt38272 PredecessorsAt38336
theorem PredecessorsAt38144To38400 : ∀ i, 38144 ≤ i → i < 38400 → goodGap i=true := check_join PredecessorsAt38144To38272 PredecessorsAt38272To38400
theorem PredecessorsAt37888To38400 : ∀ i, 37888 ≤ i → i < 38400 → goodGap i=true := check_join PredecessorsAt37888To38144 PredecessorsAt38144To38400
theorem PredecessorsAt38400To38528 : ∀ i, 38400 ≤ i → i < 38528 → goodGap i=true := check_join PredecessorsAt38400 PredecessorsAt38464
theorem PredecessorsAt38528To38656 : ∀ i, 38528 ≤ i → i < 38656 → goodGap i=true := check_join PredecessorsAt38528 PredecessorsAt38592
theorem PredecessorsAt38400To38656 : ∀ i, 38400 ≤ i → i < 38656 → goodGap i=true := check_join PredecessorsAt38400To38528 PredecessorsAt38528To38656
theorem PredecessorsAt38656To38784 : ∀ i, 38656 ≤ i → i < 38784 → goodGap i=true := check_join PredecessorsAt38656 PredecessorsAt38720
theorem PredecessorsAt38784To38912 : ∀ i, 38784 ≤ i → i < 38912 → goodGap i=true := check_join PredecessorsAt38784 PredecessorsAt38848
theorem PredecessorsAt38656To38912 : ∀ i, 38656 ≤ i → i < 38912 → goodGap i=true := check_join PredecessorsAt38656To38784 PredecessorsAt38784To38912
theorem PredecessorsAt38400To38912 : ∀ i, 38400 ≤ i → i < 38912 → goodGap i=true := check_join PredecessorsAt38400To38656 PredecessorsAt38656To38912
theorem PredecessorsAt37888To38912 : ∀ i, 37888 ≤ i → i < 38912 → goodGap i=true := check_join PredecessorsAt37888To38400 PredecessorsAt38400To38912
theorem PredecessorsAt36864To38912 : ∀ i, 36864 ≤ i → i < 38912 → goodGap i=true := check_join PredecessorsAt36864To37888 PredecessorsAt37888To38912
end FiroozCount.BaseLookups15
