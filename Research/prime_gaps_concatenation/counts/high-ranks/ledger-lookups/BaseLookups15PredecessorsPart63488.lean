import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt63488 : ∀ i, 63488 ≤ i → i < 63552 → goodGap i=true := batchCheck_ok _ 63488 64 (by decide +kernel)
theorem PredecessorsAt63552 : ∀ i, 63552 ≤ i → i < 63616 → goodGap i=true := batchCheck_ok _ 63552 64 (by decide +kernel)
theorem PredecessorsAt63616 : ∀ i, 63616 ≤ i → i < 63680 → goodGap i=true := batchCheck_ok _ 63616 64 (by decide +kernel)
theorem PredecessorsAt63680 : ∀ i, 63680 ≤ i → i < 63744 → goodGap i=true := batchCheck_ok _ 63680 64 (by decide +kernel)
theorem PredecessorsAt63744 : ∀ i, 63744 ≤ i → i < 63808 → goodGap i=true := batchCheck_ok _ 63744 64 (by decide +kernel)
theorem PredecessorsAt63808 : ∀ i, 63808 ≤ i → i < 63872 → goodGap i=true := batchCheck_ok _ 63808 64 (by decide +kernel)
theorem PredecessorsAt63872 : ∀ i, 63872 ≤ i → i < 63936 → goodGap i=true := batchCheck_ok _ 63872 64 (by decide +kernel)
theorem PredecessorsAt63936 : ∀ i, 63936 ≤ i → i < 64000 → goodGap i=true := batchCheck_ok _ 63936 64 (by decide +kernel)
theorem PredecessorsAt64000 : ∀ i, 64000 ≤ i → i < 64064 → goodGap i=true := batchCheck_ok _ 64000 64 (by decide +kernel)
theorem PredecessorsAt64064 : ∀ i, 64064 ≤ i → i < 64128 → goodGap i=true := batchCheck_ok _ 64064 64 (by decide +kernel)
theorem PredecessorsAt64128 : ∀ i, 64128 ≤ i → i < 64192 → goodGap i=true := batchCheck_ok _ 64128 64 (by decide +kernel)
theorem PredecessorsAt64192 : ∀ i, 64192 ≤ i → i < 64256 → goodGap i=true := batchCheck_ok _ 64192 64 (by decide +kernel)
theorem PredecessorsAt64256 : ∀ i, 64256 ≤ i → i < 64320 → goodGap i=true := batchCheck_ok _ 64256 64 (by decide +kernel)
theorem PredecessorsAt64320 : ∀ i, 64320 ≤ i → i < 64384 → goodGap i=true := batchCheck_ok _ 64320 64 (by decide +kernel)
theorem PredecessorsAt64384 : ∀ i, 64384 ≤ i → i < 64448 → goodGap i=true := batchCheck_ok _ 64384 64 (by decide +kernel)
theorem PredecessorsAt64448 : ∀ i, 64448 ≤ i → i < 64512 → goodGap i=true := batchCheck_ok _ 64448 64 (by decide +kernel)
theorem PredecessorsAt64512 : ∀ i, 64512 ≤ i → i < 64576 → goodGap i=true := batchCheck_ok _ 64512 64 (by decide +kernel)
theorem PredecessorsAt64576 : ∀ i, 64576 ≤ i → i < 64640 → goodGap i=true := batchCheck_ok _ 64576 64 (by decide +kernel)
theorem PredecessorsAt64640 : ∀ i, 64640 ≤ i → i < 64704 → goodGap i=true := batchCheck_ok _ 64640 64 (by decide +kernel)
theorem PredecessorsAt64704 : ∀ i, 64704 ≤ i → i < 64768 → goodGap i=true := batchCheck_ok _ 64704 64 (by decide +kernel)
theorem PredecessorsAt64768 : ∀ i, 64768 ≤ i → i < 64832 → goodGap i=true := batchCheck_ok _ 64768 64 (by decide +kernel)
theorem PredecessorsAt64832 : ∀ i, 64832 ≤ i → i < 64896 → goodGap i=true := batchCheck_ok _ 64832 64 (by decide +kernel)
theorem PredecessorsAt64896 : ∀ i, 64896 ≤ i → i < 64960 → goodGap i=true := batchCheck_ok _ 64896 64 (by decide +kernel)
theorem PredecessorsAt64960 : ∀ i, 64960 ≤ i → i < 65024 → goodGap i=true := batchCheck_ok _ 64960 64 (by decide +kernel)
theorem PredecessorsAt65024 : ∀ i, 65024 ≤ i → i < 65088 → goodGap i=true := batchCheck_ok _ 65024 64 (by decide +kernel)
theorem PredecessorsAt65088 : ∀ i, 65088 ≤ i → i < 65152 → goodGap i=true := batchCheck_ok _ 65088 64 (by decide +kernel)
theorem PredecessorsAt65152 : ∀ i, 65152 ≤ i → i < 65216 → goodGap i=true := batchCheck_ok _ 65152 64 (by decide +kernel)
theorem PredecessorsAt65216 : ∀ i, 65216 ≤ i → i < 65280 → goodGap i=true := batchCheck_ok _ 65216 64 (by decide +kernel)
theorem PredecessorsAt65280 : ∀ i, 65280 ≤ i → i < 65344 → goodGap i=true := batchCheck_ok _ 65280 64 (by decide +kernel)
theorem PredecessorsAt65344 : ∀ i, 65344 ≤ i → i < 65408 → goodGap i=true := batchCheck_ok _ 65344 64 (by decide +kernel)
theorem PredecessorsAt65408 : ∀ i, 65408 ≤ i → i < 65472 → goodGap i=true := batchCheck_ok _ 65408 64 (by decide +kernel)
theorem PredecessorsAt65472 : ∀ i, 65472 ≤ i → i < 65536 → goodGap i=true := batchCheck_ok _ 65472 64 (by decide +kernel)
theorem PredecessorsAt63488To63616 : ∀ i, 63488 ≤ i → i < 63616 → goodGap i=true := check_join PredecessorsAt63488 PredecessorsAt63552
theorem PredecessorsAt63616To63744 : ∀ i, 63616 ≤ i → i < 63744 → goodGap i=true := check_join PredecessorsAt63616 PredecessorsAt63680
theorem PredecessorsAt63488To63744 : ∀ i, 63488 ≤ i → i < 63744 → goodGap i=true := check_join PredecessorsAt63488To63616 PredecessorsAt63616To63744
theorem PredecessorsAt63744To63872 : ∀ i, 63744 ≤ i → i < 63872 → goodGap i=true := check_join PredecessorsAt63744 PredecessorsAt63808
theorem PredecessorsAt63872To64000 : ∀ i, 63872 ≤ i → i < 64000 → goodGap i=true := check_join PredecessorsAt63872 PredecessorsAt63936
theorem PredecessorsAt63744To64000 : ∀ i, 63744 ≤ i → i < 64000 → goodGap i=true := check_join PredecessorsAt63744To63872 PredecessorsAt63872To64000
theorem PredecessorsAt63488To64000 : ∀ i, 63488 ≤ i → i < 64000 → goodGap i=true := check_join PredecessorsAt63488To63744 PredecessorsAt63744To64000
theorem PredecessorsAt64000To64128 : ∀ i, 64000 ≤ i → i < 64128 → goodGap i=true := check_join PredecessorsAt64000 PredecessorsAt64064
theorem PredecessorsAt64128To64256 : ∀ i, 64128 ≤ i → i < 64256 → goodGap i=true := check_join PredecessorsAt64128 PredecessorsAt64192
theorem PredecessorsAt64000To64256 : ∀ i, 64000 ≤ i → i < 64256 → goodGap i=true := check_join PredecessorsAt64000To64128 PredecessorsAt64128To64256
theorem PredecessorsAt64256To64384 : ∀ i, 64256 ≤ i → i < 64384 → goodGap i=true := check_join PredecessorsAt64256 PredecessorsAt64320
theorem PredecessorsAt64384To64512 : ∀ i, 64384 ≤ i → i < 64512 → goodGap i=true := check_join PredecessorsAt64384 PredecessorsAt64448
theorem PredecessorsAt64256To64512 : ∀ i, 64256 ≤ i → i < 64512 → goodGap i=true := check_join PredecessorsAt64256To64384 PredecessorsAt64384To64512
theorem PredecessorsAt64000To64512 : ∀ i, 64000 ≤ i → i < 64512 → goodGap i=true := check_join PredecessorsAt64000To64256 PredecessorsAt64256To64512
theorem PredecessorsAt63488To64512 : ∀ i, 63488 ≤ i → i < 64512 → goodGap i=true := check_join PredecessorsAt63488To64000 PredecessorsAt64000To64512
theorem PredecessorsAt64512To64640 : ∀ i, 64512 ≤ i → i < 64640 → goodGap i=true := check_join PredecessorsAt64512 PredecessorsAt64576
theorem PredecessorsAt64640To64768 : ∀ i, 64640 ≤ i → i < 64768 → goodGap i=true := check_join PredecessorsAt64640 PredecessorsAt64704
theorem PredecessorsAt64512To64768 : ∀ i, 64512 ≤ i → i < 64768 → goodGap i=true := check_join PredecessorsAt64512To64640 PredecessorsAt64640To64768
theorem PredecessorsAt64768To64896 : ∀ i, 64768 ≤ i → i < 64896 → goodGap i=true := check_join PredecessorsAt64768 PredecessorsAt64832
theorem PredecessorsAt64896To65024 : ∀ i, 64896 ≤ i → i < 65024 → goodGap i=true := check_join PredecessorsAt64896 PredecessorsAt64960
theorem PredecessorsAt64768To65024 : ∀ i, 64768 ≤ i → i < 65024 → goodGap i=true := check_join PredecessorsAt64768To64896 PredecessorsAt64896To65024
theorem PredecessorsAt64512To65024 : ∀ i, 64512 ≤ i → i < 65024 → goodGap i=true := check_join PredecessorsAt64512To64768 PredecessorsAt64768To65024
theorem PredecessorsAt65024To65152 : ∀ i, 65024 ≤ i → i < 65152 → goodGap i=true := check_join PredecessorsAt65024 PredecessorsAt65088
theorem PredecessorsAt65152To65280 : ∀ i, 65152 ≤ i → i < 65280 → goodGap i=true := check_join PredecessorsAt65152 PredecessorsAt65216
theorem PredecessorsAt65024To65280 : ∀ i, 65024 ≤ i → i < 65280 → goodGap i=true := check_join PredecessorsAt65024To65152 PredecessorsAt65152To65280
theorem PredecessorsAt65280To65408 : ∀ i, 65280 ≤ i → i < 65408 → goodGap i=true := check_join PredecessorsAt65280 PredecessorsAt65344
theorem PredecessorsAt65408To65536 : ∀ i, 65408 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt65408 PredecessorsAt65472
theorem PredecessorsAt65280To65536 : ∀ i, 65280 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt65280To65408 PredecessorsAt65408To65536
theorem PredecessorsAt65024To65536 : ∀ i, 65024 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt65024To65280 PredecessorsAt65280To65536
theorem PredecessorsAt64512To65536 : ∀ i, 64512 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt64512To65024 PredecessorsAt65024To65536
theorem PredecessorsAt63488To65536 : ∀ i, 63488 ≤ i → i < 65536 → goodGap i=true := check_join PredecessorsAt63488To64512 PredecessorsAt64512To65536
end FiroozCount.BaseLookups15
