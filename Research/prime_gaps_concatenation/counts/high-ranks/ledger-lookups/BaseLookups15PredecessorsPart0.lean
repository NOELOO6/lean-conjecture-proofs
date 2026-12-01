import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt0 : ∀ i, 0 ≤ i → i < 64 → goodGap i=true := batchCheck_ok _ 0 64 (by decide +kernel)
theorem PredecessorsAt64 : ∀ i, 64 ≤ i → i < 128 → goodGap i=true := batchCheck_ok _ 64 64 (by decide +kernel)
theorem PredecessorsAt128 : ∀ i, 128 ≤ i → i < 192 → goodGap i=true := batchCheck_ok _ 128 64 (by decide +kernel)
theorem PredecessorsAt192 : ∀ i, 192 ≤ i → i < 256 → goodGap i=true := batchCheck_ok _ 192 64 (by decide +kernel)
theorem PredecessorsAt256 : ∀ i, 256 ≤ i → i < 320 → goodGap i=true := batchCheck_ok _ 256 64 (by decide +kernel)
theorem PredecessorsAt320 : ∀ i, 320 ≤ i → i < 384 → goodGap i=true := batchCheck_ok _ 320 64 (by decide +kernel)
theorem PredecessorsAt384 : ∀ i, 384 ≤ i → i < 448 → goodGap i=true := batchCheck_ok _ 384 64 (by decide +kernel)
theorem PredecessorsAt448 : ∀ i, 448 ≤ i → i < 512 → goodGap i=true := batchCheck_ok _ 448 64 (by decide +kernel)
theorem PredecessorsAt512 : ∀ i, 512 ≤ i → i < 576 → goodGap i=true := batchCheck_ok _ 512 64 (by decide +kernel)
theorem PredecessorsAt576 : ∀ i, 576 ≤ i → i < 640 → goodGap i=true := batchCheck_ok _ 576 64 (by decide +kernel)
theorem PredecessorsAt640 : ∀ i, 640 ≤ i → i < 704 → goodGap i=true := batchCheck_ok _ 640 64 (by decide +kernel)
theorem PredecessorsAt704 : ∀ i, 704 ≤ i → i < 768 → goodGap i=true := batchCheck_ok _ 704 64 (by decide +kernel)
theorem PredecessorsAt768 : ∀ i, 768 ≤ i → i < 832 → goodGap i=true := batchCheck_ok _ 768 64 (by decide +kernel)
theorem PredecessorsAt832 : ∀ i, 832 ≤ i → i < 896 → goodGap i=true := batchCheck_ok _ 832 64 (by decide +kernel)
theorem PredecessorsAt896 : ∀ i, 896 ≤ i → i < 960 → goodGap i=true := batchCheck_ok _ 896 64 (by decide +kernel)
theorem PredecessorsAt960 : ∀ i, 960 ≤ i → i < 1024 → goodGap i=true := batchCheck_ok _ 960 64 (by decide +kernel)
theorem PredecessorsAt1024 : ∀ i, 1024 ≤ i → i < 1088 → goodGap i=true := batchCheck_ok _ 1024 64 (by decide +kernel)
theorem PredecessorsAt1088 : ∀ i, 1088 ≤ i → i < 1152 → goodGap i=true := batchCheck_ok _ 1088 64 (by decide +kernel)
theorem PredecessorsAt1152 : ∀ i, 1152 ≤ i → i < 1216 → goodGap i=true := batchCheck_ok _ 1152 64 (by decide +kernel)
theorem PredecessorsAt1216 : ∀ i, 1216 ≤ i → i < 1280 → goodGap i=true := batchCheck_ok _ 1216 64 (by decide +kernel)
theorem PredecessorsAt1280 : ∀ i, 1280 ≤ i → i < 1344 → goodGap i=true := batchCheck_ok _ 1280 64 (by decide +kernel)
theorem PredecessorsAt1344 : ∀ i, 1344 ≤ i → i < 1408 → goodGap i=true := batchCheck_ok _ 1344 64 (by decide +kernel)
theorem PredecessorsAt1408 : ∀ i, 1408 ≤ i → i < 1472 → goodGap i=true := batchCheck_ok _ 1408 64 (by decide +kernel)
theorem PredecessorsAt1472 : ∀ i, 1472 ≤ i → i < 1536 → goodGap i=true := batchCheck_ok _ 1472 64 (by decide +kernel)
theorem PredecessorsAt1536 : ∀ i, 1536 ≤ i → i < 1600 → goodGap i=true := batchCheck_ok _ 1536 64 (by decide +kernel)
theorem PredecessorsAt1600 : ∀ i, 1600 ≤ i → i < 1664 → goodGap i=true := batchCheck_ok _ 1600 64 (by decide +kernel)
theorem PredecessorsAt1664 : ∀ i, 1664 ≤ i → i < 1728 → goodGap i=true := batchCheck_ok _ 1664 64 (by decide +kernel)
theorem PredecessorsAt1728 : ∀ i, 1728 ≤ i → i < 1792 → goodGap i=true := batchCheck_ok _ 1728 64 (by decide +kernel)
theorem PredecessorsAt1792 : ∀ i, 1792 ≤ i → i < 1856 → goodGap i=true := batchCheck_ok _ 1792 64 (by decide +kernel)
theorem PredecessorsAt1856 : ∀ i, 1856 ≤ i → i < 1920 → goodGap i=true := batchCheck_ok _ 1856 64 (by decide +kernel)
theorem PredecessorsAt1920 : ∀ i, 1920 ≤ i → i < 1984 → goodGap i=true := batchCheck_ok _ 1920 64 (by decide +kernel)
theorem PredecessorsAt1984 : ∀ i, 1984 ≤ i → i < 2048 → goodGap i=true := batchCheck_ok _ 1984 64 (by decide +kernel)
theorem PredecessorsAt0To128 : ∀ i, 0 ≤ i → i < 128 → goodGap i=true := check_join PredecessorsAt0 PredecessorsAt64
theorem PredecessorsAt128To256 : ∀ i, 128 ≤ i → i < 256 → goodGap i=true := check_join PredecessorsAt128 PredecessorsAt192
theorem PredecessorsAt0To256 : ∀ i, 0 ≤ i → i < 256 → goodGap i=true := check_join PredecessorsAt0To128 PredecessorsAt128To256
theorem PredecessorsAt256To384 : ∀ i, 256 ≤ i → i < 384 → goodGap i=true := check_join PredecessorsAt256 PredecessorsAt320
theorem PredecessorsAt384To512 : ∀ i, 384 ≤ i → i < 512 → goodGap i=true := check_join PredecessorsAt384 PredecessorsAt448
theorem PredecessorsAt256To512 : ∀ i, 256 ≤ i → i < 512 → goodGap i=true := check_join PredecessorsAt256To384 PredecessorsAt384To512
theorem PredecessorsAt0To512 : ∀ i, 0 ≤ i → i < 512 → goodGap i=true := check_join PredecessorsAt0To256 PredecessorsAt256To512
theorem PredecessorsAt512To640 : ∀ i, 512 ≤ i → i < 640 → goodGap i=true := check_join PredecessorsAt512 PredecessorsAt576
theorem PredecessorsAt640To768 : ∀ i, 640 ≤ i → i < 768 → goodGap i=true := check_join PredecessorsAt640 PredecessorsAt704
theorem PredecessorsAt512To768 : ∀ i, 512 ≤ i → i < 768 → goodGap i=true := check_join PredecessorsAt512To640 PredecessorsAt640To768
theorem PredecessorsAt768To896 : ∀ i, 768 ≤ i → i < 896 → goodGap i=true := check_join PredecessorsAt768 PredecessorsAt832
theorem PredecessorsAt896To1024 : ∀ i, 896 ≤ i → i < 1024 → goodGap i=true := check_join PredecessorsAt896 PredecessorsAt960
theorem PredecessorsAt768To1024 : ∀ i, 768 ≤ i → i < 1024 → goodGap i=true := check_join PredecessorsAt768To896 PredecessorsAt896To1024
theorem PredecessorsAt512To1024 : ∀ i, 512 ≤ i → i < 1024 → goodGap i=true := check_join PredecessorsAt512To768 PredecessorsAt768To1024
theorem PredecessorsAt0To1024 : ∀ i, 0 ≤ i → i < 1024 → goodGap i=true := check_join PredecessorsAt0To512 PredecessorsAt512To1024
theorem PredecessorsAt1024To1152 : ∀ i, 1024 ≤ i → i < 1152 → goodGap i=true := check_join PredecessorsAt1024 PredecessorsAt1088
theorem PredecessorsAt1152To1280 : ∀ i, 1152 ≤ i → i < 1280 → goodGap i=true := check_join PredecessorsAt1152 PredecessorsAt1216
theorem PredecessorsAt1024To1280 : ∀ i, 1024 ≤ i → i < 1280 → goodGap i=true := check_join PredecessorsAt1024To1152 PredecessorsAt1152To1280
theorem PredecessorsAt1280To1408 : ∀ i, 1280 ≤ i → i < 1408 → goodGap i=true := check_join PredecessorsAt1280 PredecessorsAt1344
theorem PredecessorsAt1408To1536 : ∀ i, 1408 ≤ i → i < 1536 → goodGap i=true := check_join PredecessorsAt1408 PredecessorsAt1472
theorem PredecessorsAt1280To1536 : ∀ i, 1280 ≤ i → i < 1536 → goodGap i=true := check_join PredecessorsAt1280To1408 PredecessorsAt1408To1536
theorem PredecessorsAt1024To1536 : ∀ i, 1024 ≤ i → i < 1536 → goodGap i=true := check_join PredecessorsAt1024To1280 PredecessorsAt1280To1536
theorem PredecessorsAt1536To1664 : ∀ i, 1536 ≤ i → i < 1664 → goodGap i=true := check_join PredecessorsAt1536 PredecessorsAt1600
theorem PredecessorsAt1664To1792 : ∀ i, 1664 ≤ i → i < 1792 → goodGap i=true := check_join PredecessorsAt1664 PredecessorsAt1728
theorem PredecessorsAt1536To1792 : ∀ i, 1536 ≤ i → i < 1792 → goodGap i=true := check_join PredecessorsAt1536To1664 PredecessorsAt1664To1792
theorem PredecessorsAt1792To1920 : ∀ i, 1792 ≤ i → i < 1920 → goodGap i=true := check_join PredecessorsAt1792 PredecessorsAt1856
theorem PredecessorsAt1920To2048 : ∀ i, 1920 ≤ i → i < 2048 → goodGap i=true := check_join PredecessorsAt1920 PredecessorsAt1984
theorem PredecessorsAt1792To2048 : ∀ i, 1792 ≤ i → i < 2048 → goodGap i=true := check_join PredecessorsAt1792To1920 PredecessorsAt1920To2048
theorem PredecessorsAt1536To2048 : ∀ i, 1536 ≤ i → i < 2048 → goodGap i=true := check_join PredecessorsAt1536To1792 PredecessorsAt1792To2048
theorem PredecessorsAt1024To2048 : ∀ i, 1024 ≤ i → i < 2048 → goodGap i=true := check_join PredecessorsAt1024To1536 PredecessorsAt1536To2048
theorem PredecessorsAt0To2048 : ∀ i, 0 ≤ i → i < 2048 → goodGap i=true := check_join PredecessorsAt0To1024 PredecessorsAt1024To2048
end FiroozCount.BaseLookups15
