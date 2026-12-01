import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt126976 : ∀ i, 126976 ≤ i → i < 127040 → goodGap i=true := batchCheck_ok _ 126976 64 (by decide +kernel)
theorem PredecessorsAt127040 : ∀ i, 127040 ≤ i → i < 127104 → goodGap i=true := batchCheck_ok _ 127040 64 (by decide +kernel)
theorem PredecessorsAt127104 : ∀ i, 127104 ≤ i → i < 127168 → goodGap i=true := batchCheck_ok _ 127104 64 (by decide +kernel)
theorem PredecessorsAt127168 : ∀ i, 127168 ≤ i → i < 127232 → goodGap i=true := batchCheck_ok _ 127168 64 (by decide +kernel)
theorem PredecessorsAt127232 : ∀ i, 127232 ≤ i → i < 127296 → goodGap i=true := batchCheck_ok _ 127232 64 (by decide +kernel)
theorem PredecessorsAt127296 : ∀ i, 127296 ≤ i → i < 127360 → goodGap i=true := batchCheck_ok _ 127296 64 (by decide +kernel)
theorem PredecessorsAt127360 : ∀ i, 127360 ≤ i → i < 127424 → goodGap i=true := batchCheck_ok _ 127360 64 (by decide +kernel)
theorem PredecessorsAt127424 : ∀ i, 127424 ≤ i → i < 127488 → goodGap i=true := batchCheck_ok _ 127424 64 (by decide +kernel)
theorem PredecessorsAt127488 : ∀ i, 127488 ≤ i → i < 127552 → goodGap i=true := batchCheck_ok _ 127488 64 (by decide +kernel)
theorem PredecessorsAt127552 : ∀ i, 127552 ≤ i → i < 127616 → goodGap i=true := batchCheck_ok _ 127552 64 (by decide +kernel)
theorem PredecessorsAt127616 : ∀ i, 127616 ≤ i → i < 127680 → goodGap i=true := batchCheck_ok _ 127616 64 (by decide +kernel)
theorem PredecessorsAt127680 : ∀ i, 127680 ≤ i → i < 127744 → goodGap i=true := batchCheck_ok _ 127680 64 (by decide +kernel)
theorem PredecessorsAt127744 : ∀ i, 127744 ≤ i → i < 127808 → goodGap i=true := batchCheck_ok _ 127744 64 (by decide +kernel)
theorem PredecessorsAt127808 : ∀ i, 127808 ≤ i → i < 127872 → goodGap i=true := batchCheck_ok _ 127808 64 (by decide +kernel)
theorem PredecessorsAt127872 : ∀ i, 127872 ≤ i → i < 127936 → goodGap i=true := batchCheck_ok _ 127872 64 (by decide +kernel)
theorem PredecessorsAt127936 : ∀ i, 127936 ≤ i → i < 128000 → goodGap i=true := batchCheck_ok _ 127936 64 (by decide +kernel)
theorem PredecessorsAt128000 : ∀ i, 128000 ≤ i → i < 128064 → goodGap i=true := batchCheck_ok _ 128000 64 (by decide +kernel)
theorem PredecessorsAt128064 : ∀ i, 128064 ≤ i → i < 128128 → goodGap i=true := batchCheck_ok _ 128064 64 (by decide +kernel)
theorem PredecessorsAt128128 : ∀ i, 128128 ≤ i → i < 128192 → goodGap i=true := batchCheck_ok _ 128128 64 (by decide +kernel)
theorem PredecessorsAt128192 : ∀ i, 128192 ≤ i → i < 128256 → goodGap i=true := batchCheck_ok _ 128192 64 (by decide +kernel)
theorem PredecessorsAt128256 : ∀ i, 128256 ≤ i → i < 128320 → goodGap i=true := batchCheck_ok _ 128256 64 (by decide +kernel)
theorem PredecessorsAt128320 : ∀ i, 128320 ≤ i → i < 128384 → goodGap i=true := batchCheck_ok _ 128320 64 (by decide +kernel)
theorem PredecessorsAt128384 : ∀ i, 128384 ≤ i → i < 128448 → goodGap i=true := batchCheck_ok _ 128384 64 (by decide +kernel)
theorem PredecessorsAt128448 : ∀ i, 128448 ≤ i → i < 128512 → goodGap i=true := batchCheck_ok _ 128448 64 (by decide +kernel)
theorem PredecessorsAt128512 : ∀ i, 128512 ≤ i → i < 128576 → goodGap i=true := batchCheck_ok _ 128512 64 (by decide +kernel)
theorem PredecessorsAt128576 : ∀ i, 128576 ≤ i → i < 128640 → goodGap i=true := batchCheck_ok _ 128576 64 (by decide +kernel)
theorem PredecessorsAt128640 : ∀ i, 128640 ≤ i → i < 128704 → goodGap i=true := batchCheck_ok _ 128640 64 (by decide +kernel)
theorem PredecessorsAt128704 : ∀ i, 128704 ≤ i → i < 128768 → goodGap i=true := batchCheck_ok _ 128704 64 (by decide +kernel)
theorem PredecessorsAt128768 : ∀ i, 128768 ≤ i → i < 128832 → goodGap i=true := batchCheck_ok _ 128768 64 (by decide +kernel)
theorem PredecessorsAt128832 : ∀ i, 128832 ≤ i → i < 128896 → goodGap i=true := batchCheck_ok _ 128832 64 (by decide +kernel)
theorem PredecessorsAt128896 : ∀ i, 128896 ≤ i → i < 128960 → goodGap i=true := batchCheck_ok _ 128896 64 (by decide +kernel)
theorem PredecessorsAt128960 : ∀ i, 128960 ≤ i → i < 129024 → goodGap i=true := batchCheck_ok _ 128960 64 (by decide +kernel)
theorem PredecessorsAt126976To127104 : ∀ i, 126976 ≤ i → i < 127104 → goodGap i=true := check_join PredecessorsAt126976 PredecessorsAt127040
theorem PredecessorsAt127104To127232 : ∀ i, 127104 ≤ i → i < 127232 → goodGap i=true := check_join PredecessorsAt127104 PredecessorsAt127168
theorem PredecessorsAt126976To127232 : ∀ i, 126976 ≤ i → i < 127232 → goodGap i=true := check_join PredecessorsAt126976To127104 PredecessorsAt127104To127232
theorem PredecessorsAt127232To127360 : ∀ i, 127232 ≤ i → i < 127360 → goodGap i=true := check_join PredecessorsAt127232 PredecessorsAt127296
theorem PredecessorsAt127360To127488 : ∀ i, 127360 ≤ i → i < 127488 → goodGap i=true := check_join PredecessorsAt127360 PredecessorsAt127424
theorem PredecessorsAt127232To127488 : ∀ i, 127232 ≤ i → i < 127488 → goodGap i=true := check_join PredecessorsAt127232To127360 PredecessorsAt127360To127488
theorem PredecessorsAt126976To127488 : ∀ i, 126976 ≤ i → i < 127488 → goodGap i=true := check_join PredecessorsAt126976To127232 PredecessorsAt127232To127488
theorem PredecessorsAt127488To127616 : ∀ i, 127488 ≤ i → i < 127616 → goodGap i=true := check_join PredecessorsAt127488 PredecessorsAt127552
theorem PredecessorsAt127616To127744 : ∀ i, 127616 ≤ i → i < 127744 → goodGap i=true := check_join PredecessorsAt127616 PredecessorsAt127680
theorem PredecessorsAt127488To127744 : ∀ i, 127488 ≤ i → i < 127744 → goodGap i=true := check_join PredecessorsAt127488To127616 PredecessorsAt127616To127744
theorem PredecessorsAt127744To127872 : ∀ i, 127744 ≤ i → i < 127872 → goodGap i=true := check_join PredecessorsAt127744 PredecessorsAt127808
theorem PredecessorsAt127872To128000 : ∀ i, 127872 ≤ i → i < 128000 → goodGap i=true := check_join PredecessorsAt127872 PredecessorsAt127936
theorem PredecessorsAt127744To128000 : ∀ i, 127744 ≤ i → i < 128000 → goodGap i=true := check_join PredecessorsAt127744To127872 PredecessorsAt127872To128000
theorem PredecessorsAt127488To128000 : ∀ i, 127488 ≤ i → i < 128000 → goodGap i=true := check_join PredecessorsAt127488To127744 PredecessorsAt127744To128000
theorem PredecessorsAt126976To128000 : ∀ i, 126976 ≤ i → i < 128000 → goodGap i=true := check_join PredecessorsAt126976To127488 PredecessorsAt127488To128000
theorem PredecessorsAt128000To128128 : ∀ i, 128000 ≤ i → i < 128128 → goodGap i=true := check_join PredecessorsAt128000 PredecessorsAt128064
theorem PredecessorsAt128128To128256 : ∀ i, 128128 ≤ i → i < 128256 → goodGap i=true := check_join PredecessorsAt128128 PredecessorsAt128192
theorem PredecessorsAt128000To128256 : ∀ i, 128000 ≤ i → i < 128256 → goodGap i=true := check_join PredecessorsAt128000To128128 PredecessorsAt128128To128256
theorem PredecessorsAt128256To128384 : ∀ i, 128256 ≤ i → i < 128384 → goodGap i=true := check_join PredecessorsAt128256 PredecessorsAt128320
theorem PredecessorsAt128384To128512 : ∀ i, 128384 ≤ i → i < 128512 → goodGap i=true := check_join PredecessorsAt128384 PredecessorsAt128448
theorem PredecessorsAt128256To128512 : ∀ i, 128256 ≤ i → i < 128512 → goodGap i=true := check_join PredecessorsAt128256To128384 PredecessorsAt128384To128512
theorem PredecessorsAt128000To128512 : ∀ i, 128000 ≤ i → i < 128512 → goodGap i=true := check_join PredecessorsAt128000To128256 PredecessorsAt128256To128512
theorem PredecessorsAt128512To128640 : ∀ i, 128512 ≤ i → i < 128640 → goodGap i=true := check_join PredecessorsAt128512 PredecessorsAt128576
theorem PredecessorsAt128640To128768 : ∀ i, 128640 ≤ i → i < 128768 → goodGap i=true := check_join PredecessorsAt128640 PredecessorsAt128704
theorem PredecessorsAt128512To128768 : ∀ i, 128512 ≤ i → i < 128768 → goodGap i=true := check_join PredecessorsAt128512To128640 PredecessorsAt128640To128768
theorem PredecessorsAt128768To128896 : ∀ i, 128768 ≤ i → i < 128896 → goodGap i=true := check_join PredecessorsAt128768 PredecessorsAt128832
theorem PredecessorsAt128896To129024 : ∀ i, 128896 ≤ i → i < 129024 → goodGap i=true := check_join PredecessorsAt128896 PredecessorsAt128960
theorem PredecessorsAt128768To129024 : ∀ i, 128768 ≤ i → i < 129024 → goodGap i=true := check_join PredecessorsAt128768To128896 PredecessorsAt128896To129024
theorem PredecessorsAt128512To129024 : ∀ i, 128512 ≤ i → i < 129024 → goodGap i=true := check_join PredecessorsAt128512To128768 PredecessorsAt128768To129024
theorem PredecessorsAt128000To129024 : ∀ i, 128000 ≤ i → i < 129024 → goodGap i=true := check_join PredecessorsAt128000To128512 PredecessorsAt128512To129024
theorem PredecessorsAt126976To129024 : ∀ i, 126976 ≤ i → i < 129024 → goodGap i=true := check_join PredecessorsAt126976To128000 PredecessorsAt128000To129024
end FiroozCount.BaseLookups15
