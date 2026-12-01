import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt2048 : ∀ i, 2048 ≤ i → i < 2112 → goodGap i=true := batchCheck_ok _ 2048 64 (by decide +kernel)
theorem PredecessorsAt2112 : ∀ i, 2112 ≤ i → i < 2176 → goodGap i=true := batchCheck_ok _ 2112 64 (by decide +kernel)
theorem PredecessorsAt2176 : ∀ i, 2176 ≤ i → i < 2240 → goodGap i=true := batchCheck_ok _ 2176 64 (by decide +kernel)
theorem PredecessorsAt2240 : ∀ i, 2240 ≤ i → i < 2304 → goodGap i=true := batchCheck_ok _ 2240 64 (by decide +kernel)
theorem PredecessorsAt2304 : ∀ i, 2304 ≤ i → i < 2368 → goodGap i=true := batchCheck_ok _ 2304 64 (by decide +kernel)
theorem PredecessorsAt2368 : ∀ i, 2368 ≤ i → i < 2432 → goodGap i=true := batchCheck_ok _ 2368 64 (by decide +kernel)
theorem PredecessorsAt2432 : ∀ i, 2432 ≤ i → i < 2496 → goodGap i=true := batchCheck_ok _ 2432 64 (by decide +kernel)
theorem PredecessorsAt2496 : ∀ i, 2496 ≤ i → i < 2560 → goodGap i=true := batchCheck_ok _ 2496 64 (by decide +kernel)
theorem PredecessorsAt2560 : ∀ i, 2560 ≤ i → i < 2624 → goodGap i=true := batchCheck_ok _ 2560 64 (by decide +kernel)
theorem PredecessorsAt2624 : ∀ i, 2624 ≤ i → i < 2688 → goodGap i=true := batchCheck_ok _ 2624 64 (by decide +kernel)
theorem PredecessorsAt2688 : ∀ i, 2688 ≤ i → i < 2752 → goodGap i=true := batchCheck_ok _ 2688 64 (by decide +kernel)
theorem PredecessorsAt2752 : ∀ i, 2752 ≤ i → i < 2816 → goodGap i=true := batchCheck_ok _ 2752 64 (by decide +kernel)
theorem PredecessorsAt2816 : ∀ i, 2816 ≤ i → i < 2880 → goodGap i=true := batchCheck_ok _ 2816 64 (by decide +kernel)
theorem PredecessorsAt2880 : ∀ i, 2880 ≤ i → i < 2944 → goodGap i=true := batchCheck_ok _ 2880 64 (by decide +kernel)
theorem PredecessorsAt2944 : ∀ i, 2944 ≤ i → i < 3008 → goodGap i=true := batchCheck_ok _ 2944 64 (by decide +kernel)
theorem PredecessorsAt3008 : ∀ i, 3008 ≤ i → i < 3072 → goodGap i=true := batchCheck_ok _ 3008 64 (by decide +kernel)
theorem PredecessorsAt3072 : ∀ i, 3072 ≤ i → i < 3136 → goodGap i=true := batchCheck_ok _ 3072 64 (by decide +kernel)
theorem PredecessorsAt3136 : ∀ i, 3136 ≤ i → i < 3200 → goodGap i=true := batchCheck_ok _ 3136 64 (by decide +kernel)
theorem PredecessorsAt3200 : ∀ i, 3200 ≤ i → i < 3264 → goodGap i=true := batchCheck_ok _ 3200 64 (by decide +kernel)
theorem PredecessorsAt3264 : ∀ i, 3264 ≤ i → i < 3328 → goodGap i=true := batchCheck_ok _ 3264 64 (by decide +kernel)
theorem PredecessorsAt3328 : ∀ i, 3328 ≤ i → i < 3392 → goodGap i=true := batchCheck_ok _ 3328 64 (by decide +kernel)
theorem PredecessorsAt3392 : ∀ i, 3392 ≤ i → i < 3456 → goodGap i=true := batchCheck_ok _ 3392 64 (by decide +kernel)
theorem PredecessorsAt3456 : ∀ i, 3456 ≤ i → i < 3520 → goodGap i=true := batchCheck_ok _ 3456 64 (by decide +kernel)
theorem PredecessorsAt3520 : ∀ i, 3520 ≤ i → i < 3584 → goodGap i=true := batchCheck_ok _ 3520 64 (by decide +kernel)
theorem PredecessorsAt3584 : ∀ i, 3584 ≤ i → i < 3648 → goodGap i=true := batchCheck_ok _ 3584 64 (by decide +kernel)
theorem PredecessorsAt3648 : ∀ i, 3648 ≤ i → i < 3712 → goodGap i=true := batchCheck_ok _ 3648 64 (by decide +kernel)
theorem PredecessorsAt3712 : ∀ i, 3712 ≤ i → i < 3776 → goodGap i=true := batchCheck_ok _ 3712 64 (by decide +kernel)
theorem PredecessorsAt3776 : ∀ i, 3776 ≤ i → i < 3840 → goodGap i=true := batchCheck_ok _ 3776 64 (by decide +kernel)
theorem PredecessorsAt3840 : ∀ i, 3840 ≤ i → i < 3904 → goodGap i=true := batchCheck_ok _ 3840 64 (by decide +kernel)
theorem PredecessorsAt3904 : ∀ i, 3904 ≤ i → i < 3968 → goodGap i=true := batchCheck_ok _ 3904 64 (by decide +kernel)
theorem PredecessorsAt3968 : ∀ i, 3968 ≤ i → i < 4032 → goodGap i=true := batchCheck_ok _ 3968 64 (by decide +kernel)
theorem PredecessorsAt4032 : ∀ i, 4032 ≤ i → i < 4096 → goodGap i=true := batchCheck_ok _ 4032 64 (by decide +kernel)
theorem PredecessorsAt2048To2176 : ∀ i, 2048 ≤ i → i < 2176 → goodGap i=true := check_join PredecessorsAt2048 PredecessorsAt2112
theorem PredecessorsAt2176To2304 : ∀ i, 2176 ≤ i → i < 2304 → goodGap i=true := check_join PredecessorsAt2176 PredecessorsAt2240
theorem PredecessorsAt2048To2304 : ∀ i, 2048 ≤ i → i < 2304 → goodGap i=true := check_join PredecessorsAt2048To2176 PredecessorsAt2176To2304
theorem PredecessorsAt2304To2432 : ∀ i, 2304 ≤ i → i < 2432 → goodGap i=true := check_join PredecessorsAt2304 PredecessorsAt2368
theorem PredecessorsAt2432To2560 : ∀ i, 2432 ≤ i → i < 2560 → goodGap i=true := check_join PredecessorsAt2432 PredecessorsAt2496
theorem PredecessorsAt2304To2560 : ∀ i, 2304 ≤ i → i < 2560 → goodGap i=true := check_join PredecessorsAt2304To2432 PredecessorsAt2432To2560
theorem PredecessorsAt2048To2560 : ∀ i, 2048 ≤ i → i < 2560 → goodGap i=true := check_join PredecessorsAt2048To2304 PredecessorsAt2304To2560
theorem PredecessorsAt2560To2688 : ∀ i, 2560 ≤ i → i < 2688 → goodGap i=true := check_join PredecessorsAt2560 PredecessorsAt2624
theorem PredecessorsAt2688To2816 : ∀ i, 2688 ≤ i → i < 2816 → goodGap i=true := check_join PredecessorsAt2688 PredecessorsAt2752
theorem PredecessorsAt2560To2816 : ∀ i, 2560 ≤ i → i < 2816 → goodGap i=true := check_join PredecessorsAt2560To2688 PredecessorsAt2688To2816
theorem PredecessorsAt2816To2944 : ∀ i, 2816 ≤ i → i < 2944 → goodGap i=true := check_join PredecessorsAt2816 PredecessorsAt2880
theorem PredecessorsAt2944To3072 : ∀ i, 2944 ≤ i → i < 3072 → goodGap i=true := check_join PredecessorsAt2944 PredecessorsAt3008
theorem PredecessorsAt2816To3072 : ∀ i, 2816 ≤ i → i < 3072 → goodGap i=true := check_join PredecessorsAt2816To2944 PredecessorsAt2944To3072
theorem PredecessorsAt2560To3072 : ∀ i, 2560 ≤ i → i < 3072 → goodGap i=true := check_join PredecessorsAt2560To2816 PredecessorsAt2816To3072
theorem PredecessorsAt2048To3072 : ∀ i, 2048 ≤ i → i < 3072 → goodGap i=true := check_join PredecessorsAt2048To2560 PredecessorsAt2560To3072
theorem PredecessorsAt3072To3200 : ∀ i, 3072 ≤ i → i < 3200 → goodGap i=true := check_join PredecessorsAt3072 PredecessorsAt3136
theorem PredecessorsAt3200To3328 : ∀ i, 3200 ≤ i → i < 3328 → goodGap i=true := check_join PredecessorsAt3200 PredecessorsAt3264
theorem PredecessorsAt3072To3328 : ∀ i, 3072 ≤ i → i < 3328 → goodGap i=true := check_join PredecessorsAt3072To3200 PredecessorsAt3200To3328
theorem PredecessorsAt3328To3456 : ∀ i, 3328 ≤ i → i < 3456 → goodGap i=true := check_join PredecessorsAt3328 PredecessorsAt3392
theorem PredecessorsAt3456To3584 : ∀ i, 3456 ≤ i → i < 3584 → goodGap i=true := check_join PredecessorsAt3456 PredecessorsAt3520
theorem PredecessorsAt3328To3584 : ∀ i, 3328 ≤ i → i < 3584 → goodGap i=true := check_join PredecessorsAt3328To3456 PredecessorsAt3456To3584
theorem PredecessorsAt3072To3584 : ∀ i, 3072 ≤ i → i < 3584 → goodGap i=true := check_join PredecessorsAt3072To3328 PredecessorsAt3328To3584
theorem PredecessorsAt3584To3712 : ∀ i, 3584 ≤ i → i < 3712 → goodGap i=true := check_join PredecessorsAt3584 PredecessorsAt3648
theorem PredecessorsAt3712To3840 : ∀ i, 3712 ≤ i → i < 3840 → goodGap i=true := check_join PredecessorsAt3712 PredecessorsAt3776
theorem PredecessorsAt3584To3840 : ∀ i, 3584 ≤ i → i < 3840 → goodGap i=true := check_join PredecessorsAt3584To3712 PredecessorsAt3712To3840
theorem PredecessorsAt3840To3968 : ∀ i, 3840 ≤ i → i < 3968 → goodGap i=true := check_join PredecessorsAt3840 PredecessorsAt3904
theorem PredecessorsAt3968To4096 : ∀ i, 3968 ≤ i → i < 4096 → goodGap i=true := check_join PredecessorsAt3968 PredecessorsAt4032
theorem PredecessorsAt3840To4096 : ∀ i, 3840 ≤ i → i < 4096 → goodGap i=true := check_join PredecessorsAt3840To3968 PredecessorsAt3968To4096
theorem PredecessorsAt3584To4096 : ∀ i, 3584 ≤ i → i < 4096 → goodGap i=true := check_join PredecessorsAt3584To3840 PredecessorsAt3840To4096
theorem PredecessorsAt3072To4096 : ∀ i, 3072 ≤ i → i < 4096 → goodGap i=true := check_join PredecessorsAt3072To3584 PredecessorsAt3584To4096
theorem PredecessorsAt2048To4096 : ∀ i, 2048 ≤ i → i < 4096 → goodGap i=true := check_join PredecessorsAt2048To3072 PredecessorsAt3072To4096
end FiroozCount.BaseLookups15
