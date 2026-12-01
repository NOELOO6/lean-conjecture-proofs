import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt51200 : ∀ i, 51200 ≤ i → i < 51264 → goodGap i=true := batchCheck_ok _ 51200 64 (by decide +kernel)
theorem PredecessorsAt51264 : ∀ i, 51264 ≤ i → i < 51328 → goodGap i=true := batchCheck_ok _ 51264 64 (by decide +kernel)
theorem PredecessorsAt51328 : ∀ i, 51328 ≤ i → i < 51392 → goodGap i=true := batchCheck_ok _ 51328 64 (by decide +kernel)
theorem PredecessorsAt51392 : ∀ i, 51392 ≤ i → i < 51456 → goodGap i=true := batchCheck_ok _ 51392 64 (by decide +kernel)
theorem PredecessorsAt51456 : ∀ i, 51456 ≤ i → i < 51520 → goodGap i=true := batchCheck_ok _ 51456 64 (by decide +kernel)
theorem PredecessorsAt51520 : ∀ i, 51520 ≤ i → i < 51584 → goodGap i=true := batchCheck_ok _ 51520 64 (by decide +kernel)
theorem PredecessorsAt51584 : ∀ i, 51584 ≤ i → i < 51648 → goodGap i=true := batchCheck_ok _ 51584 64 (by decide +kernel)
theorem PredecessorsAt51648 : ∀ i, 51648 ≤ i → i < 51712 → goodGap i=true := batchCheck_ok _ 51648 64 (by decide +kernel)
theorem PredecessorsAt51712 : ∀ i, 51712 ≤ i → i < 51776 → goodGap i=true := batchCheck_ok _ 51712 64 (by decide +kernel)
theorem PredecessorsAt51776 : ∀ i, 51776 ≤ i → i < 51840 → goodGap i=true := batchCheck_ok _ 51776 64 (by decide +kernel)
theorem PredecessorsAt51840 : ∀ i, 51840 ≤ i → i < 51904 → goodGap i=true := batchCheck_ok _ 51840 64 (by decide +kernel)
theorem PredecessorsAt51904 : ∀ i, 51904 ≤ i → i < 51968 → goodGap i=true := batchCheck_ok _ 51904 64 (by decide +kernel)
theorem PredecessorsAt51968 : ∀ i, 51968 ≤ i → i < 52032 → goodGap i=true := batchCheck_ok _ 51968 64 (by decide +kernel)
theorem PredecessorsAt52032 : ∀ i, 52032 ≤ i → i < 52096 → goodGap i=true := batchCheck_ok _ 52032 64 (by decide +kernel)
theorem PredecessorsAt52096 : ∀ i, 52096 ≤ i → i < 52160 → goodGap i=true := batchCheck_ok _ 52096 64 (by decide +kernel)
theorem PredecessorsAt52160 : ∀ i, 52160 ≤ i → i < 52224 → goodGap i=true := batchCheck_ok _ 52160 64 (by decide +kernel)
theorem PredecessorsAt52224 : ∀ i, 52224 ≤ i → i < 52288 → goodGap i=true := batchCheck_ok _ 52224 64 (by decide +kernel)
theorem PredecessorsAt52288 : ∀ i, 52288 ≤ i → i < 52352 → goodGap i=true := batchCheck_ok _ 52288 64 (by decide +kernel)
theorem PredecessorsAt52352 : ∀ i, 52352 ≤ i → i < 52416 → goodGap i=true := batchCheck_ok _ 52352 64 (by decide +kernel)
theorem PredecessorsAt52416 : ∀ i, 52416 ≤ i → i < 52480 → goodGap i=true := batchCheck_ok _ 52416 64 (by decide +kernel)
theorem PredecessorsAt52480 : ∀ i, 52480 ≤ i → i < 52544 → goodGap i=true := batchCheck_ok _ 52480 64 (by decide +kernel)
theorem PredecessorsAt52544 : ∀ i, 52544 ≤ i → i < 52608 → goodGap i=true := batchCheck_ok _ 52544 64 (by decide +kernel)
theorem PredecessorsAt52608 : ∀ i, 52608 ≤ i → i < 52672 → goodGap i=true := batchCheck_ok _ 52608 64 (by decide +kernel)
theorem PredecessorsAt52672 : ∀ i, 52672 ≤ i → i < 52736 → goodGap i=true := batchCheck_ok _ 52672 64 (by decide +kernel)
theorem PredecessorsAt52736 : ∀ i, 52736 ≤ i → i < 52800 → goodGap i=true := batchCheck_ok _ 52736 64 (by decide +kernel)
theorem PredecessorsAt52800 : ∀ i, 52800 ≤ i → i < 52864 → goodGap i=true := batchCheck_ok _ 52800 64 (by decide +kernel)
theorem PredecessorsAt52864 : ∀ i, 52864 ≤ i → i < 52928 → goodGap i=true := batchCheck_ok _ 52864 64 (by decide +kernel)
theorem PredecessorsAt52928 : ∀ i, 52928 ≤ i → i < 52992 → goodGap i=true := batchCheck_ok _ 52928 64 (by decide +kernel)
theorem PredecessorsAt52992 : ∀ i, 52992 ≤ i → i < 53056 → goodGap i=true := batchCheck_ok _ 52992 64 (by decide +kernel)
theorem PredecessorsAt53056 : ∀ i, 53056 ≤ i → i < 53120 → goodGap i=true := batchCheck_ok _ 53056 64 (by decide +kernel)
theorem PredecessorsAt53120 : ∀ i, 53120 ≤ i → i < 53184 → goodGap i=true := batchCheck_ok _ 53120 64 (by decide +kernel)
theorem PredecessorsAt53184 : ∀ i, 53184 ≤ i → i < 53248 → goodGap i=true := batchCheck_ok _ 53184 64 (by decide +kernel)
theorem PredecessorsAt51200To51328 : ∀ i, 51200 ≤ i → i < 51328 → goodGap i=true := check_join PredecessorsAt51200 PredecessorsAt51264
theorem PredecessorsAt51328To51456 : ∀ i, 51328 ≤ i → i < 51456 → goodGap i=true := check_join PredecessorsAt51328 PredecessorsAt51392
theorem PredecessorsAt51200To51456 : ∀ i, 51200 ≤ i → i < 51456 → goodGap i=true := check_join PredecessorsAt51200To51328 PredecessorsAt51328To51456
theorem PredecessorsAt51456To51584 : ∀ i, 51456 ≤ i → i < 51584 → goodGap i=true := check_join PredecessorsAt51456 PredecessorsAt51520
theorem PredecessorsAt51584To51712 : ∀ i, 51584 ≤ i → i < 51712 → goodGap i=true := check_join PredecessorsAt51584 PredecessorsAt51648
theorem PredecessorsAt51456To51712 : ∀ i, 51456 ≤ i → i < 51712 → goodGap i=true := check_join PredecessorsAt51456To51584 PredecessorsAt51584To51712
theorem PredecessorsAt51200To51712 : ∀ i, 51200 ≤ i → i < 51712 → goodGap i=true := check_join PredecessorsAt51200To51456 PredecessorsAt51456To51712
theorem PredecessorsAt51712To51840 : ∀ i, 51712 ≤ i → i < 51840 → goodGap i=true := check_join PredecessorsAt51712 PredecessorsAt51776
theorem PredecessorsAt51840To51968 : ∀ i, 51840 ≤ i → i < 51968 → goodGap i=true := check_join PredecessorsAt51840 PredecessorsAt51904
theorem PredecessorsAt51712To51968 : ∀ i, 51712 ≤ i → i < 51968 → goodGap i=true := check_join PredecessorsAt51712To51840 PredecessorsAt51840To51968
theorem PredecessorsAt51968To52096 : ∀ i, 51968 ≤ i → i < 52096 → goodGap i=true := check_join PredecessorsAt51968 PredecessorsAt52032
theorem PredecessorsAt52096To52224 : ∀ i, 52096 ≤ i → i < 52224 → goodGap i=true := check_join PredecessorsAt52096 PredecessorsAt52160
theorem PredecessorsAt51968To52224 : ∀ i, 51968 ≤ i → i < 52224 → goodGap i=true := check_join PredecessorsAt51968To52096 PredecessorsAt52096To52224
theorem PredecessorsAt51712To52224 : ∀ i, 51712 ≤ i → i < 52224 → goodGap i=true := check_join PredecessorsAt51712To51968 PredecessorsAt51968To52224
theorem PredecessorsAt51200To52224 : ∀ i, 51200 ≤ i → i < 52224 → goodGap i=true := check_join PredecessorsAt51200To51712 PredecessorsAt51712To52224
theorem PredecessorsAt52224To52352 : ∀ i, 52224 ≤ i → i < 52352 → goodGap i=true := check_join PredecessorsAt52224 PredecessorsAt52288
theorem PredecessorsAt52352To52480 : ∀ i, 52352 ≤ i → i < 52480 → goodGap i=true := check_join PredecessorsAt52352 PredecessorsAt52416
theorem PredecessorsAt52224To52480 : ∀ i, 52224 ≤ i → i < 52480 → goodGap i=true := check_join PredecessorsAt52224To52352 PredecessorsAt52352To52480
theorem PredecessorsAt52480To52608 : ∀ i, 52480 ≤ i → i < 52608 → goodGap i=true := check_join PredecessorsAt52480 PredecessorsAt52544
theorem PredecessorsAt52608To52736 : ∀ i, 52608 ≤ i → i < 52736 → goodGap i=true := check_join PredecessorsAt52608 PredecessorsAt52672
theorem PredecessorsAt52480To52736 : ∀ i, 52480 ≤ i → i < 52736 → goodGap i=true := check_join PredecessorsAt52480To52608 PredecessorsAt52608To52736
theorem PredecessorsAt52224To52736 : ∀ i, 52224 ≤ i → i < 52736 → goodGap i=true := check_join PredecessorsAt52224To52480 PredecessorsAt52480To52736
theorem PredecessorsAt52736To52864 : ∀ i, 52736 ≤ i → i < 52864 → goodGap i=true := check_join PredecessorsAt52736 PredecessorsAt52800
theorem PredecessorsAt52864To52992 : ∀ i, 52864 ≤ i → i < 52992 → goodGap i=true := check_join PredecessorsAt52864 PredecessorsAt52928
theorem PredecessorsAt52736To52992 : ∀ i, 52736 ≤ i → i < 52992 → goodGap i=true := check_join PredecessorsAt52736To52864 PredecessorsAt52864To52992
theorem PredecessorsAt52992To53120 : ∀ i, 52992 ≤ i → i < 53120 → goodGap i=true := check_join PredecessorsAt52992 PredecessorsAt53056
theorem PredecessorsAt53120To53248 : ∀ i, 53120 ≤ i → i < 53248 → goodGap i=true := check_join PredecessorsAt53120 PredecessorsAt53184
theorem PredecessorsAt52992To53248 : ∀ i, 52992 ≤ i → i < 53248 → goodGap i=true := check_join PredecessorsAt52992To53120 PredecessorsAt53120To53248
theorem PredecessorsAt52736To53248 : ∀ i, 52736 ≤ i → i < 53248 → goodGap i=true := check_join PredecessorsAt52736To52992 PredecessorsAt52992To53248
theorem PredecessorsAt52224To53248 : ∀ i, 52224 ≤ i → i < 53248 → goodGap i=true := check_join PredecessorsAt52224To52736 PredecessorsAt52736To53248
theorem PredecessorsAt51200To53248 : ∀ i, 51200 ≤ i → i < 53248 → goodGap i=true := check_join PredecessorsAt51200To52224 PredecessorsAt52224To53248
end FiroozCount.BaseLookups15
