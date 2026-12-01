import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt102400 : ∀ i, 102400 ≤ i → i < 102464 → goodGap i=true := batchCheck_ok _ 102400 64 (by decide +kernel)
theorem PredecessorsAt102464 : ∀ i, 102464 ≤ i → i < 102528 → goodGap i=true := batchCheck_ok _ 102464 64 (by decide +kernel)
theorem PredecessorsAt102528 : ∀ i, 102528 ≤ i → i < 102592 → goodGap i=true := batchCheck_ok _ 102528 64 (by decide +kernel)
theorem PredecessorsAt102592 : ∀ i, 102592 ≤ i → i < 102656 → goodGap i=true := batchCheck_ok _ 102592 64 (by decide +kernel)
theorem PredecessorsAt102656 : ∀ i, 102656 ≤ i → i < 102720 → goodGap i=true := batchCheck_ok _ 102656 64 (by decide +kernel)
theorem PredecessorsAt102720 : ∀ i, 102720 ≤ i → i < 102784 → goodGap i=true := batchCheck_ok _ 102720 64 (by decide +kernel)
theorem PredecessorsAt102784 : ∀ i, 102784 ≤ i → i < 102848 → goodGap i=true := batchCheck_ok _ 102784 64 (by decide +kernel)
theorem PredecessorsAt102848 : ∀ i, 102848 ≤ i → i < 102912 → goodGap i=true := batchCheck_ok _ 102848 64 (by decide +kernel)
theorem PredecessorsAt102912 : ∀ i, 102912 ≤ i → i < 102976 → goodGap i=true := batchCheck_ok _ 102912 64 (by decide +kernel)
theorem PredecessorsAt102976 : ∀ i, 102976 ≤ i → i < 103040 → goodGap i=true := batchCheck_ok _ 102976 64 (by decide +kernel)
theorem PredecessorsAt103040 : ∀ i, 103040 ≤ i → i < 103104 → goodGap i=true := batchCheck_ok _ 103040 64 (by decide +kernel)
theorem PredecessorsAt103104 : ∀ i, 103104 ≤ i → i < 103168 → goodGap i=true := batchCheck_ok _ 103104 64 (by decide +kernel)
theorem PredecessorsAt103168 : ∀ i, 103168 ≤ i → i < 103232 → goodGap i=true := batchCheck_ok _ 103168 64 (by decide +kernel)
theorem PredecessorsAt103232 : ∀ i, 103232 ≤ i → i < 103296 → goodGap i=true := batchCheck_ok _ 103232 64 (by decide +kernel)
theorem PredecessorsAt103296 : ∀ i, 103296 ≤ i → i < 103360 → goodGap i=true := batchCheck_ok _ 103296 64 (by decide +kernel)
theorem PredecessorsAt103360 : ∀ i, 103360 ≤ i → i < 103424 → goodGap i=true := batchCheck_ok _ 103360 64 (by decide +kernel)
theorem PredecessorsAt103424 : ∀ i, 103424 ≤ i → i < 103488 → goodGap i=true := batchCheck_ok _ 103424 64 (by decide +kernel)
theorem PredecessorsAt103488 : ∀ i, 103488 ≤ i → i < 103552 → goodGap i=true := batchCheck_ok _ 103488 64 (by decide +kernel)
theorem PredecessorsAt103552 : ∀ i, 103552 ≤ i → i < 103616 → goodGap i=true := batchCheck_ok _ 103552 64 (by decide +kernel)
theorem PredecessorsAt103616 : ∀ i, 103616 ≤ i → i < 103680 → goodGap i=true := batchCheck_ok _ 103616 64 (by decide +kernel)
theorem PredecessorsAt103680 : ∀ i, 103680 ≤ i → i < 103744 → goodGap i=true := batchCheck_ok _ 103680 64 (by decide +kernel)
theorem PredecessorsAt103744 : ∀ i, 103744 ≤ i → i < 103808 → goodGap i=true := batchCheck_ok _ 103744 64 (by decide +kernel)
theorem PredecessorsAt103808 : ∀ i, 103808 ≤ i → i < 103872 → goodGap i=true := batchCheck_ok _ 103808 64 (by decide +kernel)
theorem PredecessorsAt103872 : ∀ i, 103872 ≤ i → i < 103936 → goodGap i=true := batchCheck_ok _ 103872 64 (by decide +kernel)
theorem PredecessorsAt103936 : ∀ i, 103936 ≤ i → i < 104000 → goodGap i=true := batchCheck_ok _ 103936 64 (by decide +kernel)
theorem PredecessorsAt104000 : ∀ i, 104000 ≤ i → i < 104064 → goodGap i=true := batchCheck_ok _ 104000 64 (by decide +kernel)
theorem PredecessorsAt104064 : ∀ i, 104064 ≤ i → i < 104128 → goodGap i=true := batchCheck_ok _ 104064 64 (by decide +kernel)
theorem PredecessorsAt104128 : ∀ i, 104128 ≤ i → i < 104192 → goodGap i=true := batchCheck_ok _ 104128 64 (by decide +kernel)
theorem PredecessorsAt104192 : ∀ i, 104192 ≤ i → i < 104256 → goodGap i=true := batchCheck_ok _ 104192 64 (by decide +kernel)
theorem PredecessorsAt104256 : ∀ i, 104256 ≤ i → i < 104320 → goodGap i=true := batchCheck_ok _ 104256 64 (by decide +kernel)
theorem PredecessorsAt104320 : ∀ i, 104320 ≤ i → i < 104384 → goodGap i=true := batchCheck_ok _ 104320 64 (by decide +kernel)
theorem PredecessorsAt104384 : ∀ i, 104384 ≤ i → i < 104448 → goodGap i=true := batchCheck_ok _ 104384 64 (by decide +kernel)
theorem PredecessorsAt102400To102528 : ∀ i, 102400 ≤ i → i < 102528 → goodGap i=true := check_join PredecessorsAt102400 PredecessorsAt102464
theorem PredecessorsAt102528To102656 : ∀ i, 102528 ≤ i → i < 102656 → goodGap i=true := check_join PredecessorsAt102528 PredecessorsAt102592
theorem PredecessorsAt102400To102656 : ∀ i, 102400 ≤ i → i < 102656 → goodGap i=true := check_join PredecessorsAt102400To102528 PredecessorsAt102528To102656
theorem PredecessorsAt102656To102784 : ∀ i, 102656 ≤ i → i < 102784 → goodGap i=true := check_join PredecessorsAt102656 PredecessorsAt102720
theorem PredecessorsAt102784To102912 : ∀ i, 102784 ≤ i → i < 102912 → goodGap i=true := check_join PredecessorsAt102784 PredecessorsAt102848
theorem PredecessorsAt102656To102912 : ∀ i, 102656 ≤ i → i < 102912 → goodGap i=true := check_join PredecessorsAt102656To102784 PredecessorsAt102784To102912
theorem PredecessorsAt102400To102912 : ∀ i, 102400 ≤ i → i < 102912 → goodGap i=true := check_join PredecessorsAt102400To102656 PredecessorsAt102656To102912
theorem PredecessorsAt102912To103040 : ∀ i, 102912 ≤ i → i < 103040 → goodGap i=true := check_join PredecessorsAt102912 PredecessorsAt102976
theorem PredecessorsAt103040To103168 : ∀ i, 103040 ≤ i → i < 103168 → goodGap i=true := check_join PredecessorsAt103040 PredecessorsAt103104
theorem PredecessorsAt102912To103168 : ∀ i, 102912 ≤ i → i < 103168 → goodGap i=true := check_join PredecessorsAt102912To103040 PredecessorsAt103040To103168
theorem PredecessorsAt103168To103296 : ∀ i, 103168 ≤ i → i < 103296 → goodGap i=true := check_join PredecessorsAt103168 PredecessorsAt103232
theorem PredecessorsAt103296To103424 : ∀ i, 103296 ≤ i → i < 103424 → goodGap i=true := check_join PredecessorsAt103296 PredecessorsAt103360
theorem PredecessorsAt103168To103424 : ∀ i, 103168 ≤ i → i < 103424 → goodGap i=true := check_join PredecessorsAt103168To103296 PredecessorsAt103296To103424
theorem PredecessorsAt102912To103424 : ∀ i, 102912 ≤ i → i < 103424 → goodGap i=true := check_join PredecessorsAt102912To103168 PredecessorsAt103168To103424
theorem PredecessorsAt102400To103424 : ∀ i, 102400 ≤ i → i < 103424 → goodGap i=true := check_join PredecessorsAt102400To102912 PredecessorsAt102912To103424
theorem PredecessorsAt103424To103552 : ∀ i, 103424 ≤ i → i < 103552 → goodGap i=true := check_join PredecessorsAt103424 PredecessorsAt103488
theorem PredecessorsAt103552To103680 : ∀ i, 103552 ≤ i → i < 103680 → goodGap i=true := check_join PredecessorsAt103552 PredecessorsAt103616
theorem PredecessorsAt103424To103680 : ∀ i, 103424 ≤ i → i < 103680 → goodGap i=true := check_join PredecessorsAt103424To103552 PredecessorsAt103552To103680
theorem PredecessorsAt103680To103808 : ∀ i, 103680 ≤ i → i < 103808 → goodGap i=true := check_join PredecessorsAt103680 PredecessorsAt103744
theorem PredecessorsAt103808To103936 : ∀ i, 103808 ≤ i → i < 103936 → goodGap i=true := check_join PredecessorsAt103808 PredecessorsAt103872
theorem PredecessorsAt103680To103936 : ∀ i, 103680 ≤ i → i < 103936 → goodGap i=true := check_join PredecessorsAt103680To103808 PredecessorsAt103808To103936
theorem PredecessorsAt103424To103936 : ∀ i, 103424 ≤ i → i < 103936 → goodGap i=true := check_join PredecessorsAt103424To103680 PredecessorsAt103680To103936
theorem PredecessorsAt103936To104064 : ∀ i, 103936 ≤ i → i < 104064 → goodGap i=true := check_join PredecessorsAt103936 PredecessorsAt104000
theorem PredecessorsAt104064To104192 : ∀ i, 104064 ≤ i → i < 104192 → goodGap i=true := check_join PredecessorsAt104064 PredecessorsAt104128
theorem PredecessorsAt103936To104192 : ∀ i, 103936 ≤ i → i < 104192 → goodGap i=true := check_join PredecessorsAt103936To104064 PredecessorsAt104064To104192
theorem PredecessorsAt104192To104320 : ∀ i, 104192 ≤ i → i < 104320 → goodGap i=true := check_join PredecessorsAt104192 PredecessorsAt104256
theorem PredecessorsAt104320To104448 : ∀ i, 104320 ≤ i → i < 104448 → goodGap i=true := check_join PredecessorsAt104320 PredecessorsAt104384
theorem PredecessorsAt104192To104448 : ∀ i, 104192 ≤ i → i < 104448 → goodGap i=true := check_join PredecessorsAt104192To104320 PredecessorsAt104320To104448
theorem PredecessorsAt103936To104448 : ∀ i, 103936 ≤ i → i < 104448 → goodGap i=true := check_join PredecessorsAt103936To104192 PredecessorsAt104192To104448
theorem PredecessorsAt103424To104448 : ∀ i, 103424 ≤ i → i < 104448 → goodGap i=true := check_join PredecessorsAt103424To103936 PredecessorsAt103936To104448
theorem PredecessorsAt102400To104448 : ∀ i, 102400 ≤ i → i < 104448 → goodGap i=true := check_join PredecessorsAt102400To103424 PredecessorsAt103424To104448
end FiroozCount.BaseLookups15
