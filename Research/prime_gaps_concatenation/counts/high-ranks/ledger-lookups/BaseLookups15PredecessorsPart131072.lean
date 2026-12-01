import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt131072 : ∀ i, 131072 ≤ i → i < 131136 → goodGap i=true := batchCheck_ok _ 131072 64 (by decide +kernel)
theorem PredecessorsAt131136 : ∀ i, 131136 ≤ i → i < 131200 → goodGap i=true := batchCheck_ok _ 131136 64 (by decide +kernel)
theorem PredecessorsAt131200 : ∀ i, 131200 ≤ i → i < 131264 → goodGap i=true := batchCheck_ok _ 131200 64 (by decide +kernel)
theorem PredecessorsAt131264 : ∀ i, 131264 ≤ i → i < 131328 → goodGap i=true := batchCheck_ok _ 131264 64 (by decide +kernel)
theorem PredecessorsAt131328 : ∀ i, 131328 ≤ i → i < 131392 → goodGap i=true := batchCheck_ok _ 131328 64 (by decide +kernel)
theorem PredecessorsAt131392 : ∀ i, 131392 ≤ i → i < 131456 → goodGap i=true := batchCheck_ok _ 131392 64 (by decide +kernel)
theorem PredecessorsAt131456 : ∀ i, 131456 ≤ i → i < 131520 → goodGap i=true := batchCheck_ok _ 131456 64 (by decide +kernel)
theorem PredecessorsAt131520 : ∀ i, 131520 ≤ i → i < 131584 → goodGap i=true := batchCheck_ok _ 131520 64 (by decide +kernel)
theorem PredecessorsAt131584 : ∀ i, 131584 ≤ i → i < 131648 → goodGap i=true := batchCheck_ok _ 131584 64 (by decide +kernel)
theorem PredecessorsAt131648 : ∀ i, 131648 ≤ i → i < 131712 → goodGap i=true := batchCheck_ok _ 131648 64 (by decide +kernel)
theorem PredecessorsAt131712 : ∀ i, 131712 ≤ i → i < 131776 → goodGap i=true := batchCheck_ok _ 131712 64 (by decide +kernel)
theorem PredecessorsAt131776 : ∀ i, 131776 ≤ i → i < 131840 → goodGap i=true := batchCheck_ok _ 131776 64 (by decide +kernel)
theorem PredecessorsAt131840 : ∀ i, 131840 ≤ i → i < 131904 → goodGap i=true := batchCheck_ok _ 131840 64 (by decide +kernel)
theorem PredecessorsAt131904 : ∀ i, 131904 ≤ i → i < 131968 → goodGap i=true := batchCheck_ok _ 131904 64 (by decide +kernel)
theorem PredecessorsAt131968 : ∀ i, 131968 ≤ i → i < 132032 → goodGap i=true := batchCheck_ok _ 131968 64 (by decide +kernel)
theorem PredecessorsAt132032 : ∀ i, 132032 ≤ i → i < 132096 → goodGap i=true := batchCheck_ok _ 132032 64 (by decide +kernel)
theorem PredecessorsAt132096 : ∀ i, 132096 ≤ i → i < 132160 → goodGap i=true := batchCheck_ok _ 132096 64 (by decide +kernel)
theorem PredecessorsAt132160 : ∀ i, 132160 ≤ i → i < 132224 → goodGap i=true := batchCheck_ok _ 132160 64 (by decide +kernel)
theorem PredecessorsAt132224 : ∀ i, 132224 ≤ i → i < 132288 → goodGap i=true := batchCheck_ok _ 132224 64 (by decide +kernel)
theorem PredecessorsAt132288 : ∀ i, 132288 ≤ i → i < 132352 → goodGap i=true := batchCheck_ok _ 132288 64 (by decide +kernel)
theorem PredecessorsAt132352 : ∀ i, 132352 ≤ i → i < 132416 → goodGap i=true := batchCheck_ok _ 132352 64 (by decide +kernel)
theorem PredecessorsAt132416 : ∀ i, 132416 ≤ i → i < 132480 → goodGap i=true := batchCheck_ok _ 132416 64 (by decide +kernel)
theorem PredecessorsAt132480 : ∀ i, 132480 ≤ i → i < 132544 → goodGap i=true := batchCheck_ok _ 132480 64 (by decide +kernel)
theorem PredecessorsAt132544 : ∀ i, 132544 ≤ i → i < 132608 → goodGap i=true := batchCheck_ok _ 132544 64 (by decide +kernel)
theorem PredecessorsAt132608 : ∀ i, 132608 ≤ i → i < 132672 → goodGap i=true := batchCheck_ok _ 132608 64 (by decide +kernel)
theorem PredecessorsAt132672 : ∀ i, 132672 ≤ i → i < 132736 → goodGap i=true := batchCheck_ok _ 132672 64 (by decide +kernel)
theorem PredecessorsAt132736 : ∀ i, 132736 ≤ i → i < 132800 → goodGap i=true := batchCheck_ok _ 132736 64 (by decide +kernel)
theorem PredecessorsAt132800 : ∀ i, 132800 ≤ i → i < 132864 → goodGap i=true := batchCheck_ok _ 132800 64 (by decide +kernel)
theorem PredecessorsAt132864 : ∀ i, 132864 ≤ i → i < 132928 → goodGap i=true := batchCheck_ok _ 132864 64 (by decide +kernel)
theorem PredecessorsAt132928 : ∀ i, 132928 ≤ i → i < 132992 → goodGap i=true := batchCheck_ok _ 132928 64 (by decide +kernel)
theorem PredecessorsAt132992 : ∀ i, 132992 ≤ i → i < 133056 → goodGap i=true := batchCheck_ok _ 132992 64 (by decide +kernel)
theorem PredecessorsAt133056 : ∀ i, 133056 ≤ i → i < 133120 → goodGap i=true := batchCheck_ok _ 133056 64 (by decide +kernel)
theorem PredecessorsAt131072To131200 : ∀ i, 131072 ≤ i → i < 131200 → goodGap i=true := check_join PredecessorsAt131072 PredecessorsAt131136
theorem PredecessorsAt131200To131328 : ∀ i, 131200 ≤ i → i < 131328 → goodGap i=true := check_join PredecessorsAt131200 PredecessorsAt131264
theorem PredecessorsAt131072To131328 : ∀ i, 131072 ≤ i → i < 131328 → goodGap i=true := check_join PredecessorsAt131072To131200 PredecessorsAt131200To131328
theorem PredecessorsAt131328To131456 : ∀ i, 131328 ≤ i → i < 131456 → goodGap i=true := check_join PredecessorsAt131328 PredecessorsAt131392
theorem PredecessorsAt131456To131584 : ∀ i, 131456 ≤ i → i < 131584 → goodGap i=true := check_join PredecessorsAt131456 PredecessorsAt131520
theorem PredecessorsAt131328To131584 : ∀ i, 131328 ≤ i → i < 131584 → goodGap i=true := check_join PredecessorsAt131328To131456 PredecessorsAt131456To131584
theorem PredecessorsAt131072To131584 : ∀ i, 131072 ≤ i → i < 131584 → goodGap i=true := check_join PredecessorsAt131072To131328 PredecessorsAt131328To131584
theorem PredecessorsAt131584To131712 : ∀ i, 131584 ≤ i → i < 131712 → goodGap i=true := check_join PredecessorsAt131584 PredecessorsAt131648
theorem PredecessorsAt131712To131840 : ∀ i, 131712 ≤ i → i < 131840 → goodGap i=true := check_join PredecessorsAt131712 PredecessorsAt131776
theorem PredecessorsAt131584To131840 : ∀ i, 131584 ≤ i → i < 131840 → goodGap i=true := check_join PredecessorsAt131584To131712 PredecessorsAt131712To131840
theorem PredecessorsAt131840To131968 : ∀ i, 131840 ≤ i → i < 131968 → goodGap i=true := check_join PredecessorsAt131840 PredecessorsAt131904
theorem PredecessorsAt131968To132096 : ∀ i, 131968 ≤ i → i < 132096 → goodGap i=true := check_join PredecessorsAt131968 PredecessorsAt132032
theorem PredecessorsAt131840To132096 : ∀ i, 131840 ≤ i → i < 132096 → goodGap i=true := check_join PredecessorsAt131840To131968 PredecessorsAt131968To132096
theorem PredecessorsAt131584To132096 : ∀ i, 131584 ≤ i → i < 132096 → goodGap i=true := check_join PredecessorsAt131584To131840 PredecessorsAt131840To132096
theorem PredecessorsAt131072To132096 : ∀ i, 131072 ≤ i → i < 132096 → goodGap i=true := check_join PredecessorsAt131072To131584 PredecessorsAt131584To132096
theorem PredecessorsAt132096To132224 : ∀ i, 132096 ≤ i → i < 132224 → goodGap i=true := check_join PredecessorsAt132096 PredecessorsAt132160
theorem PredecessorsAt132224To132352 : ∀ i, 132224 ≤ i → i < 132352 → goodGap i=true := check_join PredecessorsAt132224 PredecessorsAt132288
theorem PredecessorsAt132096To132352 : ∀ i, 132096 ≤ i → i < 132352 → goodGap i=true := check_join PredecessorsAt132096To132224 PredecessorsAt132224To132352
theorem PredecessorsAt132352To132480 : ∀ i, 132352 ≤ i → i < 132480 → goodGap i=true := check_join PredecessorsAt132352 PredecessorsAt132416
theorem PredecessorsAt132480To132608 : ∀ i, 132480 ≤ i → i < 132608 → goodGap i=true := check_join PredecessorsAt132480 PredecessorsAt132544
theorem PredecessorsAt132352To132608 : ∀ i, 132352 ≤ i → i < 132608 → goodGap i=true := check_join PredecessorsAt132352To132480 PredecessorsAt132480To132608
theorem PredecessorsAt132096To132608 : ∀ i, 132096 ≤ i → i < 132608 → goodGap i=true := check_join PredecessorsAt132096To132352 PredecessorsAt132352To132608
theorem PredecessorsAt132608To132736 : ∀ i, 132608 ≤ i → i < 132736 → goodGap i=true := check_join PredecessorsAt132608 PredecessorsAt132672
theorem PredecessorsAt132736To132864 : ∀ i, 132736 ≤ i → i < 132864 → goodGap i=true := check_join PredecessorsAt132736 PredecessorsAt132800
theorem PredecessorsAt132608To132864 : ∀ i, 132608 ≤ i → i < 132864 → goodGap i=true := check_join PredecessorsAt132608To132736 PredecessorsAt132736To132864
theorem PredecessorsAt132864To132992 : ∀ i, 132864 ≤ i → i < 132992 → goodGap i=true := check_join PredecessorsAt132864 PredecessorsAt132928
theorem PredecessorsAt132992To133120 : ∀ i, 132992 ≤ i → i < 133120 → goodGap i=true := check_join PredecessorsAt132992 PredecessorsAt133056
theorem PredecessorsAt132864To133120 : ∀ i, 132864 ≤ i → i < 133120 → goodGap i=true := check_join PredecessorsAt132864To132992 PredecessorsAt132992To133120
theorem PredecessorsAt132608To133120 : ∀ i, 132608 ≤ i → i < 133120 → goodGap i=true := check_join PredecessorsAt132608To132864 PredecessorsAt132864To133120
theorem PredecessorsAt132096To133120 : ∀ i, 132096 ≤ i → i < 133120 → goodGap i=true := check_join PredecessorsAt132096To132608 PredecessorsAt132608To133120
theorem PredecessorsAt131072To133120 : ∀ i, 131072 ≤ i → i < 133120 → goodGap i=true := check_join PredecessorsAt131072To132096 PredecessorsAt132096To133120
end FiroozCount.BaseLookups15
