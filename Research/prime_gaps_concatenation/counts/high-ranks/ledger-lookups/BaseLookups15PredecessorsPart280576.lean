import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt280576 : ∀ i, 280576 ≤ i → i < 280640 → goodGap i=true := batchCheck_ok _ 280576 64 (by decide +kernel)
theorem PredecessorsAt280640 : ∀ i, 280640 ≤ i → i < 280704 → goodGap i=true := batchCheck_ok _ 280640 64 (by decide +kernel)
theorem PredecessorsAt280704 : ∀ i, 280704 ≤ i → i < 280768 → goodGap i=true := batchCheck_ok _ 280704 64 (by decide +kernel)
theorem PredecessorsAt280768 : ∀ i, 280768 ≤ i → i < 280832 → goodGap i=true := batchCheck_ok _ 280768 64 (by decide +kernel)
theorem PredecessorsAt280832 : ∀ i, 280832 ≤ i → i < 280896 → goodGap i=true := batchCheck_ok _ 280832 64 (by decide +kernel)
theorem PredecessorsAt280896 : ∀ i, 280896 ≤ i → i < 280960 → goodGap i=true := batchCheck_ok _ 280896 64 (by decide +kernel)
theorem PredecessorsAt280960 : ∀ i, 280960 ≤ i → i < 281024 → goodGap i=true := batchCheck_ok _ 280960 64 (by decide +kernel)
theorem PredecessorsAt281024 : ∀ i, 281024 ≤ i → i < 281088 → goodGap i=true := batchCheck_ok _ 281024 64 (by decide +kernel)
theorem PredecessorsAt281088 : ∀ i, 281088 ≤ i → i < 281152 → goodGap i=true := batchCheck_ok _ 281088 64 (by decide +kernel)
theorem PredecessorsAt281152 : ∀ i, 281152 ≤ i → i < 281216 → goodGap i=true := batchCheck_ok _ 281152 64 (by decide +kernel)
theorem PredecessorsAt281216 : ∀ i, 281216 ≤ i → i < 281280 → goodGap i=true := batchCheck_ok _ 281216 64 (by decide +kernel)
theorem PredecessorsAt281280 : ∀ i, 281280 ≤ i → i < 281344 → goodGap i=true := batchCheck_ok _ 281280 64 (by decide +kernel)
theorem PredecessorsAt281344 : ∀ i, 281344 ≤ i → i < 281408 → goodGap i=true := batchCheck_ok _ 281344 64 (by decide +kernel)
theorem PredecessorsAt281408 : ∀ i, 281408 ≤ i → i < 281472 → goodGap i=true := batchCheck_ok _ 281408 64 (by decide +kernel)
theorem PredecessorsAt281472 : ∀ i, 281472 ≤ i → i < 281536 → goodGap i=true := batchCheck_ok _ 281472 64 (by decide +kernel)
theorem PredecessorsAt281536 : ∀ i, 281536 ≤ i → i < 281600 → goodGap i=true := batchCheck_ok _ 281536 64 (by decide +kernel)
theorem PredecessorsAt281600 : ∀ i, 281600 ≤ i → i < 281664 → goodGap i=true := batchCheck_ok _ 281600 64 (by decide +kernel)
theorem PredecessorsAt281664 : ∀ i, 281664 ≤ i → i < 281728 → goodGap i=true := batchCheck_ok _ 281664 64 (by decide +kernel)
theorem PredecessorsAt281728 : ∀ i, 281728 ≤ i → i < 281792 → goodGap i=true := batchCheck_ok _ 281728 64 (by decide +kernel)
theorem PredecessorsAt281792 : ∀ i, 281792 ≤ i → i < 281856 → goodGap i=true := batchCheck_ok _ 281792 64 (by decide +kernel)
theorem PredecessorsAt281856 : ∀ i, 281856 ≤ i → i < 281920 → goodGap i=true := batchCheck_ok _ 281856 64 (by decide +kernel)
theorem PredecessorsAt281920 : ∀ i, 281920 ≤ i → i < 281984 → goodGap i=true := batchCheck_ok _ 281920 64 (by decide +kernel)
theorem PredecessorsAt281984 : ∀ i, 281984 ≤ i → i < 282048 → goodGap i=true := batchCheck_ok _ 281984 64 (by decide +kernel)
theorem PredecessorsAt282048 : ∀ i, 282048 ≤ i → i < 282112 → goodGap i=true := batchCheck_ok _ 282048 64 (by decide +kernel)
theorem PredecessorsAt282112 : ∀ i, 282112 ≤ i → i < 282176 → goodGap i=true := batchCheck_ok _ 282112 64 (by decide +kernel)
theorem PredecessorsAt282176 : ∀ i, 282176 ≤ i → i < 282240 → goodGap i=true := batchCheck_ok _ 282176 64 (by decide +kernel)
theorem PredecessorsAt282240 : ∀ i, 282240 ≤ i → i < 282304 → goodGap i=true := batchCheck_ok _ 282240 64 (by decide +kernel)
theorem PredecessorsAt282304 : ∀ i, 282304 ≤ i → i < 282368 → goodGap i=true := batchCheck_ok _ 282304 64 (by decide +kernel)
theorem PredecessorsAt282368 : ∀ i, 282368 ≤ i → i < 282432 → goodGap i=true := batchCheck_ok _ 282368 64 (by decide +kernel)
theorem PredecessorsAt282432 : ∀ i, 282432 ≤ i → i < 282496 → goodGap i=true := batchCheck_ok _ 282432 64 (by decide +kernel)
theorem PredecessorsAt282496 : ∀ i, 282496 ≤ i → i < 282560 → goodGap i=true := batchCheck_ok _ 282496 64 (by decide +kernel)
theorem PredecessorsAt282560 : ∀ i, 282560 ≤ i → i < 282624 → goodGap i=true := batchCheck_ok _ 282560 64 (by decide +kernel)
theorem PredecessorsAt280576To280704 : ∀ i, 280576 ≤ i → i < 280704 → goodGap i=true := check_join PredecessorsAt280576 PredecessorsAt280640
theorem PredecessorsAt280704To280832 : ∀ i, 280704 ≤ i → i < 280832 → goodGap i=true := check_join PredecessorsAt280704 PredecessorsAt280768
theorem PredecessorsAt280576To280832 : ∀ i, 280576 ≤ i → i < 280832 → goodGap i=true := check_join PredecessorsAt280576To280704 PredecessorsAt280704To280832
theorem PredecessorsAt280832To280960 : ∀ i, 280832 ≤ i → i < 280960 → goodGap i=true := check_join PredecessorsAt280832 PredecessorsAt280896
theorem PredecessorsAt280960To281088 : ∀ i, 280960 ≤ i → i < 281088 → goodGap i=true := check_join PredecessorsAt280960 PredecessorsAt281024
theorem PredecessorsAt280832To281088 : ∀ i, 280832 ≤ i → i < 281088 → goodGap i=true := check_join PredecessorsAt280832To280960 PredecessorsAt280960To281088
theorem PredecessorsAt280576To281088 : ∀ i, 280576 ≤ i → i < 281088 → goodGap i=true := check_join PredecessorsAt280576To280832 PredecessorsAt280832To281088
theorem PredecessorsAt281088To281216 : ∀ i, 281088 ≤ i → i < 281216 → goodGap i=true := check_join PredecessorsAt281088 PredecessorsAt281152
theorem PredecessorsAt281216To281344 : ∀ i, 281216 ≤ i → i < 281344 → goodGap i=true := check_join PredecessorsAt281216 PredecessorsAt281280
theorem PredecessorsAt281088To281344 : ∀ i, 281088 ≤ i → i < 281344 → goodGap i=true := check_join PredecessorsAt281088To281216 PredecessorsAt281216To281344
theorem PredecessorsAt281344To281472 : ∀ i, 281344 ≤ i → i < 281472 → goodGap i=true := check_join PredecessorsAt281344 PredecessorsAt281408
theorem PredecessorsAt281472To281600 : ∀ i, 281472 ≤ i → i < 281600 → goodGap i=true := check_join PredecessorsAt281472 PredecessorsAt281536
theorem PredecessorsAt281344To281600 : ∀ i, 281344 ≤ i → i < 281600 → goodGap i=true := check_join PredecessorsAt281344To281472 PredecessorsAt281472To281600
theorem PredecessorsAt281088To281600 : ∀ i, 281088 ≤ i → i < 281600 → goodGap i=true := check_join PredecessorsAt281088To281344 PredecessorsAt281344To281600
theorem PredecessorsAt280576To281600 : ∀ i, 280576 ≤ i → i < 281600 → goodGap i=true := check_join PredecessorsAt280576To281088 PredecessorsAt281088To281600
theorem PredecessorsAt281600To281728 : ∀ i, 281600 ≤ i → i < 281728 → goodGap i=true := check_join PredecessorsAt281600 PredecessorsAt281664
theorem PredecessorsAt281728To281856 : ∀ i, 281728 ≤ i → i < 281856 → goodGap i=true := check_join PredecessorsAt281728 PredecessorsAt281792
theorem PredecessorsAt281600To281856 : ∀ i, 281600 ≤ i → i < 281856 → goodGap i=true := check_join PredecessorsAt281600To281728 PredecessorsAt281728To281856
theorem PredecessorsAt281856To281984 : ∀ i, 281856 ≤ i → i < 281984 → goodGap i=true := check_join PredecessorsAt281856 PredecessorsAt281920
theorem PredecessorsAt281984To282112 : ∀ i, 281984 ≤ i → i < 282112 → goodGap i=true := check_join PredecessorsAt281984 PredecessorsAt282048
theorem PredecessorsAt281856To282112 : ∀ i, 281856 ≤ i → i < 282112 → goodGap i=true := check_join PredecessorsAt281856To281984 PredecessorsAt281984To282112
theorem PredecessorsAt281600To282112 : ∀ i, 281600 ≤ i → i < 282112 → goodGap i=true := check_join PredecessorsAt281600To281856 PredecessorsAt281856To282112
theorem PredecessorsAt282112To282240 : ∀ i, 282112 ≤ i → i < 282240 → goodGap i=true := check_join PredecessorsAt282112 PredecessorsAt282176
theorem PredecessorsAt282240To282368 : ∀ i, 282240 ≤ i → i < 282368 → goodGap i=true := check_join PredecessorsAt282240 PredecessorsAt282304
theorem PredecessorsAt282112To282368 : ∀ i, 282112 ≤ i → i < 282368 → goodGap i=true := check_join PredecessorsAt282112To282240 PredecessorsAt282240To282368
theorem PredecessorsAt282368To282496 : ∀ i, 282368 ≤ i → i < 282496 → goodGap i=true := check_join PredecessorsAt282368 PredecessorsAt282432
theorem PredecessorsAt282496To282624 : ∀ i, 282496 ≤ i → i < 282624 → goodGap i=true := check_join PredecessorsAt282496 PredecessorsAt282560
theorem PredecessorsAt282368To282624 : ∀ i, 282368 ≤ i → i < 282624 → goodGap i=true := check_join PredecessorsAt282368To282496 PredecessorsAt282496To282624
theorem PredecessorsAt282112To282624 : ∀ i, 282112 ≤ i → i < 282624 → goodGap i=true := check_join PredecessorsAt282112To282368 PredecessorsAt282368To282624
theorem PredecessorsAt281600To282624 : ∀ i, 281600 ≤ i → i < 282624 → goodGap i=true := check_join PredecessorsAt281600To282112 PredecessorsAt282112To282624
theorem PredecessorsAt280576To282624 : ∀ i, 280576 ≤ i → i < 282624 → goodGap i=true := check_join PredecessorsAt280576To281600 PredecessorsAt281600To282624
end FiroozCount.BaseLookups15
