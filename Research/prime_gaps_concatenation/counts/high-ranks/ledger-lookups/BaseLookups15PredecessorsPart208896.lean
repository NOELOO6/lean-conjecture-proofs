import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt208896 : ∀ i, 208896 ≤ i → i < 208960 → goodGap i=true := batchCheck_ok _ 208896 64 (by decide +kernel)
theorem PredecessorsAt208960 : ∀ i, 208960 ≤ i → i < 209024 → goodGap i=true := batchCheck_ok _ 208960 64 (by decide +kernel)
theorem PredecessorsAt209024 : ∀ i, 209024 ≤ i → i < 209088 → goodGap i=true := batchCheck_ok _ 209024 64 (by decide +kernel)
theorem PredecessorsAt209088 : ∀ i, 209088 ≤ i → i < 209152 → goodGap i=true := batchCheck_ok _ 209088 64 (by decide +kernel)
theorem PredecessorsAt209152 : ∀ i, 209152 ≤ i → i < 209216 → goodGap i=true := batchCheck_ok _ 209152 64 (by decide +kernel)
theorem PredecessorsAt209216 : ∀ i, 209216 ≤ i → i < 209280 → goodGap i=true := batchCheck_ok _ 209216 64 (by decide +kernel)
theorem PredecessorsAt209280 : ∀ i, 209280 ≤ i → i < 209344 → goodGap i=true := batchCheck_ok _ 209280 64 (by decide +kernel)
theorem PredecessorsAt209344 : ∀ i, 209344 ≤ i → i < 209408 → goodGap i=true := batchCheck_ok _ 209344 64 (by decide +kernel)
theorem PredecessorsAt209408 : ∀ i, 209408 ≤ i → i < 209472 → goodGap i=true := batchCheck_ok _ 209408 64 (by decide +kernel)
theorem PredecessorsAt209472 : ∀ i, 209472 ≤ i → i < 209536 → goodGap i=true := batchCheck_ok _ 209472 64 (by decide +kernel)
theorem PredecessorsAt209536 : ∀ i, 209536 ≤ i → i < 209600 → goodGap i=true := batchCheck_ok _ 209536 64 (by decide +kernel)
theorem PredecessorsAt209600 : ∀ i, 209600 ≤ i → i < 209664 → goodGap i=true := batchCheck_ok _ 209600 64 (by decide +kernel)
theorem PredecessorsAt209664 : ∀ i, 209664 ≤ i → i < 209728 → goodGap i=true := batchCheck_ok _ 209664 64 (by decide +kernel)
theorem PredecessorsAt209728 : ∀ i, 209728 ≤ i → i < 209792 → goodGap i=true := batchCheck_ok _ 209728 64 (by decide +kernel)
theorem PredecessorsAt209792 : ∀ i, 209792 ≤ i → i < 209856 → goodGap i=true := batchCheck_ok _ 209792 64 (by decide +kernel)
theorem PredecessorsAt209856 : ∀ i, 209856 ≤ i → i < 209920 → goodGap i=true := batchCheck_ok _ 209856 64 (by decide +kernel)
theorem PredecessorsAt209920 : ∀ i, 209920 ≤ i → i < 209984 → goodGap i=true := batchCheck_ok _ 209920 64 (by decide +kernel)
theorem PredecessorsAt209984 : ∀ i, 209984 ≤ i → i < 210048 → goodGap i=true := batchCheck_ok _ 209984 64 (by decide +kernel)
theorem PredecessorsAt210048 : ∀ i, 210048 ≤ i → i < 210112 → goodGap i=true := batchCheck_ok _ 210048 64 (by decide +kernel)
theorem PredecessorsAt210112 : ∀ i, 210112 ≤ i → i < 210176 → goodGap i=true := batchCheck_ok _ 210112 64 (by decide +kernel)
theorem PredecessorsAt210176 : ∀ i, 210176 ≤ i → i < 210240 → goodGap i=true := batchCheck_ok _ 210176 64 (by decide +kernel)
theorem PredecessorsAt210240 : ∀ i, 210240 ≤ i → i < 210304 → goodGap i=true := batchCheck_ok _ 210240 64 (by decide +kernel)
theorem PredecessorsAt210304 : ∀ i, 210304 ≤ i → i < 210368 → goodGap i=true := batchCheck_ok _ 210304 64 (by decide +kernel)
theorem PredecessorsAt210368 : ∀ i, 210368 ≤ i → i < 210432 → goodGap i=true := batchCheck_ok _ 210368 64 (by decide +kernel)
theorem PredecessorsAt210432 : ∀ i, 210432 ≤ i → i < 210496 → goodGap i=true := batchCheck_ok _ 210432 64 (by decide +kernel)
theorem PredecessorsAt210496 : ∀ i, 210496 ≤ i → i < 210560 → goodGap i=true := batchCheck_ok _ 210496 64 (by decide +kernel)
theorem PredecessorsAt210560 : ∀ i, 210560 ≤ i → i < 210624 → goodGap i=true := batchCheck_ok _ 210560 64 (by decide +kernel)
theorem PredecessorsAt210624 : ∀ i, 210624 ≤ i → i < 210688 → goodGap i=true := batchCheck_ok _ 210624 64 (by decide +kernel)
theorem PredecessorsAt210688 : ∀ i, 210688 ≤ i → i < 210752 → goodGap i=true := batchCheck_ok _ 210688 64 (by decide +kernel)
theorem PredecessorsAt210752 : ∀ i, 210752 ≤ i → i < 210816 → goodGap i=true := batchCheck_ok _ 210752 64 (by decide +kernel)
theorem PredecessorsAt210816 : ∀ i, 210816 ≤ i → i < 210880 → goodGap i=true := batchCheck_ok _ 210816 64 (by decide +kernel)
theorem PredecessorsAt210880 : ∀ i, 210880 ≤ i → i < 210944 → goodGap i=true := batchCheck_ok _ 210880 64 (by decide +kernel)
theorem PredecessorsAt208896To209024 : ∀ i, 208896 ≤ i → i < 209024 → goodGap i=true := check_join PredecessorsAt208896 PredecessorsAt208960
theorem PredecessorsAt209024To209152 : ∀ i, 209024 ≤ i → i < 209152 → goodGap i=true := check_join PredecessorsAt209024 PredecessorsAt209088
theorem PredecessorsAt208896To209152 : ∀ i, 208896 ≤ i → i < 209152 → goodGap i=true := check_join PredecessorsAt208896To209024 PredecessorsAt209024To209152
theorem PredecessorsAt209152To209280 : ∀ i, 209152 ≤ i → i < 209280 → goodGap i=true := check_join PredecessorsAt209152 PredecessorsAt209216
theorem PredecessorsAt209280To209408 : ∀ i, 209280 ≤ i → i < 209408 → goodGap i=true := check_join PredecessorsAt209280 PredecessorsAt209344
theorem PredecessorsAt209152To209408 : ∀ i, 209152 ≤ i → i < 209408 → goodGap i=true := check_join PredecessorsAt209152To209280 PredecessorsAt209280To209408
theorem PredecessorsAt208896To209408 : ∀ i, 208896 ≤ i → i < 209408 → goodGap i=true := check_join PredecessorsAt208896To209152 PredecessorsAt209152To209408
theorem PredecessorsAt209408To209536 : ∀ i, 209408 ≤ i → i < 209536 → goodGap i=true := check_join PredecessorsAt209408 PredecessorsAt209472
theorem PredecessorsAt209536To209664 : ∀ i, 209536 ≤ i → i < 209664 → goodGap i=true := check_join PredecessorsAt209536 PredecessorsAt209600
theorem PredecessorsAt209408To209664 : ∀ i, 209408 ≤ i → i < 209664 → goodGap i=true := check_join PredecessorsAt209408To209536 PredecessorsAt209536To209664
theorem PredecessorsAt209664To209792 : ∀ i, 209664 ≤ i → i < 209792 → goodGap i=true := check_join PredecessorsAt209664 PredecessorsAt209728
theorem PredecessorsAt209792To209920 : ∀ i, 209792 ≤ i → i < 209920 → goodGap i=true := check_join PredecessorsAt209792 PredecessorsAt209856
theorem PredecessorsAt209664To209920 : ∀ i, 209664 ≤ i → i < 209920 → goodGap i=true := check_join PredecessorsAt209664To209792 PredecessorsAt209792To209920
theorem PredecessorsAt209408To209920 : ∀ i, 209408 ≤ i → i < 209920 → goodGap i=true := check_join PredecessorsAt209408To209664 PredecessorsAt209664To209920
theorem PredecessorsAt208896To209920 : ∀ i, 208896 ≤ i → i < 209920 → goodGap i=true := check_join PredecessorsAt208896To209408 PredecessorsAt209408To209920
theorem PredecessorsAt209920To210048 : ∀ i, 209920 ≤ i → i < 210048 → goodGap i=true := check_join PredecessorsAt209920 PredecessorsAt209984
theorem PredecessorsAt210048To210176 : ∀ i, 210048 ≤ i → i < 210176 → goodGap i=true := check_join PredecessorsAt210048 PredecessorsAt210112
theorem PredecessorsAt209920To210176 : ∀ i, 209920 ≤ i → i < 210176 → goodGap i=true := check_join PredecessorsAt209920To210048 PredecessorsAt210048To210176
theorem PredecessorsAt210176To210304 : ∀ i, 210176 ≤ i → i < 210304 → goodGap i=true := check_join PredecessorsAt210176 PredecessorsAt210240
theorem PredecessorsAt210304To210432 : ∀ i, 210304 ≤ i → i < 210432 → goodGap i=true := check_join PredecessorsAt210304 PredecessorsAt210368
theorem PredecessorsAt210176To210432 : ∀ i, 210176 ≤ i → i < 210432 → goodGap i=true := check_join PredecessorsAt210176To210304 PredecessorsAt210304To210432
theorem PredecessorsAt209920To210432 : ∀ i, 209920 ≤ i → i < 210432 → goodGap i=true := check_join PredecessorsAt209920To210176 PredecessorsAt210176To210432
theorem PredecessorsAt210432To210560 : ∀ i, 210432 ≤ i → i < 210560 → goodGap i=true := check_join PredecessorsAt210432 PredecessorsAt210496
theorem PredecessorsAt210560To210688 : ∀ i, 210560 ≤ i → i < 210688 → goodGap i=true := check_join PredecessorsAt210560 PredecessorsAt210624
theorem PredecessorsAt210432To210688 : ∀ i, 210432 ≤ i → i < 210688 → goodGap i=true := check_join PredecessorsAt210432To210560 PredecessorsAt210560To210688
theorem PredecessorsAt210688To210816 : ∀ i, 210688 ≤ i → i < 210816 → goodGap i=true := check_join PredecessorsAt210688 PredecessorsAt210752
theorem PredecessorsAt210816To210944 : ∀ i, 210816 ≤ i → i < 210944 → goodGap i=true := check_join PredecessorsAt210816 PredecessorsAt210880
theorem PredecessorsAt210688To210944 : ∀ i, 210688 ≤ i → i < 210944 → goodGap i=true := check_join PredecessorsAt210688To210816 PredecessorsAt210816To210944
theorem PredecessorsAt210432To210944 : ∀ i, 210432 ≤ i → i < 210944 → goodGap i=true := check_join PredecessorsAt210432To210688 PredecessorsAt210688To210944
theorem PredecessorsAt209920To210944 : ∀ i, 209920 ≤ i → i < 210944 → goodGap i=true := check_join PredecessorsAt209920To210432 PredecessorsAt210432To210944
theorem PredecessorsAt208896To210944 : ∀ i, 208896 ≤ i → i < 210944 → goodGap i=true := check_join PredecessorsAt208896To209920 PredecessorsAt209920To210944
end FiroozCount.BaseLookups15
