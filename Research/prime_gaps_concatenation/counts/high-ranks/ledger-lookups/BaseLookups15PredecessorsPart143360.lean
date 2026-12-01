import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt143360 : ∀ i, 143360 ≤ i → i < 143424 → goodGap i=true := batchCheck_ok _ 143360 64 (by decide +kernel)
theorem PredecessorsAt143424 : ∀ i, 143424 ≤ i → i < 143488 → goodGap i=true := batchCheck_ok _ 143424 64 (by decide +kernel)
theorem PredecessorsAt143488 : ∀ i, 143488 ≤ i → i < 143552 → goodGap i=true := batchCheck_ok _ 143488 64 (by decide +kernel)
theorem PredecessorsAt143552 : ∀ i, 143552 ≤ i → i < 143616 → goodGap i=true := batchCheck_ok _ 143552 64 (by decide +kernel)
theorem PredecessorsAt143616 : ∀ i, 143616 ≤ i → i < 143680 → goodGap i=true := batchCheck_ok _ 143616 64 (by decide +kernel)
theorem PredecessorsAt143680 : ∀ i, 143680 ≤ i → i < 143744 → goodGap i=true := batchCheck_ok _ 143680 64 (by decide +kernel)
theorem PredecessorsAt143744 : ∀ i, 143744 ≤ i → i < 143808 → goodGap i=true := batchCheck_ok _ 143744 64 (by decide +kernel)
theorem PredecessorsAt143808 : ∀ i, 143808 ≤ i → i < 143872 → goodGap i=true := batchCheck_ok _ 143808 64 (by decide +kernel)
theorem PredecessorsAt143872 : ∀ i, 143872 ≤ i → i < 143936 → goodGap i=true := batchCheck_ok _ 143872 64 (by decide +kernel)
theorem PredecessorsAt143936 : ∀ i, 143936 ≤ i → i < 144000 → goodGap i=true := batchCheck_ok _ 143936 64 (by decide +kernel)
theorem PredecessorsAt144000 : ∀ i, 144000 ≤ i → i < 144064 → goodGap i=true := batchCheck_ok _ 144000 64 (by decide +kernel)
theorem PredecessorsAt144064 : ∀ i, 144064 ≤ i → i < 144128 → goodGap i=true := batchCheck_ok _ 144064 64 (by decide +kernel)
theorem PredecessorsAt144128 : ∀ i, 144128 ≤ i → i < 144192 → goodGap i=true := batchCheck_ok _ 144128 64 (by decide +kernel)
theorem PredecessorsAt144192 : ∀ i, 144192 ≤ i → i < 144256 → goodGap i=true := batchCheck_ok _ 144192 64 (by decide +kernel)
theorem PredecessorsAt144256 : ∀ i, 144256 ≤ i → i < 144320 → goodGap i=true := batchCheck_ok _ 144256 64 (by decide +kernel)
theorem PredecessorsAt144320 : ∀ i, 144320 ≤ i → i < 144384 → goodGap i=true := batchCheck_ok _ 144320 64 (by decide +kernel)
theorem PredecessorsAt144384 : ∀ i, 144384 ≤ i → i < 144448 → goodGap i=true := batchCheck_ok _ 144384 64 (by decide +kernel)
theorem PredecessorsAt144448 : ∀ i, 144448 ≤ i → i < 144512 → goodGap i=true := batchCheck_ok _ 144448 64 (by decide +kernel)
theorem PredecessorsAt144512 : ∀ i, 144512 ≤ i → i < 144576 → goodGap i=true := batchCheck_ok _ 144512 64 (by decide +kernel)
theorem PredecessorsAt144576 : ∀ i, 144576 ≤ i → i < 144640 → goodGap i=true := batchCheck_ok _ 144576 64 (by decide +kernel)
theorem PredecessorsAt144640 : ∀ i, 144640 ≤ i → i < 144704 → goodGap i=true := batchCheck_ok _ 144640 64 (by decide +kernel)
theorem PredecessorsAt144704 : ∀ i, 144704 ≤ i → i < 144768 → goodGap i=true := batchCheck_ok _ 144704 64 (by decide +kernel)
theorem PredecessorsAt144768 : ∀ i, 144768 ≤ i → i < 144832 → goodGap i=true := batchCheck_ok _ 144768 64 (by decide +kernel)
theorem PredecessorsAt144832 : ∀ i, 144832 ≤ i → i < 144896 → goodGap i=true := batchCheck_ok _ 144832 64 (by decide +kernel)
theorem PredecessorsAt144896 : ∀ i, 144896 ≤ i → i < 144960 → goodGap i=true := batchCheck_ok _ 144896 64 (by decide +kernel)
theorem PredecessorsAt144960 : ∀ i, 144960 ≤ i → i < 145024 → goodGap i=true := batchCheck_ok _ 144960 64 (by decide +kernel)
theorem PredecessorsAt145024 : ∀ i, 145024 ≤ i → i < 145088 → goodGap i=true := batchCheck_ok _ 145024 64 (by decide +kernel)
theorem PredecessorsAt145088 : ∀ i, 145088 ≤ i → i < 145152 → goodGap i=true := batchCheck_ok _ 145088 64 (by decide +kernel)
theorem PredecessorsAt145152 : ∀ i, 145152 ≤ i → i < 145216 → goodGap i=true := batchCheck_ok _ 145152 64 (by decide +kernel)
theorem PredecessorsAt145216 : ∀ i, 145216 ≤ i → i < 145280 → goodGap i=true := batchCheck_ok _ 145216 64 (by decide +kernel)
theorem PredecessorsAt145280 : ∀ i, 145280 ≤ i → i < 145344 → goodGap i=true := batchCheck_ok _ 145280 64 (by decide +kernel)
theorem PredecessorsAt145344 : ∀ i, 145344 ≤ i → i < 145408 → goodGap i=true := batchCheck_ok _ 145344 64 (by decide +kernel)
theorem PredecessorsAt143360To143488 : ∀ i, 143360 ≤ i → i < 143488 → goodGap i=true := check_join PredecessorsAt143360 PredecessorsAt143424
theorem PredecessorsAt143488To143616 : ∀ i, 143488 ≤ i → i < 143616 → goodGap i=true := check_join PredecessorsAt143488 PredecessorsAt143552
theorem PredecessorsAt143360To143616 : ∀ i, 143360 ≤ i → i < 143616 → goodGap i=true := check_join PredecessorsAt143360To143488 PredecessorsAt143488To143616
theorem PredecessorsAt143616To143744 : ∀ i, 143616 ≤ i → i < 143744 → goodGap i=true := check_join PredecessorsAt143616 PredecessorsAt143680
theorem PredecessorsAt143744To143872 : ∀ i, 143744 ≤ i → i < 143872 → goodGap i=true := check_join PredecessorsAt143744 PredecessorsAt143808
theorem PredecessorsAt143616To143872 : ∀ i, 143616 ≤ i → i < 143872 → goodGap i=true := check_join PredecessorsAt143616To143744 PredecessorsAt143744To143872
theorem PredecessorsAt143360To143872 : ∀ i, 143360 ≤ i → i < 143872 → goodGap i=true := check_join PredecessorsAt143360To143616 PredecessorsAt143616To143872
theorem PredecessorsAt143872To144000 : ∀ i, 143872 ≤ i → i < 144000 → goodGap i=true := check_join PredecessorsAt143872 PredecessorsAt143936
theorem PredecessorsAt144000To144128 : ∀ i, 144000 ≤ i → i < 144128 → goodGap i=true := check_join PredecessorsAt144000 PredecessorsAt144064
theorem PredecessorsAt143872To144128 : ∀ i, 143872 ≤ i → i < 144128 → goodGap i=true := check_join PredecessorsAt143872To144000 PredecessorsAt144000To144128
theorem PredecessorsAt144128To144256 : ∀ i, 144128 ≤ i → i < 144256 → goodGap i=true := check_join PredecessorsAt144128 PredecessorsAt144192
theorem PredecessorsAt144256To144384 : ∀ i, 144256 ≤ i → i < 144384 → goodGap i=true := check_join PredecessorsAt144256 PredecessorsAt144320
theorem PredecessorsAt144128To144384 : ∀ i, 144128 ≤ i → i < 144384 → goodGap i=true := check_join PredecessorsAt144128To144256 PredecessorsAt144256To144384
theorem PredecessorsAt143872To144384 : ∀ i, 143872 ≤ i → i < 144384 → goodGap i=true := check_join PredecessorsAt143872To144128 PredecessorsAt144128To144384
theorem PredecessorsAt143360To144384 : ∀ i, 143360 ≤ i → i < 144384 → goodGap i=true := check_join PredecessorsAt143360To143872 PredecessorsAt143872To144384
theorem PredecessorsAt144384To144512 : ∀ i, 144384 ≤ i → i < 144512 → goodGap i=true := check_join PredecessorsAt144384 PredecessorsAt144448
theorem PredecessorsAt144512To144640 : ∀ i, 144512 ≤ i → i < 144640 → goodGap i=true := check_join PredecessorsAt144512 PredecessorsAt144576
theorem PredecessorsAt144384To144640 : ∀ i, 144384 ≤ i → i < 144640 → goodGap i=true := check_join PredecessorsAt144384To144512 PredecessorsAt144512To144640
theorem PredecessorsAt144640To144768 : ∀ i, 144640 ≤ i → i < 144768 → goodGap i=true := check_join PredecessorsAt144640 PredecessorsAt144704
theorem PredecessorsAt144768To144896 : ∀ i, 144768 ≤ i → i < 144896 → goodGap i=true := check_join PredecessorsAt144768 PredecessorsAt144832
theorem PredecessorsAt144640To144896 : ∀ i, 144640 ≤ i → i < 144896 → goodGap i=true := check_join PredecessorsAt144640To144768 PredecessorsAt144768To144896
theorem PredecessorsAt144384To144896 : ∀ i, 144384 ≤ i → i < 144896 → goodGap i=true := check_join PredecessorsAt144384To144640 PredecessorsAt144640To144896
theorem PredecessorsAt144896To145024 : ∀ i, 144896 ≤ i → i < 145024 → goodGap i=true := check_join PredecessorsAt144896 PredecessorsAt144960
theorem PredecessorsAt145024To145152 : ∀ i, 145024 ≤ i → i < 145152 → goodGap i=true := check_join PredecessorsAt145024 PredecessorsAt145088
theorem PredecessorsAt144896To145152 : ∀ i, 144896 ≤ i → i < 145152 → goodGap i=true := check_join PredecessorsAt144896To145024 PredecessorsAt145024To145152
theorem PredecessorsAt145152To145280 : ∀ i, 145152 ≤ i → i < 145280 → goodGap i=true := check_join PredecessorsAt145152 PredecessorsAt145216
theorem PredecessorsAt145280To145408 : ∀ i, 145280 ≤ i → i < 145408 → goodGap i=true := check_join PredecessorsAt145280 PredecessorsAt145344
theorem PredecessorsAt145152To145408 : ∀ i, 145152 ≤ i → i < 145408 → goodGap i=true := check_join PredecessorsAt145152To145280 PredecessorsAt145280To145408
theorem PredecessorsAt144896To145408 : ∀ i, 144896 ≤ i → i < 145408 → goodGap i=true := check_join PredecessorsAt144896To145152 PredecessorsAt145152To145408
theorem PredecessorsAt144384To145408 : ∀ i, 144384 ≤ i → i < 145408 → goodGap i=true := check_join PredecessorsAt144384To144896 PredecessorsAt144896To145408
theorem PredecessorsAt143360To145408 : ∀ i, 143360 ≤ i → i < 145408 → goodGap i=true := check_join PredecessorsAt143360To144384 PredecessorsAt144384To145408
end FiroozCount.BaseLookups15
