import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt86016 : ∀ i, 86016 ≤ i → i < 86080 → goodGap i=true := batchCheck_ok _ 86016 64 (by decide +kernel)
theorem PredecessorsAt86080 : ∀ i, 86080 ≤ i → i < 86144 → goodGap i=true := batchCheck_ok _ 86080 64 (by decide +kernel)
theorem PredecessorsAt86144 : ∀ i, 86144 ≤ i → i < 86208 → goodGap i=true := batchCheck_ok _ 86144 64 (by decide +kernel)
theorem PredecessorsAt86208 : ∀ i, 86208 ≤ i → i < 86272 → goodGap i=true := batchCheck_ok _ 86208 64 (by decide +kernel)
theorem PredecessorsAt86272 : ∀ i, 86272 ≤ i → i < 86336 → goodGap i=true := batchCheck_ok _ 86272 64 (by decide +kernel)
theorem PredecessorsAt86336 : ∀ i, 86336 ≤ i → i < 86400 → goodGap i=true := batchCheck_ok _ 86336 64 (by decide +kernel)
theorem PredecessorsAt86400 : ∀ i, 86400 ≤ i → i < 86464 → goodGap i=true := batchCheck_ok _ 86400 64 (by decide +kernel)
theorem PredecessorsAt86464 : ∀ i, 86464 ≤ i → i < 86528 → goodGap i=true := batchCheck_ok _ 86464 64 (by decide +kernel)
theorem PredecessorsAt86528 : ∀ i, 86528 ≤ i → i < 86592 → goodGap i=true := batchCheck_ok _ 86528 64 (by decide +kernel)
theorem PredecessorsAt86592 : ∀ i, 86592 ≤ i → i < 86656 → goodGap i=true := batchCheck_ok _ 86592 64 (by decide +kernel)
theorem PredecessorsAt86656 : ∀ i, 86656 ≤ i → i < 86720 → goodGap i=true := batchCheck_ok _ 86656 64 (by decide +kernel)
theorem PredecessorsAt86720 : ∀ i, 86720 ≤ i → i < 86784 → goodGap i=true := batchCheck_ok _ 86720 64 (by decide +kernel)
theorem PredecessorsAt86784 : ∀ i, 86784 ≤ i → i < 86848 → goodGap i=true := batchCheck_ok _ 86784 64 (by decide +kernel)
theorem PredecessorsAt86848 : ∀ i, 86848 ≤ i → i < 86912 → goodGap i=true := batchCheck_ok _ 86848 64 (by decide +kernel)
theorem PredecessorsAt86912 : ∀ i, 86912 ≤ i → i < 86976 → goodGap i=true := batchCheck_ok _ 86912 64 (by decide +kernel)
theorem PredecessorsAt86976 : ∀ i, 86976 ≤ i → i < 87040 → goodGap i=true := batchCheck_ok _ 86976 64 (by decide +kernel)
theorem PredecessorsAt87040 : ∀ i, 87040 ≤ i → i < 87104 → goodGap i=true := batchCheck_ok _ 87040 64 (by decide +kernel)
theorem PredecessorsAt87104 : ∀ i, 87104 ≤ i → i < 87168 → goodGap i=true := batchCheck_ok _ 87104 64 (by decide +kernel)
theorem PredecessorsAt87168 : ∀ i, 87168 ≤ i → i < 87232 → goodGap i=true := batchCheck_ok _ 87168 64 (by decide +kernel)
theorem PredecessorsAt87232 : ∀ i, 87232 ≤ i → i < 87296 → goodGap i=true := batchCheck_ok _ 87232 64 (by decide +kernel)
theorem PredecessorsAt87296 : ∀ i, 87296 ≤ i → i < 87360 → goodGap i=true := batchCheck_ok _ 87296 64 (by decide +kernel)
theorem PredecessorsAt87360 : ∀ i, 87360 ≤ i → i < 87424 → goodGap i=true := batchCheck_ok _ 87360 64 (by decide +kernel)
theorem PredecessorsAt87424 : ∀ i, 87424 ≤ i → i < 87488 → goodGap i=true := batchCheck_ok _ 87424 64 (by decide +kernel)
theorem PredecessorsAt87488 : ∀ i, 87488 ≤ i → i < 87552 → goodGap i=true := batchCheck_ok _ 87488 64 (by decide +kernel)
theorem PredecessorsAt87552 : ∀ i, 87552 ≤ i → i < 87616 → goodGap i=true := batchCheck_ok _ 87552 64 (by decide +kernel)
theorem PredecessorsAt87616 : ∀ i, 87616 ≤ i → i < 87680 → goodGap i=true := batchCheck_ok _ 87616 64 (by decide +kernel)
theorem PredecessorsAt87680 : ∀ i, 87680 ≤ i → i < 87744 → goodGap i=true := batchCheck_ok _ 87680 64 (by decide +kernel)
theorem PredecessorsAt87744 : ∀ i, 87744 ≤ i → i < 87808 → goodGap i=true := batchCheck_ok _ 87744 64 (by decide +kernel)
theorem PredecessorsAt87808 : ∀ i, 87808 ≤ i → i < 87872 → goodGap i=true := batchCheck_ok _ 87808 64 (by decide +kernel)
theorem PredecessorsAt87872 : ∀ i, 87872 ≤ i → i < 87936 → goodGap i=true := batchCheck_ok _ 87872 64 (by decide +kernel)
theorem PredecessorsAt87936 : ∀ i, 87936 ≤ i → i < 88000 → goodGap i=true := batchCheck_ok _ 87936 64 (by decide +kernel)
theorem PredecessorsAt88000 : ∀ i, 88000 ≤ i → i < 88064 → goodGap i=true := batchCheck_ok _ 88000 64 (by decide +kernel)
theorem PredecessorsAt86016To86144 : ∀ i, 86016 ≤ i → i < 86144 → goodGap i=true := check_join PredecessorsAt86016 PredecessorsAt86080
theorem PredecessorsAt86144To86272 : ∀ i, 86144 ≤ i → i < 86272 → goodGap i=true := check_join PredecessorsAt86144 PredecessorsAt86208
theorem PredecessorsAt86016To86272 : ∀ i, 86016 ≤ i → i < 86272 → goodGap i=true := check_join PredecessorsAt86016To86144 PredecessorsAt86144To86272
theorem PredecessorsAt86272To86400 : ∀ i, 86272 ≤ i → i < 86400 → goodGap i=true := check_join PredecessorsAt86272 PredecessorsAt86336
theorem PredecessorsAt86400To86528 : ∀ i, 86400 ≤ i → i < 86528 → goodGap i=true := check_join PredecessorsAt86400 PredecessorsAt86464
theorem PredecessorsAt86272To86528 : ∀ i, 86272 ≤ i → i < 86528 → goodGap i=true := check_join PredecessorsAt86272To86400 PredecessorsAt86400To86528
theorem PredecessorsAt86016To86528 : ∀ i, 86016 ≤ i → i < 86528 → goodGap i=true := check_join PredecessorsAt86016To86272 PredecessorsAt86272To86528
theorem PredecessorsAt86528To86656 : ∀ i, 86528 ≤ i → i < 86656 → goodGap i=true := check_join PredecessorsAt86528 PredecessorsAt86592
theorem PredecessorsAt86656To86784 : ∀ i, 86656 ≤ i → i < 86784 → goodGap i=true := check_join PredecessorsAt86656 PredecessorsAt86720
theorem PredecessorsAt86528To86784 : ∀ i, 86528 ≤ i → i < 86784 → goodGap i=true := check_join PredecessorsAt86528To86656 PredecessorsAt86656To86784
theorem PredecessorsAt86784To86912 : ∀ i, 86784 ≤ i → i < 86912 → goodGap i=true := check_join PredecessorsAt86784 PredecessorsAt86848
theorem PredecessorsAt86912To87040 : ∀ i, 86912 ≤ i → i < 87040 → goodGap i=true := check_join PredecessorsAt86912 PredecessorsAt86976
theorem PredecessorsAt86784To87040 : ∀ i, 86784 ≤ i → i < 87040 → goodGap i=true := check_join PredecessorsAt86784To86912 PredecessorsAt86912To87040
theorem PredecessorsAt86528To87040 : ∀ i, 86528 ≤ i → i < 87040 → goodGap i=true := check_join PredecessorsAt86528To86784 PredecessorsAt86784To87040
theorem PredecessorsAt86016To87040 : ∀ i, 86016 ≤ i → i < 87040 → goodGap i=true := check_join PredecessorsAt86016To86528 PredecessorsAt86528To87040
theorem PredecessorsAt87040To87168 : ∀ i, 87040 ≤ i → i < 87168 → goodGap i=true := check_join PredecessorsAt87040 PredecessorsAt87104
theorem PredecessorsAt87168To87296 : ∀ i, 87168 ≤ i → i < 87296 → goodGap i=true := check_join PredecessorsAt87168 PredecessorsAt87232
theorem PredecessorsAt87040To87296 : ∀ i, 87040 ≤ i → i < 87296 → goodGap i=true := check_join PredecessorsAt87040To87168 PredecessorsAt87168To87296
theorem PredecessorsAt87296To87424 : ∀ i, 87296 ≤ i → i < 87424 → goodGap i=true := check_join PredecessorsAt87296 PredecessorsAt87360
theorem PredecessorsAt87424To87552 : ∀ i, 87424 ≤ i → i < 87552 → goodGap i=true := check_join PredecessorsAt87424 PredecessorsAt87488
theorem PredecessorsAt87296To87552 : ∀ i, 87296 ≤ i → i < 87552 → goodGap i=true := check_join PredecessorsAt87296To87424 PredecessorsAt87424To87552
theorem PredecessorsAt87040To87552 : ∀ i, 87040 ≤ i → i < 87552 → goodGap i=true := check_join PredecessorsAt87040To87296 PredecessorsAt87296To87552
theorem PredecessorsAt87552To87680 : ∀ i, 87552 ≤ i → i < 87680 → goodGap i=true := check_join PredecessorsAt87552 PredecessorsAt87616
theorem PredecessorsAt87680To87808 : ∀ i, 87680 ≤ i → i < 87808 → goodGap i=true := check_join PredecessorsAt87680 PredecessorsAt87744
theorem PredecessorsAt87552To87808 : ∀ i, 87552 ≤ i → i < 87808 → goodGap i=true := check_join PredecessorsAt87552To87680 PredecessorsAt87680To87808
theorem PredecessorsAt87808To87936 : ∀ i, 87808 ≤ i → i < 87936 → goodGap i=true := check_join PredecessorsAt87808 PredecessorsAt87872
theorem PredecessorsAt87936To88064 : ∀ i, 87936 ≤ i → i < 88064 → goodGap i=true := check_join PredecessorsAt87936 PredecessorsAt88000
theorem PredecessorsAt87808To88064 : ∀ i, 87808 ≤ i → i < 88064 → goodGap i=true := check_join PredecessorsAt87808To87936 PredecessorsAt87936To88064
theorem PredecessorsAt87552To88064 : ∀ i, 87552 ≤ i → i < 88064 → goodGap i=true := check_join PredecessorsAt87552To87808 PredecessorsAt87808To88064
theorem PredecessorsAt87040To88064 : ∀ i, 87040 ≤ i → i < 88064 → goodGap i=true := check_join PredecessorsAt87040To87552 PredecessorsAt87552To88064
theorem PredecessorsAt86016To88064 : ∀ i, 86016 ≤ i → i < 88064 → goodGap i=true := check_join PredecessorsAt86016To87040 PredecessorsAt87040To88064
end FiroozCount.BaseLookups15
