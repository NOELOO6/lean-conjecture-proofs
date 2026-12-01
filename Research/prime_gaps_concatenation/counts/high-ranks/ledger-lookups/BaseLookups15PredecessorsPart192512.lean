import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt192512 : ∀ i, 192512 ≤ i → i < 192576 → goodGap i=true := batchCheck_ok _ 192512 64 (by decide +kernel)
theorem PredecessorsAt192576 : ∀ i, 192576 ≤ i → i < 192640 → goodGap i=true := batchCheck_ok _ 192576 64 (by decide +kernel)
theorem PredecessorsAt192640 : ∀ i, 192640 ≤ i → i < 192704 → goodGap i=true := batchCheck_ok _ 192640 64 (by decide +kernel)
theorem PredecessorsAt192704 : ∀ i, 192704 ≤ i → i < 192768 → goodGap i=true := batchCheck_ok _ 192704 64 (by decide +kernel)
theorem PredecessorsAt192768 : ∀ i, 192768 ≤ i → i < 192832 → goodGap i=true := batchCheck_ok _ 192768 64 (by decide +kernel)
theorem PredecessorsAt192832 : ∀ i, 192832 ≤ i → i < 192896 → goodGap i=true := batchCheck_ok _ 192832 64 (by decide +kernel)
theorem PredecessorsAt192896 : ∀ i, 192896 ≤ i → i < 192960 → goodGap i=true := batchCheck_ok _ 192896 64 (by decide +kernel)
theorem PredecessorsAt192960 : ∀ i, 192960 ≤ i → i < 193024 → goodGap i=true := batchCheck_ok _ 192960 64 (by decide +kernel)
theorem PredecessorsAt193024 : ∀ i, 193024 ≤ i → i < 193088 → goodGap i=true := batchCheck_ok _ 193024 64 (by decide +kernel)
theorem PredecessorsAt193088 : ∀ i, 193088 ≤ i → i < 193152 → goodGap i=true := batchCheck_ok _ 193088 64 (by decide +kernel)
theorem PredecessorsAt193152 : ∀ i, 193152 ≤ i → i < 193216 → goodGap i=true := batchCheck_ok _ 193152 64 (by decide +kernel)
theorem PredecessorsAt193216 : ∀ i, 193216 ≤ i → i < 193280 → goodGap i=true := batchCheck_ok _ 193216 64 (by decide +kernel)
theorem PredecessorsAt193280 : ∀ i, 193280 ≤ i → i < 193344 → goodGap i=true := batchCheck_ok _ 193280 64 (by decide +kernel)
theorem PredecessorsAt193344 : ∀ i, 193344 ≤ i → i < 193408 → goodGap i=true := batchCheck_ok _ 193344 64 (by decide +kernel)
theorem PredecessorsAt193408 : ∀ i, 193408 ≤ i → i < 193472 → goodGap i=true := batchCheck_ok _ 193408 64 (by decide +kernel)
theorem PredecessorsAt193472 : ∀ i, 193472 ≤ i → i < 193536 → goodGap i=true := batchCheck_ok _ 193472 64 (by decide +kernel)
theorem PredecessorsAt193536 : ∀ i, 193536 ≤ i → i < 193600 → goodGap i=true := batchCheck_ok _ 193536 64 (by decide +kernel)
theorem PredecessorsAt193600 : ∀ i, 193600 ≤ i → i < 193664 → goodGap i=true := batchCheck_ok _ 193600 64 (by decide +kernel)
theorem PredecessorsAt193664 : ∀ i, 193664 ≤ i → i < 193728 → goodGap i=true := batchCheck_ok _ 193664 64 (by decide +kernel)
theorem PredecessorsAt193728 : ∀ i, 193728 ≤ i → i < 193792 → goodGap i=true := batchCheck_ok _ 193728 64 (by decide +kernel)
theorem PredecessorsAt193792 : ∀ i, 193792 ≤ i → i < 193856 → goodGap i=true := batchCheck_ok _ 193792 64 (by decide +kernel)
theorem PredecessorsAt193856 : ∀ i, 193856 ≤ i → i < 193920 → goodGap i=true := batchCheck_ok _ 193856 64 (by decide +kernel)
theorem PredecessorsAt193920 : ∀ i, 193920 ≤ i → i < 193984 → goodGap i=true := batchCheck_ok _ 193920 64 (by decide +kernel)
theorem PredecessorsAt193984 : ∀ i, 193984 ≤ i → i < 194048 → goodGap i=true := batchCheck_ok _ 193984 64 (by decide +kernel)
theorem PredecessorsAt194048 : ∀ i, 194048 ≤ i → i < 194112 → goodGap i=true := batchCheck_ok _ 194048 64 (by decide +kernel)
theorem PredecessorsAt194112 : ∀ i, 194112 ≤ i → i < 194176 → goodGap i=true := batchCheck_ok _ 194112 64 (by decide +kernel)
theorem PredecessorsAt194176 : ∀ i, 194176 ≤ i → i < 194240 → goodGap i=true := batchCheck_ok _ 194176 64 (by decide +kernel)
theorem PredecessorsAt194240 : ∀ i, 194240 ≤ i → i < 194304 → goodGap i=true := batchCheck_ok _ 194240 64 (by decide +kernel)
theorem PredecessorsAt194304 : ∀ i, 194304 ≤ i → i < 194368 → goodGap i=true := batchCheck_ok _ 194304 64 (by decide +kernel)
theorem PredecessorsAt194368 : ∀ i, 194368 ≤ i → i < 194432 → goodGap i=true := batchCheck_ok _ 194368 64 (by decide +kernel)
theorem PredecessorsAt194432 : ∀ i, 194432 ≤ i → i < 194496 → goodGap i=true := batchCheck_ok _ 194432 64 (by decide +kernel)
theorem PredecessorsAt194496 : ∀ i, 194496 ≤ i → i < 194560 → goodGap i=true := batchCheck_ok _ 194496 64 (by decide +kernel)
theorem PredecessorsAt192512To192640 : ∀ i, 192512 ≤ i → i < 192640 → goodGap i=true := check_join PredecessorsAt192512 PredecessorsAt192576
theorem PredecessorsAt192640To192768 : ∀ i, 192640 ≤ i → i < 192768 → goodGap i=true := check_join PredecessorsAt192640 PredecessorsAt192704
theorem PredecessorsAt192512To192768 : ∀ i, 192512 ≤ i → i < 192768 → goodGap i=true := check_join PredecessorsAt192512To192640 PredecessorsAt192640To192768
theorem PredecessorsAt192768To192896 : ∀ i, 192768 ≤ i → i < 192896 → goodGap i=true := check_join PredecessorsAt192768 PredecessorsAt192832
theorem PredecessorsAt192896To193024 : ∀ i, 192896 ≤ i → i < 193024 → goodGap i=true := check_join PredecessorsAt192896 PredecessorsAt192960
theorem PredecessorsAt192768To193024 : ∀ i, 192768 ≤ i → i < 193024 → goodGap i=true := check_join PredecessorsAt192768To192896 PredecessorsAt192896To193024
theorem PredecessorsAt192512To193024 : ∀ i, 192512 ≤ i → i < 193024 → goodGap i=true := check_join PredecessorsAt192512To192768 PredecessorsAt192768To193024
theorem PredecessorsAt193024To193152 : ∀ i, 193024 ≤ i → i < 193152 → goodGap i=true := check_join PredecessorsAt193024 PredecessorsAt193088
theorem PredecessorsAt193152To193280 : ∀ i, 193152 ≤ i → i < 193280 → goodGap i=true := check_join PredecessorsAt193152 PredecessorsAt193216
theorem PredecessorsAt193024To193280 : ∀ i, 193024 ≤ i → i < 193280 → goodGap i=true := check_join PredecessorsAt193024To193152 PredecessorsAt193152To193280
theorem PredecessorsAt193280To193408 : ∀ i, 193280 ≤ i → i < 193408 → goodGap i=true := check_join PredecessorsAt193280 PredecessorsAt193344
theorem PredecessorsAt193408To193536 : ∀ i, 193408 ≤ i → i < 193536 → goodGap i=true := check_join PredecessorsAt193408 PredecessorsAt193472
theorem PredecessorsAt193280To193536 : ∀ i, 193280 ≤ i → i < 193536 → goodGap i=true := check_join PredecessorsAt193280To193408 PredecessorsAt193408To193536
theorem PredecessorsAt193024To193536 : ∀ i, 193024 ≤ i → i < 193536 → goodGap i=true := check_join PredecessorsAt193024To193280 PredecessorsAt193280To193536
theorem PredecessorsAt192512To193536 : ∀ i, 192512 ≤ i → i < 193536 → goodGap i=true := check_join PredecessorsAt192512To193024 PredecessorsAt193024To193536
theorem PredecessorsAt193536To193664 : ∀ i, 193536 ≤ i → i < 193664 → goodGap i=true := check_join PredecessorsAt193536 PredecessorsAt193600
theorem PredecessorsAt193664To193792 : ∀ i, 193664 ≤ i → i < 193792 → goodGap i=true := check_join PredecessorsAt193664 PredecessorsAt193728
theorem PredecessorsAt193536To193792 : ∀ i, 193536 ≤ i → i < 193792 → goodGap i=true := check_join PredecessorsAt193536To193664 PredecessorsAt193664To193792
theorem PredecessorsAt193792To193920 : ∀ i, 193792 ≤ i → i < 193920 → goodGap i=true := check_join PredecessorsAt193792 PredecessorsAt193856
theorem PredecessorsAt193920To194048 : ∀ i, 193920 ≤ i → i < 194048 → goodGap i=true := check_join PredecessorsAt193920 PredecessorsAt193984
theorem PredecessorsAt193792To194048 : ∀ i, 193792 ≤ i → i < 194048 → goodGap i=true := check_join PredecessorsAt193792To193920 PredecessorsAt193920To194048
theorem PredecessorsAt193536To194048 : ∀ i, 193536 ≤ i → i < 194048 → goodGap i=true := check_join PredecessorsAt193536To193792 PredecessorsAt193792To194048
theorem PredecessorsAt194048To194176 : ∀ i, 194048 ≤ i → i < 194176 → goodGap i=true := check_join PredecessorsAt194048 PredecessorsAt194112
theorem PredecessorsAt194176To194304 : ∀ i, 194176 ≤ i → i < 194304 → goodGap i=true := check_join PredecessorsAt194176 PredecessorsAt194240
theorem PredecessorsAt194048To194304 : ∀ i, 194048 ≤ i → i < 194304 → goodGap i=true := check_join PredecessorsAt194048To194176 PredecessorsAt194176To194304
theorem PredecessorsAt194304To194432 : ∀ i, 194304 ≤ i → i < 194432 → goodGap i=true := check_join PredecessorsAt194304 PredecessorsAt194368
theorem PredecessorsAt194432To194560 : ∀ i, 194432 ≤ i → i < 194560 → goodGap i=true := check_join PredecessorsAt194432 PredecessorsAt194496
theorem PredecessorsAt194304To194560 : ∀ i, 194304 ≤ i → i < 194560 → goodGap i=true := check_join PredecessorsAt194304To194432 PredecessorsAt194432To194560
theorem PredecessorsAt194048To194560 : ∀ i, 194048 ≤ i → i < 194560 → goodGap i=true := check_join PredecessorsAt194048To194304 PredecessorsAt194304To194560
theorem PredecessorsAt193536To194560 : ∀ i, 193536 ≤ i → i < 194560 → goodGap i=true := check_join PredecessorsAt193536To194048 PredecessorsAt194048To194560
theorem PredecessorsAt192512To194560 : ∀ i, 192512 ≤ i → i < 194560 → goodGap i=true := check_join PredecessorsAt192512To193536 PredecessorsAt193536To194560
end FiroozCount.BaseLookups15
