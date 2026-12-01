import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt172032 : ∀ i, 172032 ≤ i → i < 172096 → goodGap i=true := batchCheck_ok _ 172032 64 (by decide +kernel)
theorem PredecessorsAt172096 : ∀ i, 172096 ≤ i → i < 172160 → goodGap i=true := batchCheck_ok _ 172096 64 (by decide +kernel)
theorem PredecessorsAt172160 : ∀ i, 172160 ≤ i → i < 172224 → goodGap i=true := batchCheck_ok _ 172160 64 (by decide +kernel)
theorem PredecessorsAt172224 : ∀ i, 172224 ≤ i → i < 172288 → goodGap i=true := batchCheck_ok _ 172224 64 (by decide +kernel)
theorem PredecessorsAt172288 : ∀ i, 172288 ≤ i → i < 172352 → goodGap i=true := batchCheck_ok _ 172288 64 (by decide +kernel)
theorem PredecessorsAt172352 : ∀ i, 172352 ≤ i → i < 172416 → goodGap i=true := batchCheck_ok _ 172352 64 (by decide +kernel)
theorem PredecessorsAt172416 : ∀ i, 172416 ≤ i → i < 172480 → goodGap i=true := batchCheck_ok _ 172416 64 (by decide +kernel)
theorem PredecessorsAt172480 : ∀ i, 172480 ≤ i → i < 172544 → goodGap i=true := batchCheck_ok _ 172480 64 (by decide +kernel)
theorem PredecessorsAt172544 : ∀ i, 172544 ≤ i → i < 172608 → goodGap i=true := batchCheck_ok _ 172544 64 (by decide +kernel)
theorem PredecessorsAt172608 : ∀ i, 172608 ≤ i → i < 172672 → goodGap i=true := batchCheck_ok _ 172608 64 (by decide +kernel)
theorem PredecessorsAt172672 : ∀ i, 172672 ≤ i → i < 172736 → goodGap i=true := batchCheck_ok _ 172672 64 (by decide +kernel)
theorem PredecessorsAt172736 : ∀ i, 172736 ≤ i → i < 172800 → goodGap i=true := batchCheck_ok _ 172736 64 (by decide +kernel)
theorem PredecessorsAt172800 : ∀ i, 172800 ≤ i → i < 172864 → goodGap i=true := batchCheck_ok _ 172800 64 (by decide +kernel)
theorem PredecessorsAt172864 : ∀ i, 172864 ≤ i → i < 172928 → goodGap i=true := batchCheck_ok _ 172864 64 (by decide +kernel)
theorem PredecessorsAt172928 : ∀ i, 172928 ≤ i → i < 172992 → goodGap i=true := batchCheck_ok _ 172928 64 (by decide +kernel)
theorem PredecessorsAt172992 : ∀ i, 172992 ≤ i → i < 173056 → goodGap i=true := batchCheck_ok _ 172992 64 (by decide +kernel)
theorem PredecessorsAt173056 : ∀ i, 173056 ≤ i → i < 173120 → goodGap i=true := batchCheck_ok _ 173056 64 (by decide +kernel)
theorem PredecessorsAt173120 : ∀ i, 173120 ≤ i → i < 173184 → goodGap i=true := batchCheck_ok _ 173120 64 (by decide +kernel)
theorem PredecessorsAt173184 : ∀ i, 173184 ≤ i → i < 173248 → goodGap i=true := batchCheck_ok _ 173184 64 (by decide +kernel)
theorem PredecessorsAt173248 : ∀ i, 173248 ≤ i → i < 173312 → goodGap i=true := batchCheck_ok _ 173248 64 (by decide +kernel)
theorem PredecessorsAt173312 : ∀ i, 173312 ≤ i → i < 173376 → goodGap i=true := batchCheck_ok _ 173312 64 (by decide +kernel)
theorem PredecessorsAt173376 : ∀ i, 173376 ≤ i → i < 173440 → goodGap i=true := batchCheck_ok _ 173376 64 (by decide +kernel)
theorem PredecessorsAt173440 : ∀ i, 173440 ≤ i → i < 173504 → goodGap i=true := batchCheck_ok _ 173440 64 (by decide +kernel)
theorem PredecessorsAt173504 : ∀ i, 173504 ≤ i → i < 173568 → goodGap i=true := batchCheck_ok _ 173504 64 (by decide +kernel)
theorem PredecessorsAt173568 : ∀ i, 173568 ≤ i → i < 173632 → goodGap i=true := batchCheck_ok _ 173568 64 (by decide +kernel)
theorem PredecessorsAt173632 : ∀ i, 173632 ≤ i → i < 173696 → goodGap i=true := batchCheck_ok _ 173632 64 (by decide +kernel)
theorem PredecessorsAt173696 : ∀ i, 173696 ≤ i → i < 173760 → goodGap i=true := batchCheck_ok _ 173696 64 (by decide +kernel)
theorem PredecessorsAt173760 : ∀ i, 173760 ≤ i → i < 173824 → goodGap i=true := batchCheck_ok _ 173760 64 (by decide +kernel)
theorem PredecessorsAt173824 : ∀ i, 173824 ≤ i → i < 173888 → goodGap i=true := batchCheck_ok _ 173824 64 (by decide +kernel)
theorem PredecessorsAt173888 : ∀ i, 173888 ≤ i → i < 173952 → goodGap i=true := batchCheck_ok _ 173888 64 (by decide +kernel)
theorem PredecessorsAt173952 : ∀ i, 173952 ≤ i → i < 174016 → goodGap i=true := batchCheck_ok _ 173952 64 (by decide +kernel)
theorem PredecessorsAt174016 : ∀ i, 174016 ≤ i → i < 174080 → goodGap i=true := batchCheck_ok _ 174016 64 (by decide +kernel)
theorem PredecessorsAt172032To172160 : ∀ i, 172032 ≤ i → i < 172160 → goodGap i=true := check_join PredecessorsAt172032 PredecessorsAt172096
theorem PredecessorsAt172160To172288 : ∀ i, 172160 ≤ i → i < 172288 → goodGap i=true := check_join PredecessorsAt172160 PredecessorsAt172224
theorem PredecessorsAt172032To172288 : ∀ i, 172032 ≤ i → i < 172288 → goodGap i=true := check_join PredecessorsAt172032To172160 PredecessorsAt172160To172288
theorem PredecessorsAt172288To172416 : ∀ i, 172288 ≤ i → i < 172416 → goodGap i=true := check_join PredecessorsAt172288 PredecessorsAt172352
theorem PredecessorsAt172416To172544 : ∀ i, 172416 ≤ i → i < 172544 → goodGap i=true := check_join PredecessorsAt172416 PredecessorsAt172480
theorem PredecessorsAt172288To172544 : ∀ i, 172288 ≤ i → i < 172544 → goodGap i=true := check_join PredecessorsAt172288To172416 PredecessorsAt172416To172544
theorem PredecessorsAt172032To172544 : ∀ i, 172032 ≤ i → i < 172544 → goodGap i=true := check_join PredecessorsAt172032To172288 PredecessorsAt172288To172544
theorem PredecessorsAt172544To172672 : ∀ i, 172544 ≤ i → i < 172672 → goodGap i=true := check_join PredecessorsAt172544 PredecessorsAt172608
theorem PredecessorsAt172672To172800 : ∀ i, 172672 ≤ i → i < 172800 → goodGap i=true := check_join PredecessorsAt172672 PredecessorsAt172736
theorem PredecessorsAt172544To172800 : ∀ i, 172544 ≤ i → i < 172800 → goodGap i=true := check_join PredecessorsAt172544To172672 PredecessorsAt172672To172800
theorem PredecessorsAt172800To172928 : ∀ i, 172800 ≤ i → i < 172928 → goodGap i=true := check_join PredecessorsAt172800 PredecessorsAt172864
theorem PredecessorsAt172928To173056 : ∀ i, 172928 ≤ i → i < 173056 → goodGap i=true := check_join PredecessorsAt172928 PredecessorsAt172992
theorem PredecessorsAt172800To173056 : ∀ i, 172800 ≤ i → i < 173056 → goodGap i=true := check_join PredecessorsAt172800To172928 PredecessorsAt172928To173056
theorem PredecessorsAt172544To173056 : ∀ i, 172544 ≤ i → i < 173056 → goodGap i=true := check_join PredecessorsAt172544To172800 PredecessorsAt172800To173056
theorem PredecessorsAt172032To173056 : ∀ i, 172032 ≤ i → i < 173056 → goodGap i=true := check_join PredecessorsAt172032To172544 PredecessorsAt172544To173056
theorem PredecessorsAt173056To173184 : ∀ i, 173056 ≤ i → i < 173184 → goodGap i=true := check_join PredecessorsAt173056 PredecessorsAt173120
theorem PredecessorsAt173184To173312 : ∀ i, 173184 ≤ i → i < 173312 → goodGap i=true := check_join PredecessorsAt173184 PredecessorsAt173248
theorem PredecessorsAt173056To173312 : ∀ i, 173056 ≤ i → i < 173312 → goodGap i=true := check_join PredecessorsAt173056To173184 PredecessorsAt173184To173312
theorem PredecessorsAt173312To173440 : ∀ i, 173312 ≤ i → i < 173440 → goodGap i=true := check_join PredecessorsAt173312 PredecessorsAt173376
theorem PredecessorsAt173440To173568 : ∀ i, 173440 ≤ i → i < 173568 → goodGap i=true := check_join PredecessorsAt173440 PredecessorsAt173504
theorem PredecessorsAt173312To173568 : ∀ i, 173312 ≤ i → i < 173568 → goodGap i=true := check_join PredecessorsAt173312To173440 PredecessorsAt173440To173568
theorem PredecessorsAt173056To173568 : ∀ i, 173056 ≤ i → i < 173568 → goodGap i=true := check_join PredecessorsAt173056To173312 PredecessorsAt173312To173568
theorem PredecessorsAt173568To173696 : ∀ i, 173568 ≤ i → i < 173696 → goodGap i=true := check_join PredecessorsAt173568 PredecessorsAt173632
theorem PredecessorsAt173696To173824 : ∀ i, 173696 ≤ i → i < 173824 → goodGap i=true := check_join PredecessorsAt173696 PredecessorsAt173760
theorem PredecessorsAt173568To173824 : ∀ i, 173568 ≤ i → i < 173824 → goodGap i=true := check_join PredecessorsAt173568To173696 PredecessorsAt173696To173824
theorem PredecessorsAt173824To173952 : ∀ i, 173824 ≤ i → i < 173952 → goodGap i=true := check_join PredecessorsAt173824 PredecessorsAt173888
theorem PredecessorsAt173952To174080 : ∀ i, 173952 ≤ i → i < 174080 → goodGap i=true := check_join PredecessorsAt173952 PredecessorsAt174016
theorem PredecessorsAt173824To174080 : ∀ i, 173824 ≤ i → i < 174080 → goodGap i=true := check_join PredecessorsAt173824To173952 PredecessorsAt173952To174080
theorem PredecessorsAt173568To174080 : ∀ i, 173568 ≤ i → i < 174080 → goodGap i=true := check_join PredecessorsAt173568To173824 PredecessorsAt173824To174080
theorem PredecessorsAt173056To174080 : ∀ i, 173056 ≤ i → i < 174080 → goodGap i=true := check_join PredecessorsAt173056To173568 PredecessorsAt173568To174080
theorem PredecessorsAt172032To174080 : ∀ i, 172032 ≤ i → i < 174080 → goodGap i=true := check_join PredecessorsAt172032To173056 PredecessorsAt173056To174080
end FiroozCount.BaseLookups15
