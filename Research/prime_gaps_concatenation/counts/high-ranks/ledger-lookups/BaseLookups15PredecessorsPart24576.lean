import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt24576 : ∀ i, 24576 ≤ i → i < 24640 → goodGap i=true := batchCheck_ok _ 24576 64 (by decide +kernel)
theorem PredecessorsAt24640 : ∀ i, 24640 ≤ i → i < 24704 → goodGap i=true := batchCheck_ok _ 24640 64 (by decide +kernel)
theorem PredecessorsAt24704 : ∀ i, 24704 ≤ i → i < 24768 → goodGap i=true := batchCheck_ok _ 24704 64 (by decide +kernel)
theorem PredecessorsAt24768 : ∀ i, 24768 ≤ i → i < 24832 → goodGap i=true := batchCheck_ok _ 24768 64 (by decide +kernel)
theorem PredecessorsAt24832 : ∀ i, 24832 ≤ i → i < 24896 → goodGap i=true := batchCheck_ok _ 24832 64 (by decide +kernel)
theorem PredecessorsAt24896 : ∀ i, 24896 ≤ i → i < 24960 → goodGap i=true := batchCheck_ok _ 24896 64 (by decide +kernel)
theorem PredecessorsAt24960 : ∀ i, 24960 ≤ i → i < 25024 → goodGap i=true := batchCheck_ok _ 24960 64 (by decide +kernel)
theorem PredecessorsAt25024 : ∀ i, 25024 ≤ i → i < 25088 → goodGap i=true := batchCheck_ok _ 25024 64 (by decide +kernel)
theorem PredecessorsAt25088 : ∀ i, 25088 ≤ i → i < 25152 → goodGap i=true := batchCheck_ok _ 25088 64 (by decide +kernel)
theorem PredecessorsAt25152 : ∀ i, 25152 ≤ i → i < 25216 → goodGap i=true := batchCheck_ok _ 25152 64 (by decide +kernel)
theorem PredecessorsAt25216 : ∀ i, 25216 ≤ i → i < 25280 → goodGap i=true := batchCheck_ok _ 25216 64 (by decide +kernel)
theorem PredecessorsAt25280 : ∀ i, 25280 ≤ i → i < 25344 → goodGap i=true := batchCheck_ok _ 25280 64 (by decide +kernel)
theorem PredecessorsAt25344 : ∀ i, 25344 ≤ i → i < 25408 → goodGap i=true := batchCheck_ok _ 25344 64 (by decide +kernel)
theorem PredecessorsAt25408 : ∀ i, 25408 ≤ i → i < 25472 → goodGap i=true := batchCheck_ok _ 25408 64 (by decide +kernel)
theorem PredecessorsAt25472 : ∀ i, 25472 ≤ i → i < 25536 → goodGap i=true := batchCheck_ok _ 25472 64 (by decide +kernel)
theorem PredecessorsAt25536 : ∀ i, 25536 ≤ i → i < 25600 → goodGap i=true := batchCheck_ok _ 25536 64 (by decide +kernel)
theorem PredecessorsAt25600 : ∀ i, 25600 ≤ i → i < 25664 → goodGap i=true := batchCheck_ok _ 25600 64 (by decide +kernel)
theorem PredecessorsAt25664 : ∀ i, 25664 ≤ i → i < 25728 → goodGap i=true := batchCheck_ok _ 25664 64 (by decide +kernel)
theorem PredecessorsAt25728 : ∀ i, 25728 ≤ i → i < 25792 → goodGap i=true := batchCheck_ok _ 25728 64 (by decide +kernel)
theorem PredecessorsAt25792 : ∀ i, 25792 ≤ i → i < 25856 → goodGap i=true := batchCheck_ok _ 25792 64 (by decide +kernel)
theorem PredecessorsAt25856 : ∀ i, 25856 ≤ i → i < 25920 → goodGap i=true := batchCheck_ok _ 25856 64 (by decide +kernel)
theorem PredecessorsAt25920 : ∀ i, 25920 ≤ i → i < 25984 → goodGap i=true := batchCheck_ok _ 25920 64 (by decide +kernel)
theorem PredecessorsAt25984 : ∀ i, 25984 ≤ i → i < 26048 → goodGap i=true := batchCheck_ok _ 25984 64 (by decide +kernel)
theorem PredecessorsAt26048 : ∀ i, 26048 ≤ i → i < 26112 → goodGap i=true := batchCheck_ok _ 26048 64 (by decide +kernel)
theorem PredecessorsAt26112 : ∀ i, 26112 ≤ i → i < 26176 → goodGap i=true := batchCheck_ok _ 26112 64 (by decide +kernel)
theorem PredecessorsAt26176 : ∀ i, 26176 ≤ i → i < 26240 → goodGap i=true := batchCheck_ok _ 26176 64 (by decide +kernel)
theorem PredecessorsAt26240 : ∀ i, 26240 ≤ i → i < 26304 → goodGap i=true := batchCheck_ok _ 26240 64 (by decide +kernel)
theorem PredecessorsAt26304 : ∀ i, 26304 ≤ i → i < 26368 → goodGap i=true := batchCheck_ok _ 26304 64 (by decide +kernel)
theorem PredecessorsAt26368 : ∀ i, 26368 ≤ i → i < 26432 → goodGap i=true := batchCheck_ok _ 26368 64 (by decide +kernel)
theorem PredecessorsAt26432 : ∀ i, 26432 ≤ i → i < 26496 → goodGap i=true := batchCheck_ok _ 26432 64 (by decide +kernel)
theorem PredecessorsAt26496 : ∀ i, 26496 ≤ i → i < 26560 → goodGap i=true := batchCheck_ok _ 26496 64 (by decide +kernel)
theorem PredecessorsAt26560 : ∀ i, 26560 ≤ i → i < 26624 → goodGap i=true := batchCheck_ok _ 26560 64 (by decide +kernel)
theorem PredecessorsAt24576To24704 : ∀ i, 24576 ≤ i → i < 24704 → goodGap i=true := check_join PredecessorsAt24576 PredecessorsAt24640
theorem PredecessorsAt24704To24832 : ∀ i, 24704 ≤ i → i < 24832 → goodGap i=true := check_join PredecessorsAt24704 PredecessorsAt24768
theorem PredecessorsAt24576To24832 : ∀ i, 24576 ≤ i → i < 24832 → goodGap i=true := check_join PredecessorsAt24576To24704 PredecessorsAt24704To24832
theorem PredecessorsAt24832To24960 : ∀ i, 24832 ≤ i → i < 24960 → goodGap i=true := check_join PredecessorsAt24832 PredecessorsAt24896
theorem PredecessorsAt24960To25088 : ∀ i, 24960 ≤ i → i < 25088 → goodGap i=true := check_join PredecessorsAt24960 PredecessorsAt25024
theorem PredecessorsAt24832To25088 : ∀ i, 24832 ≤ i → i < 25088 → goodGap i=true := check_join PredecessorsAt24832To24960 PredecessorsAt24960To25088
theorem PredecessorsAt24576To25088 : ∀ i, 24576 ≤ i → i < 25088 → goodGap i=true := check_join PredecessorsAt24576To24832 PredecessorsAt24832To25088
theorem PredecessorsAt25088To25216 : ∀ i, 25088 ≤ i → i < 25216 → goodGap i=true := check_join PredecessorsAt25088 PredecessorsAt25152
theorem PredecessorsAt25216To25344 : ∀ i, 25216 ≤ i → i < 25344 → goodGap i=true := check_join PredecessorsAt25216 PredecessorsAt25280
theorem PredecessorsAt25088To25344 : ∀ i, 25088 ≤ i → i < 25344 → goodGap i=true := check_join PredecessorsAt25088To25216 PredecessorsAt25216To25344
theorem PredecessorsAt25344To25472 : ∀ i, 25344 ≤ i → i < 25472 → goodGap i=true := check_join PredecessorsAt25344 PredecessorsAt25408
theorem PredecessorsAt25472To25600 : ∀ i, 25472 ≤ i → i < 25600 → goodGap i=true := check_join PredecessorsAt25472 PredecessorsAt25536
theorem PredecessorsAt25344To25600 : ∀ i, 25344 ≤ i → i < 25600 → goodGap i=true := check_join PredecessorsAt25344To25472 PredecessorsAt25472To25600
theorem PredecessorsAt25088To25600 : ∀ i, 25088 ≤ i → i < 25600 → goodGap i=true := check_join PredecessorsAt25088To25344 PredecessorsAt25344To25600
theorem PredecessorsAt24576To25600 : ∀ i, 24576 ≤ i → i < 25600 → goodGap i=true := check_join PredecessorsAt24576To25088 PredecessorsAt25088To25600
theorem PredecessorsAt25600To25728 : ∀ i, 25600 ≤ i → i < 25728 → goodGap i=true := check_join PredecessorsAt25600 PredecessorsAt25664
theorem PredecessorsAt25728To25856 : ∀ i, 25728 ≤ i → i < 25856 → goodGap i=true := check_join PredecessorsAt25728 PredecessorsAt25792
theorem PredecessorsAt25600To25856 : ∀ i, 25600 ≤ i → i < 25856 → goodGap i=true := check_join PredecessorsAt25600To25728 PredecessorsAt25728To25856
theorem PredecessorsAt25856To25984 : ∀ i, 25856 ≤ i → i < 25984 → goodGap i=true := check_join PredecessorsAt25856 PredecessorsAt25920
theorem PredecessorsAt25984To26112 : ∀ i, 25984 ≤ i → i < 26112 → goodGap i=true := check_join PredecessorsAt25984 PredecessorsAt26048
theorem PredecessorsAt25856To26112 : ∀ i, 25856 ≤ i → i < 26112 → goodGap i=true := check_join PredecessorsAt25856To25984 PredecessorsAt25984To26112
theorem PredecessorsAt25600To26112 : ∀ i, 25600 ≤ i → i < 26112 → goodGap i=true := check_join PredecessorsAt25600To25856 PredecessorsAt25856To26112
theorem PredecessorsAt26112To26240 : ∀ i, 26112 ≤ i → i < 26240 → goodGap i=true := check_join PredecessorsAt26112 PredecessorsAt26176
theorem PredecessorsAt26240To26368 : ∀ i, 26240 ≤ i → i < 26368 → goodGap i=true := check_join PredecessorsAt26240 PredecessorsAt26304
theorem PredecessorsAt26112To26368 : ∀ i, 26112 ≤ i → i < 26368 → goodGap i=true := check_join PredecessorsAt26112To26240 PredecessorsAt26240To26368
theorem PredecessorsAt26368To26496 : ∀ i, 26368 ≤ i → i < 26496 → goodGap i=true := check_join PredecessorsAt26368 PredecessorsAt26432
theorem PredecessorsAt26496To26624 : ∀ i, 26496 ≤ i → i < 26624 → goodGap i=true := check_join PredecessorsAt26496 PredecessorsAt26560
theorem PredecessorsAt26368To26624 : ∀ i, 26368 ≤ i → i < 26624 → goodGap i=true := check_join PredecessorsAt26368To26496 PredecessorsAt26496To26624
theorem PredecessorsAt26112To26624 : ∀ i, 26112 ≤ i → i < 26624 → goodGap i=true := check_join PredecessorsAt26112To26368 PredecessorsAt26368To26624
theorem PredecessorsAt25600To26624 : ∀ i, 25600 ≤ i → i < 26624 → goodGap i=true := check_join PredecessorsAt25600To26112 PredecessorsAt26112To26624
theorem PredecessorsAt24576To26624 : ∀ i, 24576 ≤ i → i < 26624 → goodGap i=true := check_join PredecessorsAt24576To25600 PredecessorsAt25600To26624
end FiroozCount.BaseLookups15
