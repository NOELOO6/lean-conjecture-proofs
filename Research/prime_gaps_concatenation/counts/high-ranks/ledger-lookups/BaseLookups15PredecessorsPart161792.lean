import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt161792 : ∀ i, 161792 ≤ i → i < 161856 → goodGap i=true := batchCheck_ok _ 161792 64 (by decide +kernel)
theorem PredecessorsAt161856 : ∀ i, 161856 ≤ i → i < 161920 → goodGap i=true := batchCheck_ok _ 161856 64 (by decide +kernel)
theorem PredecessorsAt161920 : ∀ i, 161920 ≤ i → i < 161984 → goodGap i=true := batchCheck_ok _ 161920 64 (by decide +kernel)
theorem PredecessorsAt161984 : ∀ i, 161984 ≤ i → i < 162048 → goodGap i=true := batchCheck_ok _ 161984 64 (by decide +kernel)
theorem PredecessorsAt162048 : ∀ i, 162048 ≤ i → i < 162112 → goodGap i=true := batchCheck_ok _ 162048 64 (by decide +kernel)
theorem PredecessorsAt162112 : ∀ i, 162112 ≤ i → i < 162176 → goodGap i=true := batchCheck_ok _ 162112 64 (by decide +kernel)
theorem PredecessorsAt162176 : ∀ i, 162176 ≤ i → i < 162240 → goodGap i=true := batchCheck_ok _ 162176 64 (by decide +kernel)
theorem PredecessorsAt162240 : ∀ i, 162240 ≤ i → i < 162304 → goodGap i=true := batchCheck_ok _ 162240 64 (by decide +kernel)
theorem PredecessorsAt162304 : ∀ i, 162304 ≤ i → i < 162368 → goodGap i=true := batchCheck_ok _ 162304 64 (by decide +kernel)
theorem PredecessorsAt162368 : ∀ i, 162368 ≤ i → i < 162432 → goodGap i=true := batchCheck_ok _ 162368 64 (by decide +kernel)
theorem PredecessorsAt162432 : ∀ i, 162432 ≤ i → i < 162496 → goodGap i=true := batchCheck_ok _ 162432 64 (by decide +kernel)
theorem PredecessorsAt162496 : ∀ i, 162496 ≤ i → i < 162560 → goodGap i=true := batchCheck_ok _ 162496 64 (by decide +kernel)
theorem PredecessorsAt162560 : ∀ i, 162560 ≤ i → i < 162624 → goodGap i=true := batchCheck_ok _ 162560 64 (by decide +kernel)
theorem PredecessorsAt162624 : ∀ i, 162624 ≤ i → i < 162688 → goodGap i=true := batchCheck_ok _ 162624 64 (by decide +kernel)
theorem PredecessorsAt162688 : ∀ i, 162688 ≤ i → i < 162752 → goodGap i=true := batchCheck_ok _ 162688 64 (by decide +kernel)
theorem PredecessorsAt162752 : ∀ i, 162752 ≤ i → i < 162816 → goodGap i=true := batchCheck_ok _ 162752 64 (by decide +kernel)
theorem PredecessorsAt162816 : ∀ i, 162816 ≤ i → i < 162880 → goodGap i=true := batchCheck_ok _ 162816 64 (by decide +kernel)
theorem PredecessorsAt162880 : ∀ i, 162880 ≤ i → i < 162944 → goodGap i=true := batchCheck_ok _ 162880 64 (by decide +kernel)
theorem PredecessorsAt162944 : ∀ i, 162944 ≤ i → i < 163008 → goodGap i=true := batchCheck_ok _ 162944 64 (by decide +kernel)
theorem PredecessorsAt163008 : ∀ i, 163008 ≤ i → i < 163072 → goodGap i=true := batchCheck_ok _ 163008 64 (by decide +kernel)
theorem PredecessorsAt163072 : ∀ i, 163072 ≤ i → i < 163136 → goodGap i=true := batchCheck_ok _ 163072 64 (by decide +kernel)
theorem PredecessorsAt163136 : ∀ i, 163136 ≤ i → i < 163200 → goodGap i=true := batchCheck_ok _ 163136 64 (by decide +kernel)
theorem PredecessorsAt163200 : ∀ i, 163200 ≤ i → i < 163264 → goodGap i=true := batchCheck_ok _ 163200 64 (by decide +kernel)
theorem PredecessorsAt163264 : ∀ i, 163264 ≤ i → i < 163328 → goodGap i=true := batchCheck_ok _ 163264 64 (by decide +kernel)
theorem PredecessorsAt163328 : ∀ i, 163328 ≤ i → i < 163392 → goodGap i=true := batchCheck_ok _ 163328 64 (by decide +kernel)
theorem PredecessorsAt163392 : ∀ i, 163392 ≤ i → i < 163456 → goodGap i=true := batchCheck_ok _ 163392 64 (by decide +kernel)
theorem PredecessorsAt163456 : ∀ i, 163456 ≤ i → i < 163520 → goodGap i=true := batchCheck_ok _ 163456 64 (by decide +kernel)
theorem PredecessorsAt163520 : ∀ i, 163520 ≤ i → i < 163584 → goodGap i=true := batchCheck_ok _ 163520 64 (by decide +kernel)
theorem PredecessorsAt163584 : ∀ i, 163584 ≤ i → i < 163648 → goodGap i=true := batchCheck_ok _ 163584 64 (by decide +kernel)
theorem PredecessorsAt163648 : ∀ i, 163648 ≤ i → i < 163712 → goodGap i=true := batchCheck_ok _ 163648 64 (by decide +kernel)
theorem PredecessorsAt163712 : ∀ i, 163712 ≤ i → i < 163776 → goodGap i=true := batchCheck_ok _ 163712 64 (by decide +kernel)
theorem PredecessorsAt163776 : ∀ i, 163776 ≤ i → i < 163840 → goodGap i=true := batchCheck_ok _ 163776 64 (by decide +kernel)
theorem PredecessorsAt161792To161920 : ∀ i, 161792 ≤ i → i < 161920 → goodGap i=true := check_join PredecessorsAt161792 PredecessorsAt161856
theorem PredecessorsAt161920To162048 : ∀ i, 161920 ≤ i → i < 162048 → goodGap i=true := check_join PredecessorsAt161920 PredecessorsAt161984
theorem PredecessorsAt161792To162048 : ∀ i, 161792 ≤ i → i < 162048 → goodGap i=true := check_join PredecessorsAt161792To161920 PredecessorsAt161920To162048
theorem PredecessorsAt162048To162176 : ∀ i, 162048 ≤ i → i < 162176 → goodGap i=true := check_join PredecessorsAt162048 PredecessorsAt162112
theorem PredecessorsAt162176To162304 : ∀ i, 162176 ≤ i → i < 162304 → goodGap i=true := check_join PredecessorsAt162176 PredecessorsAt162240
theorem PredecessorsAt162048To162304 : ∀ i, 162048 ≤ i → i < 162304 → goodGap i=true := check_join PredecessorsAt162048To162176 PredecessorsAt162176To162304
theorem PredecessorsAt161792To162304 : ∀ i, 161792 ≤ i → i < 162304 → goodGap i=true := check_join PredecessorsAt161792To162048 PredecessorsAt162048To162304
theorem PredecessorsAt162304To162432 : ∀ i, 162304 ≤ i → i < 162432 → goodGap i=true := check_join PredecessorsAt162304 PredecessorsAt162368
theorem PredecessorsAt162432To162560 : ∀ i, 162432 ≤ i → i < 162560 → goodGap i=true := check_join PredecessorsAt162432 PredecessorsAt162496
theorem PredecessorsAt162304To162560 : ∀ i, 162304 ≤ i → i < 162560 → goodGap i=true := check_join PredecessorsAt162304To162432 PredecessorsAt162432To162560
theorem PredecessorsAt162560To162688 : ∀ i, 162560 ≤ i → i < 162688 → goodGap i=true := check_join PredecessorsAt162560 PredecessorsAt162624
theorem PredecessorsAt162688To162816 : ∀ i, 162688 ≤ i → i < 162816 → goodGap i=true := check_join PredecessorsAt162688 PredecessorsAt162752
theorem PredecessorsAt162560To162816 : ∀ i, 162560 ≤ i → i < 162816 → goodGap i=true := check_join PredecessorsAt162560To162688 PredecessorsAt162688To162816
theorem PredecessorsAt162304To162816 : ∀ i, 162304 ≤ i → i < 162816 → goodGap i=true := check_join PredecessorsAt162304To162560 PredecessorsAt162560To162816
theorem PredecessorsAt161792To162816 : ∀ i, 161792 ≤ i → i < 162816 → goodGap i=true := check_join PredecessorsAt161792To162304 PredecessorsAt162304To162816
theorem PredecessorsAt162816To162944 : ∀ i, 162816 ≤ i → i < 162944 → goodGap i=true := check_join PredecessorsAt162816 PredecessorsAt162880
theorem PredecessorsAt162944To163072 : ∀ i, 162944 ≤ i → i < 163072 → goodGap i=true := check_join PredecessorsAt162944 PredecessorsAt163008
theorem PredecessorsAt162816To163072 : ∀ i, 162816 ≤ i → i < 163072 → goodGap i=true := check_join PredecessorsAt162816To162944 PredecessorsAt162944To163072
theorem PredecessorsAt163072To163200 : ∀ i, 163072 ≤ i → i < 163200 → goodGap i=true := check_join PredecessorsAt163072 PredecessorsAt163136
theorem PredecessorsAt163200To163328 : ∀ i, 163200 ≤ i → i < 163328 → goodGap i=true := check_join PredecessorsAt163200 PredecessorsAt163264
theorem PredecessorsAt163072To163328 : ∀ i, 163072 ≤ i → i < 163328 → goodGap i=true := check_join PredecessorsAt163072To163200 PredecessorsAt163200To163328
theorem PredecessorsAt162816To163328 : ∀ i, 162816 ≤ i → i < 163328 → goodGap i=true := check_join PredecessorsAt162816To163072 PredecessorsAt163072To163328
theorem PredecessorsAt163328To163456 : ∀ i, 163328 ≤ i → i < 163456 → goodGap i=true := check_join PredecessorsAt163328 PredecessorsAt163392
theorem PredecessorsAt163456To163584 : ∀ i, 163456 ≤ i → i < 163584 → goodGap i=true := check_join PredecessorsAt163456 PredecessorsAt163520
theorem PredecessorsAt163328To163584 : ∀ i, 163328 ≤ i → i < 163584 → goodGap i=true := check_join PredecessorsAt163328To163456 PredecessorsAt163456To163584
theorem PredecessorsAt163584To163712 : ∀ i, 163584 ≤ i → i < 163712 → goodGap i=true := check_join PredecessorsAt163584 PredecessorsAt163648
theorem PredecessorsAt163712To163840 : ∀ i, 163712 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt163712 PredecessorsAt163776
theorem PredecessorsAt163584To163840 : ∀ i, 163584 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt163584To163712 PredecessorsAt163712To163840
theorem PredecessorsAt163328To163840 : ∀ i, 163328 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt163328To163584 PredecessorsAt163584To163840
theorem PredecessorsAt162816To163840 : ∀ i, 162816 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt162816To163328 PredecessorsAt163328To163840
theorem PredecessorsAt161792To163840 : ∀ i, 161792 ≤ i → i < 163840 → goodGap i=true := check_join PredecessorsAt161792To162816 PredecessorsAt162816To163840
end FiroozCount.BaseLookups15
