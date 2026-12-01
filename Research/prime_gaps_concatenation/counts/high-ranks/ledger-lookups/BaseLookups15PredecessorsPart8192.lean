import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt8192 : ∀ i, 8192 ≤ i → i < 8256 → goodGap i=true := batchCheck_ok _ 8192 64 (by decide +kernel)
theorem PredecessorsAt8256 : ∀ i, 8256 ≤ i → i < 8320 → goodGap i=true := batchCheck_ok _ 8256 64 (by decide +kernel)
theorem PredecessorsAt8320 : ∀ i, 8320 ≤ i → i < 8384 → goodGap i=true := batchCheck_ok _ 8320 64 (by decide +kernel)
theorem PredecessorsAt8384 : ∀ i, 8384 ≤ i → i < 8448 → goodGap i=true := batchCheck_ok _ 8384 64 (by decide +kernel)
theorem PredecessorsAt8448 : ∀ i, 8448 ≤ i → i < 8512 → goodGap i=true := batchCheck_ok _ 8448 64 (by decide +kernel)
theorem PredecessorsAt8512 : ∀ i, 8512 ≤ i → i < 8576 → goodGap i=true := batchCheck_ok _ 8512 64 (by decide +kernel)
theorem PredecessorsAt8576 : ∀ i, 8576 ≤ i → i < 8640 → goodGap i=true := batchCheck_ok _ 8576 64 (by decide +kernel)
theorem PredecessorsAt8640 : ∀ i, 8640 ≤ i → i < 8704 → goodGap i=true := batchCheck_ok _ 8640 64 (by decide +kernel)
theorem PredecessorsAt8704 : ∀ i, 8704 ≤ i → i < 8768 → goodGap i=true := batchCheck_ok _ 8704 64 (by decide +kernel)
theorem PredecessorsAt8768 : ∀ i, 8768 ≤ i → i < 8832 → goodGap i=true := batchCheck_ok _ 8768 64 (by decide +kernel)
theorem PredecessorsAt8832 : ∀ i, 8832 ≤ i → i < 8896 → goodGap i=true := batchCheck_ok _ 8832 64 (by decide +kernel)
theorem PredecessorsAt8896 : ∀ i, 8896 ≤ i → i < 8960 → goodGap i=true := batchCheck_ok _ 8896 64 (by decide +kernel)
theorem PredecessorsAt8960 : ∀ i, 8960 ≤ i → i < 9024 → goodGap i=true := batchCheck_ok _ 8960 64 (by decide +kernel)
theorem PredecessorsAt9024 : ∀ i, 9024 ≤ i → i < 9088 → goodGap i=true := batchCheck_ok _ 9024 64 (by decide +kernel)
theorem PredecessorsAt9088 : ∀ i, 9088 ≤ i → i < 9152 → goodGap i=true := batchCheck_ok _ 9088 64 (by decide +kernel)
theorem PredecessorsAt9152 : ∀ i, 9152 ≤ i → i < 9216 → goodGap i=true := batchCheck_ok _ 9152 64 (by decide +kernel)
theorem PredecessorsAt9216 : ∀ i, 9216 ≤ i → i < 9280 → goodGap i=true := batchCheck_ok _ 9216 64 (by decide +kernel)
theorem PredecessorsAt9280 : ∀ i, 9280 ≤ i → i < 9344 → goodGap i=true := batchCheck_ok _ 9280 64 (by decide +kernel)
theorem PredecessorsAt9344 : ∀ i, 9344 ≤ i → i < 9408 → goodGap i=true := batchCheck_ok _ 9344 64 (by decide +kernel)
theorem PredecessorsAt9408 : ∀ i, 9408 ≤ i → i < 9472 → goodGap i=true := batchCheck_ok _ 9408 64 (by decide +kernel)
theorem PredecessorsAt9472 : ∀ i, 9472 ≤ i → i < 9536 → goodGap i=true := batchCheck_ok _ 9472 64 (by decide +kernel)
theorem PredecessorsAt9536 : ∀ i, 9536 ≤ i → i < 9600 → goodGap i=true := batchCheck_ok _ 9536 64 (by decide +kernel)
theorem PredecessorsAt9600 : ∀ i, 9600 ≤ i → i < 9664 → goodGap i=true := batchCheck_ok _ 9600 64 (by decide +kernel)
theorem PredecessorsAt9664 : ∀ i, 9664 ≤ i → i < 9728 → goodGap i=true := batchCheck_ok _ 9664 64 (by decide +kernel)
theorem PredecessorsAt9728 : ∀ i, 9728 ≤ i → i < 9792 → goodGap i=true := batchCheck_ok _ 9728 64 (by decide +kernel)
theorem PredecessorsAt9792 : ∀ i, 9792 ≤ i → i < 9856 → goodGap i=true := batchCheck_ok _ 9792 64 (by decide +kernel)
theorem PredecessorsAt9856 : ∀ i, 9856 ≤ i → i < 9920 → goodGap i=true := batchCheck_ok _ 9856 64 (by decide +kernel)
theorem PredecessorsAt9920 : ∀ i, 9920 ≤ i → i < 9984 → goodGap i=true := batchCheck_ok _ 9920 64 (by decide +kernel)
theorem PredecessorsAt9984 : ∀ i, 9984 ≤ i → i < 10048 → goodGap i=true := batchCheck_ok _ 9984 64 (by decide +kernel)
theorem PredecessorsAt10048 : ∀ i, 10048 ≤ i → i < 10112 → goodGap i=true := batchCheck_ok _ 10048 64 (by decide +kernel)
theorem PredecessorsAt10112 : ∀ i, 10112 ≤ i → i < 10176 → goodGap i=true := batchCheck_ok _ 10112 64 (by decide +kernel)
theorem PredecessorsAt10176 : ∀ i, 10176 ≤ i → i < 10240 → goodGap i=true := batchCheck_ok _ 10176 64 (by decide +kernel)
theorem PredecessorsAt8192To8320 : ∀ i, 8192 ≤ i → i < 8320 → goodGap i=true := check_join PredecessorsAt8192 PredecessorsAt8256
theorem PredecessorsAt8320To8448 : ∀ i, 8320 ≤ i → i < 8448 → goodGap i=true := check_join PredecessorsAt8320 PredecessorsAt8384
theorem PredecessorsAt8192To8448 : ∀ i, 8192 ≤ i → i < 8448 → goodGap i=true := check_join PredecessorsAt8192To8320 PredecessorsAt8320To8448
theorem PredecessorsAt8448To8576 : ∀ i, 8448 ≤ i → i < 8576 → goodGap i=true := check_join PredecessorsAt8448 PredecessorsAt8512
theorem PredecessorsAt8576To8704 : ∀ i, 8576 ≤ i → i < 8704 → goodGap i=true := check_join PredecessorsAt8576 PredecessorsAt8640
theorem PredecessorsAt8448To8704 : ∀ i, 8448 ≤ i → i < 8704 → goodGap i=true := check_join PredecessorsAt8448To8576 PredecessorsAt8576To8704
theorem PredecessorsAt8192To8704 : ∀ i, 8192 ≤ i → i < 8704 → goodGap i=true := check_join PredecessorsAt8192To8448 PredecessorsAt8448To8704
theorem PredecessorsAt8704To8832 : ∀ i, 8704 ≤ i → i < 8832 → goodGap i=true := check_join PredecessorsAt8704 PredecessorsAt8768
theorem PredecessorsAt8832To8960 : ∀ i, 8832 ≤ i → i < 8960 → goodGap i=true := check_join PredecessorsAt8832 PredecessorsAt8896
theorem PredecessorsAt8704To8960 : ∀ i, 8704 ≤ i → i < 8960 → goodGap i=true := check_join PredecessorsAt8704To8832 PredecessorsAt8832To8960
theorem PredecessorsAt8960To9088 : ∀ i, 8960 ≤ i → i < 9088 → goodGap i=true := check_join PredecessorsAt8960 PredecessorsAt9024
theorem PredecessorsAt9088To9216 : ∀ i, 9088 ≤ i → i < 9216 → goodGap i=true := check_join PredecessorsAt9088 PredecessorsAt9152
theorem PredecessorsAt8960To9216 : ∀ i, 8960 ≤ i → i < 9216 → goodGap i=true := check_join PredecessorsAt8960To9088 PredecessorsAt9088To9216
theorem PredecessorsAt8704To9216 : ∀ i, 8704 ≤ i → i < 9216 → goodGap i=true := check_join PredecessorsAt8704To8960 PredecessorsAt8960To9216
theorem PredecessorsAt8192To9216 : ∀ i, 8192 ≤ i → i < 9216 → goodGap i=true := check_join PredecessorsAt8192To8704 PredecessorsAt8704To9216
theorem PredecessorsAt9216To9344 : ∀ i, 9216 ≤ i → i < 9344 → goodGap i=true := check_join PredecessorsAt9216 PredecessorsAt9280
theorem PredecessorsAt9344To9472 : ∀ i, 9344 ≤ i → i < 9472 → goodGap i=true := check_join PredecessorsAt9344 PredecessorsAt9408
theorem PredecessorsAt9216To9472 : ∀ i, 9216 ≤ i → i < 9472 → goodGap i=true := check_join PredecessorsAt9216To9344 PredecessorsAt9344To9472
theorem PredecessorsAt9472To9600 : ∀ i, 9472 ≤ i → i < 9600 → goodGap i=true := check_join PredecessorsAt9472 PredecessorsAt9536
theorem PredecessorsAt9600To9728 : ∀ i, 9600 ≤ i → i < 9728 → goodGap i=true := check_join PredecessorsAt9600 PredecessorsAt9664
theorem PredecessorsAt9472To9728 : ∀ i, 9472 ≤ i → i < 9728 → goodGap i=true := check_join PredecessorsAt9472To9600 PredecessorsAt9600To9728
theorem PredecessorsAt9216To9728 : ∀ i, 9216 ≤ i → i < 9728 → goodGap i=true := check_join PredecessorsAt9216To9472 PredecessorsAt9472To9728
theorem PredecessorsAt9728To9856 : ∀ i, 9728 ≤ i → i < 9856 → goodGap i=true := check_join PredecessorsAt9728 PredecessorsAt9792
theorem PredecessorsAt9856To9984 : ∀ i, 9856 ≤ i → i < 9984 → goodGap i=true := check_join PredecessorsAt9856 PredecessorsAt9920
theorem PredecessorsAt9728To9984 : ∀ i, 9728 ≤ i → i < 9984 → goodGap i=true := check_join PredecessorsAt9728To9856 PredecessorsAt9856To9984
theorem PredecessorsAt9984To10112 : ∀ i, 9984 ≤ i → i < 10112 → goodGap i=true := check_join PredecessorsAt9984 PredecessorsAt10048
theorem PredecessorsAt10112To10240 : ∀ i, 10112 ≤ i → i < 10240 → goodGap i=true := check_join PredecessorsAt10112 PredecessorsAt10176
theorem PredecessorsAt9984To10240 : ∀ i, 9984 ≤ i → i < 10240 → goodGap i=true := check_join PredecessorsAt9984To10112 PredecessorsAt10112To10240
theorem PredecessorsAt9728To10240 : ∀ i, 9728 ≤ i → i < 10240 → goodGap i=true := check_join PredecessorsAt9728To9984 PredecessorsAt9984To10240
theorem PredecessorsAt9216To10240 : ∀ i, 9216 ≤ i → i < 10240 → goodGap i=true := check_join PredecessorsAt9216To9728 PredecessorsAt9728To10240
theorem PredecessorsAt8192To10240 : ∀ i, 8192 ≤ i → i < 10240 → goodGap i=true := check_join PredecessorsAt8192To9216 PredecessorsAt9216To10240
end FiroozCount.BaseLookups15
