import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt40960 : ∀ i, 40960 ≤ i → i < 41024 → goodGap i=true := batchCheck_ok _ 40960 64 (by decide +kernel)
theorem PredecessorsAt41024 : ∀ i, 41024 ≤ i → i < 41088 → goodGap i=true := batchCheck_ok _ 41024 64 (by decide +kernel)
theorem PredecessorsAt41088 : ∀ i, 41088 ≤ i → i < 41152 → goodGap i=true := batchCheck_ok _ 41088 64 (by decide +kernel)
theorem PredecessorsAt41152 : ∀ i, 41152 ≤ i → i < 41216 → goodGap i=true := batchCheck_ok _ 41152 64 (by decide +kernel)
theorem PredecessorsAt41216 : ∀ i, 41216 ≤ i → i < 41280 → goodGap i=true := batchCheck_ok _ 41216 64 (by decide +kernel)
theorem PredecessorsAt41280 : ∀ i, 41280 ≤ i → i < 41344 → goodGap i=true := batchCheck_ok _ 41280 64 (by decide +kernel)
theorem PredecessorsAt41344 : ∀ i, 41344 ≤ i → i < 41408 → goodGap i=true := batchCheck_ok _ 41344 64 (by decide +kernel)
theorem PredecessorsAt41408 : ∀ i, 41408 ≤ i → i < 41472 → goodGap i=true := batchCheck_ok _ 41408 64 (by decide +kernel)
theorem PredecessorsAt41472 : ∀ i, 41472 ≤ i → i < 41536 → goodGap i=true := batchCheck_ok _ 41472 64 (by decide +kernel)
theorem PredecessorsAt41536 : ∀ i, 41536 ≤ i → i < 41600 → goodGap i=true := batchCheck_ok _ 41536 64 (by decide +kernel)
theorem PredecessorsAt41600 : ∀ i, 41600 ≤ i → i < 41664 → goodGap i=true := batchCheck_ok _ 41600 64 (by decide +kernel)
theorem PredecessorsAt41664 : ∀ i, 41664 ≤ i → i < 41728 → goodGap i=true := batchCheck_ok _ 41664 64 (by decide +kernel)
theorem PredecessorsAt41728 : ∀ i, 41728 ≤ i → i < 41792 → goodGap i=true := batchCheck_ok _ 41728 64 (by decide +kernel)
theorem PredecessorsAt41792 : ∀ i, 41792 ≤ i → i < 41856 → goodGap i=true := batchCheck_ok _ 41792 64 (by decide +kernel)
theorem PredecessorsAt41856 : ∀ i, 41856 ≤ i → i < 41920 → goodGap i=true := batchCheck_ok _ 41856 64 (by decide +kernel)
theorem PredecessorsAt41920 : ∀ i, 41920 ≤ i → i < 41984 → goodGap i=true := batchCheck_ok _ 41920 64 (by decide +kernel)
theorem PredecessorsAt41984 : ∀ i, 41984 ≤ i → i < 42048 → goodGap i=true := batchCheck_ok _ 41984 64 (by decide +kernel)
theorem PredecessorsAt42048 : ∀ i, 42048 ≤ i → i < 42112 → goodGap i=true := batchCheck_ok _ 42048 64 (by decide +kernel)
theorem PredecessorsAt42112 : ∀ i, 42112 ≤ i → i < 42176 → goodGap i=true := batchCheck_ok _ 42112 64 (by decide +kernel)
theorem PredecessorsAt42176 : ∀ i, 42176 ≤ i → i < 42240 → goodGap i=true := batchCheck_ok _ 42176 64 (by decide +kernel)
theorem PredecessorsAt42240 : ∀ i, 42240 ≤ i → i < 42304 → goodGap i=true := batchCheck_ok _ 42240 64 (by decide +kernel)
theorem PredecessorsAt42304 : ∀ i, 42304 ≤ i → i < 42368 → goodGap i=true := batchCheck_ok _ 42304 64 (by decide +kernel)
theorem PredecessorsAt42368 : ∀ i, 42368 ≤ i → i < 42432 → goodGap i=true := batchCheck_ok _ 42368 64 (by decide +kernel)
theorem PredecessorsAt42432 : ∀ i, 42432 ≤ i → i < 42496 → goodGap i=true := batchCheck_ok _ 42432 64 (by decide +kernel)
theorem PredecessorsAt42496 : ∀ i, 42496 ≤ i → i < 42560 → goodGap i=true := batchCheck_ok _ 42496 64 (by decide +kernel)
theorem PredecessorsAt42560 : ∀ i, 42560 ≤ i → i < 42624 → goodGap i=true := batchCheck_ok _ 42560 64 (by decide +kernel)
theorem PredecessorsAt42624 : ∀ i, 42624 ≤ i → i < 42688 → goodGap i=true := batchCheck_ok _ 42624 64 (by decide +kernel)
theorem PredecessorsAt42688 : ∀ i, 42688 ≤ i → i < 42752 → goodGap i=true := batchCheck_ok _ 42688 64 (by decide +kernel)
theorem PredecessorsAt42752 : ∀ i, 42752 ≤ i → i < 42816 → goodGap i=true := batchCheck_ok _ 42752 64 (by decide +kernel)
theorem PredecessorsAt42816 : ∀ i, 42816 ≤ i → i < 42880 → goodGap i=true := batchCheck_ok _ 42816 64 (by decide +kernel)
theorem PredecessorsAt42880 : ∀ i, 42880 ≤ i → i < 42944 → goodGap i=true := batchCheck_ok _ 42880 64 (by decide +kernel)
theorem PredecessorsAt42944 : ∀ i, 42944 ≤ i → i < 43008 → goodGap i=true := batchCheck_ok _ 42944 64 (by decide +kernel)
theorem PredecessorsAt40960To41088 : ∀ i, 40960 ≤ i → i < 41088 → goodGap i=true := check_join PredecessorsAt40960 PredecessorsAt41024
theorem PredecessorsAt41088To41216 : ∀ i, 41088 ≤ i → i < 41216 → goodGap i=true := check_join PredecessorsAt41088 PredecessorsAt41152
theorem PredecessorsAt40960To41216 : ∀ i, 40960 ≤ i → i < 41216 → goodGap i=true := check_join PredecessorsAt40960To41088 PredecessorsAt41088To41216
theorem PredecessorsAt41216To41344 : ∀ i, 41216 ≤ i → i < 41344 → goodGap i=true := check_join PredecessorsAt41216 PredecessorsAt41280
theorem PredecessorsAt41344To41472 : ∀ i, 41344 ≤ i → i < 41472 → goodGap i=true := check_join PredecessorsAt41344 PredecessorsAt41408
theorem PredecessorsAt41216To41472 : ∀ i, 41216 ≤ i → i < 41472 → goodGap i=true := check_join PredecessorsAt41216To41344 PredecessorsAt41344To41472
theorem PredecessorsAt40960To41472 : ∀ i, 40960 ≤ i → i < 41472 → goodGap i=true := check_join PredecessorsAt40960To41216 PredecessorsAt41216To41472
theorem PredecessorsAt41472To41600 : ∀ i, 41472 ≤ i → i < 41600 → goodGap i=true := check_join PredecessorsAt41472 PredecessorsAt41536
theorem PredecessorsAt41600To41728 : ∀ i, 41600 ≤ i → i < 41728 → goodGap i=true := check_join PredecessorsAt41600 PredecessorsAt41664
theorem PredecessorsAt41472To41728 : ∀ i, 41472 ≤ i → i < 41728 → goodGap i=true := check_join PredecessorsAt41472To41600 PredecessorsAt41600To41728
theorem PredecessorsAt41728To41856 : ∀ i, 41728 ≤ i → i < 41856 → goodGap i=true := check_join PredecessorsAt41728 PredecessorsAt41792
theorem PredecessorsAt41856To41984 : ∀ i, 41856 ≤ i → i < 41984 → goodGap i=true := check_join PredecessorsAt41856 PredecessorsAt41920
theorem PredecessorsAt41728To41984 : ∀ i, 41728 ≤ i → i < 41984 → goodGap i=true := check_join PredecessorsAt41728To41856 PredecessorsAt41856To41984
theorem PredecessorsAt41472To41984 : ∀ i, 41472 ≤ i → i < 41984 → goodGap i=true := check_join PredecessorsAt41472To41728 PredecessorsAt41728To41984
theorem PredecessorsAt40960To41984 : ∀ i, 40960 ≤ i → i < 41984 → goodGap i=true := check_join PredecessorsAt40960To41472 PredecessorsAt41472To41984
theorem PredecessorsAt41984To42112 : ∀ i, 41984 ≤ i → i < 42112 → goodGap i=true := check_join PredecessorsAt41984 PredecessorsAt42048
theorem PredecessorsAt42112To42240 : ∀ i, 42112 ≤ i → i < 42240 → goodGap i=true := check_join PredecessorsAt42112 PredecessorsAt42176
theorem PredecessorsAt41984To42240 : ∀ i, 41984 ≤ i → i < 42240 → goodGap i=true := check_join PredecessorsAt41984To42112 PredecessorsAt42112To42240
theorem PredecessorsAt42240To42368 : ∀ i, 42240 ≤ i → i < 42368 → goodGap i=true := check_join PredecessorsAt42240 PredecessorsAt42304
theorem PredecessorsAt42368To42496 : ∀ i, 42368 ≤ i → i < 42496 → goodGap i=true := check_join PredecessorsAt42368 PredecessorsAt42432
theorem PredecessorsAt42240To42496 : ∀ i, 42240 ≤ i → i < 42496 → goodGap i=true := check_join PredecessorsAt42240To42368 PredecessorsAt42368To42496
theorem PredecessorsAt41984To42496 : ∀ i, 41984 ≤ i → i < 42496 → goodGap i=true := check_join PredecessorsAt41984To42240 PredecessorsAt42240To42496
theorem PredecessorsAt42496To42624 : ∀ i, 42496 ≤ i → i < 42624 → goodGap i=true := check_join PredecessorsAt42496 PredecessorsAt42560
theorem PredecessorsAt42624To42752 : ∀ i, 42624 ≤ i → i < 42752 → goodGap i=true := check_join PredecessorsAt42624 PredecessorsAt42688
theorem PredecessorsAt42496To42752 : ∀ i, 42496 ≤ i → i < 42752 → goodGap i=true := check_join PredecessorsAt42496To42624 PredecessorsAt42624To42752
theorem PredecessorsAt42752To42880 : ∀ i, 42752 ≤ i → i < 42880 → goodGap i=true := check_join PredecessorsAt42752 PredecessorsAt42816
theorem PredecessorsAt42880To43008 : ∀ i, 42880 ≤ i → i < 43008 → goodGap i=true := check_join PredecessorsAt42880 PredecessorsAt42944
theorem PredecessorsAt42752To43008 : ∀ i, 42752 ≤ i → i < 43008 → goodGap i=true := check_join PredecessorsAt42752To42880 PredecessorsAt42880To43008
theorem PredecessorsAt42496To43008 : ∀ i, 42496 ≤ i → i < 43008 → goodGap i=true := check_join PredecessorsAt42496To42752 PredecessorsAt42752To43008
theorem PredecessorsAt41984To43008 : ∀ i, 41984 ≤ i → i < 43008 → goodGap i=true := check_join PredecessorsAt41984To42496 PredecessorsAt42496To43008
theorem PredecessorsAt40960To43008 : ∀ i, 40960 ≤ i → i < 43008 → goodGap i=true := check_join PredecessorsAt40960To41984 PredecessorsAt41984To43008
end FiroozCount.BaseLookups15
