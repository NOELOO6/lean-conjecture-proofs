import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt61440 : ∀ i, 61440 ≤ i → i < 61504 → goodGap i=true := batchCheck_ok _ 61440 64 (by decide +kernel)
theorem PredecessorsAt61504 : ∀ i, 61504 ≤ i → i < 61568 → goodGap i=true := batchCheck_ok _ 61504 64 (by decide +kernel)
theorem PredecessorsAt61568 : ∀ i, 61568 ≤ i → i < 61632 → goodGap i=true := batchCheck_ok _ 61568 64 (by decide +kernel)
theorem PredecessorsAt61632 : ∀ i, 61632 ≤ i → i < 61696 → goodGap i=true := batchCheck_ok _ 61632 64 (by decide +kernel)
theorem PredecessorsAt61696 : ∀ i, 61696 ≤ i → i < 61760 → goodGap i=true := batchCheck_ok _ 61696 64 (by decide +kernel)
theorem PredecessorsAt61760 : ∀ i, 61760 ≤ i → i < 61824 → goodGap i=true := batchCheck_ok _ 61760 64 (by decide +kernel)
theorem PredecessorsAt61824 : ∀ i, 61824 ≤ i → i < 61888 → goodGap i=true := batchCheck_ok _ 61824 64 (by decide +kernel)
theorem PredecessorsAt61888 : ∀ i, 61888 ≤ i → i < 61952 → goodGap i=true := batchCheck_ok _ 61888 64 (by decide +kernel)
theorem PredecessorsAt61952 : ∀ i, 61952 ≤ i → i < 62016 → goodGap i=true := batchCheck_ok _ 61952 64 (by decide +kernel)
theorem PredecessorsAt62016 : ∀ i, 62016 ≤ i → i < 62080 → goodGap i=true := batchCheck_ok _ 62016 64 (by decide +kernel)
theorem PredecessorsAt62080 : ∀ i, 62080 ≤ i → i < 62144 → goodGap i=true := batchCheck_ok _ 62080 64 (by decide +kernel)
theorem PredecessorsAt62144 : ∀ i, 62144 ≤ i → i < 62208 → goodGap i=true := batchCheck_ok _ 62144 64 (by decide +kernel)
theorem PredecessorsAt62208 : ∀ i, 62208 ≤ i → i < 62272 → goodGap i=true := batchCheck_ok _ 62208 64 (by decide +kernel)
theorem PredecessorsAt62272 : ∀ i, 62272 ≤ i → i < 62336 → goodGap i=true := batchCheck_ok _ 62272 64 (by decide +kernel)
theorem PredecessorsAt62336 : ∀ i, 62336 ≤ i → i < 62400 → goodGap i=true := batchCheck_ok _ 62336 64 (by decide +kernel)
theorem PredecessorsAt62400 : ∀ i, 62400 ≤ i → i < 62464 → goodGap i=true := batchCheck_ok _ 62400 64 (by decide +kernel)
theorem PredecessorsAt62464 : ∀ i, 62464 ≤ i → i < 62528 → goodGap i=true := batchCheck_ok _ 62464 64 (by decide +kernel)
theorem PredecessorsAt62528 : ∀ i, 62528 ≤ i → i < 62592 → goodGap i=true := batchCheck_ok _ 62528 64 (by decide +kernel)
theorem PredecessorsAt62592 : ∀ i, 62592 ≤ i → i < 62656 → goodGap i=true := batchCheck_ok _ 62592 64 (by decide +kernel)
theorem PredecessorsAt62656 : ∀ i, 62656 ≤ i → i < 62720 → goodGap i=true := batchCheck_ok _ 62656 64 (by decide +kernel)
theorem PredecessorsAt62720 : ∀ i, 62720 ≤ i → i < 62784 → goodGap i=true := batchCheck_ok _ 62720 64 (by decide +kernel)
theorem PredecessorsAt62784 : ∀ i, 62784 ≤ i → i < 62848 → goodGap i=true := batchCheck_ok _ 62784 64 (by decide +kernel)
theorem PredecessorsAt62848 : ∀ i, 62848 ≤ i → i < 62912 → goodGap i=true := batchCheck_ok _ 62848 64 (by decide +kernel)
theorem PredecessorsAt62912 : ∀ i, 62912 ≤ i → i < 62976 → goodGap i=true := batchCheck_ok _ 62912 64 (by decide +kernel)
theorem PredecessorsAt62976 : ∀ i, 62976 ≤ i → i < 63040 → goodGap i=true := batchCheck_ok _ 62976 64 (by decide +kernel)
theorem PredecessorsAt63040 : ∀ i, 63040 ≤ i → i < 63104 → goodGap i=true := batchCheck_ok _ 63040 64 (by decide +kernel)
theorem PredecessorsAt63104 : ∀ i, 63104 ≤ i → i < 63168 → goodGap i=true := batchCheck_ok _ 63104 64 (by decide +kernel)
theorem PredecessorsAt63168 : ∀ i, 63168 ≤ i → i < 63232 → goodGap i=true := batchCheck_ok _ 63168 64 (by decide +kernel)
theorem PredecessorsAt63232 : ∀ i, 63232 ≤ i → i < 63296 → goodGap i=true := batchCheck_ok _ 63232 64 (by decide +kernel)
theorem PredecessorsAt63296 : ∀ i, 63296 ≤ i → i < 63360 → goodGap i=true := batchCheck_ok _ 63296 64 (by decide +kernel)
theorem PredecessorsAt63360 : ∀ i, 63360 ≤ i → i < 63424 → goodGap i=true := batchCheck_ok _ 63360 64 (by decide +kernel)
theorem PredecessorsAt63424 : ∀ i, 63424 ≤ i → i < 63488 → goodGap i=true := batchCheck_ok _ 63424 64 (by decide +kernel)
theorem PredecessorsAt61440To61568 : ∀ i, 61440 ≤ i → i < 61568 → goodGap i=true := check_join PredecessorsAt61440 PredecessorsAt61504
theorem PredecessorsAt61568To61696 : ∀ i, 61568 ≤ i → i < 61696 → goodGap i=true := check_join PredecessorsAt61568 PredecessorsAt61632
theorem PredecessorsAt61440To61696 : ∀ i, 61440 ≤ i → i < 61696 → goodGap i=true := check_join PredecessorsAt61440To61568 PredecessorsAt61568To61696
theorem PredecessorsAt61696To61824 : ∀ i, 61696 ≤ i → i < 61824 → goodGap i=true := check_join PredecessorsAt61696 PredecessorsAt61760
theorem PredecessorsAt61824To61952 : ∀ i, 61824 ≤ i → i < 61952 → goodGap i=true := check_join PredecessorsAt61824 PredecessorsAt61888
theorem PredecessorsAt61696To61952 : ∀ i, 61696 ≤ i → i < 61952 → goodGap i=true := check_join PredecessorsAt61696To61824 PredecessorsAt61824To61952
theorem PredecessorsAt61440To61952 : ∀ i, 61440 ≤ i → i < 61952 → goodGap i=true := check_join PredecessorsAt61440To61696 PredecessorsAt61696To61952
theorem PredecessorsAt61952To62080 : ∀ i, 61952 ≤ i → i < 62080 → goodGap i=true := check_join PredecessorsAt61952 PredecessorsAt62016
theorem PredecessorsAt62080To62208 : ∀ i, 62080 ≤ i → i < 62208 → goodGap i=true := check_join PredecessorsAt62080 PredecessorsAt62144
theorem PredecessorsAt61952To62208 : ∀ i, 61952 ≤ i → i < 62208 → goodGap i=true := check_join PredecessorsAt61952To62080 PredecessorsAt62080To62208
theorem PredecessorsAt62208To62336 : ∀ i, 62208 ≤ i → i < 62336 → goodGap i=true := check_join PredecessorsAt62208 PredecessorsAt62272
theorem PredecessorsAt62336To62464 : ∀ i, 62336 ≤ i → i < 62464 → goodGap i=true := check_join PredecessorsAt62336 PredecessorsAt62400
theorem PredecessorsAt62208To62464 : ∀ i, 62208 ≤ i → i < 62464 → goodGap i=true := check_join PredecessorsAt62208To62336 PredecessorsAt62336To62464
theorem PredecessorsAt61952To62464 : ∀ i, 61952 ≤ i → i < 62464 → goodGap i=true := check_join PredecessorsAt61952To62208 PredecessorsAt62208To62464
theorem PredecessorsAt61440To62464 : ∀ i, 61440 ≤ i → i < 62464 → goodGap i=true := check_join PredecessorsAt61440To61952 PredecessorsAt61952To62464
theorem PredecessorsAt62464To62592 : ∀ i, 62464 ≤ i → i < 62592 → goodGap i=true := check_join PredecessorsAt62464 PredecessorsAt62528
theorem PredecessorsAt62592To62720 : ∀ i, 62592 ≤ i → i < 62720 → goodGap i=true := check_join PredecessorsAt62592 PredecessorsAt62656
theorem PredecessorsAt62464To62720 : ∀ i, 62464 ≤ i → i < 62720 → goodGap i=true := check_join PredecessorsAt62464To62592 PredecessorsAt62592To62720
theorem PredecessorsAt62720To62848 : ∀ i, 62720 ≤ i → i < 62848 → goodGap i=true := check_join PredecessorsAt62720 PredecessorsAt62784
theorem PredecessorsAt62848To62976 : ∀ i, 62848 ≤ i → i < 62976 → goodGap i=true := check_join PredecessorsAt62848 PredecessorsAt62912
theorem PredecessorsAt62720To62976 : ∀ i, 62720 ≤ i → i < 62976 → goodGap i=true := check_join PredecessorsAt62720To62848 PredecessorsAt62848To62976
theorem PredecessorsAt62464To62976 : ∀ i, 62464 ≤ i → i < 62976 → goodGap i=true := check_join PredecessorsAt62464To62720 PredecessorsAt62720To62976
theorem PredecessorsAt62976To63104 : ∀ i, 62976 ≤ i → i < 63104 → goodGap i=true := check_join PredecessorsAt62976 PredecessorsAt63040
theorem PredecessorsAt63104To63232 : ∀ i, 63104 ≤ i → i < 63232 → goodGap i=true := check_join PredecessorsAt63104 PredecessorsAt63168
theorem PredecessorsAt62976To63232 : ∀ i, 62976 ≤ i → i < 63232 → goodGap i=true := check_join PredecessorsAt62976To63104 PredecessorsAt63104To63232
theorem PredecessorsAt63232To63360 : ∀ i, 63232 ≤ i → i < 63360 → goodGap i=true := check_join PredecessorsAt63232 PredecessorsAt63296
theorem PredecessorsAt63360To63488 : ∀ i, 63360 ≤ i → i < 63488 → goodGap i=true := check_join PredecessorsAt63360 PredecessorsAt63424
theorem PredecessorsAt63232To63488 : ∀ i, 63232 ≤ i → i < 63488 → goodGap i=true := check_join PredecessorsAt63232To63360 PredecessorsAt63360To63488
theorem PredecessorsAt62976To63488 : ∀ i, 62976 ≤ i → i < 63488 → goodGap i=true := check_join PredecessorsAt62976To63232 PredecessorsAt63232To63488
theorem PredecessorsAt62464To63488 : ∀ i, 62464 ≤ i → i < 63488 → goodGap i=true := check_join PredecessorsAt62464To62976 PredecessorsAt62976To63488
theorem PredecessorsAt61440To63488 : ∀ i, 61440 ≤ i → i < 63488 → goodGap i=true := check_join PredecessorsAt61440To62464 PredecessorsAt62464To63488
end FiroozCount.BaseLookups15
