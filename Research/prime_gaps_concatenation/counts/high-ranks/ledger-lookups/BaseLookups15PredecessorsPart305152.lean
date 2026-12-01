import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt305152 : ∀ i, 305152 ≤ i → i < 305216 → goodGap i=true := batchCheck_ok _ 305152 64 (by decide +kernel)
theorem PredecessorsAt305216 : ∀ i, 305216 ≤ i → i < 305280 → goodGap i=true := batchCheck_ok _ 305216 64 (by decide +kernel)
theorem PredecessorsAt305280 : ∀ i, 305280 ≤ i → i < 305344 → goodGap i=true := batchCheck_ok _ 305280 64 (by decide +kernel)
theorem PredecessorsAt305344 : ∀ i, 305344 ≤ i → i < 305408 → goodGap i=true := batchCheck_ok _ 305344 64 (by decide +kernel)
theorem PredecessorsAt305408 : ∀ i, 305408 ≤ i → i < 305472 → goodGap i=true := batchCheck_ok _ 305408 64 (by decide +kernel)
theorem PredecessorsAt305472 : ∀ i, 305472 ≤ i → i < 305536 → goodGap i=true := batchCheck_ok _ 305472 64 (by decide +kernel)
theorem PredecessorsAt305536 : ∀ i, 305536 ≤ i → i < 305600 → goodGap i=true := batchCheck_ok _ 305536 64 (by decide +kernel)
theorem PredecessorsAt305600 : ∀ i, 305600 ≤ i → i < 305664 → goodGap i=true := batchCheck_ok _ 305600 64 (by decide +kernel)
theorem PredecessorsAt305664 : ∀ i, 305664 ≤ i → i < 305728 → goodGap i=true := batchCheck_ok _ 305664 64 (by decide +kernel)
theorem PredecessorsAt305728 : ∀ i, 305728 ≤ i → i < 305792 → goodGap i=true := batchCheck_ok _ 305728 64 (by decide +kernel)
theorem PredecessorsAt305792 : ∀ i, 305792 ≤ i → i < 305856 → goodGap i=true := batchCheck_ok _ 305792 64 (by decide +kernel)
theorem PredecessorsAt305856 : ∀ i, 305856 ≤ i → i < 305920 → goodGap i=true := batchCheck_ok _ 305856 64 (by decide +kernel)
theorem PredecessorsAt305920 : ∀ i, 305920 ≤ i → i < 305984 → goodGap i=true := batchCheck_ok _ 305920 64 (by decide +kernel)
theorem PredecessorsAt305984 : ∀ i, 305984 ≤ i → i < 306048 → goodGap i=true := batchCheck_ok _ 305984 64 (by decide +kernel)
theorem PredecessorsAt306048 : ∀ i, 306048 ≤ i → i < 306112 → goodGap i=true := batchCheck_ok _ 306048 64 (by decide +kernel)
theorem PredecessorsAt306112 : ∀ i, 306112 ≤ i → i < 306176 → goodGap i=true := batchCheck_ok _ 306112 64 (by decide +kernel)
theorem PredecessorsAt306176 : ∀ i, 306176 ≤ i → i < 306240 → goodGap i=true := batchCheck_ok _ 306176 64 (by decide +kernel)
theorem PredecessorsAt306240 : ∀ i, 306240 ≤ i → i < 306304 → goodGap i=true := batchCheck_ok _ 306240 64 (by decide +kernel)
theorem PredecessorsAt306304 : ∀ i, 306304 ≤ i → i < 306368 → goodGap i=true := batchCheck_ok _ 306304 64 (by decide +kernel)
theorem PredecessorsAt306368 : ∀ i, 306368 ≤ i → i < 306432 → goodGap i=true := batchCheck_ok _ 306368 64 (by decide +kernel)
theorem PredecessorsAt306432 : ∀ i, 306432 ≤ i → i < 306496 → goodGap i=true := batchCheck_ok _ 306432 64 (by decide +kernel)
theorem PredecessorsAt306496 : ∀ i, 306496 ≤ i → i < 306560 → goodGap i=true := batchCheck_ok _ 306496 64 (by decide +kernel)
theorem PredecessorsAt306560 : ∀ i, 306560 ≤ i → i < 306624 → goodGap i=true := batchCheck_ok _ 306560 64 (by decide +kernel)
theorem PredecessorsAt306624 : ∀ i, 306624 ≤ i → i < 306688 → goodGap i=true := batchCheck_ok _ 306624 64 (by decide +kernel)
theorem PredecessorsAt306688 : ∀ i, 306688 ≤ i → i < 306752 → goodGap i=true := batchCheck_ok _ 306688 64 (by decide +kernel)
theorem PredecessorsAt306752 : ∀ i, 306752 ≤ i → i < 306816 → goodGap i=true := batchCheck_ok _ 306752 64 (by decide +kernel)
theorem PredecessorsAt306816 : ∀ i, 306816 ≤ i → i < 306880 → goodGap i=true := batchCheck_ok _ 306816 64 (by decide +kernel)
theorem PredecessorsAt306880 : ∀ i, 306880 ≤ i → i < 306944 → goodGap i=true := batchCheck_ok _ 306880 64 (by decide +kernel)
theorem PredecessorsAt306944 : ∀ i, 306944 ≤ i → i < 307008 → goodGap i=true := batchCheck_ok _ 306944 64 (by decide +kernel)
theorem PredecessorsAt307008 : ∀ i, 307008 ≤ i → i < 307072 → goodGap i=true := batchCheck_ok _ 307008 64 (by decide +kernel)
theorem PredecessorsAt307072 : ∀ i, 307072 ≤ i → i < 307136 → goodGap i=true := batchCheck_ok _ 307072 64 (by decide +kernel)
theorem PredecessorsAt307136 : ∀ i, 307136 ≤ i → i < 307200 → goodGap i=true := batchCheck_ok _ 307136 64 (by decide +kernel)
theorem PredecessorsAt305152To305280 : ∀ i, 305152 ≤ i → i < 305280 → goodGap i=true := check_join PredecessorsAt305152 PredecessorsAt305216
theorem PredecessorsAt305280To305408 : ∀ i, 305280 ≤ i → i < 305408 → goodGap i=true := check_join PredecessorsAt305280 PredecessorsAt305344
theorem PredecessorsAt305152To305408 : ∀ i, 305152 ≤ i → i < 305408 → goodGap i=true := check_join PredecessorsAt305152To305280 PredecessorsAt305280To305408
theorem PredecessorsAt305408To305536 : ∀ i, 305408 ≤ i → i < 305536 → goodGap i=true := check_join PredecessorsAt305408 PredecessorsAt305472
theorem PredecessorsAt305536To305664 : ∀ i, 305536 ≤ i → i < 305664 → goodGap i=true := check_join PredecessorsAt305536 PredecessorsAt305600
theorem PredecessorsAt305408To305664 : ∀ i, 305408 ≤ i → i < 305664 → goodGap i=true := check_join PredecessorsAt305408To305536 PredecessorsAt305536To305664
theorem PredecessorsAt305152To305664 : ∀ i, 305152 ≤ i → i < 305664 → goodGap i=true := check_join PredecessorsAt305152To305408 PredecessorsAt305408To305664
theorem PredecessorsAt305664To305792 : ∀ i, 305664 ≤ i → i < 305792 → goodGap i=true := check_join PredecessorsAt305664 PredecessorsAt305728
theorem PredecessorsAt305792To305920 : ∀ i, 305792 ≤ i → i < 305920 → goodGap i=true := check_join PredecessorsAt305792 PredecessorsAt305856
theorem PredecessorsAt305664To305920 : ∀ i, 305664 ≤ i → i < 305920 → goodGap i=true := check_join PredecessorsAt305664To305792 PredecessorsAt305792To305920
theorem PredecessorsAt305920To306048 : ∀ i, 305920 ≤ i → i < 306048 → goodGap i=true := check_join PredecessorsAt305920 PredecessorsAt305984
theorem PredecessorsAt306048To306176 : ∀ i, 306048 ≤ i → i < 306176 → goodGap i=true := check_join PredecessorsAt306048 PredecessorsAt306112
theorem PredecessorsAt305920To306176 : ∀ i, 305920 ≤ i → i < 306176 → goodGap i=true := check_join PredecessorsAt305920To306048 PredecessorsAt306048To306176
theorem PredecessorsAt305664To306176 : ∀ i, 305664 ≤ i → i < 306176 → goodGap i=true := check_join PredecessorsAt305664To305920 PredecessorsAt305920To306176
theorem PredecessorsAt305152To306176 : ∀ i, 305152 ≤ i → i < 306176 → goodGap i=true := check_join PredecessorsAt305152To305664 PredecessorsAt305664To306176
theorem PredecessorsAt306176To306304 : ∀ i, 306176 ≤ i → i < 306304 → goodGap i=true := check_join PredecessorsAt306176 PredecessorsAt306240
theorem PredecessorsAt306304To306432 : ∀ i, 306304 ≤ i → i < 306432 → goodGap i=true := check_join PredecessorsAt306304 PredecessorsAt306368
theorem PredecessorsAt306176To306432 : ∀ i, 306176 ≤ i → i < 306432 → goodGap i=true := check_join PredecessorsAt306176To306304 PredecessorsAt306304To306432
theorem PredecessorsAt306432To306560 : ∀ i, 306432 ≤ i → i < 306560 → goodGap i=true := check_join PredecessorsAt306432 PredecessorsAt306496
theorem PredecessorsAt306560To306688 : ∀ i, 306560 ≤ i → i < 306688 → goodGap i=true := check_join PredecessorsAt306560 PredecessorsAt306624
theorem PredecessorsAt306432To306688 : ∀ i, 306432 ≤ i → i < 306688 → goodGap i=true := check_join PredecessorsAt306432To306560 PredecessorsAt306560To306688
theorem PredecessorsAt306176To306688 : ∀ i, 306176 ≤ i → i < 306688 → goodGap i=true := check_join PredecessorsAt306176To306432 PredecessorsAt306432To306688
theorem PredecessorsAt306688To306816 : ∀ i, 306688 ≤ i → i < 306816 → goodGap i=true := check_join PredecessorsAt306688 PredecessorsAt306752
theorem PredecessorsAt306816To306944 : ∀ i, 306816 ≤ i → i < 306944 → goodGap i=true := check_join PredecessorsAt306816 PredecessorsAt306880
theorem PredecessorsAt306688To306944 : ∀ i, 306688 ≤ i → i < 306944 → goodGap i=true := check_join PredecessorsAt306688To306816 PredecessorsAt306816To306944
theorem PredecessorsAt306944To307072 : ∀ i, 306944 ≤ i → i < 307072 → goodGap i=true := check_join PredecessorsAt306944 PredecessorsAt307008
theorem PredecessorsAt307072To307200 : ∀ i, 307072 ≤ i → i < 307200 → goodGap i=true := check_join PredecessorsAt307072 PredecessorsAt307136
theorem PredecessorsAt306944To307200 : ∀ i, 306944 ≤ i → i < 307200 → goodGap i=true := check_join PredecessorsAt306944To307072 PredecessorsAt307072To307200
theorem PredecessorsAt306688To307200 : ∀ i, 306688 ≤ i → i < 307200 → goodGap i=true := check_join PredecessorsAt306688To306944 PredecessorsAt306944To307200
theorem PredecessorsAt306176To307200 : ∀ i, 306176 ≤ i → i < 307200 → goodGap i=true := check_join PredecessorsAt306176To306688 PredecessorsAt306688To307200
theorem PredecessorsAt305152To307200 : ∀ i, 305152 ≤ i → i < 307200 → goodGap i=true := check_join PredecessorsAt305152To306176 PredecessorsAt306176To307200
end FiroozCount.BaseLookups15
