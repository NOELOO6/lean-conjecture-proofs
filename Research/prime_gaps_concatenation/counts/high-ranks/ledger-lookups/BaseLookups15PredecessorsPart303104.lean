import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt303104 : ∀ i, 303104 ≤ i → i < 303168 → goodGap i=true := batchCheck_ok _ 303104 64 (by decide +kernel)
theorem PredecessorsAt303168 : ∀ i, 303168 ≤ i → i < 303232 → goodGap i=true := batchCheck_ok _ 303168 64 (by decide +kernel)
theorem PredecessorsAt303232 : ∀ i, 303232 ≤ i → i < 303296 → goodGap i=true := batchCheck_ok _ 303232 64 (by decide +kernel)
theorem PredecessorsAt303296 : ∀ i, 303296 ≤ i → i < 303360 → goodGap i=true := batchCheck_ok _ 303296 64 (by decide +kernel)
theorem PredecessorsAt303360 : ∀ i, 303360 ≤ i → i < 303424 → goodGap i=true := batchCheck_ok _ 303360 64 (by decide +kernel)
theorem PredecessorsAt303424 : ∀ i, 303424 ≤ i → i < 303488 → goodGap i=true := batchCheck_ok _ 303424 64 (by decide +kernel)
theorem PredecessorsAt303488 : ∀ i, 303488 ≤ i → i < 303552 → goodGap i=true := batchCheck_ok _ 303488 64 (by decide +kernel)
theorem PredecessorsAt303552 : ∀ i, 303552 ≤ i → i < 303616 → goodGap i=true := batchCheck_ok _ 303552 64 (by decide +kernel)
theorem PredecessorsAt303616 : ∀ i, 303616 ≤ i → i < 303680 → goodGap i=true := batchCheck_ok _ 303616 64 (by decide +kernel)
theorem PredecessorsAt303680 : ∀ i, 303680 ≤ i → i < 303744 → goodGap i=true := batchCheck_ok _ 303680 64 (by decide +kernel)
theorem PredecessorsAt303744 : ∀ i, 303744 ≤ i → i < 303808 → goodGap i=true := batchCheck_ok _ 303744 64 (by decide +kernel)
theorem PredecessorsAt303808 : ∀ i, 303808 ≤ i → i < 303872 → goodGap i=true := batchCheck_ok _ 303808 64 (by decide +kernel)
theorem PredecessorsAt303872 : ∀ i, 303872 ≤ i → i < 303936 → goodGap i=true := batchCheck_ok _ 303872 64 (by decide +kernel)
theorem PredecessorsAt303936 : ∀ i, 303936 ≤ i → i < 304000 → goodGap i=true := batchCheck_ok _ 303936 64 (by decide +kernel)
theorem PredecessorsAt304000 : ∀ i, 304000 ≤ i → i < 304064 → goodGap i=true := batchCheck_ok _ 304000 64 (by decide +kernel)
theorem PredecessorsAt304064 : ∀ i, 304064 ≤ i → i < 304128 → goodGap i=true := batchCheck_ok _ 304064 64 (by decide +kernel)
theorem PredecessorsAt304128 : ∀ i, 304128 ≤ i → i < 304192 → goodGap i=true := batchCheck_ok _ 304128 64 (by decide +kernel)
theorem PredecessorsAt304192 : ∀ i, 304192 ≤ i → i < 304256 → goodGap i=true := batchCheck_ok _ 304192 64 (by decide +kernel)
theorem PredecessorsAt304256 : ∀ i, 304256 ≤ i → i < 304320 → goodGap i=true := batchCheck_ok _ 304256 64 (by decide +kernel)
theorem PredecessorsAt304320 : ∀ i, 304320 ≤ i → i < 304384 → goodGap i=true := batchCheck_ok _ 304320 64 (by decide +kernel)
theorem PredecessorsAt304384 : ∀ i, 304384 ≤ i → i < 304448 → goodGap i=true := batchCheck_ok _ 304384 64 (by decide +kernel)
theorem PredecessorsAt304448 : ∀ i, 304448 ≤ i → i < 304512 → goodGap i=true := batchCheck_ok _ 304448 64 (by decide +kernel)
theorem PredecessorsAt304512 : ∀ i, 304512 ≤ i → i < 304576 → goodGap i=true := batchCheck_ok _ 304512 64 (by decide +kernel)
theorem PredecessorsAt304576 : ∀ i, 304576 ≤ i → i < 304640 → goodGap i=true := batchCheck_ok _ 304576 64 (by decide +kernel)
theorem PredecessorsAt304640 : ∀ i, 304640 ≤ i → i < 304704 → goodGap i=true := batchCheck_ok _ 304640 64 (by decide +kernel)
theorem PredecessorsAt304704 : ∀ i, 304704 ≤ i → i < 304768 → goodGap i=true := batchCheck_ok _ 304704 64 (by decide +kernel)
theorem PredecessorsAt304768 : ∀ i, 304768 ≤ i → i < 304832 → goodGap i=true := batchCheck_ok _ 304768 64 (by decide +kernel)
theorem PredecessorsAt304832 : ∀ i, 304832 ≤ i → i < 304896 → goodGap i=true := batchCheck_ok _ 304832 64 (by decide +kernel)
theorem PredecessorsAt304896 : ∀ i, 304896 ≤ i → i < 304960 → goodGap i=true := batchCheck_ok _ 304896 64 (by decide +kernel)
theorem PredecessorsAt304960 : ∀ i, 304960 ≤ i → i < 305024 → goodGap i=true := batchCheck_ok _ 304960 64 (by decide +kernel)
theorem PredecessorsAt305024 : ∀ i, 305024 ≤ i → i < 305088 → goodGap i=true := batchCheck_ok _ 305024 64 (by decide +kernel)
theorem PredecessorsAt305088 : ∀ i, 305088 ≤ i → i < 305152 → goodGap i=true := batchCheck_ok _ 305088 64 (by decide +kernel)
theorem PredecessorsAt303104To303232 : ∀ i, 303104 ≤ i → i < 303232 → goodGap i=true := check_join PredecessorsAt303104 PredecessorsAt303168
theorem PredecessorsAt303232To303360 : ∀ i, 303232 ≤ i → i < 303360 → goodGap i=true := check_join PredecessorsAt303232 PredecessorsAt303296
theorem PredecessorsAt303104To303360 : ∀ i, 303104 ≤ i → i < 303360 → goodGap i=true := check_join PredecessorsAt303104To303232 PredecessorsAt303232To303360
theorem PredecessorsAt303360To303488 : ∀ i, 303360 ≤ i → i < 303488 → goodGap i=true := check_join PredecessorsAt303360 PredecessorsAt303424
theorem PredecessorsAt303488To303616 : ∀ i, 303488 ≤ i → i < 303616 → goodGap i=true := check_join PredecessorsAt303488 PredecessorsAt303552
theorem PredecessorsAt303360To303616 : ∀ i, 303360 ≤ i → i < 303616 → goodGap i=true := check_join PredecessorsAt303360To303488 PredecessorsAt303488To303616
theorem PredecessorsAt303104To303616 : ∀ i, 303104 ≤ i → i < 303616 → goodGap i=true := check_join PredecessorsAt303104To303360 PredecessorsAt303360To303616
theorem PredecessorsAt303616To303744 : ∀ i, 303616 ≤ i → i < 303744 → goodGap i=true := check_join PredecessorsAt303616 PredecessorsAt303680
theorem PredecessorsAt303744To303872 : ∀ i, 303744 ≤ i → i < 303872 → goodGap i=true := check_join PredecessorsAt303744 PredecessorsAt303808
theorem PredecessorsAt303616To303872 : ∀ i, 303616 ≤ i → i < 303872 → goodGap i=true := check_join PredecessorsAt303616To303744 PredecessorsAt303744To303872
theorem PredecessorsAt303872To304000 : ∀ i, 303872 ≤ i → i < 304000 → goodGap i=true := check_join PredecessorsAt303872 PredecessorsAt303936
theorem PredecessorsAt304000To304128 : ∀ i, 304000 ≤ i → i < 304128 → goodGap i=true := check_join PredecessorsAt304000 PredecessorsAt304064
theorem PredecessorsAt303872To304128 : ∀ i, 303872 ≤ i → i < 304128 → goodGap i=true := check_join PredecessorsAt303872To304000 PredecessorsAt304000To304128
theorem PredecessorsAt303616To304128 : ∀ i, 303616 ≤ i → i < 304128 → goodGap i=true := check_join PredecessorsAt303616To303872 PredecessorsAt303872To304128
theorem PredecessorsAt303104To304128 : ∀ i, 303104 ≤ i → i < 304128 → goodGap i=true := check_join PredecessorsAt303104To303616 PredecessorsAt303616To304128
theorem PredecessorsAt304128To304256 : ∀ i, 304128 ≤ i → i < 304256 → goodGap i=true := check_join PredecessorsAt304128 PredecessorsAt304192
theorem PredecessorsAt304256To304384 : ∀ i, 304256 ≤ i → i < 304384 → goodGap i=true := check_join PredecessorsAt304256 PredecessorsAt304320
theorem PredecessorsAt304128To304384 : ∀ i, 304128 ≤ i → i < 304384 → goodGap i=true := check_join PredecessorsAt304128To304256 PredecessorsAt304256To304384
theorem PredecessorsAt304384To304512 : ∀ i, 304384 ≤ i → i < 304512 → goodGap i=true := check_join PredecessorsAt304384 PredecessorsAt304448
theorem PredecessorsAt304512To304640 : ∀ i, 304512 ≤ i → i < 304640 → goodGap i=true := check_join PredecessorsAt304512 PredecessorsAt304576
theorem PredecessorsAt304384To304640 : ∀ i, 304384 ≤ i → i < 304640 → goodGap i=true := check_join PredecessorsAt304384To304512 PredecessorsAt304512To304640
theorem PredecessorsAt304128To304640 : ∀ i, 304128 ≤ i → i < 304640 → goodGap i=true := check_join PredecessorsAt304128To304384 PredecessorsAt304384To304640
theorem PredecessorsAt304640To304768 : ∀ i, 304640 ≤ i → i < 304768 → goodGap i=true := check_join PredecessorsAt304640 PredecessorsAt304704
theorem PredecessorsAt304768To304896 : ∀ i, 304768 ≤ i → i < 304896 → goodGap i=true := check_join PredecessorsAt304768 PredecessorsAt304832
theorem PredecessorsAt304640To304896 : ∀ i, 304640 ≤ i → i < 304896 → goodGap i=true := check_join PredecessorsAt304640To304768 PredecessorsAt304768To304896
theorem PredecessorsAt304896To305024 : ∀ i, 304896 ≤ i → i < 305024 → goodGap i=true := check_join PredecessorsAt304896 PredecessorsAt304960
theorem PredecessorsAt305024To305152 : ∀ i, 305024 ≤ i → i < 305152 → goodGap i=true := check_join PredecessorsAt305024 PredecessorsAt305088
theorem PredecessorsAt304896To305152 : ∀ i, 304896 ≤ i → i < 305152 → goodGap i=true := check_join PredecessorsAt304896To305024 PredecessorsAt305024To305152
theorem PredecessorsAt304640To305152 : ∀ i, 304640 ≤ i → i < 305152 → goodGap i=true := check_join PredecessorsAt304640To304896 PredecessorsAt304896To305152
theorem PredecessorsAt304128To305152 : ∀ i, 304128 ≤ i → i < 305152 → goodGap i=true := check_join PredecessorsAt304128To304640 PredecessorsAt304640To305152
theorem PredecessorsAt303104To305152 : ∀ i, 303104 ≤ i → i < 305152 → goodGap i=true := check_join PredecessorsAt303104To304128 PredecessorsAt304128To305152
end FiroozCount.BaseLookups15
