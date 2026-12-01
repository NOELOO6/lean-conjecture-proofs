import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt204800 : ∀ i, 204800 ≤ i → i < 204864 → goodGap i=true := batchCheck_ok _ 204800 64 (by decide +kernel)
theorem PredecessorsAt204864 : ∀ i, 204864 ≤ i → i < 204928 → goodGap i=true := batchCheck_ok _ 204864 64 (by decide +kernel)
theorem PredecessorsAt204928 : ∀ i, 204928 ≤ i → i < 204992 → goodGap i=true := batchCheck_ok _ 204928 64 (by decide +kernel)
theorem PredecessorsAt204992 : ∀ i, 204992 ≤ i → i < 205056 → goodGap i=true := batchCheck_ok _ 204992 64 (by decide +kernel)
theorem PredecessorsAt205056 : ∀ i, 205056 ≤ i → i < 205120 → goodGap i=true := batchCheck_ok _ 205056 64 (by decide +kernel)
theorem PredecessorsAt205120 : ∀ i, 205120 ≤ i → i < 205184 → goodGap i=true := batchCheck_ok _ 205120 64 (by decide +kernel)
theorem PredecessorsAt205184 : ∀ i, 205184 ≤ i → i < 205248 → goodGap i=true := batchCheck_ok _ 205184 64 (by decide +kernel)
theorem PredecessorsAt205248 : ∀ i, 205248 ≤ i → i < 205312 → goodGap i=true := batchCheck_ok _ 205248 64 (by decide +kernel)
theorem PredecessorsAt205312 : ∀ i, 205312 ≤ i → i < 205376 → goodGap i=true := batchCheck_ok _ 205312 64 (by decide +kernel)
theorem PredecessorsAt205376 : ∀ i, 205376 ≤ i → i < 205440 → goodGap i=true := batchCheck_ok _ 205376 64 (by decide +kernel)
theorem PredecessorsAt205440 : ∀ i, 205440 ≤ i → i < 205504 → goodGap i=true := batchCheck_ok _ 205440 64 (by decide +kernel)
theorem PredecessorsAt205504 : ∀ i, 205504 ≤ i → i < 205568 → goodGap i=true := batchCheck_ok _ 205504 64 (by decide +kernel)
theorem PredecessorsAt205568 : ∀ i, 205568 ≤ i → i < 205632 → goodGap i=true := batchCheck_ok _ 205568 64 (by decide +kernel)
theorem PredecessorsAt205632 : ∀ i, 205632 ≤ i → i < 205696 → goodGap i=true := batchCheck_ok _ 205632 64 (by decide +kernel)
theorem PredecessorsAt205696 : ∀ i, 205696 ≤ i → i < 205760 → goodGap i=true := batchCheck_ok _ 205696 64 (by decide +kernel)
theorem PredecessorsAt205760 : ∀ i, 205760 ≤ i → i < 205824 → goodGap i=true := batchCheck_ok _ 205760 64 (by decide +kernel)
theorem PredecessorsAt205824 : ∀ i, 205824 ≤ i → i < 205888 → goodGap i=true := batchCheck_ok _ 205824 64 (by decide +kernel)
theorem PredecessorsAt205888 : ∀ i, 205888 ≤ i → i < 205952 → goodGap i=true := batchCheck_ok _ 205888 64 (by decide +kernel)
theorem PredecessorsAt205952 : ∀ i, 205952 ≤ i → i < 206016 → goodGap i=true := batchCheck_ok _ 205952 64 (by decide +kernel)
theorem PredecessorsAt206016 : ∀ i, 206016 ≤ i → i < 206080 → goodGap i=true := batchCheck_ok _ 206016 64 (by decide +kernel)
theorem PredecessorsAt206080 : ∀ i, 206080 ≤ i → i < 206144 → goodGap i=true := batchCheck_ok _ 206080 64 (by decide +kernel)
theorem PredecessorsAt206144 : ∀ i, 206144 ≤ i → i < 206208 → goodGap i=true := batchCheck_ok _ 206144 64 (by decide +kernel)
theorem PredecessorsAt206208 : ∀ i, 206208 ≤ i → i < 206272 → goodGap i=true := batchCheck_ok _ 206208 64 (by decide +kernel)
theorem PredecessorsAt206272 : ∀ i, 206272 ≤ i → i < 206336 → goodGap i=true := batchCheck_ok _ 206272 64 (by decide +kernel)
theorem PredecessorsAt206336 : ∀ i, 206336 ≤ i → i < 206400 → goodGap i=true := batchCheck_ok _ 206336 64 (by decide +kernel)
theorem PredecessorsAt206400 : ∀ i, 206400 ≤ i → i < 206464 → goodGap i=true := batchCheck_ok _ 206400 64 (by decide +kernel)
theorem PredecessorsAt206464 : ∀ i, 206464 ≤ i → i < 206528 → goodGap i=true := batchCheck_ok _ 206464 64 (by decide +kernel)
theorem PredecessorsAt206528 : ∀ i, 206528 ≤ i → i < 206592 → goodGap i=true := batchCheck_ok _ 206528 64 (by decide +kernel)
theorem PredecessorsAt206592 : ∀ i, 206592 ≤ i → i < 206656 → goodGap i=true := batchCheck_ok _ 206592 64 (by decide +kernel)
theorem PredecessorsAt206656 : ∀ i, 206656 ≤ i → i < 206720 → goodGap i=true := batchCheck_ok _ 206656 64 (by decide +kernel)
theorem PredecessorsAt206720 : ∀ i, 206720 ≤ i → i < 206784 → goodGap i=true := batchCheck_ok _ 206720 64 (by decide +kernel)
theorem PredecessorsAt206784 : ∀ i, 206784 ≤ i → i < 206848 → goodGap i=true := batchCheck_ok _ 206784 64 (by decide +kernel)
theorem PredecessorsAt204800To204928 : ∀ i, 204800 ≤ i → i < 204928 → goodGap i=true := check_join PredecessorsAt204800 PredecessorsAt204864
theorem PredecessorsAt204928To205056 : ∀ i, 204928 ≤ i → i < 205056 → goodGap i=true := check_join PredecessorsAt204928 PredecessorsAt204992
theorem PredecessorsAt204800To205056 : ∀ i, 204800 ≤ i → i < 205056 → goodGap i=true := check_join PredecessorsAt204800To204928 PredecessorsAt204928To205056
theorem PredecessorsAt205056To205184 : ∀ i, 205056 ≤ i → i < 205184 → goodGap i=true := check_join PredecessorsAt205056 PredecessorsAt205120
theorem PredecessorsAt205184To205312 : ∀ i, 205184 ≤ i → i < 205312 → goodGap i=true := check_join PredecessorsAt205184 PredecessorsAt205248
theorem PredecessorsAt205056To205312 : ∀ i, 205056 ≤ i → i < 205312 → goodGap i=true := check_join PredecessorsAt205056To205184 PredecessorsAt205184To205312
theorem PredecessorsAt204800To205312 : ∀ i, 204800 ≤ i → i < 205312 → goodGap i=true := check_join PredecessorsAt204800To205056 PredecessorsAt205056To205312
theorem PredecessorsAt205312To205440 : ∀ i, 205312 ≤ i → i < 205440 → goodGap i=true := check_join PredecessorsAt205312 PredecessorsAt205376
theorem PredecessorsAt205440To205568 : ∀ i, 205440 ≤ i → i < 205568 → goodGap i=true := check_join PredecessorsAt205440 PredecessorsAt205504
theorem PredecessorsAt205312To205568 : ∀ i, 205312 ≤ i → i < 205568 → goodGap i=true := check_join PredecessorsAt205312To205440 PredecessorsAt205440To205568
theorem PredecessorsAt205568To205696 : ∀ i, 205568 ≤ i → i < 205696 → goodGap i=true := check_join PredecessorsAt205568 PredecessorsAt205632
theorem PredecessorsAt205696To205824 : ∀ i, 205696 ≤ i → i < 205824 → goodGap i=true := check_join PredecessorsAt205696 PredecessorsAt205760
theorem PredecessorsAt205568To205824 : ∀ i, 205568 ≤ i → i < 205824 → goodGap i=true := check_join PredecessorsAt205568To205696 PredecessorsAt205696To205824
theorem PredecessorsAt205312To205824 : ∀ i, 205312 ≤ i → i < 205824 → goodGap i=true := check_join PredecessorsAt205312To205568 PredecessorsAt205568To205824
theorem PredecessorsAt204800To205824 : ∀ i, 204800 ≤ i → i < 205824 → goodGap i=true := check_join PredecessorsAt204800To205312 PredecessorsAt205312To205824
theorem PredecessorsAt205824To205952 : ∀ i, 205824 ≤ i → i < 205952 → goodGap i=true := check_join PredecessorsAt205824 PredecessorsAt205888
theorem PredecessorsAt205952To206080 : ∀ i, 205952 ≤ i → i < 206080 → goodGap i=true := check_join PredecessorsAt205952 PredecessorsAt206016
theorem PredecessorsAt205824To206080 : ∀ i, 205824 ≤ i → i < 206080 → goodGap i=true := check_join PredecessorsAt205824To205952 PredecessorsAt205952To206080
theorem PredecessorsAt206080To206208 : ∀ i, 206080 ≤ i → i < 206208 → goodGap i=true := check_join PredecessorsAt206080 PredecessorsAt206144
theorem PredecessorsAt206208To206336 : ∀ i, 206208 ≤ i → i < 206336 → goodGap i=true := check_join PredecessorsAt206208 PredecessorsAt206272
theorem PredecessorsAt206080To206336 : ∀ i, 206080 ≤ i → i < 206336 → goodGap i=true := check_join PredecessorsAt206080To206208 PredecessorsAt206208To206336
theorem PredecessorsAt205824To206336 : ∀ i, 205824 ≤ i → i < 206336 → goodGap i=true := check_join PredecessorsAt205824To206080 PredecessorsAt206080To206336
theorem PredecessorsAt206336To206464 : ∀ i, 206336 ≤ i → i < 206464 → goodGap i=true := check_join PredecessorsAt206336 PredecessorsAt206400
theorem PredecessorsAt206464To206592 : ∀ i, 206464 ≤ i → i < 206592 → goodGap i=true := check_join PredecessorsAt206464 PredecessorsAt206528
theorem PredecessorsAt206336To206592 : ∀ i, 206336 ≤ i → i < 206592 → goodGap i=true := check_join PredecessorsAt206336To206464 PredecessorsAt206464To206592
theorem PredecessorsAt206592To206720 : ∀ i, 206592 ≤ i → i < 206720 → goodGap i=true := check_join PredecessorsAt206592 PredecessorsAt206656
theorem PredecessorsAt206720To206848 : ∀ i, 206720 ≤ i → i < 206848 → goodGap i=true := check_join PredecessorsAt206720 PredecessorsAt206784
theorem PredecessorsAt206592To206848 : ∀ i, 206592 ≤ i → i < 206848 → goodGap i=true := check_join PredecessorsAt206592To206720 PredecessorsAt206720To206848
theorem PredecessorsAt206336To206848 : ∀ i, 206336 ≤ i → i < 206848 → goodGap i=true := check_join PredecessorsAt206336To206592 PredecessorsAt206592To206848
theorem PredecessorsAt205824To206848 : ∀ i, 205824 ≤ i → i < 206848 → goodGap i=true := check_join PredecessorsAt205824To206336 PredecessorsAt206336To206848
theorem PredecessorsAt204800To206848 : ∀ i, 204800 ≤ i → i < 206848 → goodGap i=true := check_join PredecessorsAt204800To205824 PredecessorsAt205824To206848
end FiroozCount.BaseLookups15
