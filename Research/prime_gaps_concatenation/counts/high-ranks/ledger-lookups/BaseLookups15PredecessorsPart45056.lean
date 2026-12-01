import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt45056 : ∀ i, 45056 ≤ i → i < 45120 → goodGap i=true := batchCheck_ok _ 45056 64 (by decide +kernel)
theorem PredecessorsAt45120 : ∀ i, 45120 ≤ i → i < 45184 → goodGap i=true := batchCheck_ok _ 45120 64 (by decide +kernel)
theorem PredecessorsAt45184 : ∀ i, 45184 ≤ i → i < 45248 → goodGap i=true := batchCheck_ok _ 45184 64 (by decide +kernel)
theorem PredecessorsAt45248 : ∀ i, 45248 ≤ i → i < 45312 → goodGap i=true := batchCheck_ok _ 45248 64 (by decide +kernel)
theorem PredecessorsAt45312 : ∀ i, 45312 ≤ i → i < 45376 → goodGap i=true := batchCheck_ok _ 45312 64 (by decide +kernel)
theorem PredecessorsAt45376 : ∀ i, 45376 ≤ i → i < 45440 → goodGap i=true := batchCheck_ok _ 45376 64 (by decide +kernel)
theorem PredecessorsAt45440 : ∀ i, 45440 ≤ i → i < 45504 → goodGap i=true := batchCheck_ok _ 45440 64 (by decide +kernel)
theorem PredecessorsAt45504 : ∀ i, 45504 ≤ i → i < 45568 → goodGap i=true := batchCheck_ok _ 45504 64 (by decide +kernel)
theorem PredecessorsAt45568 : ∀ i, 45568 ≤ i → i < 45632 → goodGap i=true := batchCheck_ok _ 45568 64 (by decide +kernel)
theorem PredecessorsAt45632 : ∀ i, 45632 ≤ i → i < 45696 → goodGap i=true := batchCheck_ok _ 45632 64 (by decide +kernel)
theorem PredecessorsAt45696 : ∀ i, 45696 ≤ i → i < 45760 → goodGap i=true := batchCheck_ok _ 45696 64 (by decide +kernel)
theorem PredecessorsAt45760 : ∀ i, 45760 ≤ i → i < 45824 → goodGap i=true := batchCheck_ok _ 45760 64 (by decide +kernel)
theorem PredecessorsAt45824 : ∀ i, 45824 ≤ i → i < 45888 → goodGap i=true := batchCheck_ok _ 45824 64 (by decide +kernel)
theorem PredecessorsAt45888 : ∀ i, 45888 ≤ i → i < 45952 → goodGap i=true := batchCheck_ok _ 45888 64 (by decide +kernel)
theorem PredecessorsAt45952 : ∀ i, 45952 ≤ i → i < 46016 → goodGap i=true := batchCheck_ok _ 45952 64 (by decide +kernel)
theorem PredecessorsAt46016 : ∀ i, 46016 ≤ i → i < 46080 → goodGap i=true := batchCheck_ok _ 46016 64 (by decide +kernel)
theorem PredecessorsAt46080 : ∀ i, 46080 ≤ i → i < 46144 → goodGap i=true := batchCheck_ok _ 46080 64 (by decide +kernel)
theorem PredecessorsAt46144 : ∀ i, 46144 ≤ i → i < 46208 → goodGap i=true := batchCheck_ok _ 46144 64 (by decide +kernel)
theorem PredecessorsAt46208 : ∀ i, 46208 ≤ i → i < 46272 → goodGap i=true := batchCheck_ok _ 46208 64 (by decide +kernel)
theorem PredecessorsAt46272 : ∀ i, 46272 ≤ i → i < 46336 → goodGap i=true := batchCheck_ok _ 46272 64 (by decide +kernel)
theorem PredecessorsAt46336 : ∀ i, 46336 ≤ i → i < 46400 → goodGap i=true := batchCheck_ok _ 46336 64 (by decide +kernel)
theorem PredecessorsAt46400 : ∀ i, 46400 ≤ i → i < 46464 → goodGap i=true := batchCheck_ok _ 46400 64 (by decide +kernel)
theorem PredecessorsAt46464 : ∀ i, 46464 ≤ i → i < 46528 → goodGap i=true := batchCheck_ok _ 46464 64 (by decide +kernel)
theorem PredecessorsAt46528 : ∀ i, 46528 ≤ i → i < 46592 → goodGap i=true := batchCheck_ok _ 46528 64 (by decide +kernel)
theorem PredecessorsAt46592 : ∀ i, 46592 ≤ i → i < 46656 → goodGap i=true := batchCheck_ok _ 46592 64 (by decide +kernel)
theorem PredecessorsAt46656 : ∀ i, 46656 ≤ i → i < 46720 → goodGap i=true := batchCheck_ok _ 46656 64 (by decide +kernel)
theorem PredecessorsAt46720 : ∀ i, 46720 ≤ i → i < 46784 → goodGap i=true := batchCheck_ok _ 46720 64 (by decide +kernel)
theorem PredecessorsAt46784 : ∀ i, 46784 ≤ i → i < 46848 → goodGap i=true := batchCheck_ok _ 46784 64 (by decide +kernel)
theorem PredecessorsAt46848 : ∀ i, 46848 ≤ i → i < 46912 → goodGap i=true := batchCheck_ok _ 46848 64 (by decide +kernel)
theorem PredecessorsAt46912 : ∀ i, 46912 ≤ i → i < 46976 → goodGap i=true := batchCheck_ok _ 46912 64 (by decide +kernel)
theorem PredecessorsAt46976 : ∀ i, 46976 ≤ i → i < 47040 → goodGap i=true := batchCheck_ok _ 46976 64 (by decide +kernel)
theorem PredecessorsAt47040 : ∀ i, 47040 ≤ i → i < 47104 → goodGap i=true := batchCheck_ok _ 47040 64 (by decide +kernel)
theorem PredecessorsAt45056To45184 : ∀ i, 45056 ≤ i → i < 45184 → goodGap i=true := check_join PredecessorsAt45056 PredecessorsAt45120
theorem PredecessorsAt45184To45312 : ∀ i, 45184 ≤ i → i < 45312 → goodGap i=true := check_join PredecessorsAt45184 PredecessorsAt45248
theorem PredecessorsAt45056To45312 : ∀ i, 45056 ≤ i → i < 45312 → goodGap i=true := check_join PredecessorsAt45056To45184 PredecessorsAt45184To45312
theorem PredecessorsAt45312To45440 : ∀ i, 45312 ≤ i → i < 45440 → goodGap i=true := check_join PredecessorsAt45312 PredecessorsAt45376
theorem PredecessorsAt45440To45568 : ∀ i, 45440 ≤ i → i < 45568 → goodGap i=true := check_join PredecessorsAt45440 PredecessorsAt45504
theorem PredecessorsAt45312To45568 : ∀ i, 45312 ≤ i → i < 45568 → goodGap i=true := check_join PredecessorsAt45312To45440 PredecessorsAt45440To45568
theorem PredecessorsAt45056To45568 : ∀ i, 45056 ≤ i → i < 45568 → goodGap i=true := check_join PredecessorsAt45056To45312 PredecessorsAt45312To45568
theorem PredecessorsAt45568To45696 : ∀ i, 45568 ≤ i → i < 45696 → goodGap i=true := check_join PredecessorsAt45568 PredecessorsAt45632
theorem PredecessorsAt45696To45824 : ∀ i, 45696 ≤ i → i < 45824 → goodGap i=true := check_join PredecessorsAt45696 PredecessorsAt45760
theorem PredecessorsAt45568To45824 : ∀ i, 45568 ≤ i → i < 45824 → goodGap i=true := check_join PredecessorsAt45568To45696 PredecessorsAt45696To45824
theorem PredecessorsAt45824To45952 : ∀ i, 45824 ≤ i → i < 45952 → goodGap i=true := check_join PredecessorsAt45824 PredecessorsAt45888
theorem PredecessorsAt45952To46080 : ∀ i, 45952 ≤ i → i < 46080 → goodGap i=true := check_join PredecessorsAt45952 PredecessorsAt46016
theorem PredecessorsAt45824To46080 : ∀ i, 45824 ≤ i → i < 46080 → goodGap i=true := check_join PredecessorsAt45824To45952 PredecessorsAt45952To46080
theorem PredecessorsAt45568To46080 : ∀ i, 45568 ≤ i → i < 46080 → goodGap i=true := check_join PredecessorsAt45568To45824 PredecessorsAt45824To46080
theorem PredecessorsAt45056To46080 : ∀ i, 45056 ≤ i → i < 46080 → goodGap i=true := check_join PredecessorsAt45056To45568 PredecessorsAt45568To46080
theorem PredecessorsAt46080To46208 : ∀ i, 46080 ≤ i → i < 46208 → goodGap i=true := check_join PredecessorsAt46080 PredecessorsAt46144
theorem PredecessorsAt46208To46336 : ∀ i, 46208 ≤ i → i < 46336 → goodGap i=true := check_join PredecessorsAt46208 PredecessorsAt46272
theorem PredecessorsAt46080To46336 : ∀ i, 46080 ≤ i → i < 46336 → goodGap i=true := check_join PredecessorsAt46080To46208 PredecessorsAt46208To46336
theorem PredecessorsAt46336To46464 : ∀ i, 46336 ≤ i → i < 46464 → goodGap i=true := check_join PredecessorsAt46336 PredecessorsAt46400
theorem PredecessorsAt46464To46592 : ∀ i, 46464 ≤ i → i < 46592 → goodGap i=true := check_join PredecessorsAt46464 PredecessorsAt46528
theorem PredecessorsAt46336To46592 : ∀ i, 46336 ≤ i → i < 46592 → goodGap i=true := check_join PredecessorsAt46336To46464 PredecessorsAt46464To46592
theorem PredecessorsAt46080To46592 : ∀ i, 46080 ≤ i → i < 46592 → goodGap i=true := check_join PredecessorsAt46080To46336 PredecessorsAt46336To46592
theorem PredecessorsAt46592To46720 : ∀ i, 46592 ≤ i → i < 46720 → goodGap i=true := check_join PredecessorsAt46592 PredecessorsAt46656
theorem PredecessorsAt46720To46848 : ∀ i, 46720 ≤ i → i < 46848 → goodGap i=true := check_join PredecessorsAt46720 PredecessorsAt46784
theorem PredecessorsAt46592To46848 : ∀ i, 46592 ≤ i → i < 46848 → goodGap i=true := check_join PredecessorsAt46592To46720 PredecessorsAt46720To46848
theorem PredecessorsAt46848To46976 : ∀ i, 46848 ≤ i → i < 46976 → goodGap i=true := check_join PredecessorsAt46848 PredecessorsAt46912
theorem PredecessorsAt46976To47104 : ∀ i, 46976 ≤ i → i < 47104 → goodGap i=true := check_join PredecessorsAt46976 PredecessorsAt47040
theorem PredecessorsAt46848To47104 : ∀ i, 46848 ≤ i → i < 47104 → goodGap i=true := check_join PredecessorsAt46848To46976 PredecessorsAt46976To47104
theorem PredecessorsAt46592To47104 : ∀ i, 46592 ≤ i → i < 47104 → goodGap i=true := check_join PredecessorsAt46592To46848 PredecessorsAt46848To47104
theorem PredecessorsAt46080To47104 : ∀ i, 46080 ≤ i → i < 47104 → goodGap i=true := check_join PredecessorsAt46080To46592 PredecessorsAt46592To47104
theorem PredecessorsAt45056To47104 : ∀ i, 45056 ≤ i → i < 47104 → goodGap i=true := check_join PredecessorsAt45056To46080 PredecessorsAt46080To47104
end FiroozCount.BaseLookups15
