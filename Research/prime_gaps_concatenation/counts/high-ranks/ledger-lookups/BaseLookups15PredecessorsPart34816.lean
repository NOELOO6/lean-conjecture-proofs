import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt34816 : ∀ i, 34816 ≤ i → i < 34880 → goodGap i=true := batchCheck_ok _ 34816 64 (by decide +kernel)
theorem PredecessorsAt34880 : ∀ i, 34880 ≤ i → i < 34944 → goodGap i=true := batchCheck_ok _ 34880 64 (by decide +kernel)
theorem PredecessorsAt34944 : ∀ i, 34944 ≤ i → i < 35008 → goodGap i=true := batchCheck_ok _ 34944 64 (by decide +kernel)
theorem PredecessorsAt35008 : ∀ i, 35008 ≤ i → i < 35072 → goodGap i=true := batchCheck_ok _ 35008 64 (by decide +kernel)
theorem PredecessorsAt35072 : ∀ i, 35072 ≤ i → i < 35136 → goodGap i=true := batchCheck_ok _ 35072 64 (by decide +kernel)
theorem PredecessorsAt35136 : ∀ i, 35136 ≤ i → i < 35200 → goodGap i=true := batchCheck_ok _ 35136 64 (by decide +kernel)
theorem PredecessorsAt35200 : ∀ i, 35200 ≤ i → i < 35264 → goodGap i=true := batchCheck_ok _ 35200 64 (by decide +kernel)
theorem PredecessorsAt35264 : ∀ i, 35264 ≤ i → i < 35328 → goodGap i=true := batchCheck_ok _ 35264 64 (by decide +kernel)
theorem PredecessorsAt35328 : ∀ i, 35328 ≤ i → i < 35392 → goodGap i=true := batchCheck_ok _ 35328 64 (by decide +kernel)
theorem PredecessorsAt35392 : ∀ i, 35392 ≤ i → i < 35456 → goodGap i=true := batchCheck_ok _ 35392 64 (by decide +kernel)
theorem PredecessorsAt35456 : ∀ i, 35456 ≤ i → i < 35520 → goodGap i=true := batchCheck_ok _ 35456 64 (by decide +kernel)
theorem PredecessorsAt35520 : ∀ i, 35520 ≤ i → i < 35584 → goodGap i=true := batchCheck_ok _ 35520 64 (by decide +kernel)
theorem PredecessorsAt35584 : ∀ i, 35584 ≤ i → i < 35648 → goodGap i=true := batchCheck_ok _ 35584 64 (by decide +kernel)
theorem PredecessorsAt35648 : ∀ i, 35648 ≤ i → i < 35712 → goodGap i=true := batchCheck_ok _ 35648 64 (by decide +kernel)
theorem PredecessorsAt35712 : ∀ i, 35712 ≤ i → i < 35776 → goodGap i=true := batchCheck_ok _ 35712 64 (by decide +kernel)
theorem PredecessorsAt35776 : ∀ i, 35776 ≤ i → i < 35840 → goodGap i=true := batchCheck_ok _ 35776 64 (by decide +kernel)
theorem PredecessorsAt35840 : ∀ i, 35840 ≤ i → i < 35904 → goodGap i=true := batchCheck_ok _ 35840 64 (by decide +kernel)
theorem PredecessorsAt35904 : ∀ i, 35904 ≤ i → i < 35968 → goodGap i=true := batchCheck_ok _ 35904 64 (by decide +kernel)
theorem PredecessorsAt35968 : ∀ i, 35968 ≤ i → i < 36032 → goodGap i=true := batchCheck_ok _ 35968 64 (by decide +kernel)
theorem PredecessorsAt36032 : ∀ i, 36032 ≤ i → i < 36096 → goodGap i=true := batchCheck_ok _ 36032 64 (by decide +kernel)
theorem PredecessorsAt36096 : ∀ i, 36096 ≤ i → i < 36160 → goodGap i=true := batchCheck_ok _ 36096 64 (by decide +kernel)
theorem PredecessorsAt36160 : ∀ i, 36160 ≤ i → i < 36224 → goodGap i=true := batchCheck_ok _ 36160 64 (by decide +kernel)
theorem PredecessorsAt36224 : ∀ i, 36224 ≤ i → i < 36288 → goodGap i=true := batchCheck_ok _ 36224 64 (by decide +kernel)
theorem PredecessorsAt36288 : ∀ i, 36288 ≤ i → i < 36352 → goodGap i=true := batchCheck_ok _ 36288 64 (by decide +kernel)
theorem PredecessorsAt36352 : ∀ i, 36352 ≤ i → i < 36416 → goodGap i=true := batchCheck_ok _ 36352 64 (by decide +kernel)
theorem PredecessorsAt36416 : ∀ i, 36416 ≤ i → i < 36480 → goodGap i=true := batchCheck_ok _ 36416 64 (by decide +kernel)
theorem PredecessorsAt36480 : ∀ i, 36480 ≤ i → i < 36544 → goodGap i=true := batchCheck_ok _ 36480 64 (by decide +kernel)
theorem PredecessorsAt36544 : ∀ i, 36544 ≤ i → i < 36608 → goodGap i=true := batchCheck_ok _ 36544 64 (by decide +kernel)
theorem PredecessorsAt36608 : ∀ i, 36608 ≤ i → i < 36672 → goodGap i=true := batchCheck_ok _ 36608 64 (by decide +kernel)
theorem PredecessorsAt36672 : ∀ i, 36672 ≤ i → i < 36736 → goodGap i=true := batchCheck_ok _ 36672 64 (by decide +kernel)
theorem PredecessorsAt36736 : ∀ i, 36736 ≤ i → i < 36800 → goodGap i=true := batchCheck_ok _ 36736 64 (by decide +kernel)
theorem PredecessorsAt36800 : ∀ i, 36800 ≤ i → i < 36864 → goodGap i=true := batchCheck_ok _ 36800 64 (by decide +kernel)
theorem PredecessorsAt34816To34944 : ∀ i, 34816 ≤ i → i < 34944 → goodGap i=true := check_join PredecessorsAt34816 PredecessorsAt34880
theorem PredecessorsAt34944To35072 : ∀ i, 34944 ≤ i → i < 35072 → goodGap i=true := check_join PredecessorsAt34944 PredecessorsAt35008
theorem PredecessorsAt34816To35072 : ∀ i, 34816 ≤ i → i < 35072 → goodGap i=true := check_join PredecessorsAt34816To34944 PredecessorsAt34944To35072
theorem PredecessorsAt35072To35200 : ∀ i, 35072 ≤ i → i < 35200 → goodGap i=true := check_join PredecessorsAt35072 PredecessorsAt35136
theorem PredecessorsAt35200To35328 : ∀ i, 35200 ≤ i → i < 35328 → goodGap i=true := check_join PredecessorsAt35200 PredecessorsAt35264
theorem PredecessorsAt35072To35328 : ∀ i, 35072 ≤ i → i < 35328 → goodGap i=true := check_join PredecessorsAt35072To35200 PredecessorsAt35200To35328
theorem PredecessorsAt34816To35328 : ∀ i, 34816 ≤ i → i < 35328 → goodGap i=true := check_join PredecessorsAt34816To35072 PredecessorsAt35072To35328
theorem PredecessorsAt35328To35456 : ∀ i, 35328 ≤ i → i < 35456 → goodGap i=true := check_join PredecessorsAt35328 PredecessorsAt35392
theorem PredecessorsAt35456To35584 : ∀ i, 35456 ≤ i → i < 35584 → goodGap i=true := check_join PredecessorsAt35456 PredecessorsAt35520
theorem PredecessorsAt35328To35584 : ∀ i, 35328 ≤ i → i < 35584 → goodGap i=true := check_join PredecessorsAt35328To35456 PredecessorsAt35456To35584
theorem PredecessorsAt35584To35712 : ∀ i, 35584 ≤ i → i < 35712 → goodGap i=true := check_join PredecessorsAt35584 PredecessorsAt35648
theorem PredecessorsAt35712To35840 : ∀ i, 35712 ≤ i → i < 35840 → goodGap i=true := check_join PredecessorsAt35712 PredecessorsAt35776
theorem PredecessorsAt35584To35840 : ∀ i, 35584 ≤ i → i < 35840 → goodGap i=true := check_join PredecessorsAt35584To35712 PredecessorsAt35712To35840
theorem PredecessorsAt35328To35840 : ∀ i, 35328 ≤ i → i < 35840 → goodGap i=true := check_join PredecessorsAt35328To35584 PredecessorsAt35584To35840
theorem PredecessorsAt34816To35840 : ∀ i, 34816 ≤ i → i < 35840 → goodGap i=true := check_join PredecessorsAt34816To35328 PredecessorsAt35328To35840
theorem PredecessorsAt35840To35968 : ∀ i, 35840 ≤ i → i < 35968 → goodGap i=true := check_join PredecessorsAt35840 PredecessorsAt35904
theorem PredecessorsAt35968To36096 : ∀ i, 35968 ≤ i → i < 36096 → goodGap i=true := check_join PredecessorsAt35968 PredecessorsAt36032
theorem PredecessorsAt35840To36096 : ∀ i, 35840 ≤ i → i < 36096 → goodGap i=true := check_join PredecessorsAt35840To35968 PredecessorsAt35968To36096
theorem PredecessorsAt36096To36224 : ∀ i, 36096 ≤ i → i < 36224 → goodGap i=true := check_join PredecessorsAt36096 PredecessorsAt36160
theorem PredecessorsAt36224To36352 : ∀ i, 36224 ≤ i → i < 36352 → goodGap i=true := check_join PredecessorsAt36224 PredecessorsAt36288
theorem PredecessorsAt36096To36352 : ∀ i, 36096 ≤ i → i < 36352 → goodGap i=true := check_join PredecessorsAt36096To36224 PredecessorsAt36224To36352
theorem PredecessorsAt35840To36352 : ∀ i, 35840 ≤ i → i < 36352 → goodGap i=true := check_join PredecessorsAt35840To36096 PredecessorsAt36096To36352
theorem PredecessorsAt36352To36480 : ∀ i, 36352 ≤ i → i < 36480 → goodGap i=true := check_join PredecessorsAt36352 PredecessorsAt36416
theorem PredecessorsAt36480To36608 : ∀ i, 36480 ≤ i → i < 36608 → goodGap i=true := check_join PredecessorsAt36480 PredecessorsAt36544
theorem PredecessorsAt36352To36608 : ∀ i, 36352 ≤ i → i < 36608 → goodGap i=true := check_join PredecessorsAt36352To36480 PredecessorsAt36480To36608
theorem PredecessorsAt36608To36736 : ∀ i, 36608 ≤ i → i < 36736 → goodGap i=true := check_join PredecessorsAt36608 PredecessorsAt36672
theorem PredecessorsAt36736To36864 : ∀ i, 36736 ≤ i → i < 36864 → goodGap i=true := check_join PredecessorsAt36736 PredecessorsAt36800
theorem PredecessorsAt36608To36864 : ∀ i, 36608 ≤ i → i < 36864 → goodGap i=true := check_join PredecessorsAt36608To36736 PredecessorsAt36736To36864
theorem PredecessorsAt36352To36864 : ∀ i, 36352 ≤ i → i < 36864 → goodGap i=true := check_join PredecessorsAt36352To36608 PredecessorsAt36608To36864
theorem PredecessorsAt35840To36864 : ∀ i, 35840 ≤ i → i < 36864 → goodGap i=true := check_join PredecessorsAt35840To36352 PredecessorsAt36352To36864
theorem PredecessorsAt34816To36864 : ∀ i, 34816 ≤ i → i < 36864 → goodGap i=true := check_join PredecessorsAt34816To35840 PredecessorsAt35840To36864
end FiroozCount.BaseLookups15
