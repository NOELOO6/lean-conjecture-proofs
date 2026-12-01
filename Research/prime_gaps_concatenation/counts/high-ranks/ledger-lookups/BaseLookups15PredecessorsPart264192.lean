import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt264192 : ∀ i, 264192 ≤ i → i < 264256 → goodGap i=true := batchCheck_ok _ 264192 64 (by decide +kernel)
theorem PredecessorsAt264256 : ∀ i, 264256 ≤ i → i < 264320 → goodGap i=true := batchCheck_ok _ 264256 64 (by decide +kernel)
theorem PredecessorsAt264320 : ∀ i, 264320 ≤ i → i < 264384 → goodGap i=true := batchCheck_ok _ 264320 64 (by decide +kernel)
theorem PredecessorsAt264384 : ∀ i, 264384 ≤ i → i < 264448 → goodGap i=true := batchCheck_ok _ 264384 64 (by decide +kernel)
theorem PredecessorsAt264448 : ∀ i, 264448 ≤ i → i < 264512 → goodGap i=true := batchCheck_ok _ 264448 64 (by decide +kernel)
theorem PredecessorsAt264512 : ∀ i, 264512 ≤ i → i < 264576 → goodGap i=true := batchCheck_ok _ 264512 64 (by decide +kernel)
theorem PredecessorsAt264576 : ∀ i, 264576 ≤ i → i < 264640 → goodGap i=true := batchCheck_ok _ 264576 64 (by decide +kernel)
theorem PredecessorsAt264640 : ∀ i, 264640 ≤ i → i < 264704 → goodGap i=true := batchCheck_ok _ 264640 64 (by decide +kernel)
theorem PredecessorsAt264704 : ∀ i, 264704 ≤ i → i < 264768 → goodGap i=true := batchCheck_ok _ 264704 64 (by decide +kernel)
theorem PredecessorsAt264768 : ∀ i, 264768 ≤ i → i < 264832 → goodGap i=true := batchCheck_ok _ 264768 64 (by decide +kernel)
theorem PredecessorsAt264832 : ∀ i, 264832 ≤ i → i < 264896 → goodGap i=true := batchCheck_ok _ 264832 64 (by decide +kernel)
theorem PredecessorsAt264896 : ∀ i, 264896 ≤ i → i < 264960 → goodGap i=true := batchCheck_ok _ 264896 64 (by decide +kernel)
theorem PredecessorsAt264960 : ∀ i, 264960 ≤ i → i < 265024 → goodGap i=true := batchCheck_ok _ 264960 64 (by decide +kernel)
theorem PredecessorsAt265024 : ∀ i, 265024 ≤ i → i < 265088 → goodGap i=true := batchCheck_ok _ 265024 64 (by decide +kernel)
theorem PredecessorsAt265088 : ∀ i, 265088 ≤ i → i < 265152 → goodGap i=true := batchCheck_ok _ 265088 64 (by decide +kernel)
theorem PredecessorsAt265152 : ∀ i, 265152 ≤ i → i < 265216 → goodGap i=true := batchCheck_ok _ 265152 64 (by decide +kernel)
theorem PredecessorsAt265216 : ∀ i, 265216 ≤ i → i < 265280 → goodGap i=true := batchCheck_ok _ 265216 64 (by decide +kernel)
theorem PredecessorsAt265280 : ∀ i, 265280 ≤ i → i < 265344 → goodGap i=true := batchCheck_ok _ 265280 64 (by decide +kernel)
theorem PredecessorsAt265344 : ∀ i, 265344 ≤ i → i < 265408 → goodGap i=true := batchCheck_ok _ 265344 64 (by decide +kernel)
theorem PredecessorsAt265408 : ∀ i, 265408 ≤ i → i < 265472 → goodGap i=true := batchCheck_ok _ 265408 64 (by decide +kernel)
theorem PredecessorsAt265472 : ∀ i, 265472 ≤ i → i < 265536 → goodGap i=true := batchCheck_ok _ 265472 64 (by decide +kernel)
theorem PredecessorsAt265536 : ∀ i, 265536 ≤ i → i < 265600 → goodGap i=true := batchCheck_ok _ 265536 64 (by decide +kernel)
theorem PredecessorsAt265600 : ∀ i, 265600 ≤ i → i < 265664 → goodGap i=true := batchCheck_ok _ 265600 64 (by decide +kernel)
theorem PredecessorsAt265664 : ∀ i, 265664 ≤ i → i < 265728 → goodGap i=true := batchCheck_ok _ 265664 64 (by decide +kernel)
theorem PredecessorsAt265728 : ∀ i, 265728 ≤ i → i < 265792 → goodGap i=true := batchCheck_ok _ 265728 64 (by decide +kernel)
theorem PredecessorsAt265792 : ∀ i, 265792 ≤ i → i < 265856 → goodGap i=true := batchCheck_ok _ 265792 64 (by decide +kernel)
theorem PredecessorsAt265856 : ∀ i, 265856 ≤ i → i < 265920 → goodGap i=true := batchCheck_ok _ 265856 64 (by decide +kernel)
theorem PredecessorsAt265920 : ∀ i, 265920 ≤ i → i < 265984 → goodGap i=true := batchCheck_ok _ 265920 64 (by decide +kernel)
theorem PredecessorsAt265984 : ∀ i, 265984 ≤ i → i < 266048 → goodGap i=true := batchCheck_ok _ 265984 64 (by decide +kernel)
theorem PredecessorsAt266048 : ∀ i, 266048 ≤ i → i < 266112 → goodGap i=true := batchCheck_ok _ 266048 64 (by decide +kernel)
theorem PredecessorsAt266112 : ∀ i, 266112 ≤ i → i < 266176 → goodGap i=true := batchCheck_ok _ 266112 64 (by decide +kernel)
theorem PredecessorsAt266176 : ∀ i, 266176 ≤ i → i < 266240 → goodGap i=true := batchCheck_ok _ 266176 64 (by decide +kernel)
theorem PredecessorsAt264192To264320 : ∀ i, 264192 ≤ i → i < 264320 → goodGap i=true := check_join PredecessorsAt264192 PredecessorsAt264256
theorem PredecessorsAt264320To264448 : ∀ i, 264320 ≤ i → i < 264448 → goodGap i=true := check_join PredecessorsAt264320 PredecessorsAt264384
theorem PredecessorsAt264192To264448 : ∀ i, 264192 ≤ i → i < 264448 → goodGap i=true := check_join PredecessorsAt264192To264320 PredecessorsAt264320To264448
theorem PredecessorsAt264448To264576 : ∀ i, 264448 ≤ i → i < 264576 → goodGap i=true := check_join PredecessorsAt264448 PredecessorsAt264512
theorem PredecessorsAt264576To264704 : ∀ i, 264576 ≤ i → i < 264704 → goodGap i=true := check_join PredecessorsAt264576 PredecessorsAt264640
theorem PredecessorsAt264448To264704 : ∀ i, 264448 ≤ i → i < 264704 → goodGap i=true := check_join PredecessorsAt264448To264576 PredecessorsAt264576To264704
theorem PredecessorsAt264192To264704 : ∀ i, 264192 ≤ i → i < 264704 → goodGap i=true := check_join PredecessorsAt264192To264448 PredecessorsAt264448To264704
theorem PredecessorsAt264704To264832 : ∀ i, 264704 ≤ i → i < 264832 → goodGap i=true := check_join PredecessorsAt264704 PredecessorsAt264768
theorem PredecessorsAt264832To264960 : ∀ i, 264832 ≤ i → i < 264960 → goodGap i=true := check_join PredecessorsAt264832 PredecessorsAt264896
theorem PredecessorsAt264704To264960 : ∀ i, 264704 ≤ i → i < 264960 → goodGap i=true := check_join PredecessorsAt264704To264832 PredecessorsAt264832To264960
theorem PredecessorsAt264960To265088 : ∀ i, 264960 ≤ i → i < 265088 → goodGap i=true := check_join PredecessorsAt264960 PredecessorsAt265024
theorem PredecessorsAt265088To265216 : ∀ i, 265088 ≤ i → i < 265216 → goodGap i=true := check_join PredecessorsAt265088 PredecessorsAt265152
theorem PredecessorsAt264960To265216 : ∀ i, 264960 ≤ i → i < 265216 → goodGap i=true := check_join PredecessorsAt264960To265088 PredecessorsAt265088To265216
theorem PredecessorsAt264704To265216 : ∀ i, 264704 ≤ i → i < 265216 → goodGap i=true := check_join PredecessorsAt264704To264960 PredecessorsAt264960To265216
theorem PredecessorsAt264192To265216 : ∀ i, 264192 ≤ i → i < 265216 → goodGap i=true := check_join PredecessorsAt264192To264704 PredecessorsAt264704To265216
theorem PredecessorsAt265216To265344 : ∀ i, 265216 ≤ i → i < 265344 → goodGap i=true := check_join PredecessorsAt265216 PredecessorsAt265280
theorem PredecessorsAt265344To265472 : ∀ i, 265344 ≤ i → i < 265472 → goodGap i=true := check_join PredecessorsAt265344 PredecessorsAt265408
theorem PredecessorsAt265216To265472 : ∀ i, 265216 ≤ i → i < 265472 → goodGap i=true := check_join PredecessorsAt265216To265344 PredecessorsAt265344To265472
theorem PredecessorsAt265472To265600 : ∀ i, 265472 ≤ i → i < 265600 → goodGap i=true := check_join PredecessorsAt265472 PredecessorsAt265536
theorem PredecessorsAt265600To265728 : ∀ i, 265600 ≤ i → i < 265728 → goodGap i=true := check_join PredecessorsAt265600 PredecessorsAt265664
theorem PredecessorsAt265472To265728 : ∀ i, 265472 ≤ i → i < 265728 → goodGap i=true := check_join PredecessorsAt265472To265600 PredecessorsAt265600To265728
theorem PredecessorsAt265216To265728 : ∀ i, 265216 ≤ i → i < 265728 → goodGap i=true := check_join PredecessorsAt265216To265472 PredecessorsAt265472To265728
theorem PredecessorsAt265728To265856 : ∀ i, 265728 ≤ i → i < 265856 → goodGap i=true := check_join PredecessorsAt265728 PredecessorsAt265792
theorem PredecessorsAt265856To265984 : ∀ i, 265856 ≤ i → i < 265984 → goodGap i=true := check_join PredecessorsAt265856 PredecessorsAt265920
theorem PredecessorsAt265728To265984 : ∀ i, 265728 ≤ i → i < 265984 → goodGap i=true := check_join PredecessorsAt265728To265856 PredecessorsAt265856To265984
theorem PredecessorsAt265984To266112 : ∀ i, 265984 ≤ i → i < 266112 → goodGap i=true := check_join PredecessorsAt265984 PredecessorsAt266048
theorem PredecessorsAt266112To266240 : ∀ i, 266112 ≤ i → i < 266240 → goodGap i=true := check_join PredecessorsAt266112 PredecessorsAt266176
theorem PredecessorsAt265984To266240 : ∀ i, 265984 ≤ i → i < 266240 → goodGap i=true := check_join PredecessorsAt265984To266112 PredecessorsAt266112To266240
theorem PredecessorsAt265728To266240 : ∀ i, 265728 ≤ i → i < 266240 → goodGap i=true := check_join PredecessorsAt265728To265984 PredecessorsAt265984To266240
theorem PredecessorsAt265216To266240 : ∀ i, 265216 ≤ i → i < 266240 → goodGap i=true := check_join PredecessorsAt265216To265728 PredecessorsAt265728To266240
theorem PredecessorsAt264192To266240 : ∀ i, 264192 ≤ i → i < 266240 → goodGap i=true := check_join PredecessorsAt264192To265216 PredecessorsAt265216To266240
end FiroozCount.BaseLookups15
