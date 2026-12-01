import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt47104 : ∀ i, 47104 ≤ i → i < 47168 → goodGap i=true := batchCheck_ok _ 47104 64 (by decide +kernel)
theorem PredecessorsAt47168 : ∀ i, 47168 ≤ i → i < 47232 → goodGap i=true := batchCheck_ok _ 47168 64 (by decide +kernel)
theorem PredecessorsAt47232 : ∀ i, 47232 ≤ i → i < 47296 → goodGap i=true := batchCheck_ok _ 47232 64 (by decide +kernel)
theorem PredecessorsAt47296 : ∀ i, 47296 ≤ i → i < 47360 → goodGap i=true := batchCheck_ok _ 47296 64 (by decide +kernel)
theorem PredecessorsAt47360 : ∀ i, 47360 ≤ i → i < 47424 → goodGap i=true := batchCheck_ok _ 47360 64 (by decide +kernel)
theorem PredecessorsAt47424 : ∀ i, 47424 ≤ i → i < 47488 → goodGap i=true := batchCheck_ok _ 47424 64 (by decide +kernel)
theorem PredecessorsAt47488 : ∀ i, 47488 ≤ i → i < 47552 → goodGap i=true := batchCheck_ok _ 47488 64 (by decide +kernel)
theorem PredecessorsAt47552 : ∀ i, 47552 ≤ i → i < 47616 → goodGap i=true := batchCheck_ok _ 47552 64 (by decide +kernel)
theorem PredecessorsAt47616 : ∀ i, 47616 ≤ i → i < 47680 → goodGap i=true := batchCheck_ok _ 47616 64 (by decide +kernel)
theorem PredecessorsAt47680 : ∀ i, 47680 ≤ i → i < 47744 → goodGap i=true := batchCheck_ok _ 47680 64 (by decide +kernel)
theorem PredecessorsAt47744 : ∀ i, 47744 ≤ i → i < 47808 → goodGap i=true := batchCheck_ok _ 47744 64 (by decide +kernel)
theorem PredecessorsAt47808 : ∀ i, 47808 ≤ i → i < 47872 → goodGap i=true := batchCheck_ok _ 47808 64 (by decide +kernel)
theorem PredecessorsAt47872 : ∀ i, 47872 ≤ i → i < 47936 → goodGap i=true := batchCheck_ok _ 47872 64 (by decide +kernel)
theorem PredecessorsAt47936 : ∀ i, 47936 ≤ i → i < 48000 → goodGap i=true := batchCheck_ok _ 47936 64 (by decide +kernel)
theorem PredecessorsAt48000 : ∀ i, 48000 ≤ i → i < 48064 → goodGap i=true := batchCheck_ok _ 48000 64 (by decide +kernel)
theorem PredecessorsAt48064 : ∀ i, 48064 ≤ i → i < 48128 → goodGap i=true := batchCheck_ok _ 48064 64 (by decide +kernel)
theorem PredecessorsAt48128 : ∀ i, 48128 ≤ i → i < 48192 → goodGap i=true := batchCheck_ok _ 48128 64 (by decide +kernel)
theorem PredecessorsAt48192 : ∀ i, 48192 ≤ i → i < 48256 → goodGap i=true := batchCheck_ok _ 48192 64 (by decide +kernel)
theorem PredecessorsAt48256 : ∀ i, 48256 ≤ i → i < 48320 → goodGap i=true := batchCheck_ok _ 48256 64 (by decide +kernel)
theorem PredecessorsAt48320 : ∀ i, 48320 ≤ i → i < 48384 → goodGap i=true := batchCheck_ok _ 48320 64 (by decide +kernel)
theorem PredecessorsAt48384 : ∀ i, 48384 ≤ i → i < 48448 → goodGap i=true := batchCheck_ok _ 48384 64 (by decide +kernel)
theorem PredecessorsAt48448 : ∀ i, 48448 ≤ i → i < 48512 → goodGap i=true := batchCheck_ok _ 48448 64 (by decide +kernel)
theorem PredecessorsAt48512 : ∀ i, 48512 ≤ i → i < 48576 → goodGap i=true := batchCheck_ok _ 48512 64 (by decide +kernel)
theorem PredecessorsAt48576 : ∀ i, 48576 ≤ i → i < 48640 → goodGap i=true := batchCheck_ok _ 48576 64 (by decide +kernel)
theorem PredecessorsAt48640 : ∀ i, 48640 ≤ i → i < 48704 → goodGap i=true := batchCheck_ok _ 48640 64 (by decide +kernel)
theorem PredecessorsAt48704 : ∀ i, 48704 ≤ i → i < 48768 → goodGap i=true := batchCheck_ok _ 48704 64 (by decide +kernel)
theorem PredecessorsAt48768 : ∀ i, 48768 ≤ i → i < 48832 → goodGap i=true := batchCheck_ok _ 48768 64 (by decide +kernel)
theorem PredecessorsAt48832 : ∀ i, 48832 ≤ i → i < 48896 → goodGap i=true := batchCheck_ok _ 48832 64 (by decide +kernel)
theorem PredecessorsAt48896 : ∀ i, 48896 ≤ i → i < 48960 → goodGap i=true := batchCheck_ok _ 48896 64 (by decide +kernel)
theorem PredecessorsAt48960 : ∀ i, 48960 ≤ i → i < 49024 → goodGap i=true := batchCheck_ok _ 48960 64 (by decide +kernel)
theorem PredecessorsAt49024 : ∀ i, 49024 ≤ i → i < 49088 → goodGap i=true := batchCheck_ok _ 49024 64 (by decide +kernel)
theorem PredecessorsAt49088 : ∀ i, 49088 ≤ i → i < 49152 → goodGap i=true := batchCheck_ok _ 49088 64 (by decide +kernel)
theorem PredecessorsAt47104To47232 : ∀ i, 47104 ≤ i → i < 47232 → goodGap i=true := check_join PredecessorsAt47104 PredecessorsAt47168
theorem PredecessorsAt47232To47360 : ∀ i, 47232 ≤ i → i < 47360 → goodGap i=true := check_join PredecessorsAt47232 PredecessorsAt47296
theorem PredecessorsAt47104To47360 : ∀ i, 47104 ≤ i → i < 47360 → goodGap i=true := check_join PredecessorsAt47104To47232 PredecessorsAt47232To47360
theorem PredecessorsAt47360To47488 : ∀ i, 47360 ≤ i → i < 47488 → goodGap i=true := check_join PredecessorsAt47360 PredecessorsAt47424
theorem PredecessorsAt47488To47616 : ∀ i, 47488 ≤ i → i < 47616 → goodGap i=true := check_join PredecessorsAt47488 PredecessorsAt47552
theorem PredecessorsAt47360To47616 : ∀ i, 47360 ≤ i → i < 47616 → goodGap i=true := check_join PredecessorsAt47360To47488 PredecessorsAt47488To47616
theorem PredecessorsAt47104To47616 : ∀ i, 47104 ≤ i → i < 47616 → goodGap i=true := check_join PredecessorsAt47104To47360 PredecessorsAt47360To47616
theorem PredecessorsAt47616To47744 : ∀ i, 47616 ≤ i → i < 47744 → goodGap i=true := check_join PredecessorsAt47616 PredecessorsAt47680
theorem PredecessorsAt47744To47872 : ∀ i, 47744 ≤ i → i < 47872 → goodGap i=true := check_join PredecessorsAt47744 PredecessorsAt47808
theorem PredecessorsAt47616To47872 : ∀ i, 47616 ≤ i → i < 47872 → goodGap i=true := check_join PredecessorsAt47616To47744 PredecessorsAt47744To47872
theorem PredecessorsAt47872To48000 : ∀ i, 47872 ≤ i → i < 48000 → goodGap i=true := check_join PredecessorsAt47872 PredecessorsAt47936
theorem PredecessorsAt48000To48128 : ∀ i, 48000 ≤ i → i < 48128 → goodGap i=true := check_join PredecessorsAt48000 PredecessorsAt48064
theorem PredecessorsAt47872To48128 : ∀ i, 47872 ≤ i → i < 48128 → goodGap i=true := check_join PredecessorsAt47872To48000 PredecessorsAt48000To48128
theorem PredecessorsAt47616To48128 : ∀ i, 47616 ≤ i → i < 48128 → goodGap i=true := check_join PredecessorsAt47616To47872 PredecessorsAt47872To48128
theorem PredecessorsAt47104To48128 : ∀ i, 47104 ≤ i → i < 48128 → goodGap i=true := check_join PredecessorsAt47104To47616 PredecessorsAt47616To48128
theorem PredecessorsAt48128To48256 : ∀ i, 48128 ≤ i → i < 48256 → goodGap i=true := check_join PredecessorsAt48128 PredecessorsAt48192
theorem PredecessorsAt48256To48384 : ∀ i, 48256 ≤ i → i < 48384 → goodGap i=true := check_join PredecessorsAt48256 PredecessorsAt48320
theorem PredecessorsAt48128To48384 : ∀ i, 48128 ≤ i → i < 48384 → goodGap i=true := check_join PredecessorsAt48128To48256 PredecessorsAt48256To48384
theorem PredecessorsAt48384To48512 : ∀ i, 48384 ≤ i → i < 48512 → goodGap i=true := check_join PredecessorsAt48384 PredecessorsAt48448
theorem PredecessorsAt48512To48640 : ∀ i, 48512 ≤ i → i < 48640 → goodGap i=true := check_join PredecessorsAt48512 PredecessorsAt48576
theorem PredecessorsAt48384To48640 : ∀ i, 48384 ≤ i → i < 48640 → goodGap i=true := check_join PredecessorsAt48384To48512 PredecessorsAt48512To48640
theorem PredecessorsAt48128To48640 : ∀ i, 48128 ≤ i → i < 48640 → goodGap i=true := check_join PredecessorsAt48128To48384 PredecessorsAt48384To48640
theorem PredecessorsAt48640To48768 : ∀ i, 48640 ≤ i → i < 48768 → goodGap i=true := check_join PredecessorsAt48640 PredecessorsAt48704
theorem PredecessorsAt48768To48896 : ∀ i, 48768 ≤ i → i < 48896 → goodGap i=true := check_join PredecessorsAt48768 PredecessorsAt48832
theorem PredecessorsAt48640To48896 : ∀ i, 48640 ≤ i → i < 48896 → goodGap i=true := check_join PredecessorsAt48640To48768 PredecessorsAt48768To48896
theorem PredecessorsAt48896To49024 : ∀ i, 48896 ≤ i → i < 49024 → goodGap i=true := check_join PredecessorsAt48896 PredecessorsAt48960
theorem PredecessorsAt49024To49152 : ∀ i, 49024 ≤ i → i < 49152 → goodGap i=true := check_join PredecessorsAt49024 PredecessorsAt49088
theorem PredecessorsAt48896To49152 : ∀ i, 48896 ≤ i → i < 49152 → goodGap i=true := check_join PredecessorsAt48896To49024 PredecessorsAt49024To49152
theorem PredecessorsAt48640To49152 : ∀ i, 48640 ≤ i → i < 49152 → goodGap i=true := check_join PredecessorsAt48640To48896 PredecessorsAt48896To49152
theorem PredecessorsAt48128To49152 : ∀ i, 48128 ≤ i → i < 49152 → goodGap i=true := check_join PredecessorsAt48128To48640 PredecessorsAt48640To49152
theorem PredecessorsAt47104To49152 : ∀ i, 47104 ≤ i → i < 49152 → goodGap i=true := check_join PredecessorsAt47104To48128 PredecessorsAt48128To49152
end FiroozCount.BaseLookups15
