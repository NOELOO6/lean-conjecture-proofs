import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt79872 : ∀ i, 79872 ≤ i → i < 79936 → goodGap i=true := batchCheck_ok _ 79872 64 (by decide +kernel)
theorem PredecessorsAt79936 : ∀ i, 79936 ≤ i → i < 80000 → goodGap i=true := batchCheck_ok _ 79936 64 (by decide +kernel)
theorem PredecessorsAt80000 : ∀ i, 80000 ≤ i → i < 80064 → goodGap i=true := batchCheck_ok _ 80000 64 (by decide +kernel)
theorem PredecessorsAt80064 : ∀ i, 80064 ≤ i → i < 80128 → goodGap i=true := batchCheck_ok _ 80064 64 (by decide +kernel)
theorem PredecessorsAt80128 : ∀ i, 80128 ≤ i → i < 80192 → goodGap i=true := batchCheck_ok _ 80128 64 (by decide +kernel)
theorem PredecessorsAt80192 : ∀ i, 80192 ≤ i → i < 80256 → goodGap i=true := batchCheck_ok _ 80192 64 (by decide +kernel)
theorem PredecessorsAt80256 : ∀ i, 80256 ≤ i → i < 80320 → goodGap i=true := batchCheck_ok _ 80256 64 (by decide +kernel)
theorem PredecessorsAt80320 : ∀ i, 80320 ≤ i → i < 80384 → goodGap i=true := batchCheck_ok _ 80320 64 (by decide +kernel)
theorem PredecessorsAt80384 : ∀ i, 80384 ≤ i → i < 80448 → goodGap i=true := batchCheck_ok _ 80384 64 (by decide +kernel)
theorem PredecessorsAt80448 : ∀ i, 80448 ≤ i → i < 80512 → goodGap i=true := batchCheck_ok _ 80448 64 (by decide +kernel)
theorem PredecessorsAt80512 : ∀ i, 80512 ≤ i → i < 80576 → goodGap i=true := batchCheck_ok _ 80512 64 (by decide +kernel)
theorem PredecessorsAt80576 : ∀ i, 80576 ≤ i → i < 80640 → goodGap i=true := batchCheck_ok _ 80576 64 (by decide +kernel)
theorem PredecessorsAt80640 : ∀ i, 80640 ≤ i → i < 80704 → goodGap i=true := batchCheck_ok _ 80640 64 (by decide +kernel)
theorem PredecessorsAt80704 : ∀ i, 80704 ≤ i → i < 80768 → goodGap i=true := batchCheck_ok _ 80704 64 (by decide +kernel)
theorem PredecessorsAt80768 : ∀ i, 80768 ≤ i → i < 80832 → goodGap i=true := batchCheck_ok _ 80768 64 (by decide +kernel)
theorem PredecessorsAt80832 : ∀ i, 80832 ≤ i → i < 80896 → goodGap i=true := batchCheck_ok _ 80832 64 (by decide +kernel)
theorem PredecessorsAt80896 : ∀ i, 80896 ≤ i → i < 80960 → goodGap i=true := batchCheck_ok _ 80896 64 (by decide +kernel)
theorem PredecessorsAt80960 : ∀ i, 80960 ≤ i → i < 81024 → goodGap i=true := batchCheck_ok _ 80960 64 (by decide +kernel)
theorem PredecessorsAt81024 : ∀ i, 81024 ≤ i → i < 81088 → goodGap i=true := batchCheck_ok _ 81024 64 (by decide +kernel)
theorem PredecessorsAt81088 : ∀ i, 81088 ≤ i → i < 81152 → goodGap i=true := batchCheck_ok _ 81088 64 (by decide +kernel)
theorem PredecessorsAt81152 : ∀ i, 81152 ≤ i → i < 81216 → goodGap i=true := batchCheck_ok _ 81152 64 (by decide +kernel)
theorem PredecessorsAt81216 : ∀ i, 81216 ≤ i → i < 81280 → goodGap i=true := batchCheck_ok _ 81216 64 (by decide +kernel)
theorem PredecessorsAt81280 : ∀ i, 81280 ≤ i → i < 81344 → goodGap i=true := batchCheck_ok _ 81280 64 (by decide +kernel)
theorem PredecessorsAt81344 : ∀ i, 81344 ≤ i → i < 81408 → goodGap i=true := batchCheck_ok _ 81344 64 (by decide +kernel)
theorem PredecessorsAt81408 : ∀ i, 81408 ≤ i → i < 81472 → goodGap i=true := batchCheck_ok _ 81408 64 (by decide +kernel)
theorem PredecessorsAt81472 : ∀ i, 81472 ≤ i → i < 81536 → goodGap i=true := batchCheck_ok _ 81472 64 (by decide +kernel)
theorem PredecessorsAt81536 : ∀ i, 81536 ≤ i → i < 81600 → goodGap i=true := batchCheck_ok _ 81536 64 (by decide +kernel)
theorem PredecessorsAt81600 : ∀ i, 81600 ≤ i → i < 81664 → goodGap i=true := batchCheck_ok _ 81600 64 (by decide +kernel)
theorem PredecessorsAt81664 : ∀ i, 81664 ≤ i → i < 81728 → goodGap i=true := batchCheck_ok _ 81664 64 (by decide +kernel)
theorem PredecessorsAt81728 : ∀ i, 81728 ≤ i → i < 81792 → goodGap i=true := batchCheck_ok _ 81728 64 (by decide +kernel)
theorem PredecessorsAt81792 : ∀ i, 81792 ≤ i → i < 81856 → goodGap i=true := batchCheck_ok _ 81792 64 (by decide +kernel)
theorem PredecessorsAt81856 : ∀ i, 81856 ≤ i → i < 81920 → goodGap i=true := batchCheck_ok _ 81856 64 (by decide +kernel)
theorem PredecessorsAt79872To80000 : ∀ i, 79872 ≤ i → i < 80000 → goodGap i=true := check_join PredecessorsAt79872 PredecessorsAt79936
theorem PredecessorsAt80000To80128 : ∀ i, 80000 ≤ i → i < 80128 → goodGap i=true := check_join PredecessorsAt80000 PredecessorsAt80064
theorem PredecessorsAt79872To80128 : ∀ i, 79872 ≤ i → i < 80128 → goodGap i=true := check_join PredecessorsAt79872To80000 PredecessorsAt80000To80128
theorem PredecessorsAt80128To80256 : ∀ i, 80128 ≤ i → i < 80256 → goodGap i=true := check_join PredecessorsAt80128 PredecessorsAt80192
theorem PredecessorsAt80256To80384 : ∀ i, 80256 ≤ i → i < 80384 → goodGap i=true := check_join PredecessorsAt80256 PredecessorsAt80320
theorem PredecessorsAt80128To80384 : ∀ i, 80128 ≤ i → i < 80384 → goodGap i=true := check_join PredecessorsAt80128To80256 PredecessorsAt80256To80384
theorem PredecessorsAt79872To80384 : ∀ i, 79872 ≤ i → i < 80384 → goodGap i=true := check_join PredecessorsAt79872To80128 PredecessorsAt80128To80384
theorem PredecessorsAt80384To80512 : ∀ i, 80384 ≤ i → i < 80512 → goodGap i=true := check_join PredecessorsAt80384 PredecessorsAt80448
theorem PredecessorsAt80512To80640 : ∀ i, 80512 ≤ i → i < 80640 → goodGap i=true := check_join PredecessorsAt80512 PredecessorsAt80576
theorem PredecessorsAt80384To80640 : ∀ i, 80384 ≤ i → i < 80640 → goodGap i=true := check_join PredecessorsAt80384To80512 PredecessorsAt80512To80640
theorem PredecessorsAt80640To80768 : ∀ i, 80640 ≤ i → i < 80768 → goodGap i=true := check_join PredecessorsAt80640 PredecessorsAt80704
theorem PredecessorsAt80768To80896 : ∀ i, 80768 ≤ i → i < 80896 → goodGap i=true := check_join PredecessorsAt80768 PredecessorsAt80832
theorem PredecessorsAt80640To80896 : ∀ i, 80640 ≤ i → i < 80896 → goodGap i=true := check_join PredecessorsAt80640To80768 PredecessorsAt80768To80896
theorem PredecessorsAt80384To80896 : ∀ i, 80384 ≤ i → i < 80896 → goodGap i=true := check_join PredecessorsAt80384To80640 PredecessorsAt80640To80896
theorem PredecessorsAt79872To80896 : ∀ i, 79872 ≤ i → i < 80896 → goodGap i=true := check_join PredecessorsAt79872To80384 PredecessorsAt80384To80896
theorem PredecessorsAt80896To81024 : ∀ i, 80896 ≤ i → i < 81024 → goodGap i=true := check_join PredecessorsAt80896 PredecessorsAt80960
theorem PredecessorsAt81024To81152 : ∀ i, 81024 ≤ i → i < 81152 → goodGap i=true := check_join PredecessorsAt81024 PredecessorsAt81088
theorem PredecessorsAt80896To81152 : ∀ i, 80896 ≤ i → i < 81152 → goodGap i=true := check_join PredecessorsAt80896To81024 PredecessorsAt81024To81152
theorem PredecessorsAt81152To81280 : ∀ i, 81152 ≤ i → i < 81280 → goodGap i=true := check_join PredecessorsAt81152 PredecessorsAt81216
theorem PredecessorsAt81280To81408 : ∀ i, 81280 ≤ i → i < 81408 → goodGap i=true := check_join PredecessorsAt81280 PredecessorsAt81344
theorem PredecessorsAt81152To81408 : ∀ i, 81152 ≤ i → i < 81408 → goodGap i=true := check_join PredecessorsAt81152To81280 PredecessorsAt81280To81408
theorem PredecessorsAt80896To81408 : ∀ i, 80896 ≤ i → i < 81408 → goodGap i=true := check_join PredecessorsAt80896To81152 PredecessorsAt81152To81408
theorem PredecessorsAt81408To81536 : ∀ i, 81408 ≤ i → i < 81536 → goodGap i=true := check_join PredecessorsAt81408 PredecessorsAt81472
theorem PredecessorsAt81536To81664 : ∀ i, 81536 ≤ i → i < 81664 → goodGap i=true := check_join PredecessorsAt81536 PredecessorsAt81600
theorem PredecessorsAt81408To81664 : ∀ i, 81408 ≤ i → i < 81664 → goodGap i=true := check_join PredecessorsAt81408To81536 PredecessorsAt81536To81664
theorem PredecessorsAt81664To81792 : ∀ i, 81664 ≤ i → i < 81792 → goodGap i=true := check_join PredecessorsAt81664 PredecessorsAt81728
theorem PredecessorsAt81792To81920 : ∀ i, 81792 ≤ i → i < 81920 → goodGap i=true := check_join PredecessorsAt81792 PredecessorsAt81856
theorem PredecessorsAt81664To81920 : ∀ i, 81664 ≤ i → i < 81920 → goodGap i=true := check_join PredecessorsAt81664To81792 PredecessorsAt81792To81920
theorem PredecessorsAt81408To81920 : ∀ i, 81408 ≤ i → i < 81920 → goodGap i=true := check_join PredecessorsAt81408To81664 PredecessorsAt81664To81920
theorem PredecessorsAt80896To81920 : ∀ i, 80896 ≤ i → i < 81920 → goodGap i=true := check_join PredecessorsAt80896To81408 PredecessorsAt81408To81920
theorem PredecessorsAt79872To81920 : ∀ i, 79872 ≤ i → i < 81920 → goodGap i=true := check_join PredecessorsAt79872To80896 PredecessorsAt80896To81920
end FiroozCount.BaseLookups15
