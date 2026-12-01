import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt165888 : ∀ i, 165888 ≤ i → i < 165952 → goodGap i=true := batchCheck_ok _ 165888 64 (by decide +kernel)
theorem PredecessorsAt165952 : ∀ i, 165952 ≤ i → i < 166016 → goodGap i=true := batchCheck_ok _ 165952 64 (by decide +kernel)
theorem PredecessorsAt166016 : ∀ i, 166016 ≤ i → i < 166080 → goodGap i=true := batchCheck_ok _ 166016 64 (by decide +kernel)
theorem PredecessorsAt166080 : ∀ i, 166080 ≤ i → i < 166144 → goodGap i=true := batchCheck_ok _ 166080 64 (by decide +kernel)
theorem PredecessorsAt166144 : ∀ i, 166144 ≤ i → i < 166208 → goodGap i=true := batchCheck_ok _ 166144 64 (by decide +kernel)
theorem PredecessorsAt166208 : ∀ i, 166208 ≤ i → i < 166272 → goodGap i=true := batchCheck_ok _ 166208 64 (by decide +kernel)
theorem PredecessorsAt166272 : ∀ i, 166272 ≤ i → i < 166336 → goodGap i=true := batchCheck_ok _ 166272 64 (by decide +kernel)
theorem PredecessorsAt166336 : ∀ i, 166336 ≤ i → i < 166400 → goodGap i=true := batchCheck_ok _ 166336 64 (by decide +kernel)
theorem PredecessorsAt166400 : ∀ i, 166400 ≤ i → i < 166464 → goodGap i=true := batchCheck_ok _ 166400 64 (by decide +kernel)
theorem PredecessorsAt166464 : ∀ i, 166464 ≤ i → i < 166528 → goodGap i=true := batchCheck_ok _ 166464 64 (by decide +kernel)
theorem PredecessorsAt166528 : ∀ i, 166528 ≤ i → i < 166592 → goodGap i=true := batchCheck_ok _ 166528 64 (by decide +kernel)
theorem PredecessorsAt166592 : ∀ i, 166592 ≤ i → i < 166656 → goodGap i=true := batchCheck_ok _ 166592 64 (by decide +kernel)
theorem PredecessorsAt166656 : ∀ i, 166656 ≤ i → i < 166720 → goodGap i=true := batchCheck_ok _ 166656 64 (by decide +kernel)
theorem PredecessorsAt166720 : ∀ i, 166720 ≤ i → i < 166784 → goodGap i=true := batchCheck_ok _ 166720 64 (by decide +kernel)
theorem PredecessorsAt166784 : ∀ i, 166784 ≤ i → i < 166848 → goodGap i=true := batchCheck_ok _ 166784 64 (by decide +kernel)
theorem PredecessorsAt166848 : ∀ i, 166848 ≤ i → i < 166912 → goodGap i=true := batchCheck_ok _ 166848 64 (by decide +kernel)
theorem PredecessorsAt166912 : ∀ i, 166912 ≤ i → i < 166976 → goodGap i=true := batchCheck_ok _ 166912 64 (by decide +kernel)
theorem PredecessorsAt166976 : ∀ i, 166976 ≤ i → i < 167040 → goodGap i=true := batchCheck_ok _ 166976 64 (by decide +kernel)
theorem PredecessorsAt167040 : ∀ i, 167040 ≤ i → i < 167104 → goodGap i=true := batchCheck_ok _ 167040 64 (by decide +kernel)
theorem PredecessorsAt167104 : ∀ i, 167104 ≤ i → i < 167168 → goodGap i=true := batchCheck_ok _ 167104 64 (by decide +kernel)
theorem PredecessorsAt167168 : ∀ i, 167168 ≤ i → i < 167232 → goodGap i=true := batchCheck_ok _ 167168 64 (by decide +kernel)
theorem PredecessorsAt167232 : ∀ i, 167232 ≤ i → i < 167296 → goodGap i=true := batchCheck_ok _ 167232 64 (by decide +kernel)
theorem PredecessorsAt167296 : ∀ i, 167296 ≤ i → i < 167360 → goodGap i=true := batchCheck_ok _ 167296 64 (by decide +kernel)
theorem PredecessorsAt167360 : ∀ i, 167360 ≤ i → i < 167424 → goodGap i=true := batchCheck_ok _ 167360 64 (by decide +kernel)
theorem PredecessorsAt167424 : ∀ i, 167424 ≤ i → i < 167488 → goodGap i=true := batchCheck_ok _ 167424 64 (by decide +kernel)
theorem PredecessorsAt167488 : ∀ i, 167488 ≤ i → i < 167552 → goodGap i=true := batchCheck_ok _ 167488 64 (by decide +kernel)
theorem PredecessorsAt167552 : ∀ i, 167552 ≤ i → i < 167616 → goodGap i=true := batchCheck_ok _ 167552 64 (by decide +kernel)
theorem PredecessorsAt167616 : ∀ i, 167616 ≤ i → i < 167680 → goodGap i=true := batchCheck_ok _ 167616 64 (by decide +kernel)
theorem PredecessorsAt167680 : ∀ i, 167680 ≤ i → i < 167744 → goodGap i=true := batchCheck_ok _ 167680 64 (by decide +kernel)
theorem PredecessorsAt167744 : ∀ i, 167744 ≤ i → i < 167808 → goodGap i=true := batchCheck_ok _ 167744 64 (by decide +kernel)
theorem PredecessorsAt167808 : ∀ i, 167808 ≤ i → i < 167872 → goodGap i=true := batchCheck_ok _ 167808 64 (by decide +kernel)
theorem PredecessorsAt167872 : ∀ i, 167872 ≤ i → i < 167936 → goodGap i=true := batchCheck_ok _ 167872 64 (by decide +kernel)
theorem PredecessorsAt165888To166016 : ∀ i, 165888 ≤ i → i < 166016 → goodGap i=true := check_join PredecessorsAt165888 PredecessorsAt165952
theorem PredecessorsAt166016To166144 : ∀ i, 166016 ≤ i → i < 166144 → goodGap i=true := check_join PredecessorsAt166016 PredecessorsAt166080
theorem PredecessorsAt165888To166144 : ∀ i, 165888 ≤ i → i < 166144 → goodGap i=true := check_join PredecessorsAt165888To166016 PredecessorsAt166016To166144
theorem PredecessorsAt166144To166272 : ∀ i, 166144 ≤ i → i < 166272 → goodGap i=true := check_join PredecessorsAt166144 PredecessorsAt166208
theorem PredecessorsAt166272To166400 : ∀ i, 166272 ≤ i → i < 166400 → goodGap i=true := check_join PredecessorsAt166272 PredecessorsAt166336
theorem PredecessorsAt166144To166400 : ∀ i, 166144 ≤ i → i < 166400 → goodGap i=true := check_join PredecessorsAt166144To166272 PredecessorsAt166272To166400
theorem PredecessorsAt165888To166400 : ∀ i, 165888 ≤ i → i < 166400 → goodGap i=true := check_join PredecessorsAt165888To166144 PredecessorsAt166144To166400
theorem PredecessorsAt166400To166528 : ∀ i, 166400 ≤ i → i < 166528 → goodGap i=true := check_join PredecessorsAt166400 PredecessorsAt166464
theorem PredecessorsAt166528To166656 : ∀ i, 166528 ≤ i → i < 166656 → goodGap i=true := check_join PredecessorsAt166528 PredecessorsAt166592
theorem PredecessorsAt166400To166656 : ∀ i, 166400 ≤ i → i < 166656 → goodGap i=true := check_join PredecessorsAt166400To166528 PredecessorsAt166528To166656
theorem PredecessorsAt166656To166784 : ∀ i, 166656 ≤ i → i < 166784 → goodGap i=true := check_join PredecessorsAt166656 PredecessorsAt166720
theorem PredecessorsAt166784To166912 : ∀ i, 166784 ≤ i → i < 166912 → goodGap i=true := check_join PredecessorsAt166784 PredecessorsAt166848
theorem PredecessorsAt166656To166912 : ∀ i, 166656 ≤ i → i < 166912 → goodGap i=true := check_join PredecessorsAt166656To166784 PredecessorsAt166784To166912
theorem PredecessorsAt166400To166912 : ∀ i, 166400 ≤ i → i < 166912 → goodGap i=true := check_join PredecessorsAt166400To166656 PredecessorsAt166656To166912
theorem PredecessorsAt165888To166912 : ∀ i, 165888 ≤ i → i < 166912 → goodGap i=true := check_join PredecessorsAt165888To166400 PredecessorsAt166400To166912
theorem PredecessorsAt166912To167040 : ∀ i, 166912 ≤ i → i < 167040 → goodGap i=true := check_join PredecessorsAt166912 PredecessorsAt166976
theorem PredecessorsAt167040To167168 : ∀ i, 167040 ≤ i → i < 167168 → goodGap i=true := check_join PredecessorsAt167040 PredecessorsAt167104
theorem PredecessorsAt166912To167168 : ∀ i, 166912 ≤ i → i < 167168 → goodGap i=true := check_join PredecessorsAt166912To167040 PredecessorsAt167040To167168
theorem PredecessorsAt167168To167296 : ∀ i, 167168 ≤ i → i < 167296 → goodGap i=true := check_join PredecessorsAt167168 PredecessorsAt167232
theorem PredecessorsAt167296To167424 : ∀ i, 167296 ≤ i → i < 167424 → goodGap i=true := check_join PredecessorsAt167296 PredecessorsAt167360
theorem PredecessorsAt167168To167424 : ∀ i, 167168 ≤ i → i < 167424 → goodGap i=true := check_join PredecessorsAt167168To167296 PredecessorsAt167296To167424
theorem PredecessorsAt166912To167424 : ∀ i, 166912 ≤ i → i < 167424 → goodGap i=true := check_join PredecessorsAt166912To167168 PredecessorsAt167168To167424
theorem PredecessorsAt167424To167552 : ∀ i, 167424 ≤ i → i < 167552 → goodGap i=true := check_join PredecessorsAt167424 PredecessorsAt167488
theorem PredecessorsAt167552To167680 : ∀ i, 167552 ≤ i → i < 167680 → goodGap i=true := check_join PredecessorsAt167552 PredecessorsAt167616
theorem PredecessorsAt167424To167680 : ∀ i, 167424 ≤ i → i < 167680 → goodGap i=true := check_join PredecessorsAt167424To167552 PredecessorsAt167552To167680
theorem PredecessorsAt167680To167808 : ∀ i, 167680 ≤ i → i < 167808 → goodGap i=true := check_join PredecessorsAt167680 PredecessorsAt167744
theorem PredecessorsAt167808To167936 : ∀ i, 167808 ≤ i → i < 167936 → goodGap i=true := check_join PredecessorsAt167808 PredecessorsAt167872
theorem PredecessorsAt167680To167936 : ∀ i, 167680 ≤ i → i < 167936 → goodGap i=true := check_join PredecessorsAt167680To167808 PredecessorsAt167808To167936
theorem PredecessorsAt167424To167936 : ∀ i, 167424 ≤ i → i < 167936 → goodGap i=true := check_join PredecessorsAt167424To167680 PredecessorsAt167680To167936
theorem PredecessorsAt166912To167936 : ∀ i, 166912 ≤ i → i < 167936 → goodGap i=true := check_join PredecessorsAt166912To167424 PredecessorsAt167424To167936
theorem PredecessorsAt165888To167936 : ∀ i, 165888 ≤ i → i < 167936 → goodGap i=true := check_join PredecessorsAt165888To166912 PredecessorsAt166912To167936
end FiroozCount.BaseLookups15
