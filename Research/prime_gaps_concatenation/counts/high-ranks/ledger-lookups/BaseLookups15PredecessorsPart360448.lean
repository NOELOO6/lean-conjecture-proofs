import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt360448 : ∀ i, 360448 ≤ i → i < 360512 → goodGap i=true := batchCheck_ok _ 360448 64 (by decide +kernel)
theorem PredecessorsAt360512 : ∀ i, 360512 ≤ i → i < 360576 → goodGap i=true := batchCheck_ok _ 360512 64 (by decide +kernel)
theorem PredecessorsAt360576 : ∀ i, 360576 ≤ i → i < 360640 → goodGap i=true := batchCheck_ok _ 360576 64 (by decide +kernel)
theorem PredecessorsAt360640 : ∀ i, 360640 ≤ i → i < 360704 → goodGap i=true := batchCheck_ok _ 360640 64 (by decide +kernel)
theorem PredecessorsAt360704 : ∀ i, 360704 ≤ i → i < 360768 → goodGap i=true := batchCheck_ok _ 360704 64 (by decide +kernel)
theorem PredecessorsAt360768 : ∀ i, 360768 ≤ i → i < 360832 → goodGap i=true := batchCheck_ok _ 360768 64 (by decide +kernel)
theorem PredecessorsAt360832 : ∀ i, 360832 ≤ i → i < 360896 → goodGap i=true := batchCheck_ok _ 360832 64 (by decide +kernel)
theorem PredecessorsAt360896 : ∀ i, 360896 ≤ i → i < 360960 → goodGap i=true := batchCheck_ok _ 360896 64 (by decide +kernel)
theorem PredecessorsAt360960 : ∀ i, 360960 ≤ i → i < 361024 → goodGap i=true := batchCheck_ok _ 360960 64 (by decide +kernel)
theorem PredecessorsAt361024 : ∀ i, 361024 ≤ i → i < 361088 → goodGap i=true := batchCheck_ok _ 361024 64 (by decide +kernel)
theorem PredecessorsAt361088 : ∀ i, 361088 ≤ i → i < 361152 → goodGap i=true := batchCheck_ok _ 361088 64 (by decide +kernel)
theorem PredecessorsAt361152 : ∀ i, 361152 ≤ i → i < 361216 → goodGap i=true := batchCheck_ok _ 361152 64 (by decide +kernel)
theorem PredecessorsAt361216 : ∀ i, 361216 ≤ i → i < 361280 → goodGap i=true := batchCheck_ok _ 361216 64 (by decide +kernel)
theorem PredecessorsAt361280 : ∀ i, 361280 ≤ i → i < 361344 → goodGap i=true := batchCheck_ok _ 361280 64 (by decide +kernel)
theorem PredecessorsAt361344 : ∀ i, 361344 ≤ i → i < 361408 → goodGap i=true := batchCheck_ok _ 361344 64 (by decide +kernel)
theorem PredecessorsAt361408 : ∀ i, 361408 ≤ i → i < 361472 → goodGap i=true := batchCheck_ok _ 361408 64 (by decide +kernel)
theorem PredecessorsAt361472 : ∀ i, 361472 ≤ i → i < 361536 → goodGap i=true := batchCheck_ok _ 361472 64 (by decide +kernel)
theorem PredecessorsAt361536 : ∀ i, 361536 ≤ i → i < 361600 → goodGap i=true := batchCheck_ok _ 361536 64 (by decide +kernel)
theorem PredecessorsAt361600 : ∀ i, 361600 ≤ i → i < 361664 → goodGap i=true := batchCheck_ok _ 361600 64 (by decide +kernel)
theorem PredecessorsAt361664 : ∀ i, 361664 ≤ i → i < 361728 → goodGap i=true := batchCheck_ok _ 361664 64 (by decide +kernel)
theorem PredecessorsAt361728 : ∀ i, 361728 ≤ i → i < 361792 → goodGap i=true := batchCheck_ok _ 361728 64 (by decide +kernel)
theorem PredecessorsAt361792 : ∀ i, 361792 ≤ i → i < 361856 → goodGap i=true := batchCheck_ok _ 361792 64 (by decide +kernel)
theorem PredecessorsAt361856 : ∀ i, 361856 ≤ i → i < 361920 → goodGap i=true := batchCheck_ok _ 361856 64 (by decide +kernel)
theorem PredecessorsAt361920 : ∀ i, 361920 ≤ i → i < 361984 → goodGap i=true := batchCheck_ok _ 361920 64 (by decide +kernel)
theorem PredecessorsAt361984 : ∀ i, 361984 ≤ i → i < 362048 → goodGap i=true := batchCheck_ok _ 361984 64 (by decide +kernel)
theorem PredecessorsAt362048 : ∀ i, 362048 ≤ i → i < 362112 → goodGap i=true := batchCheck_ok _ 362048 64 (by decide +kernel)
theorem PredecessorsAt362112 : ∀ i, 362112 ≤ i → i < 362176 → goodGap i=true := batchCheck_ok _ 362112 64 (by decide +kernel)
theorem PredecessorsAt362176 : ∀ i, 362176 ≤ i → i < 362240 → goodGap i=true := batchCheck_ok _ 362176 64 (by decide +kernel)
theorem PredecessorsAt362240 : ∀ i, 362240 ≤ i → i < 362304 → goodGap i=true := batchCheck_ok _ 362240 64 (by decide +kernel)
theorem PredecessorsAt362304 : ∀ i, 362304 ≤ i → i < 362368 → goodGap i=true := batchCheck_ok _ 362304 64 (by decide +kernel)
theorem PredecessorsAt362368 : ∀ i, 362368 ≤ i → i < 362432 → goodGap i=true := batchCheck_ok _ 362368 64 (by decide +kernel)
theorem PredecessorsAt362432 : ∀ i, 362432 ≤ i → i < 362496 → goodGap i=true := batchCheck_ok _ 362432 64 (by decide +kernel)
theorem PredecessorsAt360448To360576 : ∀ i, 360448 ≤ i → i < 360576 → goodGap i=true := check_join PredecessorsAt360448 PredecessorsAt360512
theorem PredecessorsAt360576To360704 : ∀ i, 360576 ≤ i → i < 360704 → goodGap i=true := check_join PredecessorsAt360576 PredecessorsAt360640
theorem PredecessorsAt360448To360704 : ∀ i, 360448 ≤ i → i < 360704 → goodGap i=true := check_join PredecessorsAt360448To360576 PredecessorsAt360576To360704
theorem PredecessorsAt360704To360832 : ∀ i, 360704 ≤ i → i < 360832 → goodGap i=true := check_join PredecessorsAt360704 PredecessorsAt360768
theorem PredecessorsAt360832To360960 : ∀ i, 360832 ≤ i → i < 360960 → goodGap i=true := check_join PredecessorsAt360832 PredecessorsAt360896
theorem PredecessorsAt360704To360960 : ∀ i, 360704 ≤ i → i < 360960 → goodGap i=true := check_join PredecessorsAt360704To360832 PredecessorsAt360832To360960
theorem PredecessorsAt360448To360960 : ∀ i, 360448 ≤ i → i < 360960 → goodGap i=true := check_join PredecessorsAt360448To360704 PredecessorsAt360704To360960
theorem PredecessorsAt360960To361088 : ∀ i, 360960 ≤ i → i < 361088 → goodGap i=true := check_join PredecessorsAt360960 PredecessorsAt361024
theorem PredecessorsAt361088To361216 : ∀ i, 361088 ≤ i → i < 361216 → goodGap i=true := check_join PredecessorsAt361088 PredecessorsAt361152
theorem PredecessorsAt360960To361216 : ∀ i, 360960 ≤ i → i < 361216 → goodGap i=true := check_join PredecessorsAt360960To361088 PredecessorsAt361088To361216
theorem PredecessorsAt361216To361344 : ∀ i, 361216 ≤ i → i < 361344 → goodGap i=true := check_join PredecessorsAt361216 PredecessorsAt361280
theorem PredecessorsAt361344To361472 : ∀ i, 361344 ≤ i → i < 361472 → goodGap i=true := check_join PredecessorsAt361344 PredecessorsAt361408
theorem PredecessorsAt361216To361472 : ∀ i, 361216 ≤ i → i < 361472 → goodGap i=true := check_join PredecessorsAt361216To361344 PredecessorsAt361344To361472
theorem PredecessorsAt360960To361472 : ∀ i, 360960 ≤ i → i < 361472 → goodGap i=true := check_join PredecessorsAt360960To361216 PredecessorsAt361216To361472
theorem PredecessorsAt360448To361472 : ∀ i, 360448 ≤ i → i < 361472 → goodGap i=true := check_join PredecessorsAt360448To360960 PredecessorsAt360960To361472
theorem PredecessorsAt361472To361600 : ∀ i, 361472 ≤ i → i < 361600 → goodGap i=true := check_join PredecessorsAt361472 PredecessorsAt361536
theorem PredecessorsAt361600To361728 : ∀ i, 361600 ≤ i → i < 361728 → goodGap i=true := check_join PredecessorsAt361600 PredecessorsAt361664
theorem PredecessorsAt361472To361728 : ∀ i, 361472 ≤ i → i < 361728 → goodGap i=true := check_join PredecessorsAt361472To361600 PredecessorsAt361600To361728
theorem PredecessorsAt361728To361856 : ∀ i, 361728 ≤ i → i < 361856 → goodGap i=true := check_join PredecessorsAt361728 PredecessorsAt361792
theorem PredecessorsAt361856To361984 : ∀ i, 361856 ≤ i → i < 361984 → goodGap i=true := check_join PredecessorsAt361856 PredecessorsAt361920
theorem PredecessorsAt361728To361984 : ∀ i, 361728 ≤ i → i < 361984 → goodGap i=true := check_join PredecessorsAt361728To361856 PredecessorsAt361856To361984
theorem PredecessorsAt361472To361984 : ∀ i, 361472 ≤ i → i < 361984 → goodGap i=true := check_join PredecessorsAt361472To361728 PredecessorsAt361728To361984
theorem PredecessorsAt361984To362112 : ∀ i, 361984 ≤ i → i < 362112 → goodGap i=true := check_join PredecessorsAt361984 PredecessorsAt362048
theorem PredecessorsAt362112To362240 : ∀ i, 362112 ≤ i → i < 362240 → goodGap i=true := check_join PredecessorsAt362112 PredecessorsAt362176
theorem PredecessorsAt361984To362240 : ∀ i, 361984 ≤ i → i < 362240 → goodGap i=true := check_join PredecessorsAt361984To362112 PredecessorsAt362112To362240
theorem PredecessorsAt362240To362368 : ∀ i, 362240 ≤ i → i < 362368 → goodGap i=true := check_join PredecessorsAt362240 PredecessorsAt362304
theorem PredecessorsAt362368To362496 : ∀ i, 362368 ≤ i → i < 362496 → goodGap i=true := check_join PredecessorsAt362368 PredecessorsAt362432
theorem PredecessorsAt362240To362496 : ∀ i, 362240 ≤ i → i < 362496 → goodGap i=true := check_join PredecessorsAt362240To362368 PredecessorsAt362368To362496
theorem PredecessorsAt361984To362496 : ∀ i, 361984 ≤ i → i < 362496 → goodGap i=true := check_join PredecessorsAt361984To362240 PredecessorsAt362240To362496
theorem PredecessorsAt361472To362496 : ∀ i, 361472 ≤ i → i < 362496 → goodGap i=true := check_join PredecessorsAt361472To361984 PredecessorsAt361984To362496
theorem PredecessorsAt360448To362496 : ∀ i, 360448 ≤ i → i < 362496 → goodGap i=true := check_join PredecessorsAt360448To361472 PredecessorsAt361472To362496
end FiroozCount.BaseLookups15
