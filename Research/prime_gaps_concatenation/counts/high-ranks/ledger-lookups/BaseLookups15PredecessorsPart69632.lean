import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt69632 : ∀ i, 69632 ≤ i → i < 69696 → goodGap i=true := batchCheck_ok _ 69632 64 (by decide +kernel)
theorem PredecessorsAt69696 : ∀ i, 69696 ≤ i → i < 69760 → goodGap i=true := batchCheck_ok _ 69696 64 (by decide +kernel)
theorem PredecessorsAt69760 : ∀ i, 69760 ≤ i → i < 69824 → goodGap i=true := batchCheck_ok _ 69760 64 (by decide +kernel)
theorem PredecessorsAt69824 : ∀ i, 69824 ≤ i → i < 69888 → goodGap i=true := batchCheck_ok _ 69824 64 (by decide +kernel)
theorem PredecessorsAt69888 : ∀ i, 69888 ≤ i → i < 69952 → goodGap i=true := batchCheck_ok _ 69888 64 (by decide +kernel)
theorem PredecessorsAt69952 : ∀ i, 69952 ≤ i → i < 70016 → goodGap i=true := batchCheck_ok _ 69952 64 (by decide +kernel)
theorem PredecessorsAt70016 : ∀ i, 70016 ≤ i → i < 70080 → goodGap i=true := batchCheck_ok _ 70016 64 (by decide +kernel)
theorem PredecessorsAt70080 : ∀ i, 70080 ≤ i → i < 70144 → goodGap i=true := batchCheck_ok _ 70080 64 (by decide +kernel)
theorem PredecessorsAt70144 : ∀ i, 70144 ≤ i → i < 70208 → goodGap i=true := batchCheck_ok _ 70144 64 (by decide +kernel)
theorem PredecessorsAt70208 : ∀ i, 70208 ≤ i → i < 70272 → goodGap i=true := batchCheck_ok _ 70208 64 (by decide +kernel)
theorem PredecessorsAt70272 : ∀ i, 70272 ≤ i → i < 70336 → goodGap i=true := batchCheck_ok _ 70272 64 (by decide +kernel)
theorem PredecessorsAt70336 : ∀ i, 70336 ≤ i → i < 70400 → goodGap i=true := batchCheck_ok _ 70336 64 (by decide +kernel)
theorem PredecessorsAt70400 : ∀ i, 70400 ≤ i → i < 70464 → goodGap i=true := batchCheck_ok _ 70400 64 (by decide +kernel)
theorem PredecessorsAt70464 : ∀ i, 70464 ≤ i → i < 70528 → goodGap i=true := batchCheck_ok _ 70464 64 (by decide +kernel)
theorem PredecessorsAt70528 : ∀ i, 70528 ≤ i → i < 70592 → goodGap i=true := batchCheck_ok _ 70528 64 (by decide +kernel)
theorem PredecessorsAt70592 : ∀ i, 70592 ≤ i → i < 70656 → goodGap i=true := batchCheck_ok _ 70592 64 (by decide +kernel)
theorem PredecessorsAt70656 : ∀ i, 70656 ≤ i → i < 70720 → goodGap i=true := batchCheck_ok _ 70656 64 (by decide +kernel)
theorem PredecessorsAt70720 : ∀ i, 70720 ≤ i → i < 70784 → goodGap i=true := batchCheck_ok _ 70720 64 (by decide +kernel)
theorem PredecessorsAt70784 : ∀ i, 70784 ≤ i → i < 70848 → goodGap i=true := batchCheck_ok _ 70784 64 (by decide +kernel)
theorem PredecessorsAt70848 : ∀ i, 70848 ≤ i → i < 70912 → goodGap i=true := batchCheck_ok _ 70848 64 (by decide +kernel)
theorem PredecessorsAt70912 : ∀ i, 70912 ≤ i → i < 70976 → goodGap i=true := batchCheck_ok _ 70912 64 (by decide +kernel)
theorem PredecessorsAt70976 : ∀ i, 70976 ≤ i → i < 71040 → goodGap i=true := batchCheck_ok _ 70976 64 (by decide +kernel)
theorem PredecessorsAt71040 : ∀ i, 71040 ≤ i → i < 71104 → goodGap i=true := batchCheck_ok _ 71040 64 (by decide +kernel)
theorem PredecessorsAt71104 : ∀ i, 71104 ≤ i → i < 71168 → goodGap i=true := batchCheck_ok _ 71104 64 (by decide +kernel)
theorem PredecessorsAt71168 : ∀ i, 71168 ≤ i → i < 71232 → goodGap i=true := batchCheck_ok _ 71168 64 (by decide +kernel)
theorem PredecessorsAt71232 : ∀ i, 71232 ≤ i → i < 71296 → goodGap i=true := batchCheck_ok _ 71232 64 (by decide +kernel)
theorem PredecessorsAt71296 : ∀ i, 71296 ≤ i → i < 71360 → goodGap i=true := batchCheck_ok _ 71296 64 (by decide +kernel)
theorem PredecessorsAt71360 : ∀ i, 71360 ≤ i → i < 71424 → goodGap i=true := batchCheck_ok _ 71360 64 (by decide +kernel)
theorem PredecessorsAt71424 : ∀ i, 71424 ≤ i → i < 71488 → goodGap i=true := batchCheck_ok _ 71424 64 (by decide +kernel)
theorem PredecessorsAt71488 : ∀ i, 71488 ≤ i → i < 71552 → goodGap i=true := batchCheck_ok _ 71488 64 (by decide +kernel)
theorem PredecessorsAt71552 : ∀ i, 71552 ≤ i → i < 71616 → goodGap i=true := batchCheck_ok _ 71552 64 (by decide +kernel)
theorem PredecessorsAt71616 : ∀ i, 71616 ≤ i → i < 71680 → goodGap i=true := batchCheck_ok _ 71616 64 (by decide +kernel)
theorem PredecessorsAt69632To69760 : ∀ i, 69632 ≤ i → i < 69760 → goodGap i=true := check_join PredecessorsAt69632 PredecessorsAt69696
theorem PredecessorsAt69760To69888 : ∀ i, 69760 ≤ i → i < 69888 → goodGap i=true := check_join PredecessorsAt69760 PredecessorsAt69824
theorem PredecessorsAt69632To69888 : ∀ i, 69632 ≤ i → i < 69888 → goodGap i=true := check_join PredecessorsAt69632To69760 PredecessorsAt69760To69888
theorem PredecessorsAt69888To70016 : ∀ i, 69888 ≤ i → i < 70016 → goodGap i=true := check_join PredecessorsAt69888 PredecessorsAt69952
theorem PredecessorsAt70016To70144 : ∀ i, 70016 ≤ i → i < 70144 → goodGap i=true := check_join PredecessorsAt70016 PredecessorsAt70080
theorem PredecessorsAt69888To70144 : ∀ i, 69888 ≤ i → i < 70144 → goodGap i=true := check_join PredecessorsAt69888To70016 PredecessorsAt70016To70144
theorem PredecessorsAt69632To70144 : ∀ i, 69632 ≤ i → i < 70144 → goodGap i=true := check_join PredecessorsAt69632To69888 PredecessorsAt69888To70144
theorem PredecessorsAt70144To70272 : ∀ i, 70144 ≤ i → i < 70272 → goodGap i=true := check_join PredecessorsAt70144 PredecessorsAt70208
theorem PredecessorsAt70272To70400 : ∀ i, 70272 ≤ i → i < 70400 → goodGap i=true := check_join PredecessorsAt70272 PredecessorsAt70336
theorem PredecessorsAt70144To70400 : ∀ i, 70144 ≤ i → i < 70400 → goodGap i=true := check_join PredecessorsAt70144To70272 PredecessorsAt70272To70400
theorem PredecessorsAt70400To70528 : ∀ i, 70400 ≤ i → i < 70528 → goodGap i=true := check_join PredecessorsAt70400 PredecessorsAt70464
theorem PredecessorsAt70528To70656 : ∀ i, 70528 ≤ i → i < 70656 → goodGap i=true := check_join PredecessorsAt70528 PredecessorsAt70592
theorem PredecessorsAt70400To70656 : ∀ i, 70400 ≤ i → i < 70656 → goodGap i=true := check_join PredecessorsAt70400To70528 PredecessorsAt70528To70656
theorem PredecessorsAt70144To70656 : ∀ i, 70144 ≤ i → i < 70656 → goodGap i=true := check_join PredecessorsAt70144To70400 PredecessorsAt70400To70656
theorem PredecessorsAt69632To70656 : ∀ i, 69632 ≤ i → i < 70656 → goodGap i=true := check_join PredecessorsAt69632To70144 PredecessorsAt70144To70656
theorem PredecessorsAt70656To70784 : ∀ i, 70656 ≤ i → i < 70784 → goodGap i=true := check_join PredecessorsAt70656 PredecessorsAt70720
theorem PredecessorsAt70784To70912 : ∀ i, 70784 ≤ i → i < 70912 → goodGap i=true := check_join PredecessorsAt70784 PredecessorsAt70848
theorem PredecessorsAt70656To70912 : ∀ i, 70656 ≤ i → i < 70912 → goodGap i=true := check_join PredecessorsAt70656To70784 PredecessorsAt70784To70912
theorem PredecessorsAt70912To71040 : ∀ i, 70912 ≤ i → i < 71040 → goodGap i=true := check_join PredecessorsAt70912 PredecessorsAt70976
theorem PredecessorsAt71040To71168 : ∀ i, 71040 ≤ i → i < 71168 → goodGap i=true := check_join PredecessorsAt71040 PredecessorsAt71104
theorem PredecessorsAt70912To71168 : ∀ i, 70912 ≤ i → i < 71168 → goodGap i=true := check_join PredecessorsAt70912To71040 PredecessorsAt71040To71168
theorem PredecessorsAt70656To71168 : ∀ i, 70656 ≤ i → i < 71168 → goodGap i=true := check_join PredecessorsAt70656To70912 PredecessorsAt70912To71168
theorem PredecessorsAt71168To71296 : ∀ i, 71168 ≤ i → i < 71296 → goodGap i=true := check_join PredecessorsAt71168 PredecessorsAt71232
theorem PredecessorsAt71296To71424 : ∀ i, 71296 ≤ i → i < 71424 → goodGap i=true := check_join PredecessorsAt71296 PredecessorsAt71360
theorem PredecessorsAt71168To71424 : ∀ i, 71168 ≤ i → i < 71424 → goodGap i=true := check_join PredecessorsAt71168To71296 PredecessorsAt71296To71424
theorem PredecessorsAt71424To71552 : ∀ i, 71424 ≤ i → i < 71552 → goodGap i=true := check_join PredecessorsAt71424 PredecessorsAt71488
theorem PredecessorsAt71552To71680 : ∀ i, 71552 ≤ i → i < 71680 → goodGap i=true := check_join PredecessorsAt71552 PredecessorsAt71616
theorem PredecessorsAt71424To71680 : ∀ i, 71424 ≤ i → i < 71680 → goodGap i=true := check_join PredecessorsAt71424To71552 PredecessorsAt71552To71680
theorem PredecessorsAt71168To71680 : ∀ i, 71168 ≤ i → i < 71680 → goodGap i=true := check_join PredecessorsAt71168To71424 PredecessorsAt71424To71680
theorem PredecessorsAt70656To71680 : ∀ i, 70656 ≤ i → i < 71680 → goodGap i=true := check_join PredecessorsAt70656To71168 PredecessorsAt71168To71680
theorem PredecessorsAt69632To71680 : ∀ i, 69632 ≤ i → i < 71680 → goodGap i=true := check_join PredecessorsAt69632To70656 PredecessorsAt70656To71680
end FiroozCount.BaseLookups15
