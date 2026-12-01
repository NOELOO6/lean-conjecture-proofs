import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt380928 : ∀ i, 380928 ≤ i → i < 380992 → goodGap i=true := batchCheck_ok _ 380928 64 (by decide +kernel)
theorem PredecessorsAt380992 : ∀ i, 380992 ≤ i → i < 381056 → goodGap i=true := batchCheck_ok _ 380992 64 (by decide +kernel)
theorem PredecessorsAt381056 : ∀ i, 381056 ≤ i → i < 381120 → goodGap i=true := batchCheck_ok _ 381056 64 (by decide +kernel)
theorem PredecessorsAt381120 : ∀ i, 381120 ≤ i → i < 381184 → goodGap i=true := batchCheck_ok _ 381120 64 (by decide +kernel)
theorem PredecessorsAt381184 : ∀ i, 381184 ≤ i → i < 381248 → goodGap i=true := batchCheck_ok _ 381184 64 (by decide +kernel)
theorem PredecessorsAt381248 : ∀ i, 381248 ≤ i → i < 381312 → goodGap i=true := batchCheck_ok _ 381248 64 (by decide +kernel)
theorem PredecessorsAt381312 : ∀ i, 381312 ≤ i → i < 381376 → goodGap i=true := batchCheck_ok _ 381312 64 (by decide +kernel)
theorem PredecessorsAt381376 : ∀ i, 381376 ≤ i → i < 381440 → goodGap i=true := batchCheck_ok _ 381376 64 (by decide +kernel)
theorem PredecessorsAt381440 : ∀ i, 381440 ≤ i → i < 381504 → goodGap i=true := batchCheck_ok _ 381440 64 (by decide +kernel)
theorem PredecessorsAt381504 : ∀ i, 381504 ≤ i → i < 381568 → goodGap i=true := batchCheck_ok _ 381504 64 (by decide +kernel)
theorem PredecessorsAt381568 : ∀ i, 381568 ≤ i → i < 381632 → goodGap i=true := batchCheck_ok _ 381568 64 (by decide +kernel)
theorem PredecessorsAt381632 : ∀ i, 381632 ≤ i → i < 381696 → goodGap i=true := batchCheck_ok _ 381632 64 (by decide +kernel)
theorem PredecessorsAt381696 : ∀ i, 381696 ≤ i → i < 381760 → goodGap i=true := batchCheck_ok _ 381696 64 (by decide +kernel)
theorem PredecessorsAt381760 : ∀ i, 381760 ≤ i → i < 381824 → goodGap i=true := batchCheck_ok _ 381760 64 (by decide +kernel)
theorem PredecessorsAt381824 : ∀ i, 381824 ≤ i → i < 381888 → goodGap i=true := batchCheck_ok _ 381824 64 (by decide +kernel)
theorem PredecessorsAt381888 : ∀ i, 381888 ≤ i → i < 381952 → goodGap i=true := batchCheck_ok _ 381888 64 (by decide +kernel)
theorem PredecessorsAt381952 : ∀ i, 381952 ≤ i → i < 382016 → goodGap i=true := batchCheck_ok _ 381952 64 (by decide +kernel)
theorem PredecessorsAt382016 : ∀ i, 382016 ≤ i → i < 382080 → goodGap i=true := batchCheck_ok _ 382016 64 (by decide +kernel)
theorem PredecessorsAt382080 : ∀ i, 382080 ≤ i → i < 382144 → goodGap i=true := batchCheck_ok _ 382080 64 (by decide +kernel)
theorem PredecessorsAt382144 : ∀ i, 382144 ≤ i → i < 382208 → goodGap i=true := batchCheck_ok _ 382144 64 (by decide +kernel)
theorem PredecessorsAt382208 : ∀ i, 382208 ≤ i → i < 382272 → goodGap i=true := batchCheck_ok _ 382208 64 (by decide +kernel)
theorem PredecessorsAt382272 : ∀ i, 382272 ≤ i → i < 382336 → goodGap i=true := batchCheck_ok _ 382272 64 (by decide +kernel)
theorem PredecessorsAt382336 : ∀ i, 382336 ≤ i → i < 382400 → goodGap i=true := batchCheck_ok _ 382336 64 (by decide +kernel)
theorem PredecessorsAt382400 : ∀ i, 382400 ≤ i → i < 382464 → goodGap i=true := batchCheck_ok _ 382400 64 (by decide +kernel)
theorem PredecessorsAt382464 : ∀ i, 382464 ≤ i → i < 382528 → goodGap i=true := batchCheck_ok _ 382464 64 (by decide +kernel)
theorem PredecessorsAt382528 : ∀ i, 382528 ≤ i → i < 382592 → goodGap i=true := batchCheck_ok _ 382528 64 (by decide +kernel)
theorem PredecessorsAt382592 : ∀ i, 382592 ≤ i → i < 382656 → goodGap i=true := batchCheck_ok _ 382592 64 (by decide +kernel)
theorem PredecessorsAt382656 : ∀ i, 382656 ≤ i → i < 382720 → goodGap i=true := batchCheck_ok _ 382656 64 (by decide +kernel)
theorem PredecessorsAt382720 : ∀ i, 382720 ≤ i → i < 382784 → goodGap i=true := batchCheck_ok _ 382720 64 (by decide +kernel)
theorem PredecessorsAt382784 : ∀ i, 382784 ≤ i → i < 382848 → goodGap i=true := batchCheck_ok _ 382784 64 (by decide +kernel)
theorem PredecessorsAt382848 : ∀ i, 382848 ≤ i → i < 382912 → goodGap i=true := batchCheck_ok _ 382848 64 (by decide +kernel)
theorem PredecessorsAt382912 : ∀ i, 382912 ≤ i → i < 382976 → goodGap i=true := batchCheck_ok _ 382912 64 (by decide +kernel)
theorem PredecessorsAt380928To381056 : ∀ i, 380928 ≤ i → i < 381056 → goodGap i=true := check_join PredecessorsAt380928 PredecessorsAt380992
theorem PredecessorsAt381056To381184 : ∀ i, 381056 ≤ i → i < 381184 → goodGap i=true := check_join PredecessorsAt381056 PredecessorsAt381120
theorem PredecessorsAt380928To381184 : ∀ i, 380928 ≤ i → i < 381184 → goodGap i=true := check_join PredecessorsAt380928To381056 PredecessorsAt381056To381184
theorem PredecessorsAt381184To381312 : ∀ i, 381184 ≤ i → i < 381312 → goodGap i=true := check_join PredecessorsAt381184 PredecessorsAt381248
theorem PredecessorsAt381312To381440 : ∀ i, 381312 ≤ i → i < 381440 → goodGap i=true := check_join PredecessorsAt381312 PredecessorsAt381376
theorem PredecessorsAt381184To381440 : ∀ i, 381184 ≤ i → i < 381440 → goodGap i=true := check_join PredecessorsAt381184To381312 PredecessorsAt381312To381440
theorem PredecessorsAt380928To381440 : ∀ i, 380928 ≤ i → i < 381440 → goodGap i=true := check_join PredecessorsAt380928To381184 PredecessorsAt381184To381440
theorem PredecessorsAt381440To381568 : ∀ i, 381440 ≤ i → i < 381568 → goodGap i=true := check_join PredecessorsAt381440 PredecessorsAt381504
theorem PredecessorsAt381568To381696 : ∀ i, 381568 ≤ i → i < 381696 → goodGap i=true := check_join PredecessorsAt381568 PredecessorsAt381632
theorem PredecessorsAt381440To381696 : ∀ i, 381440 ≤ i → i < 381696 → goodGap i=true := check_join PredecessorsAt381440To381568 PredecessorsAt381568To381696
theorem PredecessorsAt381696To381824 : ∀ i, 381696 ≤ i → i < 381824 → goodGap i=true := check_join PredecessorsAt381696 PredecessorsAt381760
theorem PredecessorsAt381824To381952 : ∀ i, 381824 ≤ i → i < 381952 → goodGap i=true := check_join PredecessorsAt381824 PredecessorsAt381888
theorem PredecessorsAt381696To381952 : ∀ i, 381696 ≤ i → i < 381952 → goodGap i=true := check_join PredecessorsAt381696To381824 PredecessorsAt381824To381952
theorem PredecessorsAt381440To381952 : ∀ i, 381440 ≤ i → i < 381952 → goodGap i=true := check_join PredecessorsAt381440To381696 PredecessorsAt381696To381952
theorem PredecessorsAt380928To381952 : ∀ i, 380928 ≤ i → i < 381952 → goodGap i=true := check_join PredecessorsAt380928To381440 PredecessorsAt381440To381952
theorem PredecessorsAt381952To382080 : ∀ i, 381952 ≤ i → i < 382080 → goodGap i=true := check_join PredecessorsAt381952 PredecessorsAt382016
theorem PredecessorsAt382080To382208 : ∀ i, 382080 ≤ i → i < 382208 → goodGap i=true := check_join PredecessorsAt382080 PredecessorsAt382144
theorem PredecessorsAt381952To382208 : ∀ i, 381952 ≤ i → i < 382208 → goodGap i=true := check_join PredecessorsAt381952To382080 PredecessorsAt382080To382208
theorem PredecessorsAt382208To382336 : ∀ i, 382208 ≤ i → i < 382336 → goodGap i=true := check_join PredecessorsAt382208 PredecessorsAt382272
theorem PredecessorsAt382336To382464 : ∀ i, 382336 ≤ i → i < 382464 → goodGap i=true := check_join PredecessorsAt382336 PredecessorsAt382400
theorem PredecessorsAt382208To382464 : ∀ i, 382208 ≤ i → i < 382464 → goodGap i=true := check_join PredecessorsAt382208To382336 PredecessorsAt382336To382464
theorem PredecessorsAt381952To382464 : ∀ i, 381952 ≤ i → i < 382464 → goodGap i=true := check_join PredecessorsAt381952To382208 PredecessorsAt382208To382464
theorem PredecessorsAt382464To382592 : ∀ i, 382464 ≤ i → i < 382592 → goodGap i=true := check_join PredecessorsAt382464 PredecessorsAt382528
theorem PredecessorsAt382592To382720 : ∀ i, 382592 ≤ i → i < 382720 → goodGap i=true := check_join PredecessorsAt382592 PredecessorsAt382656
theorem PredecessorsAt382464To382720 : ∀ i, 382464 ≤ i → i < 382720 → goodGap i=true := check_join PredecessorsAt382464To382592 PredecessorsAt382592To382720
theorem PredecessorsAt382720To382848 : ∀ i, 382720 ≤ i → i < 382848 → goodGap i=true := check_join PredecessorsAt382720 PredecessorsAt382784
theorem PredecessorsAt382848To382976 : ∀ i, 382848 ≤ i → i < 382976 → goodGap i=true := check_join PredecessorsAt382848 PredecessorsAt382912
theorem PredecessorsAt382720To382976 : ∀ i, 382720 ≤ i → i < 382976 → goodGap i=true := check_join PredecessorsAt382720To382848 PredecessorsAt382848To382976
theorem PredecessorsAt382464To382976 : ∀ i, 382464 ≤ i → i < 382976 → goodGap i=true := check_join PredecessorsAt382464To382720 PredecessorsAt382720To382976
theorem PredecessorsAt381952To382976 : ∀ i, 381952 ≤ i → i < 382976 → goodGap i=true := check_join PredecessorsAt381952To382464 PredecessorsAt382464To382976
theorem PredecessorsAt380928To382976 : ∀ i, 380928 ≤ i → i < 382976 → goodGap i=true := check_join PredecessorsAt380928To381952 PredecessorsAt381952To382976
end FiroozCount.BaseLookups15
