import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt184320 : ∀ i, 184320 ≤ i → i < 184384 → goodGap i=true := batchCheck_ok _ 184320 64 (by decide +kernel)
theorem PredecessorsAt184384 : ∀ i, 184384 ≤ i → i < 184448 → goodGap i=true := batchCheck_ok _ 184384 64 (by decide +kernel)
theorem PredecessorsAt184448 : ∀ i, 184448 ≤ i → i < 184512 → goodGap i=true := batchCheck_ok _ 184448 64 (by decide +kernel)
theorem PredecessorsAt184512 : ∀ i, 184512 ≤ i → i < 184576 → goodGap i=true := batchCheck_ok _ 184512 64 (by decide +kernel)
theorem PredecessorsAt184576 : ∀ i, 184576 ≤ i → i < 184640 → goodGap i=true := batchCheck_ok _ 184576 64 (by decide +kernel)
theorem PredecessorsAt184640 : ∀ i, 184640 ≤ i → i < 184704 → goodGap i=true := batchCheck_ok _ 184640 64 (by decide +kernel)
theorem PredecessorsAt184704 : ∀ i, 184704 ≤ i → i < 184768 → goodGap i=true := batchCheck_ok _ 184704 64 (by decide +kernel)
theorem PredecessorsAt184768 : ∀ i, 184768 ≤ i → i < 184832 → goodGap i=true := batchCheck_ok _ 184768 64 (by decide +kernel)
theorem PredecessorsAt184832 : ∀ i, 184832 ≤ i → i < 184896 → goodGap i=true := batchCheck_ok _ 184832 64 (by decide +kernel)
theorem PredecessorsAt184896 : ∀ i, 184896 ≤ i → i < 184960 → goodGap i=true := batchCheck_ok _ 184896 64 (by decide +kernel)
theorem PredecessorsAt184960 : ∀ i, 184960 ≤ i → i < 185024 → goodGap i=true := batchCheck_ok _ 184960 64 (by decide +kernel)
theorem PredecessorsAt185024 : ∀ i, 185024 ≤ i → i < 185088 → goodGap i=true := batchCheck_ok _ 185024 64 (by decide +kernel)
theorem PredecessorsAt185088 : ∀ i, 185088 ≤ i → i < 185152 → goodGap i=true := batchCheck_ok _ 185088 64 (by decide +kernel)
theorem PredecessorsAt185152 : ∀ i, 185152 ≤ i → i < 185216 → goodGap i=true := batchCheck_ok _ 185152 64 (by decide +kernel)
theorem PredecessorsAt185216 : ∀ i, 185216 ≤ i → i < 185280 → goodGap i=true := batchCheck_ok _ 185216 64 (by decide +kernel)
theorem PredecessorsAt185280 : ∀ i, 185280 ≤ i → i < 185344 → goodGap i=true := batchCheck_ok _ 185280 64 (by decide +kernel)
theorem PredecessorsAt185344 : ∀ i, 185344 ≤ i → i < 185408 → goodGap i=true := batchCheck_ok _ 185344 64 (by decide +kernel)
theorem PredecessorsAt185408 : ∀ i, 185408 ≤ i → i < 185472 → goodGap i=true := batchCheck_ok _ 185408 64 (by decide +kernel)
theorem PredecessorsAt185472 : ∀ i, 185472 ≤ i → i < 185536 → goodGap i=true := batchCheck_ok _ 185472 64 (by decide +kernel)
theorem PredecessorsAt185536 : ∀ i, 185536 ≤ i → i < 185600 → goodGap i=true := batchCheck_ok _ 185536 64 (by decide +kernel)
theorem PredecessorsAt185600 : ∀ i, 185600 ≤ i → i < 185664 → goodGap i=true := batchCheck_ok _ 185600 64 (by decide +kernel)
theorem PredecessorsAt185664 : ∀ i, 185664 ≤ i → i < 185728 → goodGap i=true := batchCheck_ok _ 185664 64 (by decide +kernel)
theorem PredecessorsAt185728 : ∀ i, 185728 ≤ i → i < 185792 → goodGap i=true := batchCheck_ok _ 185728 64 (by decide +kernel)
theorem PredecessorsAt185792 : ∀ i, 185792 ≤ i → i < 185856 → goodGap i=true := batchCheck_ok _ 185792 64 (by decide +kernel)
theorem PredecessorsAt185856 : ∀ i, 185856 ≤ i → i < 185920 → goodGap i=true := batchCheck_ok _ 185856 64 (by decide +kernel)
theorem PredecessorsAt185920 : ∀ i, 185920 ≤ i → i < 185984 → goodGap i=true := batchCheck_ok _ 185920 64 (by decide +kernel)
theorem PredecessorsAt185984 : ∀ i, 185984 ≤ i → i < 186048 → goodGap i=true := batchCheck_ok _ 185984 64 (by decide +kernel)
theorem PredecessorsAt186048 : ∀ i, 186048 ≤ i → i < 186112 → goodGap i=true := batchCheck_ok _ 186048 64 (by decide +kernel)
theorem PredecessorsAt186112 : ∀ i, 186112 ≤ i → i < 186176 → goodGap i=true := batchCheck_ok _ 186112 64 (by decide +kernel)
theorem PredecessorsAt186176 : ∀ i, 186176 ≤ i → i < 186240 → goodGap i=true := batchCheck_ok _ 186176 64 (by decide +kernel)
theorem PredecessorsAt186240 : ∀ i, 186240 ≤ i → i < 186304 → goodGap i=true := batchCheck_ok _ 186240 64 (by decide +kernel)
theorem PredecessorsAt186304 : ∀ i, 186304 ≤ i → i < 186368 → goodGap i=true := batchCheck_ok _ 186304 64 (by decide +kernel)
theorem PredecessorsAt184320To184448 : ∀ i, 184320 ≤ i → i < 184448 → goodGap i=true := check_join PredecessorsAt184320 PredecessorsAt184384
theorem PredecessorsAt184448To184576 : ∀ i, 184448 ≤ i → i < 184576 → goodGap i=true := check_join PredecessorsAt184448 PredecessorsAt184512
theorem PredecessorsAt184320To184576 : ∀ i, 184320 ≤ i → i < 184576 → goodGap i=true := check_join PredecessorsAt184320To184448 PredecessorsAt184448To184576
theorem PredecessorsAt184576To184704 : ∀ i, 184576 ≤ i → i < 184704 → goodGap i=true := check_join PredecessorsAt184576 PredecessorsAt184640
theorem PredecessorsAt184704To184832 : ∀ i, 184704 ≤ i → i < 184832 → goodGap i=true := check_join PredecessorsAt184704 PredecessorsAt184768
theorem PredecessorsAt184576To184832 : ∀ i, 184576 ≤ i → i < 184832 → goodGap i=true := check_join PredecessorsAt184576To184704 PredecessorsAt184704To184832
theorem PredecessorsAt184320To184832 : ∀ i, 184320 ≤ i → i < 184832 → goodGap i=true := check_join PredecessorsAt184320To184576 PredecessorsAt184576To184832
theorem PredecessorsAt184832To184960 : ∀ i, 184832 ≤ i → i < 184960 → goodGap i=true := check_join PredecessorsAt184832 PredecessorsAt184896
theorem PredecessorsAt184960To185088 : ∀ i, 184960 ≤ i → i < 185088 → goodGap i=true := check_join PredecessorsAt184960 PredecessorsAt185024
theorem PredecessorsAt184832To185088 : ∀ i, 184832 ≤ i → i < 185088 → goodGap i=true := check_join PredecessorsAt184832To184960 PredecessorsAt184960To185088
theorem PredecessorsAt185088To185216 : ∀ i, 185088 ≤ i → i < 185216 → goodGap i=true := check_join PredecessorsAt185088 PredecessorsAt185152
theorem PredecessorsAt185216To185344 : ∀ i, 185216 ≤ i → i < 185344 → goodGap i=true := check_join PredecessorsAt185216 PredecessorsAt185280
theorem PredecessorsAt185088To185344 : ∀ i, 185088 ≤ i → i < 185344 → goodGap i=true := check_join PredecessorsAt185088To185216 PredecessorsAt185216To185344
theorem PredecessorsAt184832To185344 : ∀ i, 184832 ≤ i → i < 185344 → goodGap i=true := check_join PredecessorsAt184832To185088 PredecessorsAt185088To185344
theorem PredecessorsAt184320To185344 : ∀ i, 184320 ≤ i → i < 185344 → goodGap i=true := check_join PredecessorsAt184320To184832 PredecessorsAt184832To185344
theorem PredecessorsAt185344To185472 : ∀ i, 185344 ≤ i → i < 185472 → goodGap i=true := check_join PredecessorsAt185344 PredecessorsAt185408
theorem PredecessorsAt185472To185600 : ∀ i, 185472 ≤ i → i < 185600 → goodGap i=true := check_join PredecessorsAt185472 PredecessorsAt185536
theorem PredecessorsAt185344To185600 : ∀ i, 185344 ≤ i → i < 185600 → goodGap i=true := check_join PredecessorsAt185344To185472 PredecessorsAt185472To185600
theorem PredecessorsAt185600To185728 : ∀ i, 185600 ≤ i → i < 185728 → goodGap i=true := check_join PredecessorsAt185600 PredecessorsAt185664
theorem PredecessorsAt185728To185856 : ∀ i, 185728 ≤ i → i < 185856 → goodGap i=true := check_join PredecessorsAt185728 PredecessorsAt185792
theorem PredecessorsAt185600To185856 : ∀ i, 185600 ≤ i → i < 185856 → goodGap i=true := check_join PredecessorsAt185600To185728 PredecessorsAt185728To185856
theorem PredecessorsAt185344To185856 : ∀ i, 185344 ≤ i → i < 185856 → goodGap i=true := check_join PredecessorsAt185344To185600 PredecessorsAt185600To185856
theorem PredecessorsAt185856To185984 : ∀ i, 185856 ≤ i → i < 185984 → goodGap i=true := check_join PredecessorsAt185856 PredecessorsAt185920
theorem PredecessorsAt185984To186112 : ∀ i, 185984 ≤ i → i < 186112 → goodGap i=true := check_join PredecessorsAt185984 PredecessorsAt186048
theorem PredecessorsAt185856To186112 : ∀ i, 185856 ≤ i → i < 186112 → goodGap i=true := check_join PredecessorsAt185856To185984 PredecessorsAt185984To186112
theorem PredecessorsAt186112To186240 : ∀ i, 186112 ≤ i → i < 186240 → goodGap i=true := check_join PredecessorsAt186112 PredecessorsAt186176
theorem PredecessorsAt186240To186368 : ∀ i, 186240 ≤ i → i < 186368 → goodGap i=true := check_join PredecessorsAt186240 PredecessorsAt186304
theorem PredecessorsAt186112To186368 : ∀ i, 186112 ≤ i → i < 186368 → goodGap i=true := check_join PredecessorsAt186112To186240 PredecessorsAt186240To186368
theorem PredecessorsAt185856To186368 : ∀ i, 185856 ≤ i → i < 186368 → goodGap i=true := check_join PredecessorsAt185856To186112 PredecessorsAt186112To186368
theorem PredecessorsAt185344To186368 : ∀ i, 185344 ≤ i → i < 186368 → goodGap i=true := check_join PredecessorsAt185344To185856 PredecessorsAt185856To186368
theorem PredecessorsAt184320To186368 : ∀ i, 184320 ≤ i → i < 186368 → goodGap i=true := check_join PredecessorsAt184320To185344 PredecessorsAt185344To186368
end FiroozCount.BaseLookups15
