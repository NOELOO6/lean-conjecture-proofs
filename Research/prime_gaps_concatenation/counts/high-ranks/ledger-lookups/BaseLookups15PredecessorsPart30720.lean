import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt30720 : ∀ i, 30720 ≤ i → i < 30784 → goodGap i=true := batchCheck_ok _ 30720 64 (by decide +kernel)
theorem PredecessorsAt30784 : ∀ i, 30784 ≤ i → i < 30848 → goodGap i=true := batchCheck_ok _ 30784 64 (by decide +kernel)
theorem PredecessorsAt30848 : ∀ i, 30848 ≤ i → i < 30912 → goodGap i=true := batchCheck_ok _ 30848 64 (by decide +kernel)
theorem PredecessorsAt30912 : ∀ i, 30912 ≤ i → i < 30976 → goodGap i=true := batchCheck_ok _ 30912 64 (by decide +kernel)
theorem PredecessorsAt30976 : ∀ i, 30976 ≤ i → i < 31040 → goodGap i=true := batchCheck_ok _ 30976 64 (by decide +kernel)
theorem PredecessorsAt31040 : ∀ i, 31040 ≤ i → i < 31104 → goodGap i=true := batchCheck_ok _ 31040 64 (by decide +kernel)
theorem PredecessorsAt31104 : ∀ i, 31104 ≤ i → i < 31168 → goodGap i=true := batchCheck_ok _ 31104 64 (by decide +kernel)
theorem PredecessorsAt31168 : ∀ i, 31168 ≤ i → i < 31232 → goodGap i=true := batchCheck_ok _ 31168 64 (by decide +kernel)
theorem PredecessorsAt31232 : ∀ i, 31232 ≤ i → i < 31296 → goodGap i=true := batchCheck_ok _ 31232 64 (by decide +kernel)
theorem PredecessorsAt31296 : ∀ i, 31296 ≤ i → i < 31360 → goodGap i=true := batchCheck_ok _ 31296 64 (by decide +kernel)
theorem PredecessorsAt31360 : ∀ i, 31360 ≤ i → i < 31424 → goodGap i=true := batchCheck_ok _ 31360 64 (by decide +kernel)
theorem PredecessorsAt31424 : ∀ i, 31424 ≤ i → i < 31488 → goodGap i=true := batchCheck_ok _ 31424 64 (by decide +kernel)
theorem PredecessorsAt31488 : ∀ i, 31488 ≤ i → i < 31552 → goodGap i=true := batchCheck_ok _ 31488 64 (by decide +kernel)
theorem PredecessorsAt31552 : ∀ i, 31552 ≤ i → i < 31616 → goodGap i=true := batchCheck_ok _ 31552 64 (by decide +kernel)
theorem PredecessorsAt31616 : ∀ i, 31616 ≤ i → i < 31680 → goodGap i=true := batchCheck_ok _ 31616 64 (by decide +kernel)
theorem PredecessorsAt31680 : ∀ i, 31680 ≤ i → i < 31744 → goodGap i=true := batchCheck_ok _ 31680 64 (by decide +kernel)
theorem PredecessorsAt31744 : ∀ i, 31744 ≤ i → i < 31808 → goodGap i=true := batchCheck_ok _ 31744 64 (by decide +kernel)
theorem PredecessorsAt31808 : ∀ i, 31808 ≤ i → i < 31872 → goodGap i=true := batchCheck_ok _ 31808 64 (by decide +kernel)
theorem PredecessorsAt31872 : ∀ i, 31872 ≤ i → i < 31936 → goodGap i=true := batchCheck_ok _ 31872 64 (by decide +kernel)
theorem PredecessorsAt31936 : ∀ i, 31936 ≤ i → i < 32000 → goodGap i=true := batchCheck_ok _ 31936 64 (by decide +kernel)
theorem PredecessorsAt32000 : ∀ i, 32000 ≤ i → i < 32064 → goodGap i=true := batchCheck_ok _ 32000 64 (by decide +kernel)
theorem PredecessorsAt32064 : ∀ i, 32064 ≤ i → i < 32128 → goodGap i=true := batchCheck_ok _ 32064 64 (by decide +kernel)
theorem PredecessorsAt32128 : ∀ i, 32128 ≤ i → i < 32192 → goodGap i=true := batchCheck_ok _ 32128 64 (by decide +kernel)
theorem PredecessorsAt32192 : ∀ i, 32192 ≤ i → i < 32256 → goodGap i=true := batchCheck_ok _ 32192 64 (by decide +kernel)
theorem PredecessorsAt32256 : ∀ i, 32256 ≤ i → i < 32320 → goodGap i=true := batchCheck_ok _ 32256 64 (by decide +kernel)
theorem PredecessorsAt32320 : ∀ i, 32320 ≤ i → i < 32384 → goodGap i=true := batchCheck_ok _ 32320 64 (by decide +kernel)
theorem PredecessorsAt32384 : ∀ i, 32384 ≤ i → i < 32448 → goodGap i=true := batchCheck_ok _ 32384 64 (by decide +kernel)
theorem PredecessorsAt32448 : ∀ i, 32448 ≤ i → i < 32512 → goodGap i=true := batchCheck_ok _ 32448 64 (by decide +kernel)
theorem PredecessorsAt32512 : ∀ i, 32512 ≤ i → i < 32576 → goodGap i=true := batchCheck_ok _ 32512 64 (by decide +kernel)
theorem PredecessorsAt32576 : ∀ i, 32576 ≤ i → i < 32640 → goodGap i=true := batchCheck_ok _ 32576 64 (by decide +kernel)
theorem PredecessorsAt32640 : ∀ i, 32640 ≤ i → i < 32704 → goodGap i=true := batchCheck_ok _ 32640 64 (by decide +kernel)
theorem PredecessorsAt32704 : ∀ i, 32704 ≤ i → i < 32768 → goodGap i=true := batchCheck_ok _ 32704 64 (by decide +kernel)
theorem PredecessorsAt30720To30848 : ∀ i, 30720 ≤ i → i < 30848 → goodGap i=true := check_join PredecessorsAt30720 PredecessorsAt30784
theorem PredecessorsAt30848To30976 : ∀ i, 30848 ≤ i → i < 30976 → goodGap i=true := check_join PredecessorsAt30848 PredecessorsAt30912
theorem PredecessorsAt30720To30976 : ∀ i, 30720 ≤ i → i < 30976 → goodGap i=true := check_join PredecessorsAt30720To30848 PredecessorsAt30848To30976
theorem PredecessorsAt30976To31104 : ∀ i, 30976 ≤ i → i < 31104 → goodGap i=true := check_join PredecessorsAt30976 PredecessorsAt31040
theorem PredecessorsAt31104To31232 : ∀ i, 31104 ≤ i → i < 31232 → goodGap i=true := check_join PredecessorsAt31104 PredecessorsAt31168
theorem PredecessorsAt30976To31232 : ∀ i, 30976 ≤ i → i < 31232 → goodGap i=true := check_join PredecessorsAt30976To31104 PredecessorsAt31104To31232
theorem PredecessorsAt30720To31232 : ∀ i, 30720 ≤ i → i < 31232 → goodGap i=true := check_join PredecessorsAt30720To30976 PredecessorsAt30976To31232
theorem PredecessorsAt31232To31360 : ∀ i, 31232 ≤ i → i < 31360 → goodGap i=true := check_join PredecessorsAt31232 PredecessorsAt31296
theorem PredecessorsAt31360To31488 : ∀ i, 31360 ≤ i → i < 31488 → goodGap i=true := check_join PredecessorsAt31360 PredecessorsAt31424
theorem PredecessorsAt31232To31488 : ∀ i, 31232 ≤ i → i < 31488 → goodGap i=true := check_join PredecessorsAt31232To31360 PredecessorsAt31360To31488
theorem PredecessorsAt31488To31616 : ∀ i, 31488 ≤ i → i < 31616 → goodGap i=true := check_join PredecessorsAt31488 PredecessorsAt31552
theorem PredecessorsAt31616To31744 : ∀ i, 31616 ≤ i → i < 31744 → goodGap i=true := check_join PredecessorsAt31616 PredecessorsAt31680
theorem PredecessorsAt31488To31744 : ∀ i, 31488 ≤ i → i < 31744 → goodGap i=true := check_join PredecessorsAt31488To31616 PredecessorsAt31616To31744
theorem PredecessorsAt31232To31744 : ∀ i, 31232 ≤ i → i < 31744 → goodGap i=true := check_join PredecessorsAt31232To31488 PredecessorsAt31488To31744
theorem PredecessorsAt30720To31744 : ∀ i, 30720 ≤ i → i < 31744 → goodGap i=true := check_join PredecessorsAt30720To31232 PredecessorsAt31232To31744
theorem PredecessorsAt31744To31872 : ∀ i, 31744 ≤ i → i < 31872 → goodGap i=true := check_join PredecessorsAt31744 PredecessorsAt31808
theorem PredecessorsAt31872To32000 : ∀ i, 31872 ≤ i → i < 32000 → goodGap i=true := check_join PredecessorsAt31872 PredecessorsAt31936
theorem PredecessorsAt31744To32000 : ∀ i, 31744 ≤ i → i < 32000 → goodGap i=true := check_join PredecessorsAt31744To31872 PredecessorsAt31872To32000
theorem PredecessorsAt32000To32128 : ∀ i, 32000 ≤ i → i < 32128 → goodGap i=true := check_join PredecessorsAt32000 PredecessorsAt32064
theorem PredecessorsAt32128To32256 : ∀ i, 32128 ≤ i → i < 32256 → goodGap i=true := check_join PredecessorsAt32128 PredecessorsAt32192
theorem PredecessorsAt32000To32256 : ∀ i, 32000 ≤ i → i < 32256 → goodGap i=true := check_join PredecessorsAt32000To32128 PredecessorsAt32128To32256
theorem PredecessorsAt31744To32256 : ∀ i, 31744 ≤ i → i < 32256 → goodGap i=true := check_join PredecessorsAt31744To32000 PredecessorsAt32000To32256
theorem PredecessorsAt32256To32384 : ∀ i, 32256 ≤ i → i < 32384 → goodGap i=true := check_join PredecessorsAt32256 PredecessorsAt32320
theorem PredecessorsAt32384To32512 : ∀ i, 32384 ≤ i → i < 32512 → goodGap i=true := check_join PredecessorsAt32384 PredecessorsAt32448
theorem PredecessorsAt32256To32512 : ∀ i, 32256 ≤ i → i < 32512 → goodGap i=true := check_join PredecessorsAt32256To32384 PredecessorsAt32384To32512
theorem PredecessorsAt32512To32640 : ∀ i, 32512 ≤ i → i < 32640 → goodGap i=true := check_join PredecessorsAt32512 PredecessorsAt32576
theorem PredecessorsAt32640To32768 : ∀ i, 32640 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt32640 PredecessorsAt32704
theorem PredecessorsAt32512To32768 : ∀ i, 32512 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt32512To32640 PredecessorsAt32640To32768
theorem PredecessorsAt32256To32768 : ∀ i, 32256 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt32256To32512 PredecessorsAt32512To32768
theorem PredecessorsAt31744To32768 : ∀ i, 31744 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt31744To32256 PredecessorsAt32256To32768
theorem PredecessorsAt30720To32768 : ∀ i, 30720 ≤ i → i < 32768 → goodGap i=true := check_join PredecessorsAt30720To31744 PredecessorsAt31744To32768
end FiroozCount.BaseLookups15
