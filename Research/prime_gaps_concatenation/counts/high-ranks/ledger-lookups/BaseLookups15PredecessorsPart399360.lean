import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt399360 : ∀ i, 399360 ≤ i → i < 399424 → goodGap i=true := batchCheck_ok _ 399360 64 (by decide +kernel)
theorem PredecessorsAt399424 : ∀ i, 399424 ≤ i → i < 399488 → goodGap i=true := batchCheck_ok _ 399424 64 (by decide +kernel)
theorem PredecessorsAt399488 : ∀ i, 399488 ≤ i → i < 399552 → goodGap i=true := batchCheck_ok _ 399488 64 (by decide +kernel)
theorem PredecessorsAt399552 : ∀ i, 399552 ≤ i → i < 399616 → goodGap i=true := batchCheck_ok _ 399552 64 (by decide +kernel)
theorem PredecessorsAt399616 : ∀ i, 399616 ≤ i → i < 399680 → goodGap i=true := batchCheck_ok _ 399616 64 (by decide +kernel)
theorem PredecessorsAt399680 : ∀ i, 399680 ≤ i → i < 399744 → goodGap i=true := batchCheck_ok _ 399680 64 (by decide +kernel)
theorem PredecessorsAt399744 : ∀ i, 399744 ≤ i → i < 399808 → goodGap i=true := batchCheck_ok _ 399744 64 (by decide +kernel)
theorem PredecessorsAt399808 : ∀ i, 399808 ≤ i → i < 399872 → goodGap i=true := batchCheck_ok _ 399808 64 (by decide +kernel)
theorem PredecessorsAt399872 : ∀ i, 399872 ≤ i → i < 399936 → goodGap i=true := batchCheck_ok _ 399872 64 (by decide +kernel)
theorem PredecessorsAt399936 : ∀ i, 399936 ≤ i → i < 400000 → goodGap i=true := batchCheck_ok _ 399936 64 (by decide +kernel)
theorem PredecessorsAt400000 : ∀ i, 400000 ≤ i → i < 400001 → goodGap i=true := batchCheck_ok _ 400000 1 (by decide +kernel)
theorem PredecessorsAt399360To399488 : ∀ i, 399360 ≤ i → i < 399488 → goodGap i=true := check_join PredecessorsAt399360 PredecessorsAt399424
theorem PredecessorsAt399552To399680 : ∀ i, 399552 ≤ i → i < 399680 → goodGap i=true := check_join PredecessorsAt399552 PredecessorsAt399616
theorem PredecessorsAt399488To399680 : ∀ i, 399488 ≤ i → i < 399680 → goodGap i=true := check_join PredecessorsAt399488 PredecessorsAt399552To399680
theorem PredecessorsAt399360To399680 : ∀ i, 399360 ≤ i → i < 399680 → goodGap i=true := check_join PredecessorsAt399360To399488 PredecessorsAt399488To399680
theorem PredecessorsAt399744To399872 : ∀ i, 399744 ≤ i → i < 399872 → goodGap i=true := check_join PredecessorsAt399744 PredecessorsAt399808
theorem PredecessorsAt399680To399872 : ∀ i, 399680 ≤ i → i < 399872 → goodGap i=true := check_join PredecessorsAt399680 PredecessorsAt399744To399872
theorem PredecessorsAt399936To400001 : ∀ i, 399936 ≤ i → i < 400001 → goodGap i=true := check_join PredecessorsAt399936 PredecessorsAt400000
theorem PredecessorsAt399872To400001 : ∀ i, 399872 ≤ i → i < 400001 → goodGap i=true := check_join PredecessorsAt399872 PredecessorsAt399936To400001
theorem PredecessorsAt399680To400001 : ∀ i, 399680 ≤ i → i < 400001 → goodGap i=true := check_join PredecessorsAt399680To399872 PredecessorsAt399872To400001
theorem PredecessorsAt399360To400001 : ∀ i, 399360 ≤ i → i < 400001 → goodGap i=true := check_join PredecessorsAt399360To399680 PredecessorsAt399680To400001
end FiroozCount.BaseLookups15
