import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt153600 : ∀ i, 153600 ≤ i → i < 153664 → goodGap i=true := batchCheck_ok _ 153600 64 (by decide +kernel)
theorem PredecessorsAt153664 : ∀ i, 153664 ≤ i → i < 153728 → goodGap i=true := batchCheck_ok _ 153664 64 (by decide +kernel)
theorem PredecessorsAt153728 : ∀ i, 153728 ≤ i → i < 153792 → goodGap i=true := batchCheck_ok _ 153728 64 (by decide +kernel)
theorem PredecessorsAt153792 : ∀ i, 153792 ≤ i → i < 153856 → goodGap i=true := batchCheck_ok _ 153792 64 (by decide +kernel)
theorem PredecessorsAt153856 : ∀ i, 153856 ≤ i → i < 153920 → goodGap i=true := batchCheck_ok _ 153856 64 (by decide +kernel)
theorem PredecessorsAt153920 : ∀ i, 153920 ≤ i → i < 153984 → goodGap i=true := batchCheck_ok _ 153920 64 (by decide +kernel)
theorem PredecessorsAt153984 : ∀ i, 153984 ≤ i → i < 154048 → goodGap i=true := batchCheck_ok _ 153984 64 (by decide +kernel)
theorem PredecessorsAt154048 : ∀ i, 154048 ≤ i → i < 154112 → goodGap i=true := batchCheck_ok _ 154048 64 (by decide +kernel)
theorem PredecessorsAt154112 : ∀ i, 154112 ≤ i → i < 154176 → goodGap i=true := batchCheck_ok _ 154112 64 (by decide +kernel)
theorem PredecessorsAt154176 : ∀ i, 154176 ≤ i → i < 154240 → goodGap i=true := batchCheck_ok _ 154176 64 (by decide +kernel)
theorem PredecessorsAt154240 : ∀ i, 154240 ≤ i → i < 154304 → goodGap i=true := batchCheck_ok _ 154240 64 (by decide +kernel)
theorem PredecessorsAt154304 : ∀ i, 154304 ≤ i → i < 154368 → goodGap i=true := batchCheck_ok _ 154304 64 (by decide +kernel)
theorem PredecessorsAt154368 : ∀ i, 154368 ≤ i → i < 154432 → goodGap i=true := batchCheck_ok _ 154368 64 (by decide +kernel)
theorem PredecessorsAt154432 : ∀ i, 154432 ≤ i → i < 154496 → goodGap i=true := batchCheck_ok _ 154432 64 (by decide +kernel)
theorem PredecessorsAt154496 : ∀ i, 154496 ≤ i → i < 154560 → goodGap i=true := batchCheck_ok _ 154496 64 (by decide +kernel)
theorem PredecessorsAt154560 : ∀ i, 154560 ≤ i → i < 154624 → goodGap i=true := batchCheck_ok _ 154560 64 (by decide +kernel)
theorem PredecessorsAt154624 : ∀ i, 154624 ≤ i → i < 154688 → goodGap i=true := batchCheck_ok _ 154624 64 (by decide +kernel)
theorem PredecessorsAt154688 : ∀ i, 154688 ≤ i → i < 154752 → goodGap i=true := batchCheck_ok _ 154688 64 (by decide +kernel)
theorem PredecessorsAt154752 : ∀ i, 154752 ≤ i → i < 154816 → goodGap i=true := batchCheck_ok _ 154752 64 (by decide +kernel)
theorem PredecessorsAt154816 : ∀ i, 154816 ≤ i → i < 154880 → goodGap i=true := batchCheck_ok _ 154816 64 (by decide +kernel)
theorem PredecessorsAt154880 : ∀ i, 154880 ≤ i → i < 154944 → goodGap i=true := batchCheck_ok _ 154880 64 (by decide +kernel)
theorem PredecessorsAt154944 : ∀ i, 154944 ≤ i → i < 155008 → goodGap i=true := batchCheck_ok _ 154944 64 (by decide +kernel)
theorem PredecessorsAt155008 : ∀ i, 155008 ≤ i → i < 155072 → goodGap i=true := batchCheck_ok _ 155008 64 (by decide +kernel)
theorem PredecessorsAt155072 : ∀ i, 155072 ≤ i → i < 155136 → goodGap i=true := batchCheck_ok _ 155072 64 (by decide +kernel)
theorem PredecessorsAt155136 : ∀ i, 155136 ≤ i → i < 155200 → goodGap i=true := batchCheck_ok _ 155136 64 (by decide +kernel)
theorem PredecessorsAt155200 : ∀ i, 155200 ≤ i → i < 155264 → goodGap i=true := batchCheck_ok _ 155200 64 (by decide +kernel)
theorem PredecessorsAt155264 : ∀ i, 155264 ≤ i → i < 155328 → goodGap i=true := batchCheck_ok _ 155264 64 (by decide +kernel)
theorem PredecessorsAt155328 : ∀ i, 155328 ≤ i → i < 155392 → goodGap i=true := batchCheck_ok _ 155328 64 (by decide +kernel)
theorem PredecessorsAt155392 : ∀ i, 155392 ≤ i → i < 155456 → goodGap i=true := batchCheck_ok _ 155392 64 (by decide +kernel)
theorem PredecessorsAt155456 : ∀ i, 155456 ≤ i → i < 155520 → goodGap i=true := batchCheck_ok _ 155456 64 (by decide +kernel)
theorem PredecessorsAt155520 : ∀ i, 155520 ≤ i → i < 155584 → goodGap i=true := batchCheck_ok _ 155520 64 (by decide +kernel)
theorem PredecessorsAt155584 : ∀ i, 155584 ≤ i → i < 155648 → goodGap i=true := batchCheck_ok _ 155584 64 (by decide +kernel)
theorem PredecessorsAt153600To153728 : ∀ i, 153600 ≤ i → i < 153728 → goodGap i=true := check_join PredecessorsAt153600 PredecessorsAt153664
theorem PredecessorsAt153728To153856 : ∀ i, 153728 ≤ i → i < 153856 → goodGap i=true := check_join PredecessorsAt153728 PredecessorsAt153792
theorem PredecessorsAt153600To153856 : ∀ i, 153600 ≤ i → i < 153856 → goodGap i=true := check_join PredecessorsAt153600To153728 PredecessorsAt153728To153856
theorem PredecessorsAt153856To153984 : ∀ i, 153856 ≤ i → i < 153984 → goodGap i=true := check_join PredecessorsAt153856 PredecessorsAt153920
theorem PredecessorsAt153984To154112 : ∀ i, 153984 ≤ i → i < 154112 → goodGap i=true := check_join PredecessorsAt153984 PredecessorsAt154048
theorem PredecessorsAt153856To154112 : ∀ i, 153856 ≤ i → i < 154112 → goodGap i=true := check_join PredecessorsAt153856To153984 PredecessorsAt153984To154112
theorem PredecessorsAt153600To154112 : ∀ i, 153600 ≤ i → i < 154112 → goodGap i=true := check_join PredecessorsAt153600To153856 PredecessorsAt153856To154112
theorem PredecessorsAt154112To154240 : ∀ i, 154112 ≤ i → i < 154240 → goodGap i=true := check_join PredecessorsAt154112 PredecessorsAt154176
theorem PredecessorsAt154240To154368 : ∀ i, 154240 ≤ i → i < 154368 → goodGap i=true := check_join PredecessorsAt154240 PredecessorsAt154304
theorem PredecessorsAt154112To154368 : ∀ i, 154112 ≤ i → i < 154368 → goodGap i=true := check_join PredecessorsAt154112To154240 PredecessorsAt154240To154368
theorem PredecessorsAt154368To154496 : ∀ i, 154368 ≤ i → i < 154496 → goodGap i=true := check_join PredecessorsAt154368 PredecessorsAt154432
theorem PredecessorsAt154496To154624 : ∀ i, 154496 ≤ i → i < 154624 → goodGap i=true := check_join PredecessorsAt154496 PredecessorsAt154560
theorem PredecessorsAt154368To154624 : ∀ i, 154368 ≤ i → i < 154624 → goodGap i=true := check_join PredecessorsAt154368To154496 PredecessorsAt154496To154624
theorem PredecessorsAt154112To154624 : ∀ i, 154112 ≤ i → i < 154624 → goodGap i=true := check_join PredecessorsAt154112To154368 PredecessorsAt154368To154624
theorem PredecessorsAt153600To154624 : ∀ i, 153600 ≤ i → i < 154624 → goodGap i=true := check_join PredecessorsAt153600To154112 PredecessorsAt154112To154624
theorem PredecessorsAt154624To154752 : ∀ i, 154624 ≤ i → i < 154752 → goodGap i=true := check_join PredecessorsAt154624 PredecessorsAt154688
theorem PredecessorsAt154752To154880 : ∀ i, 154752 ≤ i → i < 154880 → goodGap i=true := check_join PredecessorsAt154752 PredecessorsAt154816
theorem PredecessorsAt154624To154880 : ∀ i, 154624 ≤ i → i < 154880 → goodGap i=true := check_join PredecessorsAt154624To154752 PredecessorsAt154752To154880
theorem PredecessorsAt154880To155008 : ∀ i, 154880 ≤ i → i < 155008 → goodGap i=true := check_join PredecessorsAt154880 PredecessorsAt154944
theorem PredecessorsAt155008To155136 : ∀ i, 155008 ≤ i → i < 155136 → goodGap i=true := check_join PredecessorsAt155008 PredecessorsAt155072
theorem PredecessorsAt154880To155136 : ∀ i, 154880 ≤ i → i < 155136 → goodGap i=true := check_join PredecessorsAt154880To155008 PredecessorsAt155008To155136
theorem PredecessorsAt154624To155136 : ∀ i, 154624 ≤ i → i < 155136 → goodGap i=true := check_join PredecessorsAt154624To154880 PredecessorsAt154880To155136
theorem PredecessorsAt155136To155264 : ∀ i, 155136 ≤ i → i < 155264 → goodGap i=true := check_join PredecessorsAt155136 PredecessorsAt155200
theorem PredecessorsAt155264To155392 : ∀ i, 155264 ≤ i → i < 155392 → goodGap i=true := check_join PredecessorsAt155264 PredecessorsAt155328
theorem PredecessorsAt155136To155392 : ∀ i, 155136 ≤ i → i < 155392 → goodGap i=true := check_join PredecessorsAt155136To155264 PredecessorsAt155264To155392
theorem PredecessorsAt155392To155520 : ∀ i, 155392 ≤ i → i < 155520 → goodGap i=true := check_join PredecessorsAt155392 PredecessorsAt155456
theorem PredecessorsAt155520To155648 : ∀ i, 155520 ≤ i → i < 155648 → goodGap i=true := check_join PredecessorsAt155520 PredecessorsAt155584
theorem PredecessorsAt155392To155648 : ∀ i, 155392 ≤ i → i < 155648 → goodGap i=true := check_join PredecessorsAt155392To155520 PredecessorsAt155520To155648
theorem PredecessorsAt155136To155648 : ∀ i, 155136 ≤ i → i < 155648 → goodGap i=true := check_join PredecessorsAt155136To155392 PredecessorsAt155392To155648
theorem PredecessorsAt154624To155648 : ∀ i, 154624 ≤ i → i < 155648 → goodGap i=true := check_join PredecessorsAt154624To155136 PredecessorsAt155136To155648
theorem PredecessorsAt153600To155648 : ∀ i, 153600 ≤ i → i < 155648 → goodGap i=true := check_join PredecessorsAt153600To154624 PredecessorsAt154624To155648
end FiroozCount.BaseLookups15
