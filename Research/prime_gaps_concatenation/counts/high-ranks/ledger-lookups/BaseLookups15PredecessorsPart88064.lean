import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt88064 : ∀ i, 88064 ≤ i → i < 88128 → goodGap i=true := batchCheck_ok _ 88064 64 (by decide +kernel)
theorem PredecessorsAt88128 : ∀ i, 88128 ≤ i → i < 88192 → goodGap i=true := batchCheck_ok _ 88128 64 (by decide +kernel)
theorem PredecessorsAt88192 : ∀ i, 88192 ≤ i → i < 88256 → goodGap i=true := batchCheck_ok _ 88192 64 (by decide +kernel)
theorem PredecessorsAt88256 : ∀ i, 88256 ≤ i → i < 88320 → goodGap i=true := batchCheck_ok _ 88256 64 (by decide +kernel)
theorem PredecessorsAt88320 : ∀ i, 88320 ≤ i → i < 88384 → goodGap i=true := batchCheck_ok _ 88320 64 (by decide +kernel)
theorem PredecessorsAt88384 : ∀ i, 88384 ≤ i → i < 88448 → goodGap i=true := batchCheck_ok _ 88384 64 (by decide +kernel)
theorem PredecessorsAt88448 : ∀ i, 88448 ≤ i → i < 88512 → goodGap i=true := batchCheck_ok _ 88448 64 (by decide +kernel)
theorem PredecessorsAt88512 : ∀ i, 88512 ≤ i → i < 88576 → goodGap i=true := batchCheck_ok _ 88512 64 (by decide +kernel)
theorem PredecessorsAt88576 : ∀ i, 88576 ≤ i → i < 88640 → goodGap i=true := batchCheck_ok _ 88576 64 (by decide +kernel)
theorem PredecessorsAt88640 : ∀ i, 88640 ≤ i → i < 88704 → goodGap i=true := batchCheck_ok _ 88640 64 (by decide +kernel)
theorem PredecessorsAt88704 : ∀ i, 88704 ≤ i → i < 88768 → goodGap i=true := batchCheck_ok _ 88704 64 (by decide +kernel)
theorem PredecessorsAt88768 : ∀ i, 88768 ≤ i → i < 88832 → goodGap i=true := batchCheck_ok _ 88768 64 (by decide +kernel)
theorem PredecessorsAt88832 : ∀ i, 88832 ≤ i → i < 88896 → goodGap i=true := batchCheck_ok _ 88832 64 (by decide +kernel)
theorem PredecessorsAt88896 : ∀ i, 88896 ≤ i → i < 88960 → goodGap i=true := batchCheck_ok _ 88896 64 (by decide +kernel)
theorem PredecessorsAt88960 : ∀ i, 88960 ≤ i → i < 89024 → goodGap i=true := batchCheck_ok _ 88960 64 (by decide +kernel)
theorem PredecessorsAt89024 : ∀ i, 89024 ≤ i → i < 89088 → goodGap i=true := batchCheck_ok _ 89024 64 (by decide +kernel)
theorem PredecessorsAt89088 : ∀ i, 89088 ≤ i → i < 89152 → goodGap i=true := batchCheck_ok _ 89088 64 (by decide +kernel)
theorem PredecessorsAt89152 : ∀ i, 89152 ≤ i → i < 89216 → goodGap i=true := batchCheck_ok _ 89152 64 (by decide +kernel)
theorem PredecessorsAt89216 : ∀ i, 89216 ≤ i → i < 89280 → goodGap i=true := batchCheck_ok _ 89216 64 (by decide +kernel)
theorem PredecessorsAt89280 : ∀ i, 89280 ≤ i → i < 89344 → goodGap i=true := batchCheck_ok _ 89280 64 (by decide +kernel)
theorem PredecessorsAt89344 : ∀ i, 89344 ≤ i → i < 89408 → goodGap i=true := batchCheck_ok _ 89344 64 (by decide +kernel)
theorem PredecessorsAt89408 : ∀ i, 89408 ≤ i → i < 89472 → goodGap i=true := batchCheck_ok _ 89408 64 (by decide +kernel)
theorem PredecessorsAt89472 : ∀ i, 89472 ≤ i → i < 89536 → goodGap i=true := batchCheck_ok _ 89472 64 (by decide +kernel)
theorem PredecessorsAt89536 : ∀ i, 89536 ≤ i → i < 89600 → goodGap i=true := batchCheck_ok _ 89536 64 (by decide +kernel)
theorem PredecessorsAt89600 : ∀ i, 89600 ≤ i → i < 89664 → goodGap i=true := batchCheck_ok _ 89600 64 (by decide +kernel)
theorem PredecessorsAt89664 : ∀ i, 89664 ≤ i → i < 89728 → goodGap i=true := batchCheck_ok _ 89664 64 (by decide +kernel)
theorem PredecessorsAt89728 : ∀ i, 89728 ≤ i → i < 89792 → goodGap i=true := batchCheck_ok _ 89728 64 (by decide +kernel)
theorem PredecessorsAt89792 : ∀ i, 89792 ≤ i → i < 89856 → goodGap i=true := batchCheck_ok _ 89792 64 (by decide +kernel)
theorem PredecessorsAt89856 : ∀ i, 89856 ≤ i → i < 89920 → goodGap i=true := batchCheck_ok _ 89856 64 (by decide +kernel)
theorem PredecessorsAt89920 : ∀ i, 89920 ≤ i → i < 89984 → goodGap i=true := batchCheck_ok _ 89920 64 (by decide +kernel)
theorem PredecessorsAt89984 : ∀ i, 89984 ≤ i → i < 90048 → goodGap i=true := batchCheck_ok _ 89984 64 (by decide +kernel)
theorem PredecessorsAt90048 : ∀ i, 90048 ≤ i → i < 90112 → goodGap i=true := batchCheck_ok _ 90048 64 (by decide +kernel)
theorem PredecessorsAt88064To88192 : ∀ i, 88064 ≤ i → i < 88192 → goodGap i=true := check_join PredecessorsAt88064 PredecessorsAt88128
theorem PredecessorsAt88192To88320 : ∀ i, 88192 ≤ i → i < 88320 → goodGap i=true := check_join PredecessorsAt88192 PredecessorsAt88256
theorem PredecessorsAt88064To88320 : ∀ i, 88064 ≤ i → i < 88320 → goodGap i=true := check_join PredecessorsAt88064To88192 PredecessorsAt88192To88320
theorem PredecessorsAt88320To88448 : ∀ i, 88320 ≤ i → i < 88448 → goodGap i=true := check_join PredecessorsAt88320 PredecessorsAt88384
theorem PredecessorsAt88448To88576 : ∀ i, 88448 ≤ i → i < 88576 → goodGap i=true := check_join PredecessorsAt88448 PredecessorsAt88512
theorem PredecessorsAt88320To88576 : ∀ i, 88320 ≤ i → i < 88576 → goodGap i=true := check_join PredecessorsAt88320To88448 PredecessorsAt88448To88576
theorem PredecessorsAt88064To88576 : ∀ i, 88064 ≤ i → i < 88576 → goodGap i=true := check_join PredecessorsAt88064To88320 PredecessorsAt88320To88576
theorem PredecessorsAt88576To88704 : ∀ i, 88576 ≤ i → i < 88704 → goodGap i=true := check_join PredecessorsAt88576 PredecessorsAt88640
theorem PredecessorsAt88704To88832 : ∀ i, 88704 ≤ i → i < 88832 → goodGap i=true := check_join PredecessorsAt88704 PredecessorsAt88768
theorem PredecessorsAt88576To88832 : ∀ i, 88576 ≤ i → i < 88832 → goodGap i=true := check_join PredecessorsAt88576To88704 PredecessorsAt88704To88832
theorem PredecessorsAt88832To88960 : ∀ i, 88832 ≤ i → i < 88960 → goodGap i=true := check_join PredecessorsAt88832 PredecessorsAt88896
theorem PredecessorsAt88960To89088 : ∀ i, 88960 ≤ i → i < 89088 → goodGap i=true := check_join PredecessorsAt88960 PredecessorsAt89024
theorem PredecessorsAt88832To89088 : ∀ i, 88832 ≤ i → i < 89088 → goodGap i=true := check_join PredecessorsAt88832To88960 PredecessorsAt88960To89088
theorem PredecessorsAt88576To89088 : ∀ i, 88576 ≤ i → i < 89088 → goodGap i=true := check_join PredecessorsAt88576To88832 PredecessorsAt88832To89088
theorem PredecessorsAt88064To89088 : ∀ i, 88064 ≤ i → i < 89088 → goodGap i=true := check_join PredecessorsAt88064To88576 PredecessorsAt88576To89088
theorem PredecessorsAt89088To89216 : ∀ i, 89088 ≤ i → i < 89216 → goodGap i=true := check_join PredecessorsAt89088 PredecessorsAt89152
theorem PredecessorsAt89216To89344 : ∀ i, 89216 ≤ i → i < 89344 → goodGap i=true := check_join PredecessorsAt89216 PredecessorsAt89280
theorem PredecessorsAt89088To89344 : ∀ i, 89088 ≤ i → i < 89344 → goodGap i=true := check_join PredecessorsAt89088To89216 PredecessorsAt89216To89344
theorem PredecessorsAt89344To89472 : ∀ i, 89344 ≤ i → i < 89472 → goodGap i=true := check_join PredecessorsAt89344 PredecessorsAt89408
theorem PredecessorsAt89472To89600 : ∀ i, 89472 ≤ i → i < 89600 → goodGap i=true := check_join PredecessorsAt89472 PredecessorsAt89536
theorem PredecessorsAt89344To89600 : ∀ i, 89344 ≤ i → i < 89600 → goodGap i=true := check_join PredecessorsAt89344To89472 PredecessorsAt89472To89600
theorem PredecessorsAt89088To89600 : ∀ i, 89088 ≤ i → i < 89600 → goodGap i=true := check_join PredecessorsAt89088To89344 PredecessorsAt89344To89600
theorem PredecessorsAt89600To89728 : ∀ i, 89600 ≤ i → i < 89728 → goodGap i=true := check_join PredecessorsAt89600 PredecessorsAt89664
theorem PredecessorsAt89728To89856 : ∀ i, 89728 ≤ i → i < 89856 → goodGap i=true := check_join PredecessorsAt89728 PredecessorsAt89792
theorem PredecessorsAt89600To89856 : ∀ i, 89600 ≤ i → i < 89856 → goodGap i=true := check_join PredecessorsAt89600To89728 PredecessorsAt89728To89856
theorem PredecessorsAt89856To89984 : ∀ i, 89856 ≤ i → i < 89984 → goodGap i=true := check_join PredecessorsAt89856 PredecessorsAt89920
theorem PredecessorsAt89984To90112 : ∀ i, 89984 ≤ i → i < 90112 → goodGap i=true := check_join PredecessorsAt89984 PredecessorsAt90048
theorem PredecessorsAt89856To90112 : ∀ i, 89856 ≤ i → i < 90112 → goodGap i=true := check_join PredecessorsAt89856To89984 PredecessorsAt89984To90112
theorem PredecessorsAt89600To90112 : ∀ i, 89600 ≤ i → i < 90112 → goodGap i=true := check_join PredecessorsAt89600To89856 PredecessorsAt89856To90112
theorem PredecessorsAt89088To90112 : ∀ i, 89088 ≤ i → i < 90112 → goodGap i=true := check_join PredecessorsAt89088To89600 PredecessorsAt89600To90112
theorem PredecessorsAt88064To90112 : ∀ i, 88064 ≤ i → i < 90112 → goodGap i=true := check_join PredecessorsAt88064To89088 PredecessorsAt89088To90112
end FiroozCount.BaseLookups15
