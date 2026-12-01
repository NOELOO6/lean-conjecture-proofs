import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt55296 : ∀ i, 55296 ≤ i → i < 55360 → goodGap i=true := batchCheck_ok _ 55296 64 (by decide +kernel)
theorem PredecessorsAt55360 : ∀ i, 55360 ≤ i → i < 55424 → goodGap i=true := batchCheck_ok _ 55360 64 (by decide +kernel)
theorem PredecessorsAt55424 : ∀ i, 55424 ≤ i → i < 55488 → goodGap i=true := batchCheck_ok _ 55424 64 (by decide +kernel)
theorem PredecessorsAt55488 : ∀ i, 55488 ≤ i → i < 55552 → goodGap i=true := batchCheck_ok _ 55488 64 (by decide +kernel)
theorem PredecessorsAt55552 : ∀ i, 55552 ≤ i → i < 55616 → goodGap i=true := batchCheck_ok _ 55552 64 (by decide +kernel)
theorem PredecessorsAt55616 : ∀ i, 55616 ≤ i → i < 55680 → goodGap i=true := batchCheck_ok _ 55616 64 (by decide +kernel)
theorem PredecessorsAt55680 : ∀ i, 55680 ≤ i → i < 55744 → goodGap i=true := batchCheck_ok _ 55680 64 (by decide +kernel)
theorem PredecessorsAt55744 : ∀ i, 55744 ≤ i → i < 55808 → goodGap i=true := batchCheck_ok _ 55744 64 (by decide +kernel)
theorem PredecessorsAt55808 : ∀ i, 55808 ≤ i → i < 55872 → goodGap i=true := batchCheck_ok _ 55808 64 (by decide +kernel)
theorem PredecessorsAt55872 : ∀ i, 55872 ≤ i → i < 55936 → goodGap i=true := batchCheck_ok _ 55872 64 (by decide +kernel)
theorem PredecessorsAt55936 : ∀ i, 55936 ≤ i → i < 56000 → goodGap i=true := batchCheck_ok _ 55936 64 (by decide +kernel)
theorem PredecessorsAt56000 : ∀ i, 56000 ≤ i → i < 56064 → goodGap i=true := batchCheck_ok _ 56000 64 (by decide +kernel)
theorem PredecessorsAt56064 : ∀ i, 56064 ≤ i → i < 56128 → goodGap i=true := batchCheck_ok _ 56064 64 (by decide +kernel)
theorem PredecessorsAt56128 : ∀ i, 56128 ≤ i → i < 56192 → goodGap i=true := batchCheck_ok _ 56128 64 (by decide +kernel)
theorem PredecessorsAt56192 : ∀ i, 56192 ≤ i → i < 56256 → goodGap i=true := batchCheck_ok _ 56192 64 (by decide +kernel)
theorem PredecessorsAt56256 : ∀ i, 56256 ≤ i → i < 56320 → goodGap i=true := batchCheck_ok _ 56256 64 (by decide +kernel)
theorem PredecessorsAt56320 : ∀ i, 56320 ≤ i → i < 56384 → goodGap i=true := batchCheck_ok _ 56320 64 (by decide +kernel)
theorem PredecessorsAt56384 : ∀ i, 56384 ≤ i → i < 56448 → goodGap i=true := batchCheck_ok _ 56384 64 (by decide +kernel)
theorem PredecessorsAt56448 : ∀ i, 56448 ≤ i → i < 56512 → goodGap i=true := batchCheck_ok _ 56448 64 (by decide +kernel)
theorem PredecessorsAt56512 : ∀ i, 56512 ≤ i → i < 56576 → goodGap i=true := batchCheck_ok _ 56512 64 (by decide +kernel)
theorem PredecessorsAt56576 : ∀ i, 56576 ≤ i → i < 56640 → goodGap i=true := batchCheck_ok _ 56576 64 (by decide +kernel)
theorem PredecessorsAt56640 : ∀ i, 56640 ≤ i → i < 56704 → goodGap i=true := batchCheck_ok _ 56640 64 (by decide +kernel)
theorem PredecessorsAt56704 : ∀ i, 56704 ≤ i → i < 56768 → goodGap i=true := batchCheck_ok _ 56704 64 (by decide +kernel)
theorem PredecessorsAt56768 : ∀ i, 56768 ≤ i → i < 56832 → goodGap i=true := batchCheck_ok _ 56768 64 (by decide +kernel)
theorem PredecessorsAt56832 : ∀ i, 56832 ≤ i → i < 56896 → goodGap i=true := batchCheck_ok _ 56832 64 (by decide +kernel)
theorem PredecessorsAt56896 : ∀ i, 56896 ≤ i → i < 56960 → goodGap i=true := batchCheck_ok _ 56896 64 (by decide +kernel)
theorem PredecessorsAt56960 : ∀ i, 56960 ≤ i → i < 57024 → goodGap i=true := batchCheck_ok _ 56960 64 (by decide +kernel)
theorem PredecessorsAt57024 : ∀ i, 57024 ≤ i → i < 57088 → goodGap i=true := batchCheck_ok _ 57024 64 (by decide +kernel)
theorem PredecessorsAt57088 : ∀ i, 57088 ≤ i → i < 57152 → goodGap i=true := batchCheck_ok _ 57088 64 (by decide +kernel)
theorem PredecessorsAt57152 : ∀ i, 57152 ≤ i → i < 57216 → goodGap i=true := batchCheck_ok _ 57152 64 (by decide +kernel)
theorem PredecessorsAt57216 : ∀ i, 57216 ≤ i → i < 57280 → goodGap i=true := batchCheck_ok _ 57216 64 (by decide +kernel)
theorem PredecessorsAt57280 : ∀ i, 57280 ≤ i → i < 57344 → goodGap i=true := batchCheck_ok _ 57280 64 (by decide +kernel)
theorem PredecessorsAt55296To55424 : ∀ i, 55296 ≤ i → i < 55424 → goodGap i=true := check_join PredecessorsAt55296 PredecessorsAt55360
theorem PredecessorsAt55424To55552 : ∀ i, 55424 ≤ i → i < 55552 → goodGap i=true := check_join PredecessorsAt55424 PredecessorsAt55488
theorem PredecessorsAt55296To55552 : ∀ i, 55296 ≤ i → i < 55552 → goodGap i=true := check_join PredecessorsAt55296To55424 PredecessorsAt55424To55552
theorem PredecessorsAt55552To55680 : ∀ i, 55552 ≤ i → i < 55680 → goodGap i=true := check_join PredecessorsAt55552 PredecessorsAt55616
theorem PredecessorsAt55680To55808 : ∀ i, 55680 ≤ i → i < 55808 → goodGap i=true := check_join PredecessorsAt55680 PredecessorsAt55744
theorem PredecessorsAt55552To55808 : ∀ i, 55552 ≤ i → i < 55808 → goodGap i=true := check_join PredecessorsAt55552To55680 PredecessorsAt55680To55808
theorem PredecessorsAt55296To55808 : ∀ i, 55296 ≤ i → i < 55808 → goodGap i=true := check_join PredecessorsAt55296To55552 PredecessorsAt55552To55808
theorem PredecessorsAt55808To55936 : ∀ i, 55808 ≤ i → i < 55936 → goodGap i=true := check_join PredecessorsAt55808 PredecessorsAt55872
theorem PredecessorsAt55936To56064 : ∀ i, 55936 ≤ i → i < 56064 → goodGap i=true := check_join PredecessorsAt55936 PredecessorsAt56000
theorem PredecessorsAt55808To56064 : ∀ i, 55808 ≤ i → i < 56064 → goodGap i=true := check_join PredecessorsAt55808To55936 PredecessorsAt55936To56064
theorem PredecessorsAt56064To56192 : ∀ i, 56064 ≤ i → i < 56192 → goodGap i=true := check_join PredecessorsAt56064 PredecessorsAt56128
theorem PredecessorsAt56192To56320 : ∀ i, 56192 ≤ i → i < 56320 → goodGap i=true := check_join PredecessorsAt56192 PredecessorsAt56256
theorem PredecessorsAt56064To56320 : ∀ i, 56064 ≤ i → i < 56320 → goodGap i=true := check_join PredecessorsAt56064To56192 PredecessorsAt56192To56320
theorem PredecessorsAt55808To56320 : ∀ i, 55808 ≤ i → i < 56320 → goodGap i=true := check_join PredecessorsAt55808To56064 PredecessorsAt56064To56320
theorem PredecessorsAt55296To56320 : ∀ i, 55296 ≤ i → i < 56320 → goodGap i=true := check_join PredecessorsAt55296To55808 PredecessorsAt55808To56320
theorem PredecessorsAt56320To56448 : ∀ i, 56320 ≤ i → i < 56448 → goodGap i=true := check_join PredecessorsAt56320 PredecessorsAt56384
theorem PredecessorsAt56448To56576 : ∀ i, 56448 ≤ i → i < 56576 → goodGap i=true := check_join PredecessorsAt56448 PredecessorsAt56512
theorem PredecessorsAt56320To56576 : ∀ i, 56320 ≤ i → i < 56576 → goodGap i=true := check_join PredecessorsAt56320To56448 PredecessorsAt56448To56576
theorem PredecessorsAt56576To56704 : ∀ i, 56576 ≤ i → i < 56704 → goodGap i=true := check_join PredecessorsAt56576 PredecessorsAt56640
theorem PredecessorsAt56704To56832 : ∀ i, 56704 ≤ i → i < 56832 → goodGap i=true := check_join PredecessorsAt56704 PredecessorsAt56768
theorem PredecessorsAt56576To56832 : ∀ i, 56576 ≤ i → i < 56832 → goodGap i=true := check_join PredecessorsAt56576To56704 PredecessorsAt56704To56832
theorem PredecessorsAt56320To56832 : ∀ i, 56320 ≤ i → i < 56832 → goodGap i=true := check_join PredecessorsAt56320To56576 PredecessorsAt56576To56832
theorem PredecessorsAt56832To56960 : ∀ i, 56832 ≤ i → i < 56960 → goodGap i=true := check_join PredecessorsAt56832 PredecessorsAt56896
theorem PredecessorsAt56960To57088 : ∀ i, 56960 ≤ i → i < 57088 → goodGap i=true := check_join PredecessorsAt56960 PredecessorsAt57024
theorem PredecessorsAt56832To57088 : ∀ i, 56832 ≤ i → i < 57088 → goodGap i=true := check_join PredecessorsAt56832To56960 PredecessorsAt56960To57088
theorem PredecessorsAt57088To57216 : ∀ i, 57088 ≤ i → i < 57216 → goodGap i=true := check_join PredecessorsAt57088 PredecessorsAt57152
theorem PredecessorsAt57216To57344 : ∀ i, 57216 ≤ i → i < 57344 → goodGap i=true := check_join PredecessorsAt57216 PredecessorsAt57280
theorem PredecessorsAt57088To57344 : ∀ i, 57088 ≤ i → i < 57344 → goodGap i=true := check_join PredecessorsAt57088To57216 PredecessorsAt57216To57344
theorem PredecessorsAt56832To57344 : ∀ i, 56832 ≤ i → i < 57344 → goodGap i=true := check_join PredecessorsAt56832To57088 PredecessorsAt57088To57344
theorem PredecessorsAt56320To57344 : ∀ i, 56320 ≤ i → i < 57344 → goodGap i=true := check_join PredecessorsAt56320To56832 PredecessorsAt56832To57344
theorem PredecessorsAt55296To57344 : ∀ i, 55296 ≤ i → i < 57344 → goodGap i=true := check_join PredecessorsAt55296To56320 PredecessorsAt56320To57344
end FiroozCount.BaseLookups15
