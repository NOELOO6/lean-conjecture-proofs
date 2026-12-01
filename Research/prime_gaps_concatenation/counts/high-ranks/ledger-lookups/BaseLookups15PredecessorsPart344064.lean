import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt344064 : ∀ i, 344064 ≤ i → i < 344128 → goodGap i=true := batchCheck_ok _ 344064 64 (by decide +kernel)
theorem PredecessorsAt344128 : ∀ i, 344128 ≤ i → i < 344192 → goodGap i=true := batchCheck_ok _ 344128 64 (by decide +kernel)
theorem PredecessorsAt344192 : ∀ i, 344192 ≤ i → i < 344256 → goodGap i=true := batchCheck_ok _ 344192 64 (by decide +kernel)
theorem PredecessorsAt344256 : ∀ i, 344256 ≤ i → i < 344320 → goodGap i=true := batchCheck_ok _ 344256 64 (by decide +kernel)
theorem PredecessorsAt344320 : ∀ i, 344320 ≤ i → i < 344384 → goodGap i=true := batchCheck_ok _ 344320 64 (by decide +kernel)
theorem PredecessorsAt344384 : ∀ i, 344384 ≤ i → i < 344448 → goodGap i=true := batchCheck_ok _ 344384 64 (by decide +kernel)
theorem PredecessorsAt344448 : ∀ i, 344448 ≤ i → i < 344512 → goodGap i=true := batchCheck_ok _ 344448 64 (by decide +kernel)
theorem PredecessorsAt344512 : ∀ i, 344512 ≤ i → i < 344576 → goodGap i=true := batchCheck_ok _ 344512 64 (by decide +kernel)
theorem PredecessorsAt344576 : ∀ i, 344576 ≤ i → i < 344640 → goodGap i=true := batchCheck_ok _ 344576 64 (by decide +kernel)
theorem PredecessorsAt344640 : ∀ i, 344640 ≤ i → i < 344704 → goodGap i=true := batchCheck_ok _ 344640 64 (by decide +kernel)
theorem PredecessorsAt344704 : ∀ i, 344704 ≤ i → i < 344768 → goodGap i=true := batchCheck_ok _ 344704 64 (by decide +kernel)
theorem PredecessorsAt344768 : ∀ i, 344768 ≤ i → i < 344832 → goodGap i=true := batchCheck_ok _ 344768 64 (by decide +kernel)
theorem PredecessorsAt344832 : ∀ i, 344832 ≤ i → i < 344896 → goodGap i=true := batchCheck_ok _ 344832 64 (by decide +kernel)
theorem PredecessorsAt344896 : ∀ i, 344896 ≤ i → i < 344960 → goodGap i=true := batchCheck_ok _ 344896 64 (by decide +kernel)
theorem PredecessorsAt344960 : ∀ i, 344960 ≤ i → i < 345024 → goodGap i=true := batchCheck_ok _ 344960 64 (by decide +kernel)
theorem PredecessorsAt345024 : ∀ i, 345024 ≤ i → i < 345088 → goodGap i=true := batchCheck_ok _ 345024 64 (by decide +kernel)
theorem PredecessorsAt345088 : ∀ i, 345088 ≤ i → i < 345152 → goodGap i=true := batchCheck_ok _ 345088 64 (by decide +kernel)
theorem PredecessorsAt345152 : ∀ i, 345152 ≤ i → i < 345216 → goodGap i=true := batchCheck_ok _ 345152 64 (by decide +kernel)
theorem PredecessorsAt345216 : ∀ i, 345216 ≤ i → i < 345280 → goodGap i=true := batchCheck_ok _ 345216 64 (by decide +kernel)
theorem PredecessorsAt345280 : ∀ i, 345280 ≤ i → i < 345344 → goodGap i=true := batchCheck_ok _ 345280 64 (by decide +kernel)
theorem PredecessorsAt345344 : ∀ i, 345344 ≤ i → i < 345408 → goodGap i=true := batchCheck_ok _ 345344 64 (by decide +kernel)
theorem PredecessorsAt345408 : ∀ i, 345408 ≤ i → i < 345472 → goodGap i=true := batchCheck_ok _ 345408 64 (by decide +kernel)
theorem PredecessorsAt345472 : ∀ i, 345472 ≤ i → i < 345536 → goodGap i=true := batchCheck_ok _ 345472 64 (by decide +kernel)
theorem PredecessorsAt345536 : ∀ i, 345536 ≤ i → i < 345600 → goodGap i=true := batchCheck_ok _ 345536 64 (by decide +kernel)
theorem PredecessorsAt345600 : ∀ i, 345600 ≤ i → i < 345664 → goodGap i=true := batchCheck_ok _ 345600 64 (by decide +kernel)
theorem PredecessorsAt345664 : ∀ i, 345664 ≤ i → i < 345728 → goodGap i=true := batchCheck_ok _ 345664 64 (by decide +kernel)
theorem PredecessorsAt345728 : ∀ i, 345728 ≤ i → i < 345792 → goodGap i=true := batchCheck_ok _ 345728 64 (by decide +kernel)
theorem PredecessorsAt345792 : ∀ i, 345792 ≤ i → i < 345856 → goodGap i=true := batchCheck_ok _ 345792 64 (by decide +kernel)
theorem PredecessorsAt345856 : ∀ i, 345856 ≤ i → i < 345920 → goodGap i=true := batchCheck_ok _ 345856 64 (by decide +kernel)
theorem PredecessorsAt345920 : ∀ i, 345920 ≤ i → i < 345984 → goodGap i=true := batchCheck_ok _ 345920 64 (by decide +kernel)
theorem PredecessorsAt345984 : ∀ i, 345984 ≤ i → i < 346048 → goodGap i=true := batchCheck_ok _ 345984 64 (by decide +kernel)
theorem PredecessorsAt346048 : ∀ i, 346048 ≤ i → i < 346112 → goodGap i=true := batchCheck_ok _ 346048 64 (by decide +kernel)
theorem PredecessorsAt344064To344192 : ∀ i, 344064 ≤ i → i < 344192 → goodGap i=true := check_join PredecessorsAt344064 PredecessorsAt344128
theorem PredecessorsAt344192To344320 : ∀ i, 344192 ≤ i → i < 344320 → goodGap i=true := check_join PredecessorsAt344192 PredecessorsAt344256
theorem PredecessorsAt344064To344320 : ∀ i, 344064 ≤ i → i < 344320 → goodGap i=true := check_join PredecessorsAt344064To344192 PredecessorsAt344192To344320
theorem PredecessorsAt344320To344448 : ∀ i, 344320 ≤ i → i < 344448 → goodGap i=true := check_join PredecessorsAt344320 PredecessorsAt344384
theorem PredecessorsAt344448To344576 : ∀ i, 344448 ≤ i → i < 344576 → goodGap i=true := check_join PredecessorsAt344448 PredecessorsAt344512
theorem PredecessorsAt344320To344576 : ∀ i, 344320 ≤ i → i < 344576 → goodGap i=true := check_join PredecessorsAt344320To344448 PredecessorsAt344448To344576
theorem PredecessorsAt344064To344576 : ∀ i, 344064 ≤ i → i < 344576 → goodGap i=true := check_join PredecessorsAt344064To344320 PredecessorsAt344320To344576
theorem PredecessorsAt344576To344704 : ∀ i, 344576 ≤ i → i < 344704 → goodGap i=true := check_join PredecessorsAt344576 PredecessorsAt344640
theorem PredecessorsAt344704To344832 : ∀ i, 344704 ≤ i → i < 344832 → goodGap i=true := check_join PredecessorsAt344704 PredecessorsAt344768
theorem PredecessorsAt344576To344832 : ∀ i, 344576 ≤ i → i < 344832 → goodGap i=true := check_join PredecessorsAt344576To344704 PredecessorsAt344704To344832
theorem PredecessorsAt344832To344960 : ∀ i, 344832 ≤ i → i < 344960 → goodGap i=true := check_join PredecessorsAt344832 PredecessorsAt344896
theorem PredecessorsAt344960To345088 : ∀ i, 344960 ≤ i → i < 345088 → goodGap i=true := check_join PredecessorsAt344960 PredecessorsAt345024
theorem PredecessorsAt344832To345088 : ∀ i, 344832 ≤ i → i < 345088 → goodGap i=true := check_join PredecessorsAt344832To344960 PredecessorsAt344960To345088
theorem PredecessorsAt344576To345088 : ∀ i, 344576 ≤ i → i < 345088 → goodGap i=true := check_join PredecessorsAt344576To344832 PredecessorsAt344832To345088
theorem PredecessorsAt344064To345088 : ∀ i, 344064 ≤ i → i < 345088 → goodGap i=true := check_join PredecessorsAt344064To344576 PredecessorsAt344576To345088
theorem PredecessorsAt345088To345216 : ∀ i, 345088 ≤ i → i < 345216 → goodGap i=true := check_join PredecessorsAt345088 PredecessorsAt345152
theorem PredecessorsAt345216To345344 : ∀ i, 345216 ≤ i → i < 345344 → goodGap i=true := check_join PredecessorsAt345216 PredecessorsAt345280
theorem PredecessorsAt345088To345344 : ∀ i, 345088 ≤ i → i < 345344 → goodGap i=true := check_join PredecessorsAt345088To345216 PredecessorsAt345216To345344
theorem PredecessorsAt345344To345472 : ∀ i, 345344 ≤ i → i < 345472 → goodGap i=true := check_join PredecessorsAt345344 PredecessorsAt345408
theorem PredecessorsAt345472To345600 : ∀ i, 345472 ≤ i → i < 345600 → goodGap i=true := check_join PredecessorsAt345472 PredecessorsAt345536
theorem PredecessorsAt345344To345600 : ∀ i, 345344 ≤ i → i < 345600 → goodGap i=true := check_join PredecessorsAt345344To345472 PredecessorsAt345472To345600
theorem PredecessorsAt345088To345600 : ∀ i, 345088 ≤ i → i < 345600 → goodGap i=true := check_join PredecessorsAt345088To345344 PredecessorsAt345344To345600
theorem PredecessorsAt345600To345728 : ∀ i, 345600 ≤ i → i < 345728 → goodGap i=true := check_join PredecessorsAt345600 PredecessorsAt345664
theorem PredecessorsAt345728To345856 : ∀ i, 345728 ≤ i → i < 345856 → goodGap i=true := check_join PredecessorsAt345728 PredecessorsAt345792
theorem PredecessorsAt345600To345856 : ∀ i, 345600 ≤ i → i < 345856 → goodGap i=true := check_join PredecessorsAt345600To345728 PredecessorsAt345728To345856
theorem PredecessorsAt345856To345984 : ∀ i, 345856 ≤ i → i < 345984 → goodGap i=true := check_join PredecessorsAt345856 PredecessorsAt345920
theorem PredecessorsAt345984To346112 : ∀ i, 345984 ≤ i → i < 346112 → goodGap i=true := check_join PredecessorsAt345984 PredecessorsAt346048
theorem PredecessorsAt345856To346112 : ∀ i, 345856 ≤ i → i < 346112 → goodGap i=true := check_join PredecessorsAt345856To345984 PredecessorsAt345984To346112
theorem PredecessorsAt345600To346112 : ∀ i, 345600 ≤ i → i < 346112 → goodGap i=true := check_join PredecessorsAt345600To345856 PredecessorsAt345856To346112
theorem PredecessorsAt345088To346112 : ∀ i, 345088 ≤ i → i < 346112 → goodGap i=true := check_join PredecessorsAt345088To345600 PredecessorsAt345600To346112
theorem PredecessorsAt344064To346112 : ∀ i, 344064 ≤ i → i < 346112 → goodGap i=true := check_join PredecessorsAt344064To345088 PredecessorsAt345088To346112
end FiroozCount.BaseLookups15
