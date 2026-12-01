import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt256000 : ∀ i, 256000 ≤ i → i < 256064 → goodGap i=true := batchCheck_ok _ 256000 64 (by decide +kernel)
theorem PredecessorsAt256064 : ∀ i, 256064 ≤ i → i < 256128 → goodGap i=true := batchCheck_ok _ 256064 64 (by decide +kernel)
theorem PredecessorsAt256128 : ∀ i, 256128 ≤ i → i < 256192 → goodGap i=true := batchCheck_ok _ 256128 64 (by decide +kernel)
theorem PredecessorsAt256192 : ∀ i, 256192 ≤ i → i < 256256 → goodGap i=true := batchCheck_ok _ 256192 64 (by decide +kernel)
theorem PredecessorsAt256256 : ∀ i, 256256 ≤ i → i < 256320 → goodGap i=true := batchCheck_ok _ 256256 64 (by decide +kernel)
theorem PredecessorsAt256320 : ∀ i, 256320 ≤ i → i < 256384 → goodGap i=true := batchCheck_ok _ 256320 64 (by decide +kernel)
theorem PredecessorsAt256384 : ∀ i, 256384 ≤ i → i < 256448 → goodGap i=true := batchCheck_ok _ 256384 64 (by decide +kernel)
theorem PredecessorsAt256448 : ∀ i, 256448 ≤ i → i < 256512 → goodGap i=true := batchCheck_ok _ 256448 64 (by decide +kernel)
theorem PredecessorsAt256512 : ∀ i, 256512 ≤ i → i < 256576 → goodGap i=true := batchCheck_ok _ 256512 64 (by decide +kernel)
theorem PredecessorsAt256576 : ∀ i, 256576 ≤ i → i < 256640 → goodGap i=true := batchCheck_ok _ 256576 64 (by decide +kernel)
theorem PredecessorsAt256640 : ∀ i, 256640 ≤ i → i < 256704 → goodGap i=true := batchCheck_ok _ 256640 64 (by decide +kernel)
theorem PredecessorsAt256704 : ∀ i, 256704 ≤ i → i < 256768 → goodGap i=true := batchCheck_ok _ 256704 64 (by decide +kernel)
theorem PredecessorsAt256768 : ∀ i, 256768 ≤ i → i < 256832 → goodGap i=true := batchCheck_ok _ 256768 64 (by decide +kernel)
theorem PredecessorsAt256832 : ∀ i, 256832 ≤ i → i < 256896 → goodGap i=true := batchCheck_ok _ 256832 64 (by decide +kernel)
theorem PredecessorsAt256896 : ∀ i, 256896 ≤ i → i < 256960 → goodGap i=true := batchCheck_ok _ 256896 64 (by decide +kernel)
theorem PredecessorsAt256960 : ∀ i, 256960 ≤ i → i < 257024 → goodGap i=true := batchCheck_ok _ 256960 64 (by decide +kernel)
theorem PredecessorsAt257024 : ∀ i, 257024 ≤ i → i < 257088 → goodGap i=true := batchCheck_ok _ 257024 64 (by decide +kernel)
theorem PredecessorsAt257088 : ∀ i, 257088 ≤ i → i < 257152 → goodGap i=true := batchCheck_ok _ 257088 64 (by decide +kernel)
theorem PredecessorsAt257152 : ∀ i, 257152 ≤ i → i < 257216 → goodGap i=true := batchCheck_ok _ 257152 64 (by decide +kernel)
theorem PredecessorsAt257216 : ∀ i, 257216 ≤ i → i < 257280 → goodGap i=true := batchCheck_ok _ 257216 64 (by decide +kernel)
theorem PredecessorsAt257280 : ∀ i, 257280 ≤ i → i < 257344 → goodGap i=true := batchCheck_ok _ 257280 64 (by decide +kernel)
theorem PredecessorsAt257344 : ∀ i, 257344 ≤ i → i < 257408 → goodGap i=true := batchCheck_ok _ 257344 64 (by decide +kernel)
theorem PredecessorsAt257408 : ∀ i, 257408 ≤ i → i < 257472 → goodGap i=true := batchCheck_ok _ 257408 64 (by decide +kernel)
theorem PredecessorsAt257472 : ∀ i, 257472 ≤ i → i < 257536 → goodGap i=true := batchCheck_ok _ 257472 64 (by decide +kernel)
theorem PredecessorsAt257536 : ∀ i, 257536 ≤ i → i < 257600 → goodGap i=true := batchCheck_ok _ 257536 64 (by decide +kernel)
theorem PredecessorsAt257600 : ∀ i, 257600 ≤ i → i < 257664 → goodGap i=true := batchCheck_ok _ 257600 64 (by decide +kernel)
theorem PredecessorsAt257664 : ∀ i, 257664 ≤ i → i < 257728 → goodGap i=true := batchCheck_ok _ 257664 64 (by decide +kernel)
theorem PredecessorsAt257728 : ∀ i, 257728 ≤ i → i < 257792 → goodGap i=true := batchCheck_ok _ 257728 64 (by decide +kernel)
theorem PredecessorsAt257792 : ∀ i, 257792 ≤ i → i < 257856 → goodGap i=true := batchCheck_ok _ 257792 64 (by decide +kernel)
theorem PredecessorsAt257856 : ∀ i, 257856 ≤ i → i < 257920 → goodGap i=true := batchCheck_ok _ 257856 64 (by decide +kernel)
theorem PredecessorsAt257920 : ∀ i, 257920 ≤ i → i < 257984 → goodGap i=true := batchCheck_ok _ 257920 64 (by decide +kernel)
theorem PredecessorsAt257984 : ∀ i, 257984 ≤ i → i < 258048 → goodGap i=true := batchCheck_ok _ 257984 64 (by decide +kernel)
theorem PredecessorsAt256000To256128 : ∀ i, 256000 ≤ i → i < 256128 → goodGap i=true := check_join PredecessorsAt256000 PredecessorsAt256064
theorem PredecessorsAt256128To256256 : ∀ i, 256128 ≤ i → i < 256256 → goodGap i=true := check_join PredecessorsAt256128 PredecessorsAt256192
theorem PredecessorsAt256000To256256 : ∀ i, 256000 ≤ i → i < 256256 → goodGap i=true := check_join PredecessorsAt256000To256128 PredecessorsAt256128To256256
theorem PredecessorsAt256256To256384 : ∀ i, 256256 ≤ i → i < 256384 → goodGap i=true := check_join PredecessorsAt256256 PredecessorsAt256320
theorem PredecessorsAt256384To256512 : ∀ i, 256384 ≤ i → i < 256512 → goodGap i=true := check_join PredecessorsAt256384 PredecessorsAt256448
theorem PredecessorsAt256256To256512 : ∀ i, 256256 ≤ i → i < 256512 → goodGap i=true := check_join PredecessorsAt256256To256384 PredecessorsAt256384To256512
theorem PredecessorsAt256000To256512 : ∀ i, 256000 ≤ i → i < 256512 → goodGap i=true := check_join PredecessorsAt256000To256256 PredecessorsAt256256To256512
theorem PredecessorsAt256512To256640 : ∀ i, 256512 ≤ i → i < 256640 → goodGap i=true := check_join PredecessorsAt256512 PredecessorsAt256576
theorem PredecessorsAt256640To256768 : ∀ i, 256640 ≤ i → i < 256768 → goodGap i=true := check_join PredecessorsAt256640 PredecessorsAt256704
theorem PredecessorsAt256512To256768 : ∀ i, 256512 ≤ i → i < 256768 → goodGap i=true := check_join PredecessorsAt256512To256640 PredecessorsAt256640To256768
theorem PredecessorsAt256768To256896 : ∀ i, 256768 ≤ i → i < 256896 → goodGap i=true := check_join PredecessorsAt256768 PredecessorsAt256832
theorem PredecessorsAt256896To257024 : ∀ i, 256896 ≤ i → i < 257024 → goodGap i=true := check_join PredecessorsAt256896 PredecessorsAt256960
theorem PredecessorsAt256768To257024 : ∀ i, 256768 ≤ i → i < 257024 → goodGap i=true := check_join PredecessorsAt256768To256896 PredecessorsAt256896To257024
theorem PredecessorsAt256512To257024 : ∀ i, 256512 ≤ i → i < 257024 → goodGap i=true := check_join PredecessorsAt256512To256768 PredecessorsAt256768To257024
theorem PredecessorsAt256000To257024 : ∀ i, 256000 ≤ i → i < 257024 → goodGap i=true := check_join PredecessorsAt256000To256512 PredecessorsAt256512To257024
theorem PredecessorsAt257024To257152 : ∀ i, 257024 ≤ i → i < 257152 → goodGap i=true := check_join PredecessorsAt257024 PredecessorsAt257088
theorem PredecessorsAt257152To257280 : ∀ i, 257152 ≤ i → i < 257280 → goodGap i=true := check_join PredecessorsAt257152 PredecessorsAt257216
theorem PredecessorsAt257024To257280 : ∀ i, 257024 ≤ i → i < 257280 → goodGap i=true := check_join PredecessorsAt257024To257152 PredecessorsAt257152To257280
theorem PredecessorsAt257280To257408 : ∀ i, 257280 ≤ i → i < 257408 → goodGap i=true := check_join PredecessorsAt257280 PredecessorsAt257344
theorem PredecessorsAt257408To257536 : ∀ i, 257408 ≤ i → i < 257536 → goodGap i=true := check_join PredecessorsAt257408 PredecessorsAt257472
theorem PredecessorsAt257280To257536 : ∀ i, 257280 ≤ i → i < 257536 → goodGap i=true := check_join PredecessorsAt257280To257408 PredecessorsAt257408To257536
theorem PredecessorsAt257024To257536 : ∀ i, 257024 ≤ i → i < 257536 → goodGap i=true := check_join PredecessorsAt257024To257280 PredecessorsAt257280To257536
theorem PredecessorsAt257536To257664 : ∀ i, 257536 ≤ i → i < 257664 → goodGap i=true := check_join PredecessorsAt257536 PredecessorsAt257600
theorem PredecessorsAt257664To257792 : ∀ i, 257664 ≤ i → i < 257792 → goodGap i=true := check_join PredecessorsAt257664 PredecessorsAt257728
theorem PredecessorsAt257536To257792 : ∀ i, 257536 ≤ i → i < 257792 → goodGap i=true := check_join PredecessorsAt257536To257664 PredecessorsAt257664To257792
theorem PredecessorsAt257792To257920 : ∀ i, 257792 ≤ i → i < 257920 → goodGap i=true := check_join PredecessorsAt257792 PredecessorsAt257856
theorem PredecessorsAt257920To258048 : ∀ i, 257920 ≤ i → i < 258048 → goodGap i=true := check_join PredecessorsAt257920 PredecessorsAt257984
theorem PredecessorsAt257792To258048 : ∀ i, 257792 ≤ i → i < 258048 → goodGap i=true := check_join PredecessorsAt257792To257920 PredecessorsAt257920To258048
theorem PredecessorsAt257536To258048 : ∀ i, 257536 ≤ i → i < 258048 → goodGap i=true := check_join PredecessorsAt257536To257792 PredecessorsAt257792To258048
theorem PredecessorsAt257024To258048 : ∀ i, 257024 ≤ i → i < 258048 → goodGap i=true := check_join PredecessorsAt257024To257536 PredecessorsAt257536To258048
theorem PredecessorsAt256000To258048 : ∀ i, 256000 ≤ i → i < 258048 → goodGap i=true := check_join PredecessorsAt256000To257024 PredecessorsAt257024To258048
end FiroozCount.BaseLookups15
