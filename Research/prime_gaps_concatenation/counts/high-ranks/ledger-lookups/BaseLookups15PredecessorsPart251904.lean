import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt251904 : ∀ i, 251904 ≤ i → i < 251968 → goodGap i=true := batchCheck_ok _ 251904 64 (by decide +kernel)
theorem PredecessorsAt251968 : ∀ i, 251968 ≤ i → i < 252032 → goodGap i=true := batchCheck_ok _ 251968 64 (by decide +kernel)
theorem PredecessorsAt252032 : ∀ i, 252032 ≤ i → i < 252096 → goodGap i=true := batchCheck_ok _ 252032 64 (by decide +kernel)
theorem PredecessorsAt252096 : ∀ i, 252096 ≤ i → i < 252160 → goodGap i=true := batchCheck_ok _ 252096 64 (by decide +kernel)
theorem PredecessorsAt252160 : ∀ i, 252160 ≤ i → i < 252224 → goodGap i=true := batchCheck_ok _ 252160 64 (by decide +kernel)
theorem PredecessorsAt252224 : ∀ i, 252224 ≤ i → i < 252288 → goodGap i=true := batchCheck_ok _ 252224 64 (by decide +kernel)
theorem PredecessorsAt252288 : ∀ i, 252288 ≤ i → i < 252352 → goodGap i=true := batchCheck_ok _ 252288 64 (by decide +kernel)
theorem PredecessorsAt252352 : ∀ i, 252352 ≤ i → i < 252416 → goodGap i=true := batchCheck_ok _ 252352 64 (by decide +kernel)
theorem PredecessorsAt252416 : ∀ i, 252416 ≤ i → i < 252480 → goodGap i=true := batchCheck_ok _ 252416 64 (by decide +kernel)
theorem PredecessorsAt252480 : ∀ i, 252480 ≤ i → i < 252544 → goodGap i=true := batchCheck_ok _ 252480 64 (by decide +kernel)
theorem PredecessorsAt252544 : ∀ i, 252544 ≤ i → i < 252608 → goodGap i=true := batchCheck_ok _ 252544 64 (by decide +kernel)
theorem PredecessorsAt252608 : ∀ i, 252608 ≤ i → i < 252672 → goodGap i=true := batchCheck_ok _ 252608 64 (by decide +kernel)
theorem PredecessorsAt252672 : ∀ i, 252672 ≤ i → i < 252736 → goodGap i=true := batchCheck_ok _ 252672 64 (by decide +kernel)
theorem PredecessorsAt252736 : ∀ i, 252736 ≤ i → i < 252800 → goodGap i=true := batchCheck_ok _ 252736 64 (by decide +kernel)
theorem PredecessorsAt252800 : ∀ i, 252800 ≤ i → i < 252864 → goodGap i=true := batchCheck_ok _ 252800 64 (by decide +kernel)
theorem PredecessorsAt252864 : ∀ i, 252864 ≤ i → i < 252928 → goodGap i=true := batchCheck_ok _ 252864 64 (by decide +kernel)
theorem PredecessorsAt252928 : ∀ i, 252928 ≤ i → i < 252992 → goodGap i=true := batchCheck_ok _ 252928 64 (by decide +kernel)
theorem PredecessorsAt252992 : ∀ i, 252992 ≤ i → i < 253056 → goodGap i=true := batchCheck_ok _ 252992 64 (by decide +kernel)
theorem PredecessorsAt253056 : ∀ i, 253056 ≤ i → i < 253120 → goodGap i=true := batchCheck_ok _ 253056 64 (by decide +kernel)
theorem PredecessorsAt253120 : ∀ i, 253120 ≤ i → i < 253184 → goodGap i=true := batchCheck_ok _ 253120 64 (by decide +kernel)
theorem PredecessorsAt253184 : ∀ i, 253184 ≤ i → i < 253248 → goodGap i=true := batchCheck_ok _ 253184 64 (by decide +kernel)
theorem PredecessorsAt253248 : ∀ i, 253248 ≤ i → i < 253312 → goodGap i=true := batchCheck_ok _ 253248 64 (by decide +kernel)
theorem PredecessorsAt253312 : ∀ i, 253312 ≤ i → i < 253376 → goodGap i=true := batchCheck_ok _ 253312 64 (by decide +kernel)
theorem PredecessorsAt253376 : ∀ i, 253376 ≤ i → i < 253440 → goodGap i=true := batchCheck_ok _ 253376 64 (by decide +kernel)
theorem PredecessorsAt253440 : ∀ i, 253440 ≤ i → i < 253504 → goodGap i=true := batchCheck_ok _ 253440 64 (by decide +kernel)
theorem PredecessorsAt253504 : ∀ i, 253504 ≤ i → i < 253568 → goodGap i=true := batchCheck_ok _ 253504 64 (by decide +kernel)
theorem PredecessorsAt253568 : ∀ i, 253568 ≤ i → i < 253632 → goodGap i=true := batchCheck_ok _ 253568 64 (by decide +kernel)
theorem PredecessorsAt253632 : ∀ i, 253632 ≤ i → i < 253696 → goodGap i=true := batchCheck_ok _ 253632 64 (by decide +kernel)
theorem PredecessorsAt253696 : ∀ i, 253696 ≤ i → i < 253760 → goodGap i=true := batchCheck_ok _ 253696 64 (by decide +kernel)
theorem PredecessorsAt253760 : ∀ i, 253760 ≤ i → i < 253824 → goodGap i=true := batchCheck_ok _ 253760 64 (by decide +kernel)
theorem PredecessorsAt253824 : ∀ i, 253824 ≤ i → i < 253888 → goodGap i=true := batchCheck_ok _ 253824 64 (by decide +kernel)
theorem PredecessorsAt253888 : ∀ i, 253888 ≤ i → i < 253952 → goodGap i=true := batchCheck_ok _ 253888 64 (by decide +kernel)
theorem PredecessorsAt251904To252032 : ∀ i, 251904 ≤ i → i < 252032 → goodGap i=true := check_join PredecessorsAt251904 PredecessorsAt251968
theorem PredecessorsAt252032To252160 : ∀ i, 252032 ≤ i → i < 252160 → goodGap i=true := check_join PredecessorsAt252032 PredecessorsAt252096
theorem PredecessorsAt251904To252160 : ∀ i, 251904 ≤ i → i < 252160 → goodGap i=true := check_join PredecessorsAt251904To252032 PredecessorsAt252032To252160
theorem PredecessorsAt252160To252288 : ∀ i, 252160 ≤ i → i < 252288 → goodGap i=true := check_join PredecessorsAt252160 PredecessorsAt252224
theorem PredecessorsAt252288To252416 : ∀ i, 252288 ≤ i → i < 252416 → goodGap i=true := check_join PredecessorsAt252288 PredecessorsAt252352
theorem PredecessorsAt252160To252416 : ∀ i, 252160 ≤ i → i < 252416 → goodGap i=true := check_join PredecessorsAt252160To252288 PredecessorsAt252288To252416
theorem PredecessorsAt251904To252416 : ∀ i, 251904 ≤ i → i < 252416 → goodGap i=true := check_join PredecessorsAt251904To252160 PredecessorsAt252160To252416
theorem PredecessorsAt252416To252544 : ∀ i, 252416 ≤ i → i < 252544 → goodGap i=true := check_join PredecessorsAt252416 PredecessorsAt252480
theorem PredecessorsAt252544To252672 : ∀ i, 252544 ≤ i → i < 252672 → goodGap i=true := check_join PredecessorsAt252544 PredecessorsAt252608
theorem PredecessorsAt252416To252672 : ∀ i, 252416 ≤ i → i < 252672 → goodGap i=true := check_join PredecessorsAt252416To252544 PredecessorsAt252544To252672
theorem PredecessorsAt252672To252800 : ∀ i, 252672 ≤ i → i < 252800 → goodGap i=true := check_join PredecessorsAt252672 PredecessorsAt252736
theorem PredecessorsAt252800To252928 : ∀ i, 252800 ≤ i → i < 252928 → goodGap i=true := check_join PredecessorsAt252800 PredecessorsAt252864
theorem PredecessorsAt252672To252928 : ∀ i, 252672 ≤ i → i < 252928 → goodGap i=true := check_join PredecessorsAt252672To252800 PredecessorsAt252800To252928
theorem PredecessorsAt252416To252928 : ∀ i, 252416 ≤ i → i < 252928 → goodGap i=true := check_join PredecessorsAt252416To252672 PredecessorsAt252672To252928
theorem PredecessorsAt251904To252928 : ∀ i, 251904 ≤ i → i < 252928 → goodGap i=true := check_join PredecessorsAt251904To252416 PredecessorsAt252416To252928
theorem PredecessorsAt252928To253056 : ∀ i, 252928 ≤ i → i < 253056 → goodGap i=true := check_join PredecessorsAt252928 PredecessorsAt252992
theorem PredecessorsAt253056To253184 : ∀ i, 253056 ≤ i → i < 253184 → goodGap i=true := check_join PredecessorsAt253056 PredecessorsAt253120
theorem PredecessorsAt252928To253184 : ∀ i, 252928 ≤ i → i < 253184 → goodGap i=true := check_join PredecessorsAt252928To253056 PredecessorsAt253056To253184
theorem PredecessorsAt253184To253312 : ∀ i, 253184 ≤ i → i < 253312 → goodGap i=true := check_join PredecessorsAt253184 PredecessorsAt253248
theorem PredecessorsAt253312To253440 : ∀ i, 253312 ≤ i → i < 253440 → goodGap i=true := check_join PredecessorsAt253312 PredecessorsAt253376
theorem PredecessorsAt253184To253440 : ∀ i, 253184 ≤ i → i < 253440 → goodGap i=true := check_join PredecessorsAt253184To253312 PredecessorsAt253312To253440
theorem PredecessorsAt252928To253440 : ∀ i, 252928 ≤ i → i < 253440 → goodGap i=true := check_join PredecessorsAt252928To253184 PredecessorsAt253184To253440
theorem PredecessorsAt253440To253568 : ∀ i, 253440 ≤ i → i < 253568 → goodGap i=true := check_join PredecessorsAt253440 PredecessorsAt253504
theorem PredecessorsAt253568To253696 : ∀ i, 253568 ≤ i → i < 253696 → goodGap i=true := check_join PredecessorsAt253568 PredecessorsAt253632
theorem PredecessorsAt253440To253696 : ∀ i, 253440 ≤ i → i < 253696 → goodGap i=true := check_join PredecessorsAt253440To253568 PredecessorsAt253568To253696
theorem PredecessorsAt253696To253824 : ∀ i, 253696 ≤ i → i < 253824 → goodGap i=true := check_join PredecessorsAt253696 PredecessorsAt253760
theorem PredecessorsAt253824To253952 : ∀ i, 253824 ≤ i → i < 253952 → goodGap i=true := check_join PredecessorsAt253824 PredecessorsAt253888
theorem PredecessorsAt253696To253952 : ∀ i, 253696 ≤ i → i < 253952 → goodGap i=true := check_join PredecessorsAt253696To253824 PredecessorsAt253824To253952
theorem PredecessorsAt253440To253952 : ∀ i, 253440 ≤ i → i < 253952 → goodGap i=true := check_join PredecessorsAt253440To253696 PredecessorsAt253696To253952
theorem PredecessorsAt252928To253952 : ∀ i, 252928 ≤ i → i < 253952 → goodGap i=true := check_join PredecessorsAt252928To253440 PredecessorsAt253440To253952
theorem PredecessorsAt251904To253952 : ∀ i, 251904 ≤ i → i < 253952 → goodGap i=true := check_join PredecessorsAt251904To252928 PredecessorsAt252928To253952
end FiroozCount.BaseLookups15
