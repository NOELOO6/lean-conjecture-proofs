import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt301056 : ∀ i, 301056 ≤ i → i < 301120 → goodGap i=true := batchCheck_ok _ 301056 64 (by decide +kernel)
theorem PredecessorsAt301120 : ∀ i, 301120 ≤ i → i < 301184 → goodGap i=true := batchCheck_ok _ 301120 64 (by decide +kernel)
theorem PredecessorsAt301184 : ∀ i, 301184 ≤ i → i < 301248 → goodGap i=true := batchCheck_ok _ 301184 64 (by decide +kernel)
theorem PredecessorsAt301248 : ∀ i, 301248 ≤ i → i < 301312 → goodGap i=true := batchCheck_ok _ 301248 64 (by decide +kernel)
theorem PredecessorsAt301312 : ∀ i, 301312 ≤ i → i < 301376 → goodGap i=true := batchCheck_ok _ 301312 64 (by decide +kernel)
theorem PredecessorsAt301376 : ∀ i, 301376 ≤ i → i < 301440 → goodGap i=true := batchCheck_ok _ 301376 64 (by decide +kernel)
theorem PredecessorsAt301440 : ∀ i, 301440 ≤ i → i < 301504 → goodGap i=true := batchCheck_ok _ 301440 64 (by decide +kernel)
theorem PredecessorsAt301504 : ∀ i, 301504 ≤ i → i < 301568 → goodGap i=true := batchCheck_ok _ 301504 64 (by decide +kernel)
theorem PredecessorsAt301568 : ∀ i, 301568 ≤ i → i < 301632 → goodGap i=true := batchCheck_ok _ 301568 64 (by decide +kernel)
theorem PredecessorsAt301632 : ∀ i, 301632 ≤ i → i < 301696 → goodGap i=true := batchCheck_ok _ 301632 64 (by decide +kernel)
theorem PredecessorsAt301696 : ∀ i, 301696 ≤ i → i < 301760 → goodGap i=true := batchCheck_ok _ 301696 64 (by decide +kernel)
theorem PredecessorsAt301760 : ∀ i, 301760 ≤ i → i < 301824 → goodGap i=true := batchCheck_ok _ 301760 64 (by decide +kernel)
theorem PredecessorsAt301824 : ∀ i, 301824 ≤ i → i < 301888 → goodGap i=true := batchCheck_ok _ 301824 64 (by decide +kernel)
theorem PredecessorsAt301888 : ∀ i, 301888 ≤ i → i < 301952 → goodGap i=true := batchCheck_ok _ 301888 64 (by decide +kernel)
theorem PredecessorsAt301952 : ∀ i, 301952 ≤ i → i < 302016 → goodGap i=true := batchCheck_ok _ 301952 64 (by decide +kernel)
theorem PredecessorsAt302016 : ∀ i, 302016 ≤ i → i < 302080 → goodGap i=true := batchCheck_ok _ 302016 64 (by decide +kernel)
theorem PredecessorsAt302080 : ∀ i, 302080 ≤ i → i < 302144 → goodGap i=true := batchCheck_ok _ 302080 64 (by decide +kernel)
theorem PredecessorsAt302144 : ∀ i, 302144 ≤ i → i < 302208 → goodGap i=true := batchCheck_ok _ 302144 64 (by decide +kernel)
theorem PredecessorsAt302208 : ∀ i, 302208 ≤ i → i < 302272 → goodGap i=true := batchCheck_ok _ 302208 64 (by decide +kernel)
theorem PredecessorsAt302272 : ∀ i, 302272 ≤ i → i < 302336 → goodGap i=true := batchCheck_ok _ 302272 64 (by decide +kernel)
theorem PredecessorsAt302336 : ∀ i, 302336 ≤ i → i < 302400 → goodGap i=true := batchCheck_ok _ 302336 64 (by decide +kernel)
theorem PredecessorsAt302400 : ∀ i, 302400 ≤ i → i < 302464 → goodGap i=true := batchCheck_ok _ 302400 64 (by decide +kernel)
theorem PredecessorsAt302464 : ∀ i, 302464 ≤ i → i < 302528 → goodGap i=true := batchCheck_ok _ 302464 64 (by decide +kernel)
theorem PredecessorsAt302528 : ∀ i, 302528 ≤ i → i < 302592 → goodGap i=true := batchCheck_ok _ 302528 64 (by decide +kernel)
theorem PredecessorsAt302592 : ∀ i, 302592 ≤ i → i < 302656 → goodGap i=true := batchCheck_ok _ 302592 64 (by decide +kernel)
theorem PredecessorsAt302656 : ∀ i, 302656 ≤ i → i < 302720 → goodGap i=true := batchCheck_ok _ 302656 64 (by decide +kernel)
theorem PredecessorsAt302720 : ∀ i, 302720 ≤ i → i < 302784 → goodGap i=true := batchCheck_ok _ 302720 64 (by decide +kernel)
theorem PredecessorsAt302784 : ∀ i, 302784 ≤ i → i < 302848 → goodGap i=true := batchCheck_ok _ 302784 64 (by decide +kernel)
theorem PredecessorsAt302848 : ∀ i, 302848 ≤ i → i < 302912 → goodGap i=true := batchCheck_ok _ 302848 64 (by decide +kernel)
theorem PredecessorsAt302912 : ∀ i, 302912 ≤ i → i < 302976 → goodGap i=true := batchCheck_ok _ 302912 64 (by decide +kernel)
theorem PredecessorsAt302976 : ∀ i, 302976 ≤ i → i < 303040 → goodGap i=true := batchCheck_ok _ 302976 64 (by decide +kernel)
theorem PredecessorsAt303040 : ∀ i, 303040 ≤ i → i < 303104 → goodGap i=true := batchCheck_ok _ 303040 64 (by decide +kernel)
theorem PredecessorsAt301056To301184 : ∀ i, 301056 ≤ i → i < 301184 → goodGap i=true := check_join PredecessorsAt301056 PredecessorsAt301120
theorem PredecessorsAt301184To301312 : ∀ i, 301184 ≤ i → i < 301312 → goodGap i=true := check_join PredecessorsAt301184 PredecessorsAt301248
theorem PredecessorsAt301056To301312 : ∀ i, 301056 ≤ i → i < 301312 → goodGap i=true := check_join PredecessorsAt301056To301184 PredecessorsAt301184To301312
theorem PredecessorsAt301312To301440 : ∀ i, 301312 ≤ i → i < 301440 → goodGap i=true := check_join PredecessorsAt301312 PredecessorsAt301376
theorem PredecessorsAt301440To301568 : ∀ i, 301440 ≤ i → i < 301568 → goodGap i=true := check_join PredecessorsAt301440 PredecessorsAt301504
theorem PredecessorsAt301312To301568 : ∀ i, 301312 ≤ i → i < 301568 → goodGap i=true := check_join PredecessorsAt301312To301440 PredecessorsAt301440To301568
theorem PredecessorsAt301056To301568 : ∀ i, 301056 ≤ i → i < 301568 → goodGap i=true := check_join PredecessorsAt301056To301312 PredecessorsAt301312To301568
theorem PredecessorsAt301568To301696 : ∀ i, 301568 ≤ i → i < 301696 → goodGap i=true := check_join PredecessorsAt301568 PredecessorsAt301632
theorem PredecessorsAt301696To301824 : ∀ i, 301696 ≤ i → i < 301824 → goodGap i=true := check_join PredecessorsAt301696 PredecessorsAt301760
theorem PredecessorsAt301568To301824 : ∀ i, 301568 ≤ i → i < 301824 → goodGap i=true := check_join PredecessorsAt301568To301696 PredecessorsAt301696To301824
theorem PredecessorsAt301824To301952 : ∀ i, 301824 ≤ i → i < 301952 → goodGap i=true := check_join PredecessorsAt301824 PredecessorsAt301888
theorem PredecessorsAt301952To302080 : ∀ i, 301952 ≤ i → i < 302080 → goodGap i=true := check_join PredecessorsAt301952 PredecessorsAt302016
theorem PredecessorsAt301824To302080 : ∀ i, 301824 ≤ i → i < 302080 → goodGap i=true := check_join PredecessorsAt301824To301952 PredecessorsAt301952To302080
theorem PredecessorsAt301568To302080 : ∀ i, 301568 ≤ i → i < 302080 → goodGap i=true := check_join PredecessorsAt301568To301824 PredecessorsAt301824To302080
theorem PredecessorsAt301056To302080 : ∀ i, 301056 ≤ i → i < 302080 → goodGap i=true := check_join PredecessorsAt301056To301568 PredecessorsAt301568To302080
theorem PredecessorsAt302080To302208 : ∀ i, 302080 ≤ i → i < 302208 → goodGap i=true := check_join PredecessorsAt302080 PredecessorsAt302144
theorem PredecessorsAt302208To302336 : ∀ i, 302208 ≤ i → i < 302336 → goodGap i=true := check_join PredecessorsAt302208 PredecessorsAt302272
theorem PredecessorsAt302080To302336 : ∀ i, 302080 ≤ i → i < 302336 → goodGap i=true := check_join PredecessorsAt302080To302208 PredecessorsAt302208To302336
theorem PredecessorsAt302336To302464 : ∀ i, 302336 ≤ i → i < 302464 → goodGap i=true := check_join PredecessorsAt302336 PredecessorsAt302400
theorem PredecessorsAt302464To302592 : ∀ i, 302464 ≤ i → i < 302592 → goodGap i=true := check_join PredecessorsAt302464 PredecessorsAt302528
theorem PredecessorsAt302336To302592 : ∀ i, 302336 ≤ i → i < 302592 → goodGap i=true := check_join PredecessorsAt302336To302464 PredecessorsAt302464To302592
theorem PredecessorsAt302080To302592 : ∀ i, 302080 ≤ i → i < 302592 → goodGap i=true := check_join PredecessorsAt302080To302336 PredecessorsAt302336To302592
theorem PredecessorsAt302592To302720 : ∀ i, 302592 ≤ i → i < 302720 → goodGap i=true := check_join PredecessorsAt302592 PredecessorsAt302656
theorem PredecessorsAt302720To302848 : ∀ i, 302720 ≤ i → i < 302848 → goodGap i=true := check_join PredecessorsAt302720 PredecessorsAt302784
theorem PredecessorsAt302592To302848 : ∀ i, 302592 ≤ i → i < 302848 → goodGap i=true := check_join PredecessorsAt302592To302720 PredecessorsAt302720To302848
theorem PredecessorsAt302848To302976 : ∀ i, 302848 ≤ i → i < 302976 → goodGap i=true := check_join PredecessorsAt302848 PredecessorsAt302912
theorem PredecessorsAt302976To303104 : ∀ i, 302976 ≤ i → i < 303104 → goodGap i=true := check_join PredecessorsAt302976 PredecessorsAt303040
theorem PredecessorsAt302848To303104 : ∀ i, 302848 ≤ i → i < 303104 → goodGap i=true := check_join PredecessorsAt302848To302976 PredecessorsAt302976To303104
theorem PredecessorsAt302592To303104 : ∀ i, 302592 ≤ i → i < 303104 → goodGap i=true := check_join PredecessorsAt302592To302848 PredecessorsAt302848To303104
theorem PredecessorsAt302080To303104 : ∀ i, 302080 ≤ i → i < 303104 → goodGap i=true := check_join PredecessorsAt302080To302592 PredecessorsAt302592To303104
theorem PredecessorsAt301056To303104 : ∀ i, 301056 ≤ i → i < 303104 → goodGap i=true := check_join PredecessorsAt301056To302080 PredecessorsAt302080To303104
end FiroozCount.BaseLookups15
