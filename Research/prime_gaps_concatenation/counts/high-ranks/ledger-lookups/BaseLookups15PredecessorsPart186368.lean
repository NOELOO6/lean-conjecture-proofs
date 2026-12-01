import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt186368 : ∀ i, 186368 ≤ i → i < 186432 → goodGap i=true := batchCheck_ok _ 186368 64 (by decide +kernel)
theorem PredecessorsAt186432 : ∀ i, 186432 ≤ i → i < 186496 → goodGap i=true := batchCheck_ok _ 186432 64 (by decide +kernel)
theorem PredecessorsAt186496 : ∀ i, 186496 ≤ i → i < 186560 → goodGap i=true := batchCheck_ok _ 186496 64 (by decide +kernel)
theorem PredecessorsAt186560 : ∀ i, 186560 ≤ i → i < 186624 → goodGap i=true := batchCheck_ok _ 186560 64 (by decide +kernel)
theorem PredecessorsAt186624 : ∀ i, 186624 ≤ i → i < 186688 → goodGap i=true := batchCheck_ok _ 186624 64 (by decide +kernel)
theorem PredecessorsAt186688 : ∀ i, 186688 ≤ i → i < 186752 → goodGap i=true := batchCheck_ok _ 186688 64 (by decide +kernel)
theorem PredecessorsAt186752 : ∀ i, 186752 ≤ i → i < 186816 → goodGap i=true := batchCheck_ok _ 186752 64 (by decide +kernel)
theorem PredecessorsAt186816 : ∀ i, 186816 ≤ i → i < 186880 → goodGap i=true := batchCheck_ok _ 186816 64 (by decide +kernel)
theorem PredecessorsAt186880 : ∀ i, 186880 ≤ i → i < 186944 → goodGap i=true := batchCheck_ok _ 186880 64 (by decide +kernel)
theorem PredecessorsAt186944 : ∀ i, 186944 ≤ i → i < 187008 → goodGap i=true := batchCheck_ok _ 186944 64 (by decide +kernel)
theorem PredecessorsAt187008 : ∀ i, 187008 ≤ i → i < 187072 → goodGap i=true := batchCheck_ok _ 187008 64 (by decide +kernel)
theorem PredecessorsAt187072 : ∀ i, 187072 ≤ i → i < 187136 → goodGap i=true := batchCheck_ok _ 187072 64 (by decide +kernel)
theorem PredecessorsAt187136 : ∀ i, 187136 ≤ i → i < 187200 → goodGap i=true := batchCheck_ok _ 187136 64 (by decide +kernel)
theorem PredecessorsAt187200 : ∀ i, 187200 ≤ i → i < 187264 → goodGap i=true := batchCheck_ok _ 187200 64 (by decide +kernel)
theorem PredecessorsAt187264 : ∀ i, 187264 ≤ i → i < 187328 → goodGap i=true := batchCheck_ok _ 187264 64 (by decide +kernel)
theorem PredecessorsAt187328 : ∀ i, 187328 ≤ i → i < 187392 → goodGap i=true := batchCheck_ok _ 187328 64 (by decide +kernel)
theorem PredecessorsAt187392 : ∀ i, 187392 ≤ i → i < 187456 → goodGap i=true := batchCheck_ok _ 187392 64 (by decide +kernel)
theorem PredecessorsAt187456 : ∀ i, 187456 ≤ i → i < 187520 → goodGap i=true := batchCheck_ok _ 187456 64 (by decide +kernel)
theorem PredecessorsAt187520 : ∀ i, 187520 ≤ i → i < 187584 → goodGap i=true := batchCheck_ok _ 187520 64 (by decide +kernel)
theorem PredecessorsAt187584 : ∀ i, 187584 ≤ i → i < 187648 → goodGap i=true := batchCheck_ok _ 187584 64 (by decide +kernel)
theorem PredecessorsAt187648 : ∀ i, 187648 ≤ i → i < 187712 → goodGap i=true := batchCheck_ok _ 187648 64 (by decide +kernel)
theorem PredecessorsAt187712 : ∀ i, 187712 ≤ i → i < 187776 → goodGap i=true := batchCheck_ok _ 187712 64 (by decide +kernel)
theorem PredecessorsAt187776 : ∀ i, 187776 ≤ i → i < 187840 → goodGap i=true := batchCheck_ok _ 187776 64 (by decide +kernel)
theorem PredecessorsAt187840 : ∀ i, 187840 ≤ i → i < 187904 → goodGap i=true := batchCheck_ok _ 187840 64 (by decide +kernel)
theorem PredecessorsAt187904 : ∀ i, 187904 ≤ i → i < 187968 → goodGap i=true := batchCheck_ok _ 187904 64 (by decide +kernel)
theorem PredecessorsAt187968 : ∀ i, 187968 ≤ i → i < 188032 → goodGap i=true := batchCheck_ok _ 187968 64 (by decide +kernel)
theorem PredecessorsAt188032 : ∀ i, 188032 ≤ i → i < 188096 → goodGap i=true := batchCheck_ok _ 188032 64 (by decide +kernel)
theorem PredecessorsAt188096 : ∀ i, 188096 ≤ i → i < 188160 → goodGap i=true := batchCheck_ok _ 188096 64 (by decide +kernel)
theorem PredecessorsAt188160 : ∀ i, 188160 ≤ i → i < 188224 → goodGap i=true := batchCheck_ok _ 188160 64 (by decide +kernel)
theorem PredecessorsAt188224 : ∀ i, 188224 ≤ i → i < 188288 → goodGap i=true := batchCheck_ok _ 188224 64 (by decide +kernel)
theorem PredecessorsAt188288 : ∀ i, 188288 ≤ i → i < 188352 → goodGap i=true := batchCheck_ok _ 188288 64 (by decide +kernel)
theorem PredecessorsAt188352 : ∀ i, 188352 ≤ i → i < 188416 → goodGap i=true := batchCheck_ok _ 188352 64 (by decide +kernel)
theorem PredecessorsAt186368To186496 : ∀ i, 186368 ≤ i → i < 186496 → goodGap i=true := check_join PredecessorsAt186368 PredecessorsAt186432
theorem PredecessorsAt186496To186624 : ∀ i, 186496 ≤ i → i < 186624 → goodGap i=true := check_join PredecessorsAt186496 PredecessorsAt186560
theorem PredecessorsAt186368To186624 : ∀ i, 186368 ≤ i → i < 186624 → goodGap i=true := check_join PredecessorsAt186368To186496 PredecessorsAt186496To186624
theorem PredecessorsAt186624To186752 : ∀ i, 186624 ≤ i → i < 186752 → goodGap i=true := check_join PredecessorsAt186624 PredecessorsAt186688
theorem PredecessorsAt186752To186880 : ∀ i, 186752 ≤ i → i < 186880 → goodGap i=true := check_join PredecessorsAt186752 PredecessorsAt186816
theorem PredecessorsAt186624To186880 : ∀ i, 186624 ≤ i → i < 186880 → goodGap i=true := check_join PredecessorsAt186624To186752 PredecessorsAt186752To186880
theorem PredecessorsAt186368To186880 : ∀ i, 186368 ≤ i → i < 186880 → goodGap i=true := check_join PredecessorsAt186368To186624 PredecessorsAt186624To186880
theorem PredecessorsAt186880To187008 : ∀ i, 186880 ≤ i → i < 187008 → goodGap i=true := check_join PredecessorsAt186880 PredecessorsAt186944
theorem PredecessorsAt187008To187136 : ∀ i, 187008 ≤ i → i < 187136 → goodGap i=true := check_join PredecessorsAt187008 PredecessorsAt187072
theorem PredecessorsAt186880To187136 : ∀ i, 186880 ≤ i → i < 187136 → goodGap i=true := check_join PredecessorsAt186880To187008 PredecessorsAt187008To187136
theorem PredecessorsAt187136To187264 : ∀ i, 187136 ≤ i → i < 187264 → goodGap i=true := check_join PredecessorsAt187136 PredecessorsAt187200
theorem PredecessorsAt187264To187392 : ∀ i, 187264 ≤ i → i < 187392 → goodGap i=true := check_join PredecessorsAt187264 PredecessorsAt187328
theorem PredecessorsAt187136To187392 : ∀ i, 187136 ≤ i → i < 187392 → goodGap i=true := check_join PredecessorsAt187136To187264 PredecessorsAt187264To187392
theorem PredecessorsAt186880To187392 : ∀ i, 186880 ≤ i → i < 187392 → goodGap i=true := check_join PredecessorsAt186880To187136 PredecessorsAt187136To187392
theorem PredecessorsAt186368To187392 : ∀ i, 186368 ≤ i → i < 187392 → goodGap i=true := check_join PredecessorsAt186368To186880 PredecessorsAt186880To187392
theorem PredecessorsAt187392To187520 : ∀ i, 187392 ≤ i → i < 187520 → goodGap i=true := check_join PredecessorsAt187392 PredecessorsAt187456
theorem PredecessorsAt187520To187648 : ∀ i, 187520 ≤ i → i < 187648 → goodGap i=true := check_join PredecessorsAt187520 PredecessorsAt187584
theorem PredecessorsAt187392To187648 : ∀ i, 187392 ≤ i → i < 187648 → goodGap i=true := check_join PredecessorsAt187392To187520 PredecessorsAt187520To187648
theorem PredecessorsAt187648To187776 : ∀ i, 187648 ≤ i → i < 187776 → goodGap i=true := check_join PredecessorsAt187648 PredecessorsAt187712
theorem PredecessorsAt187776To187904 : ∀ i, 187776 ≤ i → i < 187904 → goodGap i=true := check_join PredecessorsAt187776 PredecessorsAt187840
theorem PredecessorsAt187648To187904 : ∀ i, 187648 ≤ i → i < 187904 → goodGap i=true := check_join PredecessorsAt187648To187776 PredecessorsAt187776To187904
theorem PredecessorsAt187392To187904 : ∀ i, 187392 ≤ i → i < 187904 → goodGap i=true := check_join PredecessorsAt187392To187648 PredecessorsAt187648To187904
theorem PredecessorsAt187904To188032 : ∀ i, 187904 ≤ i → i < 188032 → goodGap i=true := check_join PredecessorsAt187904 PredecessorsAt187968
theorem PredecessorsAt188032To188160 : ∀ i, 188032 ≤ i → i < 188160 → goodGap i=true := check_join PredecessorsAt188032 PredecessorsAt188096
theorem PredecessorsAt187904To188160 : ∀ i, 187904 ≤ i → i < 188160 → goodGap i=true := check_join PredecessorsAt187904To188032 PredecessorsAt188032To188160
theorem PredecessorsAt188160To188288 : ∀ i, 188160 ≤ i → i < 188288 → goodGap i=true := check_join PredecessorsAt188160 PredecessorsAt188224
theorem PredecessorsAt188288To188416 : ∀ i, 188288 ≤ i → i < 188416 → goodGap i=true := check_join PredecessorsAt188288 PredecessorsAt188352
theorem PredecessorsAt188160To188416 : ∀ i, 188160 ≤ i → i < 188416 → goodGap i=true := check_join PredecessorsAt188160To188288 PredecessorsAt188288To188416
theorem PredecessorsAt187904To188416 : ∀ i, 187904 ≤ i → i < 188416 → goodGap i=true := check_join PredecessorsAt187904To188160 PredecessorsAt188160To188416
theorem PredecessorsAt187392To188416 : ∀ i, 187392 ≤ i → i < 188416 → goodGap i=true := check_join PredecessorsAt187392To187904 PredecessorsAt187904To188416
theorem PredecessorsAt186368To188416 : ∀ i, 186368 ≤ i → i < 188416 → goodGap i=true := check_join PredecessorsAt186368To187392 PredecessorsAt187392To188416
end FiroozCount.BaseLookups15
