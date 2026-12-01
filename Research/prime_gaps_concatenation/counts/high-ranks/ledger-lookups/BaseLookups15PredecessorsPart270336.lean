import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt270336 : ∀ i, 270336 ≤ i → i < 270400 → goodGap i=true := batchCheck_ok _ 270336 64 (by decide +kernel)
theorem PredecessorsAt270400 : ∀ i, 270400 ≤ i → i < 270464 → goodGap i=true := batchCheck_ok _ 270400 64 (by decide +kernel)
theorem PredecessorsAt270464 : ∀ i, 270464 ≤ i → i < 270528 → goodGap i=true := batchCheck_ok _ 270464 64 (by decide +kernel)
theorem PredecessorsAt270528 : ∀ i, 270528 ≤ i → i < 270592 → goodGap i=true := batchCheck_ok _ 270528 64 (by decide +kernel)
theorem PredecessorsAt270592 : ∀ i, 270592 ≤ i → i < 270656 → goodGap i=true := batchCheck_ok _ 270592 64 (by decide +kernel)
theorem PredecessorsAt270656 : ∀ i, 270656 ≤ i → i < 270720 → goodGap i=true := batchCheck_ok _ 270656 64 (by decide +kernel)
theorem PredecessorsAt270720 : ∀ i, 270720 ≤ i → i < 270784 → goodGap i=true := batchCheck_ok _ 270720 64 (by decide +kernel)
theorem PredecessorsAt270784 : ∀ i, 270784 ≤ i → i < 270848 → goodGap i=true := batchCheck_ok _ 270784 64 (by decide +kernel)
theorem PredecessorsAt270848 : ∀ i, 270848 ≤ i → i < 270912 → goodGap i=true := batchCheck_ok _ 270848 64 (by decide +kernel)
theorem PredecessorsAt270912 : ∀ i, 270912 ≤ i → i < 270976 → goodGap i=true := batchCheck_ok _ 270912 64 (by decide +kernel)
theorem PredecessorsAt270976 : ∀ i, 270976 ≤ i → i < 271040 → goodGap i=true := batchCheck_ok _ 270976 64 (by decide +kernel)
theorem PredecessorsAt271040 : ∀ i, 271040 ≤ i → i < 271104 → goodGap i=true := batchCheck_ok _ 271040 64 (by decide +kernel)
theorem PredecessorsAt271104 : ∀ i, 271104 ≤ i → i < 271168 → goodGap i=true := batchCheck_ok _ 271104 64 (by decide +kernel)
theorem PredecessorsAt271168 : ∀ i, 271168 ≤ i → i < 271232 → goodGap i=true := batchCheck_ok _ 271168 64 (by decide +kernel)
theorem PredecessorsAt271232 : ∀ i, 271232 ≤ i → i < 271296 → goodGap i=true := batchCheck_ok _ 271232 64 (by decide +kernel)
theorem PredecessorsAt271296 : ∀ i, 271296 ≤ i → i < 271360 → goodGap i=true := batchCheck_ok _ 271296 64 (by decide +kernel)
theorem PredecessorsAt271360 : ∀ i, 271360 ≤ i → i < 271424 → goodGap i=true := batchCheck_ok _ 271360 64 (by decide +kernel)
theorem PredecessorsAt271424 : ∀ i, 271424 ≤ i → i < 271488 → goodGap i=true := batchCheck_ok _ 271424 64 (by decide +kernel)
theorem PredecessorsAt271488 : ∀ i, 271488 ≤ i → i < 271552 → goodGap i=true := batchCheck_ok _ 271488 64 (by decide +kernel)
theorem PredecessorsAt271552 : ∀ i, 271552 ≤ i → i < 271616 → goodGap i=true := batchCheck_ok _ 271552 64 (by decide +kernel)
theorem PredecessorsAt271616 : ∀ i, 271616 ≤ i → i < 271680 → goodGap i=true := batchCheck_ok _ 271616 64 (by decide +kernel)
theorem PredecessorsAt271680 : ∀ i, 271680 ≤ i → i < 271744 → goodGap i=true := batchCheck_ok _ 271680 64 (by decide +kernel)
theorem PredecessorsAt271744 : ∀ i, 271744 ≤ i → i < 271808 → goodGap i=true := batchCheck_ok _ 271744 64 (by decide +kernel)
theorem PredecessorsAt271808 : ∀ i, 271808 ≤ i → i < 271872 → goodGap i=true := batchCheck_ok _ 271808 64 (by decide +kernel)
theorem PredecessorsAt271872 : ∀ i, 271872 ≤ i → i < 271936 → goodGap i=true := batchCheck_ok _ 271872 64 (by decide +kernel)
theorem PredecessorsAt271936 : ∀ i, 271936 ≤ i → i < 272000 → goodGap i=true := batchCheck_ok _ 271936 64 (by decide +kernel)
theorem PredecessorsAt272000 : ∀ i, 272000 ≤ i → i < 272064 → goodGap i=true := batchCheck_ok _ 272000 64 (by decide +kernel)
theorem PredecessorsAt272064 : ∀ i, 272064 ≤ i → i < 272128 → goodGap i=true := batchCheck_ok _ 272064 64 (by decide +kernel)
theorem PredecessorsAt272128 : ∀ i, 272128 ≤ i → i < 272192 → goodGap i=true := batchCheck_ok _ 272128 64 (by decide +kernel)
theorem PredecessorsAt272192 : ∀ i, 272192 ≤ i → i < 272256 → goodGap i=true := batchCheck_ok _ 272192 64 (by decide +kernel)
theorem PredecessorsAt272256 : ∀ i, 272256 ≤ i → i < 272320 → goodGap i=true := batchCheck_ok _ 272256 64 (by decide +kernel)
theorem PredecessorsAt272320 : ∀ i, 272320 ≤ i → i < 272384 → goodGap i=true := batchCheck_ok _ 272320 64 (by decide +kernel)
theorem PredecessorsAt270336To270464 : ∀ i, 270336 ≤ i → i < 270464 → goodGap i=true := check_join PredecessorsAt270336 PredecessorsAt270400
theorem PredecessorsAt270464To270592 : ∀ i, 270464 ≤ i → i < 270592 → goodGap i=true := check_join PredecessorsAt270464 PredecessorsAt270528
theorem PredecessorsAt270336To270592 : ∀ i, 270336 ≤ i → i < 270592 → goodGap i=true := check_join PredecessorsAt270336To270464 PredecessorsAt270464To270592
theorem PredecessorsAt270592To270720 : ∀ i, 270592 ≤ i → i < 270720 → goodGap i=true := check_join PredecessorsAt270592 PredecessorsAt270656
theorem PredecessorsAt270720To270848 : ∀ i, 270720 ≤ i → i < 270848 → goodGap i=true := check_join PredecessorsAt270720 PredecessorsAt270784
theorem PredecessorsAt270592To270848 : ∀ i, 270592 ≤ i → i < 270848 → goodGap i=true := check_join PredecessorsAt270592To270720 PredecessorsAt270720To270848
theorem PredecessorsAt270336To270848 : ∀ i, 270336 ≤ i → i < 270848 → goodGap i=true := check_join PredecessorsAt270336To270592 PredecessorsAt270592To270848
theorem PredecessorsAt270848To270976 : ∀ i, 270848 ≤ i → i < 270976 → goodGap i=true := check_join PredecessorsAt270848 PredecessorsAt270912
theorem PredecessorsAt270976To271104 : ∀ i, 270976 ≤ i → i < 271104 → goodGap i=true := check_join PredecessorsAt270976 PredecessorsAt271040
theorem PredecessorsAt270848To271104 : ∀ i, 270848 ≤ i → i < 271104 → goodGap i=true := check_join PredecessorsAt270848To270976 PredecessorsAt270976To271104
theorem PredecessorsAt271104To271232 : ∀ i, 271104 ≤ i → i < 271232 → goodGap i=true := check_join PredecessorsAt271104 PredecessorsAt271168
theorem PredecessorsAt271232To271360 : ∀ i, 271232 ≤ i → i < 271360 → goodGap i=true := check_join PredecessorsAt271232 PredecessorsAt271296
theorem PredecessorsAt271104To271360 : ∀ i, 271104 ≤ i → i < 271360 → goodGap i=true := check_join PredecessorsAt271104To271232 PredecessorsAt271232To271360
theorem PredecessorsAt270848To271360 : ∀ i, 270848 ≤ i → i < 271360 → goodGap i=true := check_join PredecessorsAt270848To271104 PredecessorsAt271104To271360
theorem PredecessorsAt270336To271360 : ∀ i, 270336 ≤ i → i < 271360 → goodGap i=true := check_join PredecessorsAt270336To270848 PredecessorsAt270848To271360
theorem PredecessorsAt271360To271488 : ∀ i, 271360 ≤ i → i < 271488 → goodGap i=true := check_join PredecessorsAt271360 PredecessorsAt271424
theorem PredecessorsAt271488To271616 : ∀ i, 271488 ≤ i → i < 271616 → goodGap i=true := check_join PredecessorsAt271488 PredecessorsAt271552
theorem PredecessorsAt271360To271616 : ∀ i, 271360 ≤ i → i < 271616 → goodGap i=true := check_join PredecessorsAt271360To271488 PredecessorsAt271488To271616
theorem PredecessorsAt271616To271744 : ∀ i, 271616 ≤ i → i < 271744 → goodGap i=true := check_join PredecessorsAt271616 PredecessorsAt271680
theorem PredecessorsAt271744To271872 : ∀ i, 271744 ≤ i → i < 271872 → goodGap i=true := check_join PredecessorsAt271744 PredecessorsAt271808
theorem PredecessorsAt271616To271872 : ∀ i, 271616 ≤ i → i < 271872 → goodGap i=true := check_join PredecessorsAt271616To271744 PredecessorsAt271744To271872
theorem PredecessorsAt271360To271872 : ∀ i, 271360 ≤ i → i < 271872 → goodGap i=true := check_join PredecessorsAt271360To271616 PredecessorsAt271616To271872
theorem PredecessorsAt271872To272000 : ∀ i, 271872 ≤ i → i < 272000 → goodGap i=true := check_join PredecessorsAt271872 PredecessorsAt271936
theorem PredecessorsAt272000To272128 : ∀ i, 272000 ≤ i → i < 272128 → goodGap i=true := check_join PredecessorsAt272000 PredecessorsAt272064
theorem PredecessorsAt271872To272128 : ∀ i, 271872 ≤ i → i < 272128 → goodGap i=true := check_join PredecessorsAt271872To272000 PredecessorsAt272000To272128
theorem PredecessorsAt272128To272256 : ∀ i, 272128 ≤ i → i < 272256 → goodGap i=true := check_join PredecessorsAt272128 PredecessorsAt272192
theorem PredecessorsAt272256To272384 : ∀ i, 272256 ≤ i → i < 272384 → goodGap i=true := check_join PredecessorsAt272256 PredecessorsAt272320
theorem PredecessorsAt272128To272384 : ∀ i, 272128 ≤ i → i < 272384 → goodGap i=true := check_join PredecessorsAt272128To272256 PredecessorsAt272256To272384
theorem PredecessorsAt271872To272384 : ∀ i, 271872 ≤ i → i < 272384 → goodGap i=true := check_join PredecessorsAt271872To272128 PredecessorsAt272128To272384
theorem PredecessorsAt271360To272384 : ∀ i, 271360 ≤ i → i < 272384 → goodGap i=true := check_join PredecessorsAt271360To271872 PredecessorsAt271872To272384
theorem PredecessorsAt270336To272384 : ∀ i, 270336 ≤ i → i < 272384 → goodGap i=true := check_join PredecessorsAt270336To271360 PredecessorsAt271360To272384
end FiroozCount.BaseLookups15
