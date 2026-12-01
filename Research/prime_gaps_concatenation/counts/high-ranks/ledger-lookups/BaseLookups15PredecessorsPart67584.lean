import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt67584 : ∀ i, 67584 ≤ i → i < 67648 → goodGap i=true := batchCheck_ok _ 67584 64 (by decide +kernel)
theorem PredecessorsAt67648 : ∀ i, 67648 ≤ i → i < 67712 → goodGap i=true := batchCheck_ok _ 67648 64 (by decide +kernel)
theorem PredecessorsAt67712 : ∀ i, 67712 ≤ i → i < 67776 → goodGap i=true := batchCheck_ok _ 67712 64 (by decide +kernel)
theorem PredecessorsAt67776 : ∀ i, 67776 ≤ i → i < 67840 → goodGap i=true := batchCheck_ok _ 67776 64 (by decide +kernel)
theorem PredecessorsAt67840 : ∀ i, 67840 ≤ i → i < 67904 → goodGap i=true := batchCheck_ok _ 67840 64 (by decide +kernel)
theorem PredecessorsAt67904 : ∀ i, 67904 ≤ i → i < 67968 → goodGap i=true := batchCheck_ok _ 67904 64 (by decide +kernel)
theorem PredecessorsAt67968 : ∀ i, 67968 ≤ i → i < 68032 → goodGap i=true := batchCheck_ok _ 67968 64 (by decide +kernel)
theorem PredecessorsAt68032 : ∀ i, 68032 ≤ i → i < 68096 → goodGap i=true := batchCheck_ok _ 68032 64 (by decide +kernel)
theorem PredecessorsAt68096 : ∀ i, 68096 ≤ i → i < 68160 → goodGap i=true := batchCheck_ok _ 68096 64 (by decide +kernel)
theorem PredecessorsAt68160 : ∀ i, 68160 ≤ i → i < 68224 → goodGap i=true := batchCheck_ok _ 68160 64 (by decide +kernel)
theorem PredecessorsAt68224 : ∀ i, 68224 ≤ i → i < 68288 → goodGap i=true := batchCheck_ok _ 68224 64 (by decide +kernel)
theorem PredecessorsAt68288 : ∀ i, 68288 ≤ i → i < 68352 → goodGap i=true := batchCheck_ok _ 68288 64 (by decide +kernel)
theorem PredecessorsAt68352 : ∀ i, 68352 ≤ i → i < 68416 → goodGap i=true := batchCheck_ok _ 68352 64 (by decide +kernel)
theorem PredecessorsAt68416 : ∀ i, 68416 ≤ i → i < 68480 → goodGap i=true := batchCheck_ok _ 68416 64 (by decide +kernel)
theorem PredecessorsAt68480 : ∀ i, 68480 ≤ i → i < 68544 → goodGap i=true := batchCheck_ok _ 68480 64 (by decide +kernel)
theorem PredecessorsAt68544 : ∀ i, 68544 ≤ i → i < 68608 → goodGap i=true := batchCheck_ok _ 68544 64 (by decide +kernel)
theorem PredecessorsAt68608 : ∀ i, 68608 ≤ i → i < 68672 → goodGap i=true := batchCheck_ok _ 68608 64 (by decide +kernel)
theorem PredecessorsAt68672 : ∀ i, 68672 ≤ i → i < 68736 → goodGap i=true := batchCheck_ok _ 68672 64 (by decide +kernel)
theorem PredecessorsAt68736 : ∀ i, 68736 ≤ i → i < 68800 → goodGap i=true := batchCheck_ok _ 68736 64 (by decide +kernel)
theorem PredecessorsAt68800 : ∀ i, 68800 ≤ i → i < 68864 → goodGap i=true := batchCheck_ok _ 68800 64 (by decide +kernel)
theorem PredecessorsAt68864 : ∀ i, 68864 ≤ i → i < 68928 → goodGap i=true := batchCheck_ok _ 68864 64 (by decide +kernel)
theorem PredecessorsAt68928 : ∀ i, 68928 ≤ i → i < 68992 → goodGap i=true := batchCheck_ok _ 68928 64 (by decide +kernel)
theorem PredecessorsAt68992 : ∀ i, 68992 ≤ i → i < 69056 → goodGap i=true := batchCheck_ok _ 68992 64 (by decide +kernel)
theorem PredecessorsAt69056 : ∀ i, 69056 ≤ i → i < 69120 → goodGap i=true := batchCheck_ok _ 69056 64 (by decide +kernel)
theorem PredecessorsAt69120 : ∀ i, 69120 ≤ i → i < 69184 → goodGap i=true := batchCheck_ok _ 69120 64 (by decide +kernel)
theorem PredecessorsAt69184 : ∀ i, 69184 ≤ i → i < 69248 → goodGap i=true := batchCheck_ok _ 69184 64 (by decide +kernel)
theorem PredecessorsAt69248 : ∀ i, 69248 ≤ i → i < 69312 → goodGap i=true := batchCheck_ok _ 69248 64 (by decide +kernel)
theorem PredecessorsAt69312 : ∀ i, 69312 ≤ i → i < 69376 → goodGap i=true := batchCheck_ok _ 69312 64 (by decide +kernel)
theorem PredecessorsAt69376 : ∀ i, 69376 ≤ i → i < 69440 → goodGap i=true := batchCheck_ok _ 69376 64 (by decide +kernel)
theorem PredecessorsAt69440 : ∀ i, 69440 ≤ i → i < 69504 → goodGap i=true := batchCheck_ok _ 69440 64 (by decide +kernel)
theorem PredecessorsAt69504 : ∀ i, 69504 ≤ i → i < 69568 → goodGap i=true := batchCheck_ok _ 69504 64 (by decide +kernel)
theorem PredecessorsAt69568 : ∀ i, 69568 ≤ i → i < 69632 → goodGap i=true := batchCheck_ok _ 69568 64 (by decide +kernel)
theorem PredecessorsAt67584To67712 : ∀ i, 67584 ≤ i → i < 67712 → goodGap i=true := check_join PredecessorsAt67584 PredecessorsAt67648
theorem PredecessorsAt67712To67840 : ∀ i, 67712 ≤ i → i < 67840 → goodGap i=true := check_join PredecessorsAt67712 PredecessorsAt67776
theorem PredecessorsAt67584To67840 : ∀ i, 67584 ≤ i → i < 67840 → goodGap i=true := check_join PredecessorsAt67584To67712 PredecessorsAt67712To67840
theorem PredecessorsAt67840To67968 : ∀ i, 67840 ≤ i → i < 67968 → goodGap i=true := check_join PredecessorsAt67840 PredecessorsAt67904
theorem PredecessorsAt67968To68096 : ∀ i, 67968 ≤ i → i < 68096 → goodGap i=true := check_join PredecessorsAt67968 PredecessorsAt68032
theorem PredecessorsAt67840To68096 : ∀ i, 67840 ≤ i → i < 68096 → goodGap i=true := check_join PredecessorsAt67840To67968 PredecessorsAt67968To68096
theorem PredecessorsAt67584To68096 : ∀ i, 67584 ≤ i → i < 68096 → goodGap i=true := check_join PredecessorsAt67584To67840 PredecessorsAt67840To68096
theorem PredecessorsAt68096To68224 : ∀ i, 68096 ≤ i → i < 68224 → goodGap i=true := check_join PredecessorsAt68096 PredecessorsAt68160
theorem PredecessorsAt68224To68352 : ∀ i, 68224 ≤ i → i < 68352 → goodGap i=true := check_join PredecessorsAt68224 PredecessorsAt68288
theorem PredecessorsAt68096To68352 : ∀ i, 68096 ≤ i → i < 68352 → goodGap i=true := check_join PredecessorsAt68096To68224 PredecessorsAt68224To68352
theorem PredecessorsAt68352To68480 : ∀ i, 68352 ≤ i → i < 68480 → goodGap i=true := check_join PredecessorsAt68352 PredecessorsAt68416
theorem PredecessorsAt68480To68608 : ∀ i, 68480 ≤ i → i < 68608 → goodGap i=true := check_join PredecessorsAt68480 PredecessorsAt68544
theorem PredecessorsAt68352To68608 : ∀ i, 68352 ≤ i → i < 68608 → goodGap i=true := check_join PredecessorsAt68352To68480 PredecessorsAt68480To68608
theorem PredecessorsAt68096To68608 : ∀ i, 68096 ≤ i → i < 68608 → goodGap i=true := check_join PredecessorsAt68096To68352 PredecessorsAt68352To68608
theorem PredecessorsAt67584To68608 : ∀ i, 67584 ≤ i → i < 68608 → goodGap i=true := check_join PredecessorsAt67584To68096 PredecessorsAt68096To68608
theorem PredecessorsAt68608To68736 : ∀ i, 68608 ≤ i → i < 68736 → goodGap i=true := check_join PredecessorsAt68608 PredecessorsAt68672
theorem PredecessorsAt68736To68864 : ∀ i, 68736 ≤ i → i < 68864 → goodGap i=true := check_join PredecessorsAt68736 PredecessorsAt68800
theorem PredecessorsAt68608To68864 : ∀ i, 68608 ≤ i → i < 68864 → goodGap i=true := check_join PredecessorsAt68608To68736 PredecessorsAt68736To68864
theorem PredecessorsAt68864To68992 : ∀ i, 68864 ≤ i → i < 68992 → goodGap i=true := check_join PredecessorsAt68864 PredecessorsAt68928
theorem PredecessorsAt68992To69120 : ∀ i, 68992 ≤ i → i < 69120 → goodGap i=true := check_join PredecessorsAt68992 PredecessorsAt69056
theorem PredecessorsAt68864To69120 : ∀ i, 68864 ≤ i → i < 69120 → goodGap i=true := check_join PredecessorsAt68864To68992 PredecessorsAt68992To69120
theorem PredecessorsAt68608To69120 : ∀ i, 68608 ≤ i → i < 69120 → goodGap i=true := check_join PredecessorsAt68608To68864 PredecessorsAt68864To69120
theorem PredecessorsAt69120To69248 : ∀ i, 69120 ≤ i → i < 69248 → goodGap i=true := check_join PredecessorsAt69120 PredecessorsAt69184
theorem PredecessorsAt69248To69376 : ∀ i, 69248 ≤ i → i < 69376 → goodGap i=true := check_join PredecessorsAt69248 PredecessorsAt69312
theorem PredecessorsAt69120To69376 : ∀ i, 69120 ≤ i → i < 69376 → goodGap i=true := check_join PredecessorsAt69120To69248 PredecessorsAt69248To69376
theorem PredecessorsAt69376To69504 : ∀ i, 69376 ≤ i → i < 69504 → goodGap i=true := check_join PredecessorsAt69376 PredecessorsAt69440
theorem PredecessorsAt69504To69632 : ∀ i, 69504 ≤ i → i < 69632 → goodGap i=true := check_join PredecessorsAt69504 PredecessorsAt69568
theorem PredecessorsAt69376To69632 : ∀ i, 69376 ≤ i → i < 69632 → goodGap i=true := check_join PredecessorsAt69376To69504 PredecessorsAt69504To69632
theorem PredecessorsAt69120To69632 : ∀ i, 69120 ≤ i → i < 69632 → goodGap i=true := check_join PredecessorsAt69120To69376 PredecessorsAt69376To69632
theorem PredecessorsAt68608To69632 : ∀ i, 68608 ≤ i → i < 69632 → goodGap i=true := check_join PredecessorsAt68608To69120 PredecessorsAt69120To69632
theorem PredecessorsAt67584To69632 : ∀ i, 67584 ≤ i → i < 69632 → goodGap i=true := check_join PredecessorsAt67584To68608 PredecessorsAt68608To69632
end FiroozCount.BaseLookups15
