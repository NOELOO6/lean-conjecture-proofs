import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt180224 : ∀ i, 180224 ≤ i → i < 180288 → goodGap i=true := batchCheck_ok _ 180224 64 (by decide +kernel)
theorem PredecessorsAt180288 : ∀ i, 180288 ≤ i → i < 180352 → goodGap i=true := batchCheck_ok _ 180288 64 (by decide +kernel)
theorem PredecessorsAt180352 : ∀ i, 180352 ≤ i → i < 180416 → goodGap i=true := batchCheck_ok _ 180352 64 (by decide +kernel)
theorem PredecessorsAt180416 : ∀ i, 180416 ≤ i → i < 180480 → goodGap i=true := batchCheck_ok _ 180416 64 (by decide +kernel)
theorem PredecessorsAt180480 : ∀ i, 180480 ≤ i → i < 180544 → goodGap i=true := batchCheck_ok _ 180480 64 (by decide +kernel)
theorem PredecessorsAt180544 : ∀ i, 180544 ≤ i → i < 180608 → goodGap i=true := batchCheck_ok _ 180544 64 (by decide +kernel)
theorem PredecessorsAt180608 : ∀ i, 180608 ≤ i → i < 180672 → goodGap i=true := batchCheck_ok _ 180608 64 (by decide +kernel)
theorem PredecessorsAt180672 : ∀ i, 180672 ≤ i → i < 180736 → goodGap i=true := batchCheck_ok _ 180672 64 (by decide +kernel)
theorem PredecessorsAt180736 : ∀ i, 180736 ≤ i → i < 180800 → goodGap i=true := batchCheck_ok _ 180736 64 (by decide +kernel)
theorem PredecessorsAt180800 : ∀ i, 180800 ≤ i → i < 180864 → goodGap i=true := batchCheck_ok _ 180800 64 (by decide +kernel)
theorem PredecessorsAt180864 : ∀ i, 180864 ≤ i → i < 180928 → goodGap i=true := batchCheck_ok _ 180864 64 (by decide +kernel)
theorem PredecessorsAt180928 : ∀ i, 180928 ≤ i → i < 180992 → goodGap i=true := batchCheck_ok _ 180928 64 (by decide +kernel)
theorem PredecessorsAt180992 : ∀ i, 180992 ≤ i → i < 181056 → goodGap i=true := batchCheck_ok _ 180992 64 (by decide +kernel)
theorem PredecessorsAt181056 : ∀ i, 181056 ≤ i → i < 181120 → goodGap i=true := batchCheck_ok _ 181056 64 (by decide +kernel)
theorem PredecessorsAt181120 : ∀ i, 181120 ≤ i → i < 181184 → goodGap i=true := batchCheck_ok _ 181120 64 (by decide +kernel)
theorem PredecessorsAt181184 : ∀ i, 181184 ≤ i → i < 181248 → goodGap i=true := batchCheck_ok _ 181184 64 (by decide +kernel)
theorem PredecessorsAt181248 : ∀ i, 181248 ≤ i → i < 181312 → goodGap i=true := batchCheck_ok _ 181248 64 (by decide +kernel)
theorem PredecessorsAt181312 : ∀ i, 181312 ≤ i → i < 181376 → goodGap i=true := batchCheck_ok _ 181312 64 (by decide +kernel)
theorem PredecessorsAt181376 : ∀ i, 181376 ≤ i → i < 181440 → goodGap i=true := batchCheck_ok _ 181376 64 (by decide +kernel)
theorem PredecessorsAt181440 : ∀ i, 181440 ≤ i → i < 181504 → goodGap i=true := batchCheck_ok _ 181440 64 (by decide +kernel)
theorem PredecessorsAt181504 : ∀ i, 181504 ≤ i → i < 181568 → goodGap i=true := batchCheck_ok _ 181504 64 (by decide +kernel)
theorem PredecessorsAt181568 : ∀ i, 181568 ≤ i → i < 181632 → goodGap i=true := batchCheck_ok _ 181568 64 (by decide +kernel)
theorem PredecessorsAt181632 : ∀ i, 181632 ≤ i → i < 181696 → goodGap i=true := batchCheck_ok _ 181632 64 (by decide +kernel)
theorem PredecessorsAt181696 : ∀ i, 181696 ≤ i → i < 181760 → goodGap i=true := batchCheck_ok _ 181696 64 (by decide +kernel)
theorem PredecessorsAt181760 : ∀ i, 181760 ≤ i → i < 181824 → goodGap i=true := batchCheck_ok _ 181760 64 (by decide +kernel)
theorem PredecessorsAt181824 : ∀ i, 181824 ≤ i → i < 181888 → goodGap i=true := batchCheck_ok _ 181824 64 (by decide +kernel)
theorem PredecessorsAt181888 : ∀ i, 181888 ≤ i → i < 181952 → goodGap i=true := batchCheck_ok _ 181888 64 (by decide +kernel)
theorem PredecessorsAt181952 : ∀ i, 181952 ≤ i → i < 182016 → goodGap i=true := batchCheck_ok _ 181952 64 (by decide +kernel)
theorem PredecessorsAt182016 : ∀ i, 182016 ≤ i → i < 182080 → goodGap i=true := batchCheck_ok _ 182016 64 (by decide +kernel)
theorem PredecessorsAt182080 : ∀ i, 182080 ≤ i → i < 182144 → goodGap i=true := batchCheck_ok _ 182080 64 (by decide +kernel)
theorem PredecessorsAt182144 : ∀ i, 182144 ≤ i → i < 182208 → goodGap i=true := batchCheck_ok _ 182144 64 (by decide +kernel)
theorem PredecessorsAt182208 : ∀ i, 182208 ≤ i → i < 182272 → goodGap i=true := batchCheck_ok _ 182208 64 (by decide +kernel)
theorem PredecessorsAt180224To180352 : ∀ i, 180224 ≤ i → i < 180352 → goodGap i=true := check_join PredecessorsAt180224 PredecessorsAt180288
theorem PredecessorsAt180352To180480 : ∀ i, 180352 ≤ i → i < 180480 → goodGap i=true := check_join PredecessorsAt180352 PredecessorsAt180416
theorem PredecessorsAt180224To180480 : ∀ i, 180224 ≤ i → i < 180480 → goodGap i=true := check_join PredecessorsAt180224To180352 PredecessorsAt180352To180480
theorem PredecessorsAt180480To180608 : ∀ i, 180480 ≤ i → i < 180608 → goodGap i=true := check_join PredecessorsAt180480 PredecessorsAt180544
theorem PredecessorsAt180608To180736 : ∀ i, 180608 ≤ i → i < 180736 → goodGap i=true := check_join PredecessorsAt180608 PredecessorsAt180672
theorem PredecessorsAt180480To180736 : ∀ i, 180480 ≤ i → i < 180736 → goodGap i=true := check_join PredecessorsAt180480To180608 PredecessorsAt180608To180736
theorem PredecessorsAt180224To180736 : ∀ i, 180224 ≤ i → i < 180736 → goodGap i=true := check_join PredecessorsAt180224To180480 PredecessorsAt180480To180736
theorem PredecessorsAt180736To180864 : ∀ i, 180736 ≤ i → i < 180864 → goodGap i=true := check_join PredecessorsAt180736 PredecessorsAt180800
theorem PredecessorsAt180864To180992 : ∀ i, 180864 ≤ i → i < 180992 → goodGap i=true := check_join PredecessorsAt180864 PredecessorsAt180928
theorem PredecessorsAt180736To180992 : ∀ i, 180736 ≤ i → i < 180992 → goodGap i=true := check_join PredecessorsAt180736To180864 PredecessorsAt180864To180992
theorem PredecessorsAt180992To181120 : ∀ i, 180992 ≤ i → i < 181120 → goodGap i=true := check_join PredecessorsAt180992 PredecessorsAt181056
theorem PredecessorsAt181120To181248 : ∀ i, 181120 ≤ i → i < 181248 → goodGap i=true := check_join PredecessorsAt181120 PredecessorsAt181184
theorem PredecessorsAt180992To181248 : ∀ i, 180992 ≤ i → i < 181248 → goodGap i=true := check_join PredecessorsAt180992To181120 PredecessorsAt181120To181248
theorem PredecessorsAt180736To181248 : ∀ i, 180736 ≤ i → i < 181248 → goodGap i=true := check_join PredecessorsAt180736To180992 PredecessorsAt180992To181248
theorem PredecessorsAt180224To181248 : ∀ i, 180224 ≤ i → i < 181248 → goodGap i=true := check_join PredecessorsAt180224To180736 PredecessorsAt180736To181248
theorem PredecessorsAt181248To181376 : ∀ i, 181248 ≤ i → i < 181376 → goodGap i=true := check_join PredecessorsAt181248 PredecessorsAt181312
theorem PredecessorsAt181376To181504 : ∀ i, 181376 ≤ i → i < 181504 → goodGap i=true := check_join PredecessorsAt181376 PredecessorsAt181440
theorem PredecessorsAt181248To181504 : ∀ i, 181248 ≤ i → i < 181504 → goodGap i=true := check_join PredecessorsAt181248To181376 PredecessorsAt181376To181504
theorem PredecessorsAt181504To181632 : ∀ i, 181504 ≤ i → i < 181632 → goodGap i=true := check_join PredecessorsAt181504 PredecessorsAt181568
theorem PredecessorsAt181632To181760 : ∀ i, 181632 ≤ i → i < 181760 → goodGap i=true := check_join PredecessorsAt181632 PredecessorsAt181696
theorem PredecessorsAt181504To181760 : ∀ i, 181504 ≤ i → i < 181760 → goodGap i=true := check_join PredecessorsAt181504To181632 PredecessorsAt181632To181760
theorem PredecessorsAt181248To181760 : ∀ i, 181248 ≤ i → i < 181760 → goodGap i=true := check_join PredecessorsAt181248To181504 PredecessorsAt181504To181760
theorem PredecessorsAt181760To181888 : ∀ i, 181760 ≤ i → i < 181888 → goodGap i=true := check_join PredecessorsAt181760 PredecessorsAt181824
theorem PredecessorsAt181888To182016 : ∀ i, 181888 ≤ i → i < 182016 → goodGap i=true := check_join PredecessorsAt181888 PredecessorsAt181952
theorem PredecessorsAt181760To182016 : ∀ i, 181760 ≤ i → i < 182016 → goodGap i=true := check_join PredecessorsAt181760To181888 PredecessorsAt181888To182016
theorem PredecessorsAt182016To182144 : ∀ i, 182016 ≤ i → i < 182144 → goodGap i=true := check_join PredecessorsAt182016 PredecessorsAt182080
theorem PredecessorsAt182144To182272 : ∀ i, 182144 ≤ i → i < 182272 → goodGap i=true := check_join PredecessorsAt182144 PredecessorsAt182208
theorem PredecessorsAt182016To182272 : ∀ i, 182016 ≤ i → i < 182272 → goodGap i=true := check_join PredecessorsAt182016To182144 PredecessorsAt182144To182272
theorem PredecessorsAt181760To182272 : ∀ i, 181760 ≤ i → i < 182272 → goodGap i=true := check_join PredecessorsAt181760To182016 PredecessorsAt182016To182272
theorem PredecessorsAt181248To182272 : ∀ i, 181248 ≤ i → i < 182272 → goodGap i=true := check_join PredecessorsAt181248To181760 PredecessorsAt181760To182272
theorem PredecessorsAt180224To182272 : ∀ i, 180224 ≤ i → i < 182272 → goodGap i=true := check_join PredecessorsAt180224To181248 PredecessorsAt181248To182272
end FiroozCount.BaseLookups15
