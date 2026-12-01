import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt6144 : ∀ i, 6144 ≤ i → i < 6208 → goodGap i=true := batchCheck_ok _ 6144 64 (by decide +kernel)
theorem PredecessorsAt6208 : ∀ i, 6208 ≤ i → i < 6272 → goodGap i=true := batchCheck_ok _ 6208 64 (by decide +kernel)
theorem PredecessorsAt6272 : ∀ i, 6272 ≤ i → i < 6336 → goodGap i=true := batchCheck_ok _ 6272 64 (by decide +kernel)
theorem PredecessorsAt6336 : ∀ i, 6336 ≤ i → i < 6400 → goodGap i=true := batchCheck_ok _ 6336 64 (by decide +kernel)
theorem PredecessorsAt6400 : ∀ i, 6400 ≤ i → i < 6464 → goodGap i=true := batchCheck_ok _ 6400 64 (by decide +kernel)
theorem PredecessorsAt6464 : ∀ i, 6464 ≤ i → i < 6528 → goodGap i=true := batchCheck_ok _ 6464 64 (by decide +kernel)
theorem PredecessorsAt6528 : ∀ i, 6528 ≤ i → i < 6592 → goodGap i=true := batchCheck_ok _ 6528 64 (by decide +kernel)
theorem PredecessorsAt6592 : ∀ i, 6592 ≤ i → i < 6656 → goodGap i=true := batchCheck_ok _ 6592 64 (by decide +kernel)
theorem PredecessorsAt6656 : ∀ i, 6656 ≤ i → i < 6720 → goodGap i=true := batchCheck_ok _ 6656 64 (by decide +kernel)
theorem PredecessorsAt6720 : ∀ i, 6720 ≤ i → i < 6784 → goodGap i=true := batchCheck_ok _ 6720 64 (by decide +kernel)
theorem PredecessorsAt6784 : ∀ i, 6784 ≤ i → i < 6848 → goodGap i=true := batchCheck_ok _ 6784 64 (by decide +kernel)
theorem PredecessorsAt6848 : ∀ i, 6848 ≤ i → i < 6912 → goodGap i=true := batchCheck_ok _ 6848 64 (by decide +kernel)
theorem PredecessorsAt6912 : ∀ i, 6912 ≤ i → i < 6976 → goodGap i=true := batchCheck_ok _ 6912 64 (by decide +kernel)
theorem PredecessorsAt6976 : ∀ i, 6976 ≤ i → i < 7040 → goodGap i=true := batchCheck_ok _ 6976 64 (by decide +kernel)
theorem PredecessorsAt7040 : ∀ i, 7040 ≤ i → i < 7104 → goodGap i=true := batchCheck_ok _ 7040 64 (by decide +kernel)
theorem PredecessorsAt7104 : ∀ i, 7104 ≤ i → i < 7168 → goodGap i=true := batchCheck_ok _ 7104 64 (by decide +kernel)
theorem PredecessorsAt7168 : ∀ i, 7168 ≤ i → i < 7232 → goodGap i=true := batchCheck_ok _ 7168 64 (by decide +kernel)
theorem PredecessorsAt7232 : ∀ i, 7232 ≤ i → i < 7296 → goodGap i=true := batchCheck_ok _ 7232 64 (by decide +kernel)
theorem PredecessorsAt7296 : ∀ i, 7296 ≤ i → i < 7360 → goodGap i=true := batchCheck_ok _ 7296 64 (by decide +kernel)
theorem PredecessorsAt7360 : ∀ i, 7360 ≤ i → i < 7424 → goodGap i=true := batchCheck_ok _ 7360 64 (by decide +kernel)
theorem PredecessorsAt7424 : ∀ i, 7424 ≤ i → i < 7488 → goodGap i=true := batchCheck_ok _ 7424 64 (by decide +kernel)
theorem PredecessorsAt7488 : ∀ i, 7488 ≤ i → i < 7552 → goodGap i=true := batchCheck_ok _ 7488 64 (by decide +kernel)
theorem PredecessorsAt7552 : ∀ i, 7552 ≤ i → i < 7616 → goodGap i=true := batchCheck_ok _ 7552 64 (by decide +kernel)
theorem PredecessorsAt7616 : ∀ i, 7616 ≤ i → i < 7680 → goodGap i=true := batchCheck_ok _ 7616 64 (by decide +kernel)
theorem PredecessorsAt7680 : ∀ i, 7680 ≤ i → i < 7744 → goodGap i=true := batchCheck_ok _ 7680 64 (by decide +kernel)
theorem PredecessorsAt7744 : ∀ i, 7744 ≤ i → i < 7808 → goodGap i=true := batchCheck_ok _ 7744 64 (by decide +kernel)
theorem PredecessorsAt7808 : ∀ i, 7808 ≤ i → i < 7872 → goodGap i=true := batchCheck_ok _ 7808 64 (by decide +kernel)
theorem PredecessorsAt7872 : ∀ i, 7872 ≤ i → i < 7936 → goodGap i=true := batchCheck_ok _ 7872 64 (by decide +kernel)
theorem PredecessorsAt7936 : ∀ i, 7936 ≤ i → i < 8000 → goodGap i=true := batchCheck_ok _ 7936 64 (by decide +kernel)
theorem PredecessorsAt8000 : ∀ i, 8000 ≤ i → i < 8064 → goodGap i=true := batchCheck_ok _ 8000 64 (by decide +kernel)
theorem PredecessorsAt8064 : ∀ i, 8064 ≤ i → i < 8128 → goodGap i=true := batchCheck_ok _ 8064 64 (by decide +kernel)
theorem PredecessorsAt8128 : ∀ i, 8128 ≤ i → i < 8192 → goodGap i=true := batchCheck_ok _ 8128 64 (by decide +kernel)
theorem PredecessorsAt6144To6272 : ∀ i, 6144 ≤ i → i < 6272 → goodGap i=true := check_join PredecessorsAt6144 PredecessorsAt6208
theorem PredecessorsAt6272To6400 : ∀ i, 6272 ≤ i → i < 6400 → goodGap i=true := check_join PredecessorsAt6272 PredecessorsAt6336
theorem PredecessorsAt6144To6400 : ∀ i, 6144 ≤ i → i < 6400 → goodGap i=true := check_join PredecessorsAt6144To6272 PredecessorsAt6272To6400
theorem PredecessorsAt6400To6528 : ∀ i, 6400 ≤ i → i < 6528 → goodGap i=true := check_join PredecessorsAt6400 PredecessorsAt6464
theorem PredecessorsAt6528To6656 : ∀ i, 6528 ≤ i → i < 6656 → goodGap i=true := check_join PredecessorsAt6528 PredecessorsAt6592
theorem PredecessorsAt6400To6656 : ∀ i, 6400 ≤ i → i < 6656 → goodGap i=true := check_join PredecessorsAt6400To6528 PredecessorsAt6528To6656
theorem PredecessorsAt6144To6656 : ∀ i, 6144 ≤ i → i < 6656 → goodGap i=true := check_join PredecessorsAt6144To6400 PredecessorsAt6400To6656
theorem PredecessorsAt6656To6784 : ∀ i, 6656 ≤ i → i < 6784 → goodGap i=true := check_join PredecessorsAt6656 PredecessorsAt6720
theorem PredecessorsAt6784To6912 : ∀ i, 6784 ≤ i → i < 6912 → goodGap i=true := check_join PredecessorsAt6784 PredecessorsAt6848
theorem PredecessorsAt6656To6912 : ∀ i, 6656 ≤ i → i < 6912 → goodGap i=true := check_join PredecessorsAt6656To6784 PredecessorsAt6784To6912
theorem PredecessorsAt6912To7040 : ∀ i, 6912 ≤ i → i < 7040 → goodGap i=true := check_join PredecessorsAt6912 PredecessorsAt6976
theorem PredecessorsAt7040To7168 : ∀ i, 7040 ≤ i → i < 7168 → goodGap i=true := check_join PredecessorsAt7040 PredecessorsAt7104
theorem PredecessorsAt6912To7168 : ∀ i, 6912 ≤ i → i < 7168 → goodGap i=true := check_join PredecessorsAt6912To7040 PredecessorsAt7040To7168
theorem PredecessorsAt6656To7168 : ∀ i, 6656 ≤ i → i < 7168 → goodGap i=true := check_join PredecessorsAt6656To6912 PredecessorsAt6912To7168
theorem PredecessorsAt6144To7168 : ∀ i, 6144 ≤ i → i < 7168 → goodGap i=true := check_join PredecessorsAt6144To6656 PredecessorsAt6656To7168
theorem PredecessorsAt7168To7296 : ∀ i, 7168 ≤ i → i < 7296 → goodGap i=true := check_join PredecessorsAt7168 PredecessorsAt7232
theorem PredecessorsAt7296To7424 : ∀ i, 7296 ≤ i → i < 7424 → goodGap i=true := check_join PredecessorsAt7296 PredecessorsAt7360
theorem PredecessorsAt7168To7424 : ∀ i, 7168 ≤ i → i < 7424 → goodGap i=true := check_join PredecessorsAt7168To7296 PredecessorsAt7296To7424
theorem PredecessorsAt7424To7552 : ∀ i, 7424 ≤ i → i < 7552 → goodGap i=true := check_join PredecessorsAt7424 PredecessorsAt7488
theorem PredecessorsAt7552To7680 : ∀ i, 7552 ≤ i → i < 7680 → goodGap i=true := check_join PredecessorsAt7552 PredecessorsAt7616
theorem PredecessorsAt7424To7680 : ∀ i, 7424 ≤ i → i < 7680 → goodGap i=true := check_join PredecessorsAt7424To7552 PredecessorsAt7552To7680
theorem PredecessorsAt7168To7680 : ∀ i, 7168 ≤ i → i < 7680 → goodGap i=true := check_join PredecessorsAt7168To7424 PredecessorsAt7424To7680
theorem PredecessorsAt7680To7808 : ∀ i, 7680 ≤ i → i < 7808 → goodGap i=true := check_join PredecessorsAt7680 PredecessorsAt7744
theorem PredecessorsAt7808To7936 : ∀ i, 7808 ≤ i → i < 7936 → goodGap i=true := check_join PredecessorsAt7808 PredecessorsAt7872
theorem PredecessorsAt7680To7936 : ∀ i, 7680 ≤ i → i < 7936 → goodGap i=true := check_join PredecessorsAt7680To7808 PredecessorsAt7808To7936
theorem PredecessorsAt7936To8064 : ∀ i, 7936 ≤ i → i < 8064 → goodGap i=true := check_join PredecessorsAt7936 PredecessorsAt8000
theorem PredecessorsAt8064To8192 : ∀ i, 8064 ≤ i → i < 8192 → goodGap i=true := check_join PredecessorsAt8064 PredecessorsAt8128
theorem PredecessorsAt7936To8192 : ∀ i, 7936 ≤ i → i < 8192 → goodGap i=true := check_join PredecessorsAt7936To8064 PredecessorsAt8064To8192
theorem PredecessorsAt7680To8192 : ∀ i, 7680 ≤ i → i < 8192 → goodGap i=true := check_join PredecessorsAt7680To7936 PredecessorsAt7936To8192
theorem PredecessorsAt7168To8192 : ∀ i, 7168 ≤ i → i < 8192 → goodGap i=true := check_join PredecessorsAt7168To7680 PredecessorsAt7680To8192
theorem PredecessorsAt6144To8192 : ∀ i, 6144 ≤ i → i < 8192 → goodGap i=true := check_join PredecessorsAt6144To7168 PredecessorsAt7168To8192
end FiroozCount.BaseLookups15
