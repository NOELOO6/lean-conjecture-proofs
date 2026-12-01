import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt65536 : ∀ i, 65536 ≤ i → i < 65600 → goodGap i=true := batchCheck_ok _ 65536 64 (by decide +kernel)
theorem PredecessorsAt65600 : ∀ i, 65600 ≤ i → i < 65664 → goodGap i=true := batchCheck_ok _ 65600 64 (by decide +kernel)
theorem PredecessorsAt65664 : ∀ i, 65664 ≤ i → i < 65728 → goodGap i=true := batchCheck_ok _ 65664 64 (by decide +kernel)
theorem PredecessorsAt65728 : ∀ i, 65728 ≤ i → i < 65792 → goodGap i=true := batchCheck_ok _ 65728 64 (by decide +kernel)
theorem PredecessorsAt65792 : ∀ i, 65792 ≤ i → i < 65856 → goodGap i=true := batchCheck_ok _ 65792 64 (by decide +kernel)
theorem PredecessorsAt65856 : ∀ i, 65856 ≤ i → i < 65920 → goodGap i=true := batchCheck_ok _ 65856 64 (by decide +kernel)
theorem PredecessorsAt65920 : ∀ i, 65920 ≤ i → i < 65984 → goodGap i=true := batchCheck_ok _ 65920 64 (by decide +kernel)
theorem PredecessorsAt65984 : ∀ i, 65984 ≤ i → i < 66048 → goodGap i=true := batchCheck_ok _ 65984 64 (by decide +kernel)
theorem PredecessorsAt66048 : ∀ i, 66048 ≤ i → i < 66112 → goodGap i=true := batchCheck_ok _ 66048 64 (by decide +kernel)
theorem PredecessorsAt66112 : ∀ i, 66112 ≤ i → i < 66176 → goodGap i=true := batchCheck_ok _ 66112 64 (by decide +kernel)
theorem PredecessorsAt66176 : ∀ i, 66176 ≤ i → i < 66240 → goodGap i=true := batchCheck_ok _ 66176 64 (by decide +kernel)
theorem PredecessorsAt66240 : ∀ i, 66240 ≤ i → i < 66304 → goodGap i=true := batchCheck_ok _ 66240 64 (by decide +kernel)
theorem PredecessorsAt66304 : ∀ i, 66304 ≤ i → i < 66368 → goodGap i=true := batchCheck_ok _ 66304 64 (by decide +kernel)
theorem PredecessorsAt66368 : ∀ i, 66368 ≤ i → i < 66432 → goodGap i=true := batchCheck_ok _ 66368 64 (by decide +kernel)
theorem PredecessorsAt66432 : ∀ i, 66432 ≤ i → i < 66496 → goodGap i=true := batchCheck_ok _ 66432 64 (by decide +kernel)
theorem PredecessorsAt66496 : ∀ i, 66496 ≤ i → i < 66560 → goodGap i=true := batchCheck_ok _ 66496 64 (by decide +kernel)
theorem PredecessorsAt66560 : ∀ i, 66560 ≤ i → i < 66624 → goodGap i=true := batchCheck_ok _ 66560 64 (by decide +kernel)
theorem PredecessorsAt66624 : ∀ i, 66624 ≤ i → i < 66688 → goodGap i=true := batchCheck_ok _ 66624 64 (by decide +kernel)
theorem PredecessorsAt66688 : ∀ i, 66688 ≤ i → i < 66752 → goodGap i=true := batchCheck_ok _ 66688 64 (by decide +kernel)
theorem PredecessorsAt66752 : ∀ i, 66752 ≤ i → i < 66816 → goodGap i=true := batchCheck_ok _ 66752 64 (by decide +kernel)
theorem PredecessorsAt66816 : ∀ i, 66816 ≤ i → i < 66880 → goodGap i=true := batchCheck_ok _ 66816 64 (by decide +kernel)
theorem PredecessorsAt66880 : ∀ i, 66880 ≤ i → i < 66944 → goodGap i=true := batchCheck_ok _ 66880 64 (by decide +kernel)
theorem PredecessorsAt66944 : ∀ i, 66944 ≤ i → i < 67008 → goodGap i=true := batchCheck_ok _ 66944 64 (by decide +kernel)
theorem PredecessorsAt67008 : ∀ i, 67008 ≤ i → i < 67072 → goodGap i=true := batchCheck_ok _ 67008 64 (by decide +kernel)
theorem PredecessorsAt67072 : ∀ i, 67072 ≤ i → i < 67136 → goodGap i=true := batchCheck_ok _ 67072 64 (by decide +kernel)
theorem PredecessorsAt67136 : ∀ i, 67136 ≤ i → i < 67200 → goodGap i=true := batchCheck_ok _ 67136 64 (by decide +kernel)
theorem PredecessorsAt67200 : ∀ i, 67200 ≤ i → i < 67264 → goodGap i=true := batchCheck_ok _ 67200 64 (by decide +kernel)
theorem PredecessorsAt67264 : ∀ i, 67264 ≤ i → i < 67328 → goodGap i=true := batchCheck_ok _ 67264 64 (by decide +kernel)
theorem PredecessorsAt67328 : ∀ i, 67328 ≤ i → i < 67392 → goodGap i=true := batchCheck_ok _ 67328 64 (by decide +kernel)
theorem PredecessorsAt67392 : ∀ i, 67392 ≤ i → i < 67456 → goodGap i=true := batchCheck_ok _ 67392 64 (by decide +kernel)
theorem PredecessorsAt67456 : ∀ i, 67456 ≤ i → i < 67520 → goodGap i=true := batchCheck_ok _ 67456 64 (by decide +kernel)
theorem PredecessorsAt67520 : ∀ i, 67520 ≤ i → i < 67584 → goodGap i=true := batchCheck_ok _ 67520 64 (by decide +kernel)
theorem PredecessorsAt65536To65664 : ∀ i, 65536 ≤ i → i < 65664 → goodGap i=true := check_join PredecessorsAt65536 PredecessorsAt65600
theorem PredecessorsAt65664To65792 : ∀ i, 65664 ≤ i → i < 65792 → goodGap i=true := check_join PredecessorsAt65664 PredecessorsAt65728
theorem PredecessorsAt65536To65792 : ∀ i, 65536 ≤ i → i < 65792 → goodGap i=true := check_join PredecessorsAt65536To65664 PredecessorsAt65664To65792
theorem PredecessorsAt65792To65920 : ∀ i, 65792 ≤ i → i < 65920 → goodGap i=true := check_join PredecessorsAt65792 PredecessorsAt65856
theorem PredecessorsAt65920To66048 : ∀ i, 65920 ≤ i → i < 66048 → goodGap i=true := check_join PredecessorsAt65920 PredecessorsAt65984
theorem PredecessorsAt65792To66048 : ∀ i, 65792 ≤ i → i < 66048 → goodGap i=true := check_join PredecessorsAt65792To65920 PredecessorsAt65920To66048
theorem PredecessorsAt65536To66048 : ∀ i, 65536 ≤ i → i < 66048 → goodGap i=true := check_join PredecessorsAt65536To65792 PredecessorsAt65792To66048
theorem PredecessorsAt66048To66176 : ∀ i, 66048 ≤ i → i < 66176 → goodGap i=true := check_join PredecessorsAt66048 PredecessorsAt66112
theorem PredecessorsAt66176To66304 : ∀ i, 66176 ≤ i → i < 66304 → goodGap i=true := check_join PredecessorsAt66176 PredecessorsAt66240
theorem PredecessorsAt66048To66304 : ∀ i, 66048 ≤ i → i < 66304 → goodGap i=true := check_join PredecessorsAt66048To66176 PredecessorsAt66176To66304
theorem PredecessorsAt66304To66432 : ∀ i, 66304 ≤ i → i < 66432 → goodGap i=true := check_join PredecessorsAt66304 PredecessorsAt66368
theorem PredecessorsAt66432To66560 : ∀ i, 66432 ≤ i → i < 66560 → goodGap i=true := check_join PredecessorsAt66432 PredecessorsAt66496
theorem PredecessorsAt66304To66560 : ∀ i, 66304 ≤ i → i < 66560 → goodGap i=true := check_join PredecessorsAt66304To66432 PredecessorsAt66432To66560
theorem PredecessorsAt66048To66560 : ∀ i, 66048 ≤ i → i < 66560 → goodGap i=true := check_join PredecessorsAt66048To66304 PredecessorsAt66304To66560
theorem PredecessorsAt65536To66560 : ∀ i, 65536 ≤ i → i < 66560 → goodGap i=true := check_join PredecessorsAt65536To66048 PredecessorsAt66048To66560
theorem PredecessorsAt66560To66688 : ∀ i, 66560 ≤ i → i < 66688 → goodGap i=true := check_join PredecessorsAt66560 PredecessorsAt66624
theorem PredecessorsAt66688To66816 : ∀ i, 66688 ≤ i → i < 66816 → goodGap i=true := check_join PredecessorsAt66688 PredecessorsAt66752
theorem PredecessorsAt66560To66816 : ∀ i, 66560 ≤ i → i < 66816 → goodGap i=true := check_join PredecessorsAt66560To66688 PredecessorsAt66688To66816
theorem PredecessorsAt66816To66944 : ∀ i, 66816 ≤ i → i < 66944 → goodGap i=true := check_join PredecessorsAt66816 PredecessorsAt66880
theorem PredecessorsAt66944To67072 : ∀ i, 66944 ≤ i → i < 67072 → goodGap i=true := check_join PredecessorsAt66944 PredecessorsAt67008
theorem PredecessorsAt66816To67072 : ∀ i, 66816 ≤ i → i < 67072 → goodGap i=true := check_join PredecessorsAt66816To66944 PredecessorsAt66944To67072
theorem PredecessorsAt66560To67072 : ∀ i, 66560 ≤ i → i < 67072 → goodGap i=true := check_join PredecessorsAt66560To66816 PredecessorsAt66816To67072
theorem PredecessorsAt67072To67200 : ∀ i, 67072 ≤ i → i < 67200 → goodGap i=true := check_join PredecessorsAt67072 PredecessorsAt67136
theorem PredecessorsAt67200To67328 : ∀ i, 67200 ≤ i → i < 67328 → goodGap i=true := check_join PredecessorsAt67200 PredecessorsAt67264
theorem PredecessorsAt67072To67328 : ∀ i, 67072 ≤ i → i < 67328 → goodGap i=true := check_join PredecessorsAt67072To67200 PredecessorsAt67200To67328
theorem PredecessorsAt67328To67456 : ∀ i, 67328 ≤ i → i < 67456 → goodGap i=true := check_join PredecessorsAt67328 PredecessorsAt67392
theorem PredecessorsAt67456To67584 : ∀ i, 67456 ≤ i → i < 67584 → goodGap i=true := check_join PredecessorsAt67456 PredecessorsAt67520
theorem PredecessorsAt67328To67584 : ∀ i, 67328 ≤ i → i < 67584 → goodGap i=true := check_join PredecessorsAt67328To67456 PredecessorsAt67456To67584
theorem PredecessorsAt67072To67584 : ∀ i, 67072 ≤ i → i < 67584 → goodGap i=true := check_join PredecessorsAt67072To67328 PredecessorsAt67328To67584
theorem PredecessorsAt66560To67584 : ∀ i, 66560 ≤ i → i < 67584 → goodGap i=true := check_join PredecessorsAt66560To67072 PredecessorsAt67072To67584
theorem PredecessorsAt65536To67584 : ∀ i, 65536 ≤ i → i < 67584 → goodGap i=true := check_join PredecessorsAt65536To66560 PredecessorsAt66560To67584
end FiroozCount.BaseLookups15
