import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt215040 : ∀ i, 215040 ≤ i → i < 215104 → goodGap i=true := batchCheck_ok _ 215040 64 (by decide +kernel)
theorem PredecessorsAt215104 : ∀ i, 215104 ≤ i → i < 215168 → goodGap i=true := batchCheck_ok _ 215104 64 (by decide +kernel)
theorem PredecessorsAt215168 : ∀ i, 215168 ≤ i → i < 215232 → goodGap i=true := batchCheck_ok _ 215168 64 (by decide +kernel)
theorem PredecessorsAt215232 : ∀ i, 215232 ≤ i → i < 215296 → goodGap i=true := batchCheck_ok _ 215232 64 (by decide +kernel)
theorem PredecessorsAt215296 : ∀ i, 215296 ≤ i → i < 215360 → goodGap i=true := batchCheck_ok _ 215296 64 (by decide +kernel)
theorem PredecessorsAt215360 : ∀ i, 215360 ≤ i → i < 215424 → goodGap i=true := batchCheck_ok _ 215360 64 (by decide +kernel)
theorem PredecessorsAt215424 : ∀ i, 215424 ≤ i → i < 215488 → goodGap i=true := batchCheck_ok _ 215424 64 (by decide +kernel)
theorem PredecessorsAt215488 : ∀ i, 215488 ≤ i → i < 215552 → goodGap i=true := batchCheck_ok _ 215488 64 (by decide +kernel)
theorem PredecessorsAt215552 : ∀ i, 215552 ≤ i → i < 215616 → goodGap i=true := batchCheck_ok _ 215552 64 (by decide +kernel)
theorem PredecessorsAt215616 : ∀ i, 215616 ≤ i → i < 215680 → goodGap i=true := batchCheck_ok _ 215616 64 (by decide +kernel)
theorem PredecessorsAt215680 : ∀ i, 215680 ≤ i → i < 215744 → goodGap i=true := batchCheck_ok _ 215680 64 (by decide +kernel)
theorem PredecessorsAt215744 : ∀ i, 215744 ≤ i → i < 215808 → goodGap i=true := batchCheck_ok _ 215744 64 (by decide +kernel)
theorem PredecessorsAt215808 : ∀ i, 215808 ≤ i → i < 215872 → goodGap i=true := batchCheck_ok _ 215808 64 (by decide +kernel)
theorem PredecessorsAt215872 : ∀ i, 215872 ≤ i → i < 215936 → goodGap i=true := batchCheck_ok _ 215872 64 (by decide +kernel)
theorem PredecessorsAt215936 : ∀ i, 215936 ≤ i → i < 216000 → goodGap i=true := batchCheck_ok _ 215936 64 (by decide +kernel)
theorem PredecessorsAt216000 : ∀ i, 216000 ≤ i → i < 216064 → goodGap i=true := batchCheck_ok _ 216000 64 (by decide +kernel)
theorem PredecessorsAt216064 : ∀ i, 216064 ≤ i → i < 216128 → goodGap i=true := batchCheck_ok _ 216064 64 (by decide +kernel)
theorem PredecessorsAt216128 : ∀ i, 216128 ≤ i → i < 216192 → goodGap i=true := batchCheck_ok _ 216128 64 (by decide +kernel)
theorem PredecessorsAt216192 : ∀ i, 216192 ≤ i → i < 216256 → goodGap i=true := batchCheck_ok _ 216192 64 (by decide +kernel)
theorem PredecessorsAt216256 : ∀ i, 216256 ≤ i → i < 216320 → goodGap i=true := batchCheck_ok _ 216256 64 (by decide +kernel)
theorem PredecessorsAt216320 : ∀ i, 216320 ≤ i → i < 216384 → goodGap i=true := batchCheck_ok _ 216320 64 (by decide +kernel)
theorem PredecessorsAt216384 : ∀ i, 216384 ≤ i → i < 216448 → goodGap i=true := batchCheck_ok _ 216384 64 (by decide +kernel)
theorem PredecessorsAt216448 : ∀ i, 216448 ≤ i → i < 216512 → goodGap i=true := batchCheck_ok _ 216448 64 (by decide +kernel)
theorem PredecessorsAt216512 : ∀ i, 216512 ≤ i → i < 216576 → goodGap i=true := batchCheck_ok _ 216512 64 (by decide +kernel)
theorem PredecessorsAt216576 : ∀ i, 216576 ≤ i → i < 216640 → goodGap i=true := batchCheck_ok _ 216576 64 (by decide +kernel)
theorem PredecessorsAt216640 : ∀ i, 216640 ≤ i → i < 216704 → goodGap i=true := batchCheck_ok _ 216640 64 (by decide +kernel)
theorem PredecessorsAt216704 : ∀ i, 216704 ≤ i → i < 216768 → goodGap i=true := batchCheck_ok _ 216704 64 (by decide +kernel)
theorem PredecessorsAt216768 : ∀ i, 216768 ≤ i → i < 216832 → goodGap i=true := batchCheck_ok _ 216768 64 (by decide +kernel)
theorem PredecessorsAt216832 : ∀ i, 216832 ≤ i → i < 216896 → goodGap i=true := batchCheck_ok _ 216832 64 (by decide +kernel)
theorem PredecessorsAt216896 : ∀ i, 216896 ≤ i → i < 216960 → goodGap i=true := batchCheck_ok _ 216896 64 (by decide +kernel)
theorem PredecessorsAt216960 : ∀ i, 216960 ≤ i → i < 217024 → goodGap i=true := batchCheck_ok _ 216960 64 (by decide +kernel)
theorem PredecessorsAt217024 : ∀ i, 217024 ≤ i → i < 217088 → goodGap i=true := batchCheck_ok _ 217024 64 (by decide +kernel)
theorem PredecessorsAt215040To215168 : ∀ i, 215040 ≤ i → i < 215168 → goodGap i=true := check_join PredecessorsAt215040 PredecessorsAt215104
theorem PredecessorsAt215168To215296 : ∀ i, 215168 ≤ i → i < 215296 → goodGap i=true := check_join PredecessorsAt215168 PredecessorsAt215232
theorem PredecessorsAt215040To215296 : ∀ i, 215040 ≤ i → i < 215296 → goodGap i=true := check_join PredecessorsAt215040To215168 PredecessorsAt215168To215296
theorem PredecessorsAt215296To215424 : ∀ i, 215296 ≤ i → i < 215424 → goodGap i=true := check_join PredecessorsAt215296 PredecessorsAt215360
theorem PredecessorsAt215424To215552 : ∀ i, 215424 ≤ i → i < 215552 → goodGap i=true := check_join PredecessorsAt215424 PredecessorsAt215488
theorem PredecessorsAt215296To215552 : ∀ i, 215296 ≤ i → i < 215552 → goodGap i=true := check_join PredecessorsAt215296To215424 PredecessorsAt215424To215552
theorem PredecessorsAt215040To215552 : ∀ i, 215040 ≤ i → i < 215552 → goodGap i=true := check_join PredecessorsAt215040To215296 PredecessorsAt215296To215552
theorem PredecessorsAt215552To215680 : ∀ i, 215552 ≤ i → i < 215680 → goodGap i=true := check_join PredecessorsAt215552 PredecessorsAt215616
theorem PredecessorsAt215680To215808 : ∀ i, 215680 ≤ i → i < 215808 → goodGap i=true := check_join PredecessorsAt215680 PredecessorsAt215744
theorem PredecessorsAt215552To215808 : ∀ i, 215552 ≤ i → i < 215808 → goodGap i=true := check_join PredecessorsAt215552To215680 PredecessorsAt215680To215808
theorem PredecessorsAt215808To215936 : ∀ i, 215808 ≤ i → i < 215936 → goodGap i=true := check_join PredecessorsAt215808 PredecessorsAt215872
theorem PredecessorsAt215936To216064 : ∀ i, 215936 ≤ i → i < 216064 → goodGap i=true := check_join PredecessorsAt215936 PredecessorsAt216000
theorem PredecessorsAt215808To216064 : ∀ i, 215808 ≤ i → i < 216064 → goodGap i=true := check_join PredecessorsAt215808To215936 PredecessorsAt215936To216064
theorem PredecessorsAt215552To216064 : ∀ i, 215552 ≤ i → i < 216064 → goodGap i=true := check_join PredecessorsAt215552To215808 PredecessorsAt215808To216064
theorem PredecessorsAt215040To216064 : ∀ i, 215040 ≤ i → i < 216064 → goodGap i=true := check_join PredecessorsAt215040To215552 PredecessorsAt215552To216064
theorem PredecessorsAt216064To216192 : ∀ i, 216064 ≤ i → i < 216192 → goodGap i=true := check_join PredecessorsAt216064 PredecessorsAt216128
theorem PredecessorsAt216192To216320 : ∀ i, 216192 ≤ i → i < 216320 → goodGap i=true := check_join PredecessorsAt216192 PredecessorsAt216256
theorem PredecessorsAt216064To216320 : ∀ i, 216064 ≤ i → i < 216320 → goodGap i=true := check_join PredecessorsAt216064To216192 PredecessorsAt216192To216320
theorem PredecessorsAt216320To216448 : ∀ i, 216320 ≤ i → i < 216448 → goodGap i=true := check_join PredecessorsAt216320 PredecessorsAt216384
theorem PredecessorsAt216448To216576 : ∀ i, 216448 ≤ i → i < 216576 → goodGap i=true := check_join PredecessorsAt216448 PredecessorsAt216512
theorem PredecessorsAt216320To216576 : ∀ i, 216320 ≤ i → i < 216576 → goodGap i=true := check_join PredecessorsAt216320To216448 PredecessorsAt216448To216576
theorem PredecessorsAt216064To216576 : ∀ i, 216064 ≤ i → i < 216576 → goodGap i=true := check_join PredecessorsAt216064To216320 PredecessorsAt216320To216576
theorem PredecessorsAt216576To216704 : ∀ i, 216576 ≤ i → i < 216704 → goodGap i=true := check_join PredecessorsAt216576 PredecessorsAt216640
theorem PredecessorsAt216704To216832 : ∀ i, 216704 ≤ i → i < 216832 → goodGap i=true := check_join PredecessorsAt216704 PredecessorsAt216768
theorem PredecessorsAt216576To216832 : ∀ i, 216576 ≤ i → i < 216832 → goodGap i=true := check_join PredecessorsAt216576To216704 PredecessorsAt216704To216832
theorem PredecessorsAt216832To216960 : ∀ i, 216832 ≤ i → i < 216960 → goodGap i=true := check_join PredecessorsAt216832 PredecessorsAt216896
theorem PredecessorsAt216960To217088 : ∀ i, 216960 ≤ i → i < 217088 → goodGap i=true := check_join PredecessorsAt216960 PredecessorsAt217024
theorem PredecessorsAt216832To217088 : ∀ i, 216832 ≤ i → i < 217088 → goodGap i=true := check_join PredecessorsAt216832To216960 PredecessorsAt216960To217088
theorem PredecessorsAt216576To217088 : ∀ i, 216576 ≤ i → i < 217088 → goodGap i=true := check_join PredecessorsAt216576To216832 PredecessorsAt216832To217088
theorem PredecessorsAt216064To217088 : ∀ i, 216064 ≤ i → i < 217088 → goodGap i=true := check_join PredecessorsAt216064To216576 PredecessorsAt216576To217088
theorem PredecessorsAt215040To217088 : ∀ i, 215040 ≤ i → i < 217088 → goodGap i=true := check_join PredecessorsAt215040To216064 PredecessorsAt216064To217088
end FiroozCount.BaseLookups15
