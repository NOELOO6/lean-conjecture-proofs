import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt350208 : ∀ i, 350208 ≤ i → i < 350272 → goodGap i=true := batchCheck_ok _ 350208 64 (by decide +kernel)
theorem PredecessorsAt350272 : ∀ i, 350272 ≤ i → i < 350336 → goodGap i=true := batchCheck_ok _ 350272 64 (by decide +kernel)
theorem PredecessorsAt350336 : ∀ i, 350336 ≤ i → i < 350400 → goodGap i=true := batchCheck_ok _ 350336 64 (by decide +kernel)
theorem PredecessorsAt350400 : ∀ i, 350400 ≤ i → i < 350464 → goodGap i=true := batchCheck_ok _ 350400 64 (by decide +kernel)
theorem PredecessorsAt350464 : ∀ i, 350464 ≤ i → i < 350528 → goodGap i=true := batchCheck_ok _ 350464 64 (by decide +kernel)
theorem PredecessorsAt350528 : ∀ i, 350528 ≤ i → i < 350592 → goodGap i=true := batchCheck_ok _ 350528 64 (by decide +kernel)
theorem PredecessorsAt350592 : ∀ i, 350592 ≤ i → i < 350656 → goodGap i=true := batchCheck_ok _ 350592 64 (by decide +kernel)
theorem PredecessorsAt350656 : ∀ i, 350656 ≤ i → i < 350720 → goodGap i=true := batchCheck_ok _ 350656 64 (by decide +kernel)
theorem PredecessorsAt350720 : ∀ i, 350720 ≤ i → i < 350784 → goodGap i=true := batchCheck_ok _ 350720 64 (by decide +kernel)
theorem PredecessorsAt350784 : ∀ i, 350784 ≤ i → i < 350848 → goodGap i=true := batchCheck_ok _ 350784 64 (by decide +kernel)
theorem PredecessorsAt350848 : ∀ i, 350848 ≤ i → i < 350912 → goodGap i=true := batchCheck_ok _ 350848 64 (by decide +kernel)
theorem PredecessorsAt350912 : ∀ i, 350912 ≤ i → i < 350976 → goodGap i=true := batchCheck_ok _ 350912 64 (by decide +kernel)
theorem PredecessorsAt350976 : ∀ i, 350976 ≤ i → i < 351040 → goodGap i=true := batchCheck_ok _ 350976 64 (by decide +kernel)
theorem PredecessorsAt351040 : ∀ i, 351040 ≤ i → i < 351104 → goodGap i=true := batchCheck_ok _ 351040 64 (by decide +kernel)
theorem PredecessorsAt351104 : ∀ i, 351104 ≤ i → i < 351168 → goodGap i=true := batchCheck_ok _ 351104 64 (by decide +kernel)
theorem PredecessorsAt351168 : ∀ i, 351168 ≤ i → i < 351232 → goodGap i=true := batchCheck_ok _ 351168 64 (by decide +kernel)
theorem PredecessorsAt351232 : ∀ i, 351232 ≤ i → i < 351296 → goodGap i=true := batchCheck_ok _ 351232 64 (by decide +kernel)
theorem PredecessorsAt351296 : ∀ i, 351296 ≤ i → i < 351360 → goodGap i=true := batchCheck_ok _ 351296 64 (by decide +kernel)
theorem PredecessorsAt351360 : ∀ i, 351360 ≤ i → i < 351424 → goodGap i=true := batchCheck_ok _ 351360 64 (by decide +kernel)
theorem PredecessorsAt351424 : ∀ i, 351424 ≤ i → i < 351488 → goodGap i=true := batchCheck_ok _ 351424 64 (by decide +kernel)
theorem PredecessorsAt351488 : ∀ i, 351488 ≤ i → i < 351552 → goodGap i=true := batchCheck_ok _ 351488 64 (by decide +kernel)
theorem PredecessorsAt351552 : ∀ i, 351552 ≤ i → i < 351616 → goodGap i=true := batchCheck_ok _ 351552 64 (by decide +kernel)
theorem PredecessorsAt351616 : ∀ i, 351616 ≤ i → i < 351680 → goodGap i=true := batchCheck_ok _ 351616 64 (by decide +kernel)
theorem PredecessorsAt351680 : ∀ i, 351680 ≤ i → i < 351744 → goodGap i=true := batchCheck_ok _ 351680 64 (by decide +kernel)
theorem PredecessorsAt351744 : ∀ i, 351744 ≤ i → i < 351808 → goodGap i=true := batchCheck_ok _ 351744 64 (by decide +kernel)
theorem PredecessorsAt351808 : ∀ i, 351808 ≤ i → i < 351872 → goodGap i=true := batchCheck_ok _ 351808 64 (by decide +kernel)
theorem PredecessorsAt351872 : ∀ i, 351872 ≤ i → i < 351936 → goodGap i=true := batchCheck_ok _ 351872 64 (by decide +kernel)
theorem PredecessorsAt351936 : ∀ i, 351936 ≤ i → i < 352000 → goodGap i=true := batchCheck_ok _ 351936 64 (by decide +kernel)
theorem PredecessorsAt352000 : ∀ i, 352000 ≤ i → i < 352064 → goodGap i=true := batchCheck_ok _ 352000 64 (by decide +kernel)
theorem PredecessorsAt352064 : ∀ i, 352064 ≤ i → i < 352128 → goodGap i=true := batchCheck_ok _ 352064 64 (by decide +kernel)
theorem PredecessorsAt352128 : ∀ i, 352128 ≤ i → i < 352192 → goodGap i=true := batchCheck_ok _ 352128 64 (by decide +kernel)
theorem PredecessorsAt352192 : ∀ i, 352192 ≤ i → i < 352256 → goodGap i=true := batchCheck_ok _ 352192 64 (by decide +kernel)
theorem PredecessorsAt350208To350336 : ∀ i, 350208 ≤ i → i < 350336 → goodGap i=true := check_join PredecessorsAt350208 PredecessorsAt350272
theorem PredecessorsAt350336To350464 : ∀ i, 350336 ≤ i → i < 350464 → goodGap i=true := check_join PredecessorsAt350336 PredecessorsAt350400
theorem PredecessorsAt350208To350464 : ∀ i, 350208 ≤ i → i < 350464 → goodGap i=true := check_join PredecessorsAt350208To350336 PredecessorsAt350336To350464
theorem PredecessorsAt350464To350592 : ∀ i, 350464 ≤ i → i < 350592 → goodGap i=true := check_join PredecessorsAt350464 PredecessorsAt350528
theorem PredecessorsAt350592To350720 : ∀ i, 350592 ≤ i → i < 350720 → goodGap i=true := check_join PredecessorsAt350592 PredecessorsAt350656
theorem PredecessorsAt350464To350720 : ∀ i, 350464 ≤ i → i < 350720 → goodGap i=true := check_join PredecessorsAt350464To350592 PredecessorsAt350592To350720
theorem PredecessorsAt350208To350720 : ∀ i, 350208 ≤ i → i < 350720 → goodGap i=true := check_join PredecessorsAt350208To350464 PredecessorsAt350464To350720
theorem PredecessorsAt350720To350848 : ∀ i, 350720 ≤ i → i < 350848 → goodGap i=true := check_join PredecessorsAt350720 PredecessorsAt350784
theorem PredecessorsAt350848To350976 : ∀ i, 350848 ≤ i → i < 350976 → goodGap i=true := check_join PredecessorsAt350848 PredecessorsAt350912
theorem PredecessorsAt350720To350976 : ∀ i, 350720 ≤ i → i < 350976 → goodGap i=true := check_join PredecessorsAt350720To350848 PredecessorsAt350848To350976
theorem PredecessorsAt350976To351104 : ∀ i, 350976 ≤ i → i < 351104 → goodGap i=true := check_join PredecessorsAt350976 PredecessorsAt351040
theorem PredecessorsAt351104To351232 : ∀ i, 351104 ≤ i → i < 351232 → goodGap i=true := check_join PredecessorsAt351104 PredecessorsAt351168
theorem PredecessorsAt350976To351232 : ∀ i, 350976 ≤ i → i < 351232 → goodGap i=true := check_join PredecessorsAt350976To351104 PredecessorsAt351104To351232
theorem PredecessorsAt350720To351232 : ∀ i, 350720 ≤ i → i < 351232 → goodGap i=true := check_join PredecessorsAt350720To350976 PredecessorsAt350976To351232
theorem PredecessorsAt350208To351232 : ∀ i, 350208 ≤ i → i < 351232 → goodGap i=true := check_join PredecessorsAt350208To350720 PredecessorsAt350720To351232
theorem PredecessorsAt351232To351360 : ∀ i, 351232 ≤ i → i < 351360 → goodGap i=true := check_join PredecessorsAt351232 PredecessorsAt351296
theorem PredecessorsAt351360To351488 : ∀ i, 351360 ≤ i → i < 351488 → goodGap i=true := check_join PredecessorsAt351360 PredecessorsAt351424
theorem PredecessorsAt351232To351488 : ∀ i, 351232 ≤ i → i < 351488 → goodGap i=true := check_join PredecessorsAt351232To351360 PredecessorsAt351360To351488
theorem PredecessorsAt351488To351616 : ∀ i, 351488 ≤ i → i < 351616 → goodGap i=true := check_join PredecessorsAt351488 PredecessorsAt351552
theorem PredecessorsAt351616To351744 : ∀ i, 351616 ≤ i → i < 351744 → goodGap i=true := check_join PredecessorsAt351616 PredecessorsAt351680
theorem PredecessorsAt351488To351744 : ∀ i, 351488 ≤ i → i < 351744 → goodGap i=true := check_join PredecessorsAt351488To351616 PredecessorsAt351616To351744
theorem PredecessorsAt351232To351744 : ∀ i, 351232 ≤ i → i < 351744 → goodGap i=true := check_join PredecessorsAt351232To351488 PredecessorsAt351488To351744
theorem PredecessorsAt351744To351872 : ∀ i, 351744 ≤ i → i < 351872 → goodGap i=true := check_join PredecessorsAt351744 PredecessorsAt351808
theorem PredecessorsAt351872To352000 : ∀ i, 351872 ≤ i → i < 352000 → goodGap i=true := check_join PredecessorsAt351872 PredecessorsAt351936
theorem PredecessorsAt351744To352000 : ∀ i, 351744 ≤ i → i < 352000 → goodGap i=true := check_join PredecessorsAt351744To351872 PredecessorsAt351872To352000
theorem PredecessorsAt352000To352128 : ∀ i, 352000 ≤ i → i < 352128 → goodGap i=true := check_join PredecessorsAt352000 PredecessorsAt352064
theorem PredecessorsAt352128To352256 : ∀ i, 352128 ≤ i → i < 352256 → goodGap i=true := check_join PredecessorsAt352128 PredecessorsAt352192
theorem PredecessorsAt352000To352256 : ∀ i, 352000 ≤ i → i < 352256 → goodGap i=true := check_join PredecessorsAt352000To352128 PredecessorsAt352128To352256
theorem PredecessorsAt351744To352256 : ∀ i, 351744 ≤ i → i < 352256 → goodGap i=true := check_join PredecessorsAt351744To352000 PredecessorsAt352000To352256
theorem PredecessorsAt351232To352256 : ∀ i, 351232 ≤ i → i < 352256 → goodGap i=true := check_join PredecessorsAt351232To351744 PredecessorsAt351744To352256
theorem PredecessorsAt350208To352256 : ∀ i, 350208 ≤ i → i < 352256 → goodGap i=true := check_join PredecessorsAt350208To351232 PredecessorsAt351232To352256
end FiroozCount.BaseLookups15
