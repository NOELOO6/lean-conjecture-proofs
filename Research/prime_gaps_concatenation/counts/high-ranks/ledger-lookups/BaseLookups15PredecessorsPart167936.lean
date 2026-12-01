import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt167936 : ∀ i, 167936 ≤ i → i < 168000 → goodGap i=true := batchCheck_ok _ 167936 64 (by decide +kernel)
theorem PredecessorsAt168000 : ∀ i, 168000 ≤ i → i < 168064 → goodGap i=true := batchCheck_ok _ 168000 64 (by decide +kernel)
theorem PredecessorsAt168064 : ∀ i, 168064 ≤ i → i < 168128 → goodGap i=true := batchCheck_ok _ 168064 64 (by decide +kernel)
theorem PredecessorsAt168128 : ∀ i, 168128 ≤ i → i < 168192 → goodGap i=true := batchCheck_ok _ 168128 64 (by decide +kernel)
theorem PredecessorsAt168192 : ∀ i, 168192 ≤ i → i < 168256 → goodGap i=true := batchCheck_ok _ 168192 64 (by decide +kernel)
theorem PredecessorsAt168256 : ∀ i, 168256 ≤ i → i < 168320 → goodGap i=true := batchCheck_ok _ 168256 64 (by decide +kernel)
theorem PredecessorsAt168320 : ∀ i, 168320 ≤ i → i < 168384 → goodGap i=true := batchCheck_ok _ 168320 64 (by decide +kernel)
theorem PredecessorsAt168384 : ∀ i, 168384 ≤ i → i < 168448 → goodGap i=true := batchCheck_ok _ 168384 64 (by decide +kernel)
theorem PredecessorsAt168448 : ∀ i, 168448 ≤ i → i < 168512 → goodGap i=true := batchCheck_ok _ 168448 64 (by decide +kernel)
theorem PredecessorsAt168512 : ∀ i, 168512 ≤ i → i < 168576 → goodGap i=true := batchCheck_ok _ 168512 64 (by decide +kernel)
theorem PredecessorsAt168576 : ∀ i, 168576 ≤ i → i < 168640 → goodGap i=true := batchCheck_ok _ 168576 64 (by decide +kernel)
theorem PredecessorsAt168640 : ∀ i, 168640 ≤ i → i < 168704 → goodGap i=true := batchCheck_ok _ 168640 64 (by decide +kernel)
theorem PredecessorsAt168704 : ∀ i, 168704 ≤ i → i < 168768 → goodGap i=true := batchCheck_ok _ 168704 64 (by decide +kernel)
theorem PredecessorsAt168768 : ∀ i, 168768 ≤ i → i < 168832 → goodGap i=true := batchCheck_ok _ 168768 64 (by decide +kernel)
theorem PredecessorsAt168832 : ∀ i, 168832 ≤ i → i < 168896 → goodGap i=true := batchCheck_ok _ 168832 64 (by decide +kernel)
theorem PredecessorsAt168896 : ∀ i, 168896 ≤ i → i < 168960 → goodGap i=true := batchCheck_ok _ 168896 64 (by decide +kernel)
theorem PredecessorsAt168960 : ∀ i, 168960 ≤ i → i < 169024 → goodGap i=true := batchCheck_ok _ 168960 64 (by decide +kernel)
theorem PredecessorsAt169024 : ∀ i, 169024 ≤ i → i < 169088 → goodGap i=true := batchCheck_ok _ 169024 64 (by decide +kernel)
theorem PredecessorsAt169088 : ∀ i, 169088 ≤ i → i < 169152 → goodGap i=true := batchCheck_ok _ 169088 64 (by decide +kernel)
theorem PredecessorsAt169152 : ∀ i, 169152 ≤ i → i < 169216 → goodGap i=true := batchCheck_ok _ 169152 64 (by decide +kernel)
theorem PredecessorsAt169216 : ∀ i, 169216 ≤ i → i < 169280 → goodGap i=true := batchCheck_ok _ 169216 64 (by decide +kernel)
theorem PredecessorsAt169280 : ∀ i, 169280 ≤ i → i < 169344 → goodGap i=true := batchCheck_ok _ 169280 64 (by decide +kernel)
theorem PredecessorsAt169344 : ∀ i, 169344 ≤ i → i < 169408 → goodGap i=true := batchCheck_ok _ 169344 64 (by decide +kernel)
theorem PredecessorsAt169408 : ∀ i, 169408 ≤ i → i < 169472 → goodGap i=true := batchCheck_ok _ 169408 64 (by decide +kernel)
theorem PredecessorsAt169472 : ∀ i, 169472 ≤ i → i < 169536 → goodGap i=true := batchCheck_ok _ 169472 64 (by decide +kernel)
theorem PredecessorsAt169536 : ∀ i, 169536 ≤ i → i < 169600 → goodGap i=true := batchCheck_ok _ 169536 64 (by decide +kernel)
theorem PredecessorsAt169600 : ∀ i, 169600 ≤ i → i < 169664 → goodGap i=true := batchCheck_ok _ 169600 64 (by decide +kernel)
theorem PredecessorsAt169664 : ∀ i, 169664 ≤ i → i < 169728 → goodGap i=true := batchCheck_ok _ 169664 64 (by decide +kernel)
theorem PredecessorsAt169728 : ∀ i, 169728 ≤ i → i < 169792 → goodGap i=true := batchCheck_ok _ 169728 64 (by decide +kernel)
theorem PredecessorsAt169792 : ∀ i, 169792 ≤ i → i < 169856 → goodGap i=true := batchCheck_ok _ 169792 64 (by decide +kernel)
theorem PredecessorsAt169856 : ∀ i, 169856 ≤ i → i < 169920 → goodGap i=true := batchCheck_ok _ 169856 64 (by decide +kernel)
theorem PredecessorsAt169920 : ∀ i, 169920 ≤ i → i < 169984 → goodGap i=true := batchCheck_ok _ 169920 64 (by decide +kernel)
theorem PredecessorsAt167936To168064 : ∀ i, 167936 ≤ i → i < 168064 → goodGap i=true := check_join PredecessorsAt167936 PredecessorsAt168000
theorem PredecessorsAt168064To168192 : ∀ i, 168064 ≤ i → i < 168192 → goodGap i=true := check_join PredecessorsAt168064 PredecessorsAt168128
theorem PredecessorsAt167936To168192 : ∀ i, 167936 ≤ i → i < 168192 → goodGap i=true := check_join PredecessorsAt167936To168064 PredecessorsAt168064To168192
theorem PredecessorsAt168192To168320 : ∀ i, 168192 ≤ i → i < 168320 → goodGap i=true := check_join PredecessorsAt168192 PredecessorsAt168256
theorem PredecessorsAt168320To168448 : ∀ i, 168320 ≤ i → i < 168448 → goodGap i=true := check_join PredecessorsAt168320 PredecessorsAt168384
theorem PredecessorsAt168192To168448 : ∀ i, 168192 ≤ i → i < 168448 → goodGap i=true := check_join PredecessorsAt168192To168320 PredecessorsAt168320To168448
theorem PredecessorsAt167936To168448 : ∀ i, 167936 ≤ i → i < 168448 → goodGap i=true := check_join PredecessorsAt167936To168192 PredecessorsAt168192To168448
theorem PredecessorsAt168448To168576 : ∀ i, 168448 ≤ i → i < 168576 → goodGap i=true := check_join PredecessorsAt168448 PredecessorsAt168512
theorem PredecessorsAt168576To168704 : ∀ i, 168576 ≤ i → i < 168704 → goodGap i=true := check_join PredecessorsAt168576 PredecessorsAt168640
theorem PredecessorsAt168448To168704 : ∀ i, 168448 ≤ i → i < 168704 → goodGap i=true := check_join PredecessorsAt168448To168576 PredecessorsAt168576To168704
theorem PredecessorsAt168704To168832 : ∀ i, 168704 ≤ i → i < 168832 → goodGap i=true := check_join PredecessorsAt168704 PredecessorsAt168768
theorem PredecessorsAt168832To168960 : ∀ i, 168832 ≤ i → i < 168960 → goodGap i=true := check_join PredecessorsAt168832 PredecessorsAt168896
theorem PredecessorsAt168704To168960 : ∀ i, 168704 ≤ i → i < 168960 → goodGap i=true := check_join PredecessorsAt168704To168832 PredecessorsAt168832To168960
theorem PredecessorsAt168448To168960 : ∀ i, 168448 ≤ i → i < 168960 → goodGap i=true := check_join PredecessorsAt168448To168704 PredecessorsAt168704To168960
theorem PredecessorsAt167936To168960 : ∀ i, 167936 ≤ i → i < 168960 → goodGap i=true := check_join PredecessorsAt167936To168448 PredecessorsAt168448To168960
theorem PredecessorsAt168960To169088 : ∀ i, 168960 ≤ i → i < 169088 → goodGap i=true := check_join PredecessorsAt168960 PredecessorsAt169024
theorem PredecessorsAt169088To169216 : ∀ i, 169088 ≤ i → i < 169216 → goodGap i=true := check_join PredecessorsAt169088 PredecessorsAt169152
theorem PredecessorsAt168960To169216 : ∀ i, 168960 ≤ i → i < 169216 → goodGap i=true := check_join PredecessorsAt168960To169088 PredecessorsAt169088To169216
theorem PredecessorsAt169216To169344 : ∀ i, 169216 ≤ i → i < 169344 → goodGap i=true := check_join PredecessorsAt169216 PredecessorsAt169280
theorem PredecessorsAt169344To169472 : ∀ i, 169344 ≤ i → i < 169472 → goodGap i=true := check_join PredecessorsAt169344 PredecessorsAt169408
theorem PredecessorsAt169216To169472 : ∀ i, 169216 ≤ i → i < 169472 → goodGap i=true := check_join PredecessorsAt169216To169344 PredecessorsAt169344To169472
theorem PredecessorsAt168960To169472 : ∀ i, 168960 ≤ i → i < 169472 → goodGap i=true := check_join PredecessorsAt168960To169216 PredecessorsAt169216To169472
theorem PredecessorsAt169472To169600 : ∀ i, 169472 ≤ i → i < 169600 → goodGap i=true := check_join PredecessorsAt169472 PredecessorsAt169536
theorem PredecessorsAt169600To169728 : ∀ i, 169600 ≤ i → i < 169728 → goodGap i=true := check_join PredecessorsAt169600 PredecessorsAt169664
theorem PredecessorsAt169472To169728 : ∀ i, 169472 ≤ i → i < 169728 → goodGap i=true := check_join PredecessorsAt169472To169600 PredecessorsAt169600To169728
theorem PredecessorsAt169728To169856 : ∀ i, 169728 ≤ i → i < 169856 → goodGap i=true := check_join PredecessorsAt169728 PredecessorsAt169792
theorem PredecessorsAt169856To169984 : ∀ i, 169856 ≤ i → i < 169984 → goodGap i=true := check_join PredecessorsAt169856 PredecessorsAt169920
theorem PredecessorsAt169728To169984 : ∀ i, 169728 ≤ i → i < 169984 → goodGap i=true := check_join PredecessorsAt169728To169856 PredecessorsAt169856To169984
theorem PredecessorsAt169472To169984 : ∀ i, 169472 ≤ i → i < 169984 → goodGap i=true := check_join PredecessorsAt169472To169728 PredecessorsAt169728To169984
theorem PredecessorsAt168960To169984 : ∀ i, 168960 ≤ i → i < 169984 → goodGap i=true := check_join PredecessorsAt168960To169472 PredecessorsAt169472To169984
theorem PredecessorsAt167936To169984 : ∀ i, 167936 ≤ i → i < 169984 → goodGap i=true := check_join PredecessorsAt167936To168960 PredecessorsAt168960To169984
end FiroozCount.BaseLookups15
