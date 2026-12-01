import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt272384 : ∀ i, 272384 ≤ i → i < 272448 → goodGap i=true := batchCheck_ok _ 272384 64 (by decide +kernel)
theorem PredecessorsAt272448 : ∀ i, 272448 ≤ i → i < 272512 → goodGap i=true := batchCheck_ok _ 272448 64 (by decide +kernel)
theorem PredecessorsAt272512 : ∀ i, 272512 ≤ i → i < 272576 → goodGap i=true := batchCheck_ok _ 272512 64 (by decide +kernel)
theorem PredecessorsAt272576 : ∀ i, 272576 ≤ i → i < 272640 → goodGap i=true := batchCheck_ok _ 272576 64 (by decide +kernel)
theorem PredecessorsAt272640 : ∀ i, 272640 ≤ i → i < 272704 → goodGap i=true := batchCheck_ok _ 272640 64 (by decide +kernel)
theorem PredecessorsAt272704 : ∀ i, 272704 ≤ i → i < 272768 → goodGap i=true := batchCheck_ok _ 272704 64 (by decide +kernel)
theorem PredecessorsAt272768 : ∀ i, 272768 ≤ i → i < 272832 → goodGap i=true := batchCheck_ok _ 272768 64 (by decide +kernel)
theorem PredecessorsAt272832 : ∀ i, 272832 ≤ i → i < 272896 → goodGap i=true := batchCheck_ok _ 272832 64 (by decide +kernel)
theorem PredecessorsAt272896 : ∀ i, 272896 ≤ i → i < 272960 → goodGap i=true := batchCheck_ok _ 272896 64 (by decide +kernel)
theorem PredecessorsAt272960 : ∀ i, 272960 ≤ i → i < 273024 → goodGap i=true := batchCheck_ok _ 272960 64 (by decide +kernel)
theorem PredecessorsAt273024 : ∀ i, 273024 ≤ i → i < 273088 → goodGap i=true := batchCheck_ok _ 273024 64 (by decide +kernel)
theorem PredecessorsAt273088 : ∀ i, 273088 ≤ i → i < 273152 → goodGap i=true := batchCheck_ok _ 273088 64 (by decide +kernel)
theorem PredecessorsAt273152 : ∀ i, 273152 ≤ i → i < 273216 → goodGap i=true := batchCheck_ok _ 273152 64 (by decide +kernel)
theorem PredecessorsAt273216 : ∀ i, 273216 ≤ i → i < 273280 → goodGap i=true := batchCheck_ok _ 273216 64 (by decide +kernel)
theorem PredecessorsAt273280 : ∀ i, 273280 ≤ i → i < 273344 → goodGap i=true := batchCheck_ok _ 273280 64 (by decide +kernel)
theorem PredecessorsAt273344 : ∀ i, 273344 ≤ i → i < 273408 → goodGap i=true := batchCheck_ok _ 273344 64 (by decide +kernel)
theorem PredecessorsAt273408 : ∀ i, 273408 ≤ i → i < 273472 → goodGap i=true := batchCheck_ok _ 273408 64 (by decide +kernel)
theorem PredecessorsAt273472 : ∀ i, 273472 ≤ i → i < 273536 → goodGap i=true := batchCheck_ok _ 273472 64 (by decide +kernel)
theorem PredecessorsAt273536 : ∀ i, 273536 ≤ i → i < 273600 → goodGap i=true := batchCheck_ok _ 273536 64 (by decide +kernel)
theorem PredecessorsAt273600 : ∀ i, 273600 ≤ i → i < 273664 → goodGap i=true := batchCheck_ok _ 273600 64 (by decide +kernel)
theorem PredecessorsAt273664 : ∀ i, 273664 ≤ i → i < 273728 → goodGap i=true := batchCheck_ok _ 273664 64 (by decide +kernel)
theorem PredecessorsAt273728 : ∀ i, 273728 ≤ i → i < 273792 → goodGap i=true := batchCheck_ok _ 273728 64 (by decide +kernel)
theorem PredecessorsAt273792 : ∀ i, 273792 ≤ i → i < 273856 → goodGap i=true := batchCheck_ok _ 273792 64 (by decide +kernel)
theorem PredecessorsAt273856 : ∀ i, 273856 ≤ i → i < 273920 → goodGap i=true := batchCheck_ok _ 273856 64 (by decide +kernel)
theorem PredecessorsAt273920 : ∀ i, 273920 ≤ i → i < 273984 → goodGap i=true := batchCheck_ok _ 273920 64 (by decide +kernel)
theorem PredecessorsAt273984 : ∀ i, 273984 ≤ i → i < 274048 → goodGap i=true := batchCheck_ok _ 273984 64 (by decide +kernel)
theorem PredecessorsAt274048 : ∀ i, 274048 ≤ i → i < 274112 → goodGap i=true := batchCheck_ok _ 274048 64 (by decide +kernel)
theorem PredecessorsAt274112 : ∀ i, 274112 ≤ i → i < 274176 → goodGap i=true := batchCheck_ok _ 274112 64 (by decide +kernel)
theorem PredecessorsAt274176 : ∀ i, 274176 ≤ i → i < 274240 → goodGap i=true := batchCheck_ok _ 274176 64 (by decide +kernel)
theorem PredecessorsAt274240 : ∀ i, 274240 ≤ i → i < 274304 → goodGap i=true := batchCheck_ok _ 274240 64 (by decide +kernel)
theorem PredecessorsAt274304 : ∀ i, 274304 ≤ i → i < 274368 → goodGap i=true := batchCheck_ok _ 274304 64 (by decide +kernel)
theorem PredecessorsAt274368 : ∀ i, 274368 ≤ i → i < 274432 → goodGap i=true := batchCheck_ok _ 274368 64 (by decide +kernel)
theorem PredecessorsAt272384To272512 : ∀ i, 272384 ≤ i → i < 272512 → goodGap i=true := check_join PredecessorsAt272384 PredecessorsAt272448
theorem PredecessorsAt272512To272640 : ∀ i, 272512 ≤ i → i < 272640 → goodGap i=true := check_join PredecessorsAt272512 PredecessorsAt272576
theorem PredecessorsAt272384To272640 : ∀ i, 272384 ≤ i → i < 272640 → goodGap i=true := check_join PredecessorsAt272384To272512 PredecessorsAt272512To272640
theorem PredecessorsAt272640To272768 : ∀ i, 272640 ≤ i → i < 272768 → goodGap i=true := check_join PredecessorsAt272640 PredecessorsAt272704
theorem PredecessorsAt272768To272896 : ∀ i, 272768 ≤ i → i < 272896 → goodGap i=true := check_join PredecessorsAt272768 PredecessorsAt272832
theorem PredecessorsAt272640To272896 : ∀ i, 272640 ≤ i → i < 272896 → goodGap i=true := check_join PredecessorsAt272640To272768 PredecessorsAt272768To272896
theorem PredecessorsAt272384To272896 : ∀ i, 272384 ≤ i → i < 272896 → goodGap i=true := check_join PredecessorsAt272384To272640 PredecessorsAt272640To272896
theorem PredecessorsAt272896To273024 : ∀ i, 272896 ≤ i → i < 273024 → goodGap i=true := check_join PredecessorsAt272896 PredecessorsAt272960
theorem PredecessorsAt273024To273152 : ∀ i, 273024 ≤ i → i < 273152 → goodGap i=true := check_join PredecessorsAt273024 PredecessorsAt273088
theorem PredecessorsAt272896To273152 : ∀ i, 272896 ≤ i → i < 273152 → goodGap i=true := check_join PredecessorsAt272896To273024 PredecessorsAt273024To273152
theorem PredecessorsAt273152To273280 : ∀ i, 273152 ≤ i → i < 273280 → goodGap i=true := check_join PredecessorsAt273152 PredecessorsAt273216
theorem PredecessorsAt273280To273408 : ∀ i, 273280 ≤ i → i < 273408 → goodGap i=true := check_join PredecessorsAt273280 PredecessorsAt273344
theorem PredecessorsAt273152To273408 : ∀ i, 273152 ≤ i → i < 273408 → goodGap i=true := check_join PredecessorsAt273152To273280 PredecessorsAt273280To273408
theorem PredecessorsAt272896To273408 : ∀ i, 272896 ≤ i → i < 273408 → goodGap i=true := check_join PredecessorsAt272896To273152 PredecessorsAt273152To273408
theorem PredecessorsAt272384To273408 : ∀ i, 272384 ≤ i → i < 273408 → goodGap i=true := check_join PredecessorsAt272384To272896 PredecessorsAt272896To273408
theorem PredecessorsAt273408To273536 : ∀ i, 273408 ≤ i → i < 273536 → goodGap i=true := check_join PredecessorsAt273408 PredecessorsAt273472
theorem PredecessorsAt273536To273664 : ∀ i, 273536 ≤ i → i < 273664 → goodGap i=true := check_join PredecessorsAt273536 PredecessorsAt273600
theorem PredecessorsAt273408To273664 : ∀ i, 273408 ≤ i → i < 273664 → goodGap i=true := check_join PredecessorsAt273408To273536 PredecessorsAt273536To273664
theorem PredecessorsAt273664To273792 : ∀ i, 273664 ≤ i → i < 273792 → goodGap i=true := check_join PredecessorsAt273664 PredecessorsAt273728
theorem PredecessorsAt273792To273920 : ∀ i, 273792 ≤ i → i < 273920 → goodGap i=true := check_join PredecessorsAt273792 PredecessorsAt273856
theorem PredecessorsAt273664To273920 : ∀ i, 273664 ≤ i → i < 273920 → goodGap i=true := check_join PredecessorsAt273664To273792 PredecessorsAt273792To273920
theorem PredecessorsAt273408To273920 : ∀ i, 273408 ≤ i → i < 273920 → goodGap i=true := check_join PredecessorsAt273408To273664 PredecessorsAt273664To273920
theorem PredecessorsAt273920To274048 : ∀ i, 273920 ≤ i → i < 274048 → goodGap i=true := check_join PredecessorsAt273920 PredecessorsAt273984
theorem PredecessorsAt274048To274176 : ∀ i, 274048 ≤ i → i < 274176 → goodGap i=true := check_join PredecessorsAt274048 PredecessorsAt274112
theorem PredecessorsAt273920To274176 : ∀ i, 273920 ≤ i → i < 274176 → goodGap i=true := check_join PredecessorsAt273920To274048 PredecessorsAt274048To274176
theorem PredecessorsAt274176To274304 : ∀ i, 274176 ≤ i → i < 274304 → goodGap i=true := check_join PredecessorsAt274176 PredecessorsAt274240
theorem PredecessorsAt274304To274432 : ∀ i, 274304 ≤ i → i < 274432 → goodGap i=true := check_join PredecessorsAt274304 PredecessorsAt274368
theorem PredecessorsAt274176To274432 : ∀ i, 274176 ≤ i → i < 274432 → goodGap i=true := check_join PredecessorsAt274176To274304 PredecessorsAt274304To274432
theorem PredecessorsAt273920To274432 : ∀ i, 273920 ≤ i → i < 274432 → goodGap i=true := check_join PredecessorsAt273920To274176 PredecessorsAt274176To274432
theorem PredecessorsAt273408To274432 : ∀ i, 273408 ≤ i → i < 274432 → goodGap i=true := check_join PredecessorsAt273408To273920 PredecessorsAt273920To274432
theorem PredecessorsAt272384To274432 : ∀ i, 272384 ≤ i → i < 274432 → goodGap i=true := check_join PredecessorsAt272384To273408 PredecessorsAt273408To274432
end FiroozCount.BaseLookups15
