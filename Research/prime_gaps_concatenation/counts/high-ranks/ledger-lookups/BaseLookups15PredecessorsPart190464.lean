import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt190464 : ∀ i, 190464 ≤ i → i < 190528 → goodGap i=true := batchCheck_ok _ 190464 64 (by decide +kernel)
theorem PredecessorsAt190528 : ∀ i, 190528 ≤ i → i < 190592 → goodGap i=true := batchCheck_ok _ 190528 64 (by decide +kernel)
theorem PredecessorsAt190592 : ∀ i, 190592 ≤ i → i < 190656 → goodGap i=true := batchCheck_ok _ 190592 64 (by decide +kernel)
theorem PredecessorsAt190656 : ∀ i, 190656 ≤ i → i < 190720 → goodGap i=true := batchCheck_ok _ 190656 64 (by decide +kernel)
theorem PredecessorsAt190720 : ∀ i, 190720 ≤ i → i < 190784 → goodGap i=true := batchCheck_ok _ 190720 64 (by decide +kernel)
theorem PredecessorsAt190784 : ∀ i, 190784 ≤ i → i < 190848 → goodGap i=true := batchCheck_ok _ 190784 64 (by decide +kernel)
theorem PredecessorsAt190848 : ∀ i, 190848 ≤ i → i < 190912 → goodGap i=true := batchCheck_ok _ 190848 64 (by decide +kernel)
theorem PredecessorsAt190912 : ∀ i, 190912 ≤ i → i < 190976 → goodGap i=true := batchCheck_ok _ 190912 64 (by decide +kernel)
theorem PredecessorsAt190976 : ∀ i, 190976 ≤ i → i < 191040 → goodGap i=true := batchCheck_ok _ 190976 64 (by decide +kernel)
theorem PredecessorsAt191040 : ∀ i, 191040 ≤ i → i < 191104 → goodGap i=true := batchCheck_ok _ 191040 64 (by decide +kernel)
theorem PredecessorsAt191104 : ∀ i, 191104 ≤ i → i < 191168 → goodGap i=true := batchCheck_ok _ 191104 64 (by decide +kernel)
theorem PredecessorsAt191168 : ∀ i, 191168 ≤ i → i < 191232 → goodGap i=true := batchCheck_ok _ 191168 64 (by decide +kernel)
theorem PredecessorsAt191232 : ∀ i, 191232 ≤ i → i < 191296 → goodGap i=true := batchCheck_ok _ 191232 64 (by decide +kernel)
theorem PredecessorsAt191296 : ∀ i, 191296 ≤ i → i < 191360 → goodGap i=true := batchCheck_ok _ 191296 64 (by decide +kernel)
theorem PredecessorsAt191360 : ∀ i, 191360 ≤ i → i < 191424 → goodGap i=true := batchCheck_ok _ 191360 64 (by decide +kernel)
theorem PredecessorsAt191424 : ∀ i, 191424 ≤ i → i < 191488 → goodGap i=true := batchCheck_ok _ 191424 64 (by decide +kernel)
theorem PredecessorsAt191488 : ∀ i, 191488 ≤ i → i < 191552 → goodGap i=true := batchCheck_ok _ 191488 64 (by decide +kernel)
theorem PredecessorsAt191552 : ∀ i, 191552 ≤ i → i < 191616 → goodGap i=true := batchCheck_ok _ 191552 64 (by decide +kernel)
theorem PredecessorsAt191616 : ∀ i, 191616 ≤ i → i < 191680 → goodGap i=true := batchCheck_ok _ 191616 64 (by decide +kernel)
theorem PredecessorsAt191680 : ∀ i, 191680 ≤ i → i < 191744 → goodGap i=true := batchCheck_ok _ 191680 64 (by decide +kernel)
theorem PredecessorsAt191744 : ∀ i, 191744 ≤ i → i < 191808 → goodGap i=true := batchCheck_ok _ 191744 64 (by decide +kernel)
theorem PredecessorsAt191808 : ∀ i, 191808 ≤ i → i < 191872 → goodGap i=true := batchCheck_ok _ 191808 64 (by decide +kernel)
theorem PredecessorsAt191872 : ∀ i, 191872 ≤ i → i < 191936 → goodGap i=true := batchCheck_ok _ 191872 64 (by decide +kernel)
theorem PredecessorsAt191936 : ∀ i, 191936 ≤ i → i < 192000 → goodGap i=true := batchCheck_ok _ 191936 64 (by decide +kernel)
theorem PredecessorsAt192000 : ∀ i, 192000 ≤ i → i < 192064 → goodGap i=true := batchCheck_ok _ 192000 64 (by decide +kernel)
theorem PredecessorsAt192064 : ∀ i, 192064 ≤ i → i < 192128 → goodGap i=true := batchCheck_ok _ 192064 64 (by decide +kernel)
theorem PredecessorsAt192128 : ∀ i, 192128 ≤ i → i < 192192 → goodGap i=true := batchCheck_ok _ 192128 64 (by decide +kernel)
theorem PredecessorsAt192192 : ∀ i, 192192 ≤ i → i < 192256 → goodGap i=true := batchCheck_ok _ 192192 64 (by decide +kernel)
theorem PredecessorsAt192256 : ∀ i, 192256 ≤ i → i < 192320 → goodGap i=true := batchCheck_ok _ 192256 64 (by decide +kernel)
theorem PredecessorsAt192320 : ∀ i, 192320 ≤ i → i < 192384 → goodGap i=true := batchCheck_ok _ 192320 64 (by decide +kernel)
theorem PredecessorsAt192384 : ∀ i, 192384 ≤ i → i < 192448 → goodGap i=true := batchCheck_ok _ 192384 64 (by decide +kernel)
theorem PredecessorsAt192448 : ∀ i, 192448 ≤ i → i < 192512 → goodGap i=true := batchCheck_ok _ 192448 64 (by decide +kernel)
theorem PredecessorsAt190464To190592 : ∀ i, 190464 ≤ i → i < 190592 → goodGap i=true := check_join PredecessorsAt190464 PredecessorsAt190528
theorem PredecessorsAt190592To190720 : ∀ i, 190592 ≤ i → i < 190720 → goodGap i=true := check_join PredecessorsAt190592 PredecessorsAt190656
theorem PredecessorsAt190464To190720 : ∀ i, 190464 ≤ i → i < 190720 → goodGap i=true := check_join PredecessorsAt190464To190592 PredecessorsAt190592To190720
theorem PredecessorsAt190720To190848 : ∀ i, 190720 ≤ i → i < 190848 → goodGap i=true := check_join PredecessorsAt190720 PredecessorsAt190784
theorem PredecessorsAt190848To190976 : ∀ i, 190848 ≤ i → i < 190976 → goodGap i=true := check_join PredecessorsAt190848 PredecessorsAt190912
theorem PredecessorsAt190720To190976 : ∀ i, 190720 ≤ i → i < 190976 → goodGap i=true := check_join PredecessorsAt190720To190848 PredecessorsAt190848To190976
theorem PredecessorsAt190464To190976 : ∀ i, 190464 ≤ i → i < 190976 → goodGap i=true := check_join PredecessorsAt190464To190720 PredecessorsAt190720To190976
theorem PredecessorsAt190976To191104 : ∀ i, 190976 ≤ i → i < 191104 → goodGap i=true := check_join PredecessorsAt190976 PredecessorsAt191040
theorem PredecessorsAt191104To191232 : ∀ i, 191104 ≤ i → i < 191232 → goodGap i=true := check_join PredecessorsAt191104 PredecessorsAt191168
theorem PredecessorsAt190976To191232 : ∀ i, 190976 ≤ i → i < 191232 → goodGap i=true := check_join PredecessorsAt190976To191104 PredecessorsAt191104To191232
theorem PredecessorsAt191232To191360 : ∀ i, 191232 ≤ i → i < 191360 → goodGap i=true := check_join PredecessorsAt191232 PredecessorsAt191296
theorem PredecessorsAt191360To191488 : ∀ i, 191360 ≤ i → i < 191488 → goodGap i=true := check_join PredecessorsAt191360 PredecessorsAt191424
theorem PredecessorsAt191232To191488 : ∀ i, 191232 ≤ i → i < 191488 → goodGap i=true := check_join PredecessorsAt191232To191360 PredecessorsAt191360To191488
theorem PredecessorsAt190976To191488 : ∀ i, 190976 ≤ i → i < 191488 → goodGap i=true := check_join PredecessorsAt190976To191232 PredecessorsAt191232To191488
theorem PredecessorsAt190464To191488 : ∀ i, 190464 ≤ i → i < 191488 → goodGap i=true := check_join PredecessorsAt190464To190976 PredecessorsAt190976To191488
theorem PredecessorsAt191488To191616 : ∀ i, 191488 ≤ i → i < 191616 → goodGap i=true := check_join PredecessorsAt191488 PredecessorsAt191552
theorem PredecessorsAt191616To191744 : ∀ i, 191616 ≤ i → i < 191744 → goodGap i=true := check_join PredecessorsAt191616 PredecessorsAt191680
theorem PredecessorsAt191488To191744 : ∀ i, 191488 ≤ i → i < 191744 → goodGap i=true := check_join PredecessorsAt191488To191616 PredecessorsAt191616To191744
theorem PredecessorsAt191744To191872 : ∀ i, 191744 ≤ i → i < 191872 → goodGap i=true := check_join PredecessorsAt191744 PredecessorsAt191808
theorem PredecessorsAt191872To192000 : ∀ i, 191872 ≤ i → i < 192000 → goodGap i=true := check_join PredecessorsAt191872 PredecessorsAt191936
theorem PredecessorsAt191744To192000 : ∀ i, 191744 ≤ i → i < 192000 → goodGap i=true := check_join PredecessorsAt191744To191872 PredecessorsAt191872To192000
theorem PredecessorsAt191488To192000 : ∀ i, 191488 ≤ i → i < 192000 → goodGap i=true := check_join PredecessorsAt191488To191744 PredecessorsAt191744To192000
theorem PredecessorsAt192000To192128 : ∀ i, 192000 ≤ i → i < 192128 → goodGap i=true := check_join PredecessorsAt192000 PredecessorsAt192064
theorem PredecessorsAt192128To192256 : ∀ i, 192128 ≤ i → i < 192256 → goodGap i=true := check_join PredecessorsAt192128 PredecessorsAt192192
theorem PredecessorsAt192000To192256 : ∀ i, 192000 ≤ i → i < 192256 → goodGap i=true := check_join PredecessorsAt192000To192128 PredecessorsAt192128To192256
theorem PredecessorsAt192256To192384 : ∀ i, 192256 ≤ i → i < 192384 → goodGap i=true := check_join PredecessorsAt192256 PredecessorsAt192320
theorem PredecessorsAt192384To192512 : ∀ i, 192384 ≤ i → i < 192512 → goodGap i=true := check_join PredecessorsAt192384 PredecessorsAt192448
theorem PredecessorsAt192256To192512 : ∀ i, 192256 ≤ i → i < 192512 → goodGap i=true := check_join PredecessorsAt192256To192384 PredecessorsAt192384To192512
theorem PredecessorsAt192000To192512 : ∀ i, 192000 ≤ i → i < 192512 → goodGap i=true := check_join PredecessorsAt192000To192256 PredecessorsAt192256To192512
theorem PredecessorsAt191488To192512 : ∀ i, 191488 ≤ i → i < 192512 → goodGap i=true := check_join PredecessorsAt191488To192000 PredecessorsAt192000To192512
theorem PredecessorsAt190464To192512 : ∀ i, 190464 ≤ i → i < 192512 → goodGap i=true := check_join PredecessorsAt190464To191488 PredecessorsAt191488To192512
end FiroozCount.BaseLookups15
