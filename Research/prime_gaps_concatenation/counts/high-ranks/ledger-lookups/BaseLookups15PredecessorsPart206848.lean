import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt206848 : ∀ i, 206848 ≤ i → i < 206912 → goodGap i=true := batchCheck_ok _ 206848 64 (by decide +kernel)
theorem PredecessorsAt206912 : ∀ i, 206912 ≤ i → i < 206976 → goodGap i=true := batchCheck_ok _ 206912 64 (by decide +kernel)
theorem PredecessorsAt206976 : ∀ i, 206976 ≤ i → i < 207040 → goodGap i=true := batchCheck_ok _ 206976 64 (by decide +kernel)
theorem PredecessorsAt207040 : ∀ i, 207040 ≤ i → i < 207104 → goodGap i=true := batchCheck_ok _ 207040 64 (by decide +kernel)
theorem PredecessorsAt207104 : ∀ i, 207104 ≤ i → i < 207168 → goodGap i=true := batchCheck_ok _ 207104 64 (by decide +kernel)
theorem PredecessorsAt207168 : ∀ i, 207168 ≤ i → i < 207232 → goodGap i=true := batchCheck_ok _ 207168 64 (by decide +kernel)
theorem PredecessorsAt207232 : ∀ i, 207232 ≤ i → i < 207296 → goodGap i=true := batchCheck_ok _ 207232 64 (by decide +kernel)
theorem PredecessorsAt207296 : ∀ i, 207296 ≤ i → i < 207360 → goodGap i=true := batchCheck_ok _ 207296 64 (by decide +kernel)
theorem PredecessorsAt207360 : ∀ i, 207360 ≤ i → i < 207424 → goodGap i=true := batchCheck_ok _ 207360 64 (by decide +kernel)
theorem PredecessorsAt207424 : ∀ i, 207424 ≤ i → i < 207488 → goodGap i=true := batchCheck_ok _ 207424 64 (by decide +kernel)
theorem PredecessorsAt207488 : ∀ i, 207488 ≤ i → i < 207552 → goodGap i=true := batchCheck_ok _ 207488 64 (by decide +kernel)
theorem PredecessorsAt207552 : ∀ i, 207552 ≤ i → i < 207616 → goodGap i=true := batchCheck_ok _ 207552 64 (by decide +kernel)
theorem PredecessorsAt207616 : ∀ i, 207616 ≤ i → i < 207680 → goodGap i=true := batchCheck_ok _ 207616 64 (by decide +kernel)
theorem PredecessorsAt207680 : ∀ i, 207680 ≤ i → i < 207744 → goodGap i=true := batchCheck_ok _ 207680 64 (by decide +kernel)
theorem PredecessorsAt207744 : ∀ i, 207744 ≤ i → i < 207808 → goodGap i=true := batchCheck_ok _ 207744 64 (by decide +kernel)
theorem PredecessorsAt207808 : ∀ i, 207808 ≤ i → i < 207872 → goodGap i=true := batchCheck_ok _ 207808 64 (by decide +kernel)
theorem PredecessorsAt207872 : ∀ i, 207872 ≤ i → i < 207936 → goodGap i=true := batchCheck_ok _ 207872 64 (by decide +kernel)
theorem PredecessorsAt207936 : ∀ i, 207936 ≤ i → i < 208000 → goodGap i=true := batchCheck_ok _ 207936 64 (by decide +kernel)
theorem PredecessorsAt208000 : ∀ i, 208000 ≤ i → i < 208064 → goodGap i=true := batchCheck_ok _ 208000 64 (by decide +kernel)
theorem PredecessorsAt208064 : ∀ i, 208064 ≤ i → i < 208128 → goodGap i=true := batchCheck_ok _ 208064 64 (by decide +kernel)
theorem PredecessorsAt208128 : ∀ i, 208128 ≤ i → i < 208192 → goodGap i=true := batchCheck_ok _ 208128 64 (by decide +kernel)
theorem PredecessorsAt208192 : ∀ i, 208192 ≤ i → i < 208256 → goodGap i=true := batchCheck_ok _ 208192 64 (by decide +kernel)
theorem PredecessorsAt208256 : ∀ i, 208256 ≤ i → i < 208320 → goodGap i=true := batchCheck_ok _ 208256 64 (by decide +kernel)
theorem PredecessorsAt208320 : ∀ i, 208320 ≤ i → i < 208384 → goodGap i=true := batchCheck_ok _ 208320 64 (by decide +kernel)
theorem PredecessorsAt208384 : ∀ i, 208384 ≤ i → i < 208448 → goodGap i=true := batchCheck_ok _ 208384 64 (by decide +kernel)
theorem PredecessorsAt208448 : ∀ i, 208448 ≤ i → i < 208512 → goodGap i=true := batchCheck_ok _ 208448 64 (by decide +kernel)
theorem PredecessorsAt208512 : ∀ i, 208512 ≤ i → i < 208576 → goodGap i=true := batchCheck_ok _ 208512 64 (by decide +kernel)
theorem PredecessorsAt208576 : ∀ i, 208576 ≤ i → i < 208640 → goodGap i=true := batchCheck_ok _ 208576 64 (by decide +kernel)
theorem PredecessorsAt208640 : ∀ i, 208640 ≤ i → i < 208704 → goodGap i=true := batchCheck_ok _ 208640 64 (by decide +kernel)
theorem PredecessorsAt208704 : ∀ i, 208704 ≤ i → i < 208768 → goodGap i=true := batchCheck_ok _ 208704 64 (by decide +kernel)
theorem PredecessorsAt208768 : ∀ i, 208768 ≤ i → i < 208832 → goodGap i=true := batchCheck_ok _ 208768 64 (by decide +kernel)
theorem PredecessorsAt208832 : ∀ i, 208832 ≤ i → i < 208896 → goodGap i=true := batchCheck_ok _ 208832 64 (by decide +kernel)
theorem PredecessorsAt206848To206976 : ∀ i, 206848 ≤ i → i < 206976 → goodGap i=true := check_join PredecessorsAt206848 PredecessorsAt206912
theorem PredecessorsAt206976To207104 : ∀ i, 206976 ≤ i → i < 207104 → goodGap i=true := check_join PredecessorsAt206976 PredecessorsAt207040
theorem PredecessorsAt206848To207104 : ∀ i, 206848 ≤ i → i < 207104 → goodGap i=true := check_join PredecessorsAt206848To206976 PredecessorsAt206976To207104
theorem PredecessorsAt207104To207232 : ∀ i, 207104 ≤ i → i < 207232 → goodGap i=true := check_join PredecessorsAt207104 PredecessorsAt207168
theorem PredecessorsAt207232To207360 : ∀ i, 207232 ≤ i → i < 207360 → goodGap i=true := check_join PredecessorsAt207232 PredecessorsAt207296
theorem PredecessorsAt207104To207360 : ∀ i, 207104 ≤ i → i < 207360 → goodGap i=true := check_join PredecessorsAt207104To207232 PredecessorsAt207232To207360
theorem PredecessorsAt206848To207360 : ∀ i, 206848 ≤ i → i < 207360 → goodGap i=true := check_join PredecessorsAt206848To207104 PredecessorsAt207104To207360
theorem PredecessorsAt207360To207488 : ∀ i, 207360 ≤ i → i < 207488 → goodGap i=true := check_join PredecessorsAt207360 PredecessorsAt207424
theorem PredecessorsAt207488To207616 : ∀ i, 207488 ≤ i → i < 207616 → goodGap i=true := check_join PredecessorsAt207488 PredecessorsAt207552
theorem PredecessorsAt207360To207616 : ∀ i, 207360 ≤ i → i < 207616 → goodGap i=true := check_join PredecessorsAt207360To207488 PredecessorsAt207488To207616
theorem PredecessorsAt207616To207744 : ∀ i, 207616 ≤ i → i < 207744 → goodGap i=true := check_join PredecessorsAt207616 PredecessorsAt207680
theorem PredecessorsAt207744To207872 : ∀ i, 207744 ≤ i → i < 207872 → goodGap i=true := check_join PredecessorsAt207744 PredecessorsAt207808
theorem PredecessorsAt207616To207872 : ∀ i, 207616 ≤ i → i < 207872 → goodGap i=true := check_join PredecessorsAt207616To207744 PredecessorsAt207744To207872
theorem PredecessorsAt207360To207872 : ∀ i, 207360 ≤ i → i < 207872 → goodGap i=true := check_join PredecessorsAt207360To207616 PredecessorsAt207616To207872
theorem PredecessorsAt206848To207872 : ∀ i, 206848 ≤ i → i < 207872 → goodGap i=true := check_join PredecessorsAt206848To207360 PredecessorsAt207360To207872
theorem PredecessorsAt207872To208000 : ∀ i, 207872 ≤ i → i < 208000 → goodGap i=true := check_join PredecessorsAt207872 PredecessorsAt207936
theorem PredecessorsAt208000To208128 : ∀ i, 208000 ≤ i → i < 208128 → goodGap i=true := check_join PredecessorsAt208000 PredecessorsAt208064
theorem PredecessorsAt207872To208128 : ∀ i, 207872 ≤ i → i < 208128 → goodGap i=true := check_join PredecessorsAt207872To208000 PredecessorsAt208000To208128
theorem PredecessorsAt208128To208256 : ∀ i, 208128 ≤ i → i < 208256 → goodGap i=true := check_join PredecessorsAt208128 PredecessorsAt208192
theorem PredecessorsAt208256To208384 : ∀ i, 208256 ≤ i → i < 208384 → goodGap i=true := check_join PredecessorsAt208256 PredecessorsAt208320
theorem PredecessorsAt208128To208384 : ∀ i, 208128 ≤ i → i < 208384 → goodGap i=true := check_join PredecessorsAt208128To208256 PredecessorsAt208256To208384
theorem PredecessorsAt207872To208384 : ∀ i, 207872 ≤ i → i < 208384 → goodGap i=true := check_join PredecessorsAt207872To208128 PredecessorsAt208128To208384
theorem PredecessorsAt208384To208512 : ∀ i, 208384 ≤ i → i < 208512 → goodGap i=true := check_join PredecessorsAt208384 PredecessorsAt208448
theorem PredecessorsAt208512To208640 : ∀ i, 208512 ≤ i → i < 208640 → goodGap i=true := check_join PredecessorsAt208512 PredecessorsAt208576
theorem PredecessorsAt208384To208640 : ∀ i, 208384 ≤ i → i < 208640 → goodGap i=true := check_join PredecessorsAt208384To208512 PredecessorsAt208512To208640
theorem PredecessorsAt208640To208768 : ∀ i, 208640 ≤ i → i < 208768 → goodGap i=true := check_join PredecessorsAt208640 PredecessorsAt208704
theorem PredecessorsAt208768To208896 : ∀ i, 208768 ≤ i → i < 208896 → goodGap i=true := check_join PredecessorsAt208768 PredecessorsAt208832
theorem PredecessorsAt208640To208896 : ∀ i, 208640 ≤ i → i < 208896 → goodGap i=true := check_join PredecessorsAt208640To208768 PredecessorsAt208768To208896
theorem PredecessorsAt208384To208896 : ∀ i, 208384 ≤ i → i < 208896 → goodGap i=true := check_join PredecessorsAt208384To208640 PredecessorsAt208640To208896
theorem PredecessorsAt207872To208896 : ∀ i, 207872 ≤ i → i < 208896 → goodGap i=true := check_join PredecessorsAt207872To208384 PredecessorsAt208384To208896
theorem PredecessorsAt206848To208896 : ∀ i, 206848 ≤ i → i < 208896 → goodGap i=true := check_join PredecessorsAt206848To207872 PredecessorsAt207872To208896
end FiroozCount.BaseLookups15
