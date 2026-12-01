import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt321536 : ∀ i, 321536 ≤ i → i < 321600 → goodGap i=true := batchCheck_ok _ 321536 64 (by decide +kernel)
theorem PredecessorsAt321600 : ∀ i, 321600 ≤ i → i < 321664 → goodGap i=true := batchCheck_ok _ 321600 64 (by decide +kernel)
theorem PredecessorsAt321664 : ∀ i, 321664 ≤ i → i < 321728 → goodGap i=true := batchCheck_ok _ 321664 64 (by decide +kernel)
theorem PredecessorsAt321728 : ∀ i, 321728 ≤ i → i < 321792 → goodGap i=true := batchCheck_ok _ 321728 64 (by decide +kernel)
theorem PredecessorsAt321792 : ∀ i, 321792 ≤ i → i < 321856 → goodGap i=true := batchCheck_ok _ 321792 64 (by decide +kernel)
theorem PredecessorsAt321856 : ∀ i, 321856 ≤ i → i < 321920 → goodGap i=true := batchCheck_ok _ 321856 64 (by decide +kernel)
theorem PredecessorsAt321920 : ∀ i, 321920 ≤ i → i < 321984 → goodGap i=true := batchCheck_ok _ 321920 64 (by decide +kernel)
theorem PredecessorsAt321984 : ∀ i, 321984 ≤ i → i < 322048 → goodGap i=true := batchCheck_ok _ 321984 64 (by decide +kernel)
theorem PredecessorsAt322048 : ∀ i, 322048 ≤ i → i < 322112 → goodGap i=true := batchCheck_ok _ 322048 64 (by decide +kernel)
theorem PredecessorsAt322112 : ∀ i, 322112 ≤ i → i < 322176 → goodGap i=true := batchCheck_ok _ 322112 64 (by decide +kernel)
theorem PredecessorsAt322176 : ∀ i, 322176 ≤ i → i < 322240 → goodGap i=true := batchCheck_ok _ 322176 64 (by decide +kernel)
theorem PredecessorsAt322240 : ∀ i, 322240 ≤ i → i < 322304 → goodGap i=true := batchCheck_ok _ 322240 64 (by decide +kernel)
theorem PredecessorsAt322304 : ∀ i, 322304 ≤ i → i < 322368 → goodGap i=true := batchCheck_ok _ 322304 64 (by decide +kernel)
theorem PredecessorsAt322368 : ∀ i, 322368 ≤ i → i < 322432 → goodGap i=true := batchCheck_ok _ 322368 64 (by decide +kernel)
theorem PredecessorsAt322432 : ∀ i, 322432 ≤ i → i < 322496 → goodGap i=true := batchCheck_ok _ 322432 64 (by decide +kernel)
theorem PredecessorsAt322496 : ∀ i, 322496 ≤ i → i < 322560 → goodGap i=true := batchCheck_ok _ 322496 64 (by decide +kernel)
theorem PredecessorsAt322560 : ∀ i, 322560 ≤ i → i < 322624 → goodGap i=true := batchCheck_ok _ 322560 64 (by decide +kernel)
theorem PredecessorsAt322624 : ∀ i, 322624 ≤ i → i < 322688 → goodGap i=true := batchCheck_ok _ 322624 64 (by decide +kernel)
theorem PredecessorsAt322688 : ∀ i, 322688 ≤ i → i < 322752 → goodGap i=true := batchCheck_ok _ 322688 64 (by decide +kernel)
theorem PredecessorsAt322752 : ∀ i, 322752 ≤ i → i < 322816 → goodGap i=true := batchCheck_ok _ 322752 64 (by decide +kernel)
theorem PredecessorsAt322816 : ∀ i, 322816 ≤ i → i < 322880 → goodGap i=true := batchCheck_ok _ 322816 64 (by decide +kernel)
theorem PredecessorsAt322880 : ∀ i, 322880 ≤ i → i < 322944 → goodGap i=true := batchCheck_ok _ 322880 64 (by decide +kernel)
theorem PredecessorsAt322944 : ∀ i, 322944 ≤ i → i < 323008 → goodGap i=true := batchCheck_ok _ 322944 64 (by decide +kernel)
theorem PredecessorsAt323008 : ∀ i, 323008 ≤ i → i < 323072 → goodGap i=true := batchCheck_ok _ 323008 64 (by decide +kernel)
theorem PredecessorsAt323072 : ∀ i, 323072 ≤ i → i < 323136 → goodGap i=true := batchCheck_ok _ 323072 64 (by decide +kernel)
theorem PredecessorsAt323136 : ∀ i, 323136 ≤ i → i < 323200 → goodGap i=true := batchCheck_ok _ 323136 64 (by decide +kernel)
theorem PredecessorsAt323200 : ∀ i, 323200 ≤ i → i < 323264 → goodGap i=true := batchCheck_ok _ 323200 64 (by decide +kernel)
theorem PredecessorsAt323264 : ∀ i, 323264 ≤ i → i < 323328 → goodGap i=true := batchCheck_ok _ 323264 64 (by decide +kernel)
theorem PredecessorsAt323328 : ∀ i, 323328 ≤ i → i < 323392 → goodGap i=true := batchCheck_ok _ 323328 64 (by decide +kernel)
theorem PredecessorsAt323392 : ∀ i, 323392 ≤ i → i < 323456 → goodGap i=true := batchCheck_ok _ 323392 64 (by decide +kernel)
theorem PredecessorsAt323456 : ∀ i, 323456 ≤ i → i < 323520 → goodGap i=true := batchCheck_ok _ 323456 64 (by decide +kernel)
theorem PredecessorsAt323520 : ∀ i, 323520 ≤ i → i < 323584 → goodGap i=true := batchCheck_ok _ 323520 64 (by decide +kernel)
theorem PredecessorsAt321536To321664 : ∀ i, 321536 ≤ i → i < 321664 → goodGap i=true := check_join PredecessorsAt321536 PredecessorsAt321600
theorem PredecessorsAt321664To321792 : ∀ i, 321664 ≤ i → i < 321792 → goodGap i=true := check_join PredecessorsAt321664 PredecessorsAt321728
theorem PredecessorsAt321536To321792 : ∀ i, 321536 ≤ i → i < 321792 → goodGap i=true := check_join PredecessorsAt321536To321664 PredecessorsAt321664To321792
theorem PredecessorsAt321792To321920 : ∀ i, 321792 ≤ i → i < 321920 → goodGap i=true := check_join PredecessorsAt321792 PredecessorsAt321856
theorem PredecessorsAt321920To322048 : ∀ i, 321920 ≤ i → i < 322048 → goodGap i=true := check_join PredecessorsAt321920 PredecessorsAt321984
theorem PredecessorsAt321792To322048 : ∀ i, 321792 ≤ i → i < 322048 → goodGap i=true := check_join PredecessorsAt321792To321920 PredecessorsAt321920To322048
theorem PredecessorsAt321536To322048 : ∀ i, 321536 ≤ i → i < 322048 → goodGap i=true := check_join PredecessorsAt321536To321792 PredecessorsAt321792To322048
theorem PredecessorsAt322048To322176 : ∀ i, 322048 ≤ i → i < 322176 → goodGap i=true := check_join PredecessorsAt322048 PredecessorsAt322112
theorem PredecessorsAt322176To322304 : ∀ i, 322176 ≤ i → i < 322304 → goodGap i=true := check_join PredecessorsAt322176 PredecessorsAt322240
theorem PredecessorsAt322048To322304 : ∀ i, 322048 ≤ i → i < 322304 → goodGap i=true := check_join PredecessorsAt322048To322176 PredecessorsAt322176To322304
theorem PredecessorsAt322304To322432 : ∀ i, 322304 ≤ i → i < 322432 → goodGap i=true := check_join PredecessorsAt322304 PredecessorsAt322368
theorem PredecessorsAt322432To322560 : ∀ i, 322432 ≤ i → i < 322560 → goodGap i=true := check_join PredecessorsAt322432 PredecessorsAt322496
theorem PredecessorsAt322304To322560 : ∀ i, 322304 ≤ i → i < 322560 → goodGap i=true := check_join PredecessorsAt322304To322432 PredecessorsAt322432To322560
theorem PredecessorsAt322048To322560 : ∀ i, 322048 ≤ i → i < 322560 → goodGap i=true := check_join PredecessorsAt322048To322304 PredecessorsAt322304To322560
theorem PredecessorsAt321536To322560 : ∀ i, 321536 ≤ i → i < 322560 → goodGap i=true := check_join PredecessorsAt321536To322048 PredecessorsAt322048To322560
theorem PredecessorsAt322560To322688 : ∀ i, 322560 ≤ i → i < 322688 → goodGap i=true := check_join PredecessorsAt322560 PredecessorsAt322624
theorem PredecessorsAt322688To322816 : ∀ i, 322688 ≤ i → i < 322816 → goodGap i=true := check_join PredecessorsAt322688 PredecessorsAt322752
theorem PredecessorsAt322560To322816 : ∀ i, 322560 ≤ i → i < 322816 → goodGap i=true := check_join PredecessorsAt322560To322688 PredecessorsAt322688To322816
theorem PredecessorsAt322816To322944 : ∀ i, 322816 ≤ i → i < 322944 → goodGap i=true := check_join PredecessorsAt322816 PredecessorsAt322880
theorem PredecessorsAt322944To323072 : ∀ i, 322944 ≤ i → i < 323072 → goodGap i=true := check_join PredecessorsAt322944 PredecessorsAt323008
theorem PredecessorsAt322816To323072 : ∀ i, 322816 ≤ i → i < 323072 → goodGap i=true := check_join PredecessorsAt322816To322944 PredecessorsAt322944To323072
theorem PredecessorsAt322560To323072 : ∀ i, 322560 ≤ i → i < 323072 → goodGap i=true := check_join PredecessorsAt322560To322816 PredecessorsAt322816To323072
theorem PredecessorsAt323072To323200 : ∀ i, 323072 ≤ i → i < 323200 → goodGap i=true := check_join PredecessorsAt323072 PredecessorsAt323136
theorem PredecessorsAt323200To323328 : ∀ i, 323200 ≤ i → i < 323328 → goodGap i=true := check_join PredecessorsAt323200 PredecessorsAt323264
theorem PredecessorsAt323072To323328 : ∀ i, 323072 ≤ i → i < 323328 → goodGap i=true := check_join PredecessorsAt323072To323200 PredecessorsAt323200To323328
theorem PredecessorsAt323328To323456 : ∀ i, 323328 ≤ i → i < 323456 → goodGap i=true := check_join PredecessorsAt323328 PredecessorsAt323392
theorem PredecessorsAt323456To323584 : ∀ i, 323456 ≤ i → i < 323584 → goodGap i=true := check_join PredecessorsAt323456 PredecessorsAt323520
theorem PredecessorsAt323328To323584 : ∀ i, 323328 ≤ i → i < 323584 → goodGap i=true := check_join PredecessorsAt323328To323456 PredecessorsAt323456To323584
theorem PredecessorsAt323072To323584 : ∀ i, 323072 ≤ i → i < 323584 → goodGap i=true := check_join PredecessorsAt323072To323328 PredecessorsAt323328To323584
theorem PredecessorsAt322560To323584 : ∀ i, 322560 ≤ i → i < 323584 → goodGap i=true := check_join PredecessorsAt322560To323072 PredecessorsAt323072To323584
theorem PredecessorsAt321536To323584 : ∀ i, 321536 ≤ i → i < 323584 → goodGap i=true := check_join PredecessorsAt321536To322560 PredecessorsAt322560To323584
end FiroozCount.BaseLookups15
