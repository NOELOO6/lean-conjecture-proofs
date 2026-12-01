import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt120832 : ∀ i, 120832 ≤ i → i < 120896 → goodGap i=true := batchCheck_ok _ 120832 64 (by decide +kernel)
theorem PredecessorsAt120896 : ∀ i, 120896 ≤ i → i < 120960 → goodGap i=true := batchCheck_ok _ 120896 64 (by decide +kernel)
theorem PredecessorsAt120960 : ∀ i, 120960 ≤ i → i < 121024 → goodGap i=true := batchCheck_ok _ 120960 64 (by decide +kernel)
theorem PredecessorsAt121024 : ∀ i, 121024 ≤ i → i < 121088 → goodGap i=true := batchCheck_ok _ 121024 64 (by decide +kernel)
theorem PredecessorsAt121088 : ∀ i, 121088 ≤ i → i < 121152 → goodGap i=true := batchCheck_ok _ 121088 64 (by decide +kernel)
theorem PredecessorsAt121152 : ∀ i, 121152 ≤ i → i < 121216 → goodGap i=true := batchCheck_ok _ 121152 64 (by decide +kernel)
theorem PredecessorsAt121216 : ∀ i, 121216 ≤ i → i < 121280 → goodGap i=true := batchCheck_ok _ 121216 64 (by decide +kernel)
theorem PredecessorsAt121280 : ∀ i, 121280 ≤ i → i < 121344 → goodGap i=true := batchCheck_ok _ 121280 64 (by decide +kernel)
theorem PredecessorsAt121344 : ∀ i, 121344 ≤ i → i < 121408 → goodGap i=true := batchCheck_ok _ 121344 64 (by decide +kernel)
theorem PredecessorsAt121408 : ∀ i, 121408 ≤ i → i < 121472 → goodGap i=true := batchCheck_ok _ 121408 64 (by decide +kernel)
theorem PredecessorsAt121472 : ∀ i, 121472 ≤ i → i < 121536 → goodGap i=true := batchCheck_ok _ 121472 64 (by decide +kernel)
theorem PredecessorsAt121536 : ∀ i, 121536 ≤ i → i < 121600 → goodGap i=true := batchCheck_ok _ 121536 64 (by decide +kernel)
theorem PredecessorsAt121600 : ∀ i, 121600 ≤ i → i < 121664 → goodGap i=true := batchCheck_ok _ 121600 64 (by decide +kernel)
theorem PredecessorsAt121664 : ∀ i, 121664 ≤ i → i < 121728 → goodGap i=true := batchCheck_ok _ 121664 64 (by decide +kernel)
theorem PredecessorsAt121728 : ∀ i, 121728 ≤ i → i < 121792 → goodGap i=true := batchCheck_ok _ 121728 64 (by decide +kernel)
theorem PredecessorsAt121792 : ∀ i, 121792 ≤ i → i < 121856 → goodGap i=true := batchCheck_ok _ 121792 64 (by decide +kernel)
theorem PredecessorsAt121856 : ∀ i, 121856 ≤ i → i < 121920 → goodGap i=true := batchCheck_ok _ 121856 64 (by decide +kernel)
theorem PredecessorsAt121920 : ∀ i, 121920 ≤ i → i < 121984 → goodGap i=true := batchCheck_ok _ 121920 64 (by decide +kernel)
theorem PredecessorsAt121984 : ∀ i, 121984 ≤ i → i < 122048 → goodGap i=true := batchCheck_ok _ 121984 64 (by decide +kernel)
theorem PredecessorsAt122048 : ∀ i, 122048 ≤ i → i < 122112 → goodGap i=true := batchCheck_ok _ 122048 64 (by decide +kernel)
theorem PredecessorsAt122112 : ∀ i, 122112 ≤ i → i < 122176 → goodGap i=true := batchCheck_ok _ 122112 64 (by decide +kernel)
theorem PredecessorsAt122176 : ∀ i, 122176 ≤ i → i < 122240 → goodGap i=true := batchCheck_ok _ 122176 64 (by decide +kernel)
theorem PredecessorsAt122240 : ∀ i, 122240 ≤ i → i < 122304 → goodGap i=true := batchCheck_ok _ 122240 64 (by decide +kernel)
theorem PredecessorsAt122304 : ∀ i, 122304 ≤ i → i < 122368 → goodGap i=true := batchCheck_ok _ 122304 64 (by decide +kernel)
theorem PredecessorsAt122368 : ∀ i, 122368 ≤ i → i < 122432 → goodGap i=true := batchCheck_ok _ 122368 64 (by decide +kernel)
theorem PredecessorsAt122432 : ∀ i, 122432 ≤ i → i < 122496 → goodGap i=true := batchCheck_ok _ 122432 64 (by decide +kernel)
theorem PredecessorsAt122496 : ∀ i, 122496 ≤ i → i < 122560 → goodGap i=true := batchCheck_ok _ 122496 64 (by decide +kernel)
theorem PredecessorsAt122560 : ∀ i, 122560 ≤ i → i < 122624 → goodGap i=true := batchCheck_ok _ 122560 64 (by decide +kernel)
theorem PredecessorsAt122624 : ∀ i, 122624 ≤ i → i < 122688 → goodGap i=true := batchCheck_ok _ 122624 64 (by decide +kernel)
theorem PredecessorsAt122688 : ∀ i, 122688 ≤ i → i < 122752 → goodGap i=true := batchCheck_ok _ 122688 64 (by decide +kernel)
theorem PredecessorsAt122752 : ∀ i, 122752 ≤ i → i < 122816 → goodGap i=true := batchCheck_ok _ 122752 64 (by decide +kernel)
theorem PredecessorsAt122816 : ∀ i, 122816 ≤ i → i < 122880 → goodGap i=true := batchCheck_ok _ 122816 64 (by decide +kernel)
theorem PredecessorsAt120832To120960 : ∀ i, 120832 ≤ i → i < 120960 → goodGap i=true := check_join PredecessorsAt120832 PredecessorsAt120896
theorem PredecessorsAt120960To121088 : ∀ i, 120960 ≤ i → i < 121088 → goodGap i=true := check_join PredecessorsAt120960 PredecessorsAt121024
theorem PredecessorsAt120832To121088 : ∀ i, 120832 ≤ i → i < 121088 → goodGap i=true := check_join PredecessorsAt120832To120960 PredecessorsAt120960To121088
theorem PredecessorsAt121088To121216 : ∀ i, 121088 ≤ i → i < 121216 → goodGap i=true := check_join PredecessorsAt121088 PredecessorsAt121152
theorem PredecessorsAt121216To121344 : ∀ i, 121216 ≤ i → i < 121344 → goodGap i=true := check_join PredecessorsAt121216 PredecessorsAt121280
theorem PredecessorsAt121088To121344 : ∀ i, 121088 ≤ i → i < 121344 → goodGap i=true := check_join PredecessorsAt121088To121216 PredecessorsAt121216To121344
theorem PredecessorsAt120832To121344 : ∀ i, 120832 ≤ i → i < 121344 → goodGap i=true := check_join PredecessorsAt120832To121088 PredecessorsAt121088To121344
theorem PredecessorsAt121344To121472 : ∀ i, 121344 ≤ i → i < 121472 → goodGap i=true := check_join PredecessorsAt121344 PredecessorsAt121408
theorem PredecessorsAt121472To121600 : ∀ i, 121472 ≤ i → i < 121600 → goodGap i=true := check_join PredecessorsAt121472 PredecessorsAt121536
theorem PredecessorsAt121344To121600 : ∀ i, 121344 ≤ i → i < 121600 → goodGap i=true := check_join PredecessorsAt121344To121472 PredecessorsAt121472To121600
theorem PredecessorsAt121600To121728 : ∀ i, 121600 ≤ i → i < 121728 → goodGap i=true := check_join PredecessorsAt121600 PredecessorsAt121664
theorem PredecessorsAt121728To121856 : ∀ i, 121728 ≤ i → i < 121856 → goodGap i=true := check_join PredecessorsAt121728 PredecessorsAt121792
theorem PredecessorsAt121600To121856 : ∀ i, 121600 ≤ i → i < 121856 → goodGap i=true := check_join PredecessorsAt121600To121728 PredecessorsAt121728To121856
theorem PredecessorsAt121344To121856 : ∀ i, 121344 ≤ i → i < 121856 → goodGap i=true := check_join PredecessorsAt121344To121600 PredecessorsAt121600To121856
theorem PredecessorsAt120832To121856 : ∀ i, 120832 ≤ i → i < 121856 → goodGap i=true := check_join PredecessorsAt120832To121344 PredecessorsAt121344To121856
theorem PredecessorsAt121856To121984 : ∀ i, 121856 ≤ i → i < 121984 → goodGap i=true := check_join PredecessorsAt121856 PredecessorsAt121920
theorem PredecessorsAt121984To122112 : ∀ i, 121984 ≤ i → i < 122112 → goodGap i=true := check_join PredecessorsAt121984 PredecessorsAt122048
theorem PredecessorsAt121856To122112 : ∀ i, 121856 ≤ i → i < 122112 → goodGap i=true := check_join PredecessorsAt121856To121984 PredecessorsAt121984To122112
theorem PredecessorsAt122112To122240 : ∀ i, 122112 ≤ i → i < 122240 → goodGap i=true := check_join PredecessorsAt122112 PredecessorsAt122176
theorem PredecessorsAt122240To122368 : ∀ i, 122240 ≤ i → i < 122368 → goodGap i=true := check_join PredecessorsAt122240 PredecessorsAt122304
theorem PredecessorsAt122112To122368 : ∀ i, 122112 ≤ i → i < 122368 → goodGap i=true := check_join PredecessorsAt122112To122240 PredecessorsAt122240To122368
theorem PredecessorsAt121856To122368 : ∀ i, 121856 ≤ i → i < 122368 → goodGap i=true := check_join PredecessorsAt121856To122112 PredecessorsAt122112To122368
theorem PredecessorsAt122368To122496 : ∀ i, 122368 ≤ i → i < 122496 → goodGap i=true := check_join PredecessorsAt122368 PredecessorsAt122432
theorem PredecessorsAt122496To122624 : ∀ i, 122496 ≤ i → i < 122624 → goodGap i=true := check_join PredecessorsAt122496 PredecessorsAt122560
theorem PredecessorsAt122368To122624 : ∀ i, 122368 ≤ i → i < 122624 → goodGap i=true := check_join PredecessorsAt122368To122496 PredecessorsAt122496To122624
theorem PredecessorsAt122624To122752 : ∀ i, 122624 ≤ i → i < 122752 → goodGap i=true := check_join PredecessorsAt122624 PredecessorsAt122688
theorem PredecessorsAt122752To122880 : ∀ i, 122752 ≤ i → i < 122880 → goodGap i=true := check_join PredecessorsAt122752 PredecessorsAt122816
theorem PredecessorsAt122624To122880 : ∀ i, 122624 ≤ i → i < 122880 → goodGap i=true := check_join PredecessorsAt122624To122752 PredecessorsAt122752To122880
theorem PredecessorsAt122368To122880 : ∀ i, 122368 ≤ i → i < 122880 → goodGap i=true := check_join PredecessorsAt122368To122624 PredecessorsAt122624To122880
theorem PredecessorsAt121856To122880 : ∀ i, 121856 ≤ i → i < 122880 → goodGap i=true := check_join PredecessorsAt121856To122368 PredecessorsAt122368To122880
theorem PredecessorsAt120832To122880 : ∀ i, 120832 ≤ i → i < 122880 → goodGap i=true := check_join PredecessorsAt120832To121856 PredecessorsAt121856To122880
end FiroozCount.BaseLookups15
