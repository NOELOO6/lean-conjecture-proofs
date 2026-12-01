import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt26624 : ∀ i, 26624 ≤ i → i < 26688 → goodGap i=true := batchCheck_ok _ 26624 64 (by decide +kernel)
theorem PredecessorsAt26688 : ∀ i, 26688 ≤ i → i < 26752 → goodGap i=true := batchCheck_ok _ 26688 64 (by decide +kernel)
theorem PredecessorsAt26752 : ∀ i, 26752 ≤ i → i < 26816 → goodGap i=true := batchCheck_ok _ 26752 64 (by decide +kernel)
theorem PredecessorsAt26816 : ∀ i, 26816 ≤ i → i < 26880 → goodGap i=true := batchCheck_ok _ 26816 64 (by decide +kernel)
theorem PredecessorsAt26880 : ∀ i, 26880 ≤ i → i < 26944 → goodGap i=true := batchCheck_ok _ 26880 64 (by decide +kernel)
theorem PredecessorsAt26944 : ∀ i, 26944 ≤ i → i < 27008 → goodGap i=true := batchCheck_ok _ 26944 64 (by decide +kernel)
theorem PredecessorsAt27008 : ∀ i, 27008 ≤ i → i < 27072 → goodGap i=true := batchCheck_ok _ 27008 64 (by decide +kernel)
theorem PredecessorsAt27072 : ∀ i, 27072 ≤ i → i < 27136 → goodGap i=true := batchCheck_ok _ 27072 64 (by decide +kernel)
theorem PredecessorsAt27136 : ∀ i, 27136 ≤ i → i < 27200 → goodGap i=true := batchCheck_ok _ 27136 64 (by decide +kernel)
theorem PredecessorsAt27200 : ∀ i, 27200 ≤ i → i < 27264 → goodGap i=true := batchCheck_ok _ 27200 64 (by decide +kernel)
theorem PredecessorsAt27264 : ∀ i, 27264 ≤ i → i < 27328 → goodGap i=true := batchCheck_ok _ 27264 64 (by decide +kernel)
theorem PredecessorsAt27328 : ∀ i, 27328 ≤ i → i < 27392 → goodGap i=true := batchCheck_ok _ 27328 64 (by decide +kernel)
theorem PredecessorsAt27392 : ∀ i, 27392 ≤ i → i < 27456 → goodGap i=true := batchCheck_ok _ 27392 64 (by decide +kernel)
theorem PredecessorsAt27456 : ∀ i, 27456 ≤ i → i < 27520 → goodGap i=true := batchCheck_ok _ 27456 64 (by decide +kernel)
theorem PredecessorsAt27520 : ∀ i, 27520 ≤ i → i < 27584 → goodGap i=true := batchCheck_ok _ 27520 64 (by decide +kernel)
theorem PredecessorsAt27584 : ∀ i, 27584 ≤ i → i < 27648 → goodGap i=true := batchCheck_ok _ 27584 64 (by decide +kernel)
theorem PredecessorsAt27648 : ∀ i, 27648 ≤ i → i < 27712 → goodGap i=true := batchCheck_ok _ 27648 64 (by decide +kernel)
theorem PredecessorsAt27712 : ∀ i, 27712 ≤ i → i < 27776 → goodGap i=true := batchCheck_ok _ 27712 64 (by decide +kernel)
theorem PredecessorsAt27776 : ∀ i, 27776 ≤ i → i < 27840 → goodGap i=true := batchCheck_ok _ 27776 64 (by decide +kernel)
theorem PredecessorsAt27840 : ∀ i, 27840 ≤ i → i < 27904 → goodGap i=true := batchCheck_ok _ 27840 64 (by decide +kernel)
theorem PredecessorsAt27904 : ∀ i, 27904 ≤ i → i < 27968 → goodGap i=true := batchCheck_ok _ 27904 64 (by decide +kernel)
theorem PredecessorsAt27968 : ∀ i, 27968 ≤ i → i < 28032 → goodGap i=true := batchCheck_ok _ 27968 64 (by decide +kernel)
theorem PredecessorsAt28032 : ∀ i, 28032 ≤ i → i < 28096 → goodGap i=true := batchCheck_ok _ 28032 64 (by decide +kernel)
theorem PredecessorsAt28096 : ∀ i, 28096 ≤ i → i < 28160 → goodGap i=true := batchCheck_ok _ 28096 64 (by decide +kernel)
theorem PredecessorsAt28160 : ∀ i, 28160 ≤ i → i < 28224 → goodGap i=true := batchCheck_ok _ 28160 64 (by decide +kernel)
theorem PredecessorsAt28224 : ∀ i, 28224 ≤ i → i < 28288 → goodGap i=true := batchCheck_ok _ 28224 64 (by decide +kernel)
theorem PredecessorsAt28288 : ∀ i, 28288 ≤ i → i < 28352 → goodGap i=true := batchCheck_ok _ 28288 64 (by decide +kernel)
theorem PredecessorsAt28352 : ∀ i, 28352 ≤ i → i < 28416 → goodGap i=true := batchCheck_ok _ 28352 64 (by decide +kernel)
theorem PredecessorsAt28416 : ∀ i, 28416 ≤ i → i < 28480 → goodGap i=true := batchCheck_ok _ 28416 64 (by decide +kernel)
theorem PredecessorsAt28480 : ∀ i, 28480 ≤ i → i < 28544 → goodGap i=true := batchCheck_ok _ 28480 64 (by decide +kernel)
theorem PredecessorsAt28544 : ∀ i, 28544 ≤ i → i < 28608 → goodGap i=true := batchCheck_ok _ 28544 64 (by decide +kernel)
theorem PredecessorsAt28608 : ∀ i, 28608 ≤ i → i < 28672 → goodGap i=true := batchCheck_ok _ 28608 64 (by decide +kernel)
theorem PredecessorsAt26624To26752 : ∀ i, 26624 ≤ i → i < 26752 → goodGap i=true := check_join PredecessorsAt26624 PredecessorsAt26688
theorem PredecessorsAt26752To26880 : ∀ i, 26752 ≤ i → i < 26880 → goodGap i=true := check_join PredecessorsAt26752 PredecessorsAt26816
theorem PredecessorsAt26624To26880 : ∀ i, 26624 ≤ i → i < 26880 → goodGap i=true := check_join PredecessorsAt26624To26752 PredecessorsAt26752To26880
theorem PredecessorsAt26880To27008 : ∀ i, 26880 ≤ i → i < 27008 → goodGap i=true := check_join PredecessorsAt26880 PredecessorsAt26944
theorem PredecessorsAt27008To27136 : ∀ i, 27008 ≤ i → i < 27136 → goodGap i=true := check_join PredecessorsAt27008 PredecessorsAt27072
theorem PredecessorsAt26880To27136 : ∀ i, 26880 ≤ i → i < 27136 → goodGap i=true := check_join PredecessorsAt26880To27008 PredecessorsAt27008To27136
theorem PredecessorsAt26624To27136 : ∀ i, 26624 ≤ i → i < 27136 → goodGap i=true := check_join PredecessorsAt26624To26880 PredecessorsAt26880To27136
theorem PredecessorsAt27136To27264 : ∀ i, 27136 ≤ i → i < 27264 → goodGap i=true := check_join PredecessorsAt27136 PredecessorsAt27200
theorem PredecessorsAt27264To27392 : ∀ i, 27264 ≤ i → i < 27392 → goodGap i=true := check_join PredecessorsAt27264 PredecessorsAt27328
theorem PredecessorsAt27136To27392 : ∀ i, 27136 ≤ i → i < 27392 → goodGap i=true := check_join PredecessorsAt27136To27264 PredecessorsAt27264To27392
theorem PredecessorsAt27392To27520 : ∀ i, 27392 ≤ i → i < 27520 → goodGap i=true := check_join PredecessorsAt27392 PredecessorsAt27456
theorem PredecessorsAt27520To27648 : ∀ i, 27520 ≤ i → i < 27648 → goodGap i=true := check_join PredecessorsAt27520 PredecessorsAt27584
theorem PredecessorsAt27392To27648 : ∀ i, 27392 ≤ i → i < 27648 → goodGap i=true := check_join PredecessorsAt27392To27520 PredecessorsAt27520To27648
theorem PredecessorsAt27136To27648 : ∀ i, 27136 ≤ i → i < 27648 → goodGap i=true := check_join PredecessorsAt27136To27392 PredecessorsAt27392To27648
theorem PredecessorsAt26624To27648 : ∀ i, 26624 ≤ i → i < 27648 → goodGap i=true := check_join PredecessorsAt26624To27136 PredecessorsAt27136To27648
theorem PredecessorsAt27648To27776 : ∀ i, 27648 ≤ i → i < 27776 → goodGap i=true := check_join PredecessorsAt27648 PredecessorsAt27712
theorem PredecessorsAt27776To27904 : ∀ i, 27776 ≤ i → i < 27904 → goodGap i=true := check_join PredecessorsAt27776 PredecessorsAt27840
theorem PredecessorsAt27648To27904 : ∀ i, 27648 ≤ i → i < 27904 → goodGap i=true := check_join PredecessorsAt27648To27776 PredecessorsAt27776To27904
theorem PredecessorsAt27904To28032 : ∀ i, 27904 ≤ i → i < 28032 → goodGap i=true := check_join PredecessorsAt27904 PredecessorsAt27968
theorem PredecessorsAt28032To28160 : ∀ i, 28032 ≤ i → i < 28160 → goodGap i=true := check_join PredecessorsAt28032 PredecessorsAt28096
theorem PredecessorsAt27904To28160 : ∀ i, 27904 ≤ i → i < 28160 → goodGap i=true := check_join PredecessorsAt27904To28032 PredecessorsAt28032To28160
theorem PredecessorsAt27648To28160 : ∀ i, 27648 ≤ i → i < 28160 → goodGap i=true := check_join PredecessorsAt27648To27904 PredecessorsAt27904To28160
theorem PredecessorsAt28160To28288 : ∀ i, 28160 ≤ i → i < 28288 → goodGap i=true := check_join PredecessorsAt28160 PredecessorsAt28224
theorem PredecessorsAt28288To28416 : ∀ i, 28288 ≤ i → i < 28416 → goodGap i=true := check_join PredecessorsAt28288 PredecessorsAt28352
theorem PredecessorsAt28160To28416 : ∀ i, 28160 ≤ i → i < 28416 → goodGap i=true := check_join PredecessorsAt28160To28288 PredecessorsAt28288To28416
theorem PredecessorsAt28416To28544 : ∀ i, 28416 ≤ i → i < 28544 → goodGap i=true := check_join PredecessorsAt28416 PredecessorsAt28480
theorem PredecessorsAt28544To28672 : ∀ i, 28544 ≤ i → i < 28672 → goodGap i=true := check_join PredecessorsAt28544 PredecessorsAt28608
theorem PredecessorsAt28416To28672 : ∀ i, 28416 ≤ i → i < 28672 → goodGap i=true := check_join PredecessorsAt28416To28544 PredecessorsAt28544To28672
theorem PredecessorsAt28160To28672 : ∀ i, 28160 ≤ i → i < 28672 → goodGap i=true := check_join PredecessorsAt28160To28416 PredecessorsAt28416To28672
theorem PredecessorsAt27648To28672 : ∀ i, 27648 ≤ i → i < 28672 → goodGap i=true := check_join PredecessorsAt27648To28160 PredecessorsAt28160To28672
theorem PredecessorsAt26624To28672 : ∀ i, 26624 ≤ i → i < 28672 → goodGap i=true := check_join PredecessorsAt26624To27648 PredecessorsAt27648To28672
end FiroozCount.BaseLookups15
