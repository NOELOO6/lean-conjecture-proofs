import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt14336 : ∀ i, 14336 ≤ i → i < 14400 → goodGap i=true := batchCheck_ok _ 14336 64 (by decide +kernel)
theorem PredecessorsAt14400 : ∀ i, 14400 ≤ i → i < 14464 → goodGap i=true := batchCheck_ok _ 14400 64 (by decide +kernel)
theorem PredecessorsAt14464 : ∀ i, 14464 ≤ i → i < 14528 → goodGap i=true := batchCheck_ok _ 14464 64 (by decide +kernel)
theorem PredecessorsAt14528 : ∀ i, 14528 ≤ i → i < 14592 → goodGap i=true := batchCheck_ok _ 14528 64 (by decide +kernel)
theorem PredecessorsAt14592 : ∀ i, 14592 ≤ i → i < 14656 → goodGap i=true := batchCheck_ok _ 14592 64 (by decide +kernel)
theorem PredecessorsAt14656 : ∀ i, 14656 ≤ i → i < 14720 → goodGap i=true := batchCheck_ok _ 14656 64 (by decide +kernel)
theorem PredecessorsAt14720 : ∀ i, 14720 ≤ i → i < 14784 → goodGap i=true := batchCheck_ok _ 14720 64 (by decide +kernel)
theorem PredecessorsAt14784 : ∀ i, 14784 ≤ i → i < 14848 → goodGap i=true := batchCheck_ok _ 14784 64 (by decide +kernel)
theorem PredecessorsAt14848 : ∀ i, 14848 ≤ i → i < 14912 → goodGap i=true := batchCheck_ok _ 14848 64 (by decide +kernel)
theorem PredecessorsAt14912 : ∀ i, 14912 ≤ i → i < 14976 → goodGap i=true := batchCheck_ok _ 14912 64 (by decide +kernel)
theorem PredecessorsAt14976 : ∀ i, 14976 ≤ i → i < 15040 → goodGap i=true := batchCheck_ok _ 14976 64 (by decide +kernel)
theorem PredecessorsAt15040 : ∀ i, 15040 ≤ i → i < 15104 → goodGap i=true := batchCheck_ok _ 15040 64 (by decide +kernel)
theorem PredecessorsAt15104 : ∀ i, 15104 ≤ i → i < 15168 → goodGap i=true := batchCheck_ok _ 15104 64 (by decide +kernel)
theorem PredecessorsAt15168 : ∀ i, 15168 ≤ i → i < 15232 → goodGap i=true := batchCheck_ok _ 15168 64 (by decide +kernel)
theorem PredecessorsAt15232 : ∀ i, 15232 ≤ i → i < 15296 → goodGap i=true := batchCheck_ok _ 15232 64 (by decide +kernel)
theorem PredecessorsAt15296 : ∀ i, 15296 ≤ i → i < 15360 → goodGap i=true := batchCheck_ok _ 15296 64 (by decide +kernel)
theorem PredecessorsAt15360 : ∀ i, 15360 ≤ i → i < 15424 → goodGap i=true := batchCheck_ok _ 15360 64 (by decide +kernel)
theorem PredecessorsAt15424 : ∀ i, 15424 ≤ i → i < 15488 → goodGap i=true := batchCheck_ok _ 15424 64 (by decide +kernel)
theorem PredecessorsAt15488 : ∀ i, 15488 ≤ i → i < 15552 → goodGap i=true := batchCheck_ok _ 15488 64 (by decide +kernel)
theorem PredecessorsAt15552 : ∀ i, 15552 ≤ i → i < 15616 → goodGap i=true := batchCheck_ok _ 15552 64 (by decide +kernel)
theorem PredecessorsAt15616 : ∀ i, 15616 ≤ i → i < 15680 → goodGap i=true := batchCheck_ok _ 15616 64 (by decide +kernel)
theorem PredecessorsAt15680 : ∀ i, 15680 ≤ i → i < 15744 → goodGap i=true := batchCheck_ok _ 15680 64 (by decide +kernel)
theorem PredecessorsAt15744 : ∀ i, 15744 ≤ i → i < 15808 → goodGap i=true := batchCheck_ok _ 15744 64 (by decide +kernel)
theorem PredecessorsAt15808 : ∀ i, 15808 ≤ i → i < 15872 → goodGap i=true := batchCheck_ok _ 15808 64 (by decide +kernel)
theorem PredecessorsAt15872 : ∀ i, 15872 ≤ i → i < 15936 → goodGap i=true := batchCheck_ok _ 15872 64 (by decide +kernel)
theorem PredecessorsAt15936 : ∀ i, 15936 ≤ i → i < 16000 → goodGap i=true := batchCheck_ok _ 15936 64 (by decide +kernel)
theorem PredecessorsAt16000 : ∀ i, 16000 ≤ i → i < 16064 → goodGap i=true := batchCheck_ok _ 16000 64 (by decide +kernel)
theorem PredecessorsAt16064 : ∀ i, 16064 ≤ i → i < 16128 → goodGap i=true := batchCheck_ok _ 16064 64 (by decide +kernel)
theorem PredecessorsAt16128 : ∀ i, 16128 ≤ i → i < 16192 → goodGap i=true := batchCheck_ok _ 16128 64 (by decide +kernel)
theorem PredecessorsAt16192 : ∀ i, 16192 ≤ i → i < 16256 → goodGap i=true := batchCheck_ok _ 16192 64 (by decide +kernel)
theorem PredecessorsAt16256 : ∀ i, 16256 ≤ i → i < 16320 → goodGap i=true := batchCheck_ok _ 16256 64 (by decide +kernel)
theorem PredecessorsAt16320 : ∀ i, 16320 ≤ i → i < 16384 → goodGap i=true := batchCheck_ok _ 16320 64 (by decide +kernel)
theorem PredecessorsAt14336To14464 : ∀ i, 14336 ≤ i → i < 14464 → goodGap i=true := check_join PredecessorsAt14336 PredecessorsAt14400
theorem PredecessorsAt14464To14592 : ∀ i, 14464 ≤ i → i < 14592 → goodGap i=true := check_join PredecessorsAt14464 PredecessorsAt14528
theorem PredecessorsAt14336To14592 : ∀ i, 14336 ≤ i → i < 14592 → goodGap i=true := check_join PredecessorsAt14336To14464 PredecessorsAt14464To14592
theorem PredecessorsAt14592To14720 : ∀ i, 14592 ≤ i → i < 14720 → goodGap i=true := check_join PredecessorsAt14592 PredecessorsAt14656
theorem PredecessorsAt14720To14848 : ∀ i, 14720 ≤ i → i < 14848 → goodGap i=true := check_join PredecessorsAt14720 PredecessorsAt14784
theorem PredecessorsAt14592To14848 : ∀ i, 14592 ≤ i → i < 14848 → goodGap i=true := check_join PredecessorsAt14592To14720 PredecessorsAt14720To14848
theorem PredecessorsAt14336To14848 : ∀ i, 14336 ≤ i → i < 14848 → goodGap i=true := check_join PredecessorsAt14336To14592 PredecessorsAt14592To14848
theorem PredecessorsAt14848To14976 : ∀ i, 14848 ≤ i → i < 14976 → goodGap i=true := check_join PredecessorsAt14848 PredecessorsAt14912
theorem PredecessorsAt14976To15104 : ∀ i, 14976 ≤ i → i < 15104 → goodGap i=true := check_join PredecessorsAt14976 PredecessorsAt15040
theorem PredecessorsAt14848To15104 : ∀ i, 14848 ≤ i → i < 15104 → goodGap i=true := check_join PredecessorsAt14848To14976 PredecessorsAt14976To15104
theorem PredecessorsAt15104To15232 : ∀ i, 15104 ≤ i → i < 15232 → goodGap i=true := check_join PredecessorsAt15104 PredecessorsAt15168
theorem PredecessorsAt15232To15360 : ∀ i, 15232 ≤ i → i < 15360 → goodGap i=true := check_join PredecessorsAt15232 PredecessorsAt15296
theorem PredecessorsAt15104To15360 : ∀ i, 15104 ≤ i → i < 15360 → goodGap i=true := check_join PredecessorsAt15104To15232 PredecessorsAt15232To15360
theorem PredecessorsAt14848To15360 : ∀ i, 14848 ≤ i → i < 15360 → goodGap i=true := check_join PredecessorsAt14848To15104 PredecessorsAt15104To15360
theorem PredecessorsAt14336To15360 : ∀ i, 14336 ≤ i → i < 15360 → goodGap i=true := check_join PredecessorsAt14336To14848 PredecessorsAt14848To15360
theorem PredecessorsAt15360To15488 : ∀ i, 15360 ≤ i → i < 15488 → goodGap i=true := check_join PredecessorsAt15360 PredecessorsAt15424
theorem PredecessorsAt15488To15616 : ∀ i, 15488 ≤ i → i < 15616 → goodGap i=true := check_join PredecessorsAt15488 PredecessorsAt15552
theorem PredecessorsAt15360To15616 : ∀ i, 15360 ≤ i → i < 15616 → goodGap i=true := check_join PredecessorsAt15360To15488 PredecessorsAt15488To15616
theorem PredecessorsAt15616To15744 : ∀ i, 15616 ≤ i → i < 15744 → goodGap i=true := check_join PredecessorsAt15616 PredecessorsAt15680
theorem PredecessorsAt15744To15872 : ∀ i, 15744 ≤ i → i < 15872 → goodGap i=true := check_join PredecessorsAt15744 PredecessorsAt15808
theorem PredecessorsAt15616To15872 : ∀ i, 15616 ≤ i → i < 15872 → goodGap i=true := check_join PredecessorsAt15616To15744 PredecessorsAt15744To15872
theorem PredecessorsAt15360To15872 : ∀ i, 15360 ≤ i → i < 15872 → goodGap i=true := check_join PredecessorsAt15360To15616 PredecessorsAt15616To15872
theorem PredecessorsAt15872To16000 : ∀ i, 15872 ≤ i → i < 16000 → goodGap i=true := check_join PredecessorsAt15872 PredecessorsAt15936
theorem PredecessorsAt16000To16128 : ∀ i, 16000 ≤ i → i < 16128 → goodGap i=true := check_join PredecessorsAt16000 PredecessorsAt16064
theorem PredecessorsAt15872To16128 : ∀ i, 15872 ≤ i → i < 16128 → goodGap i=true := check_join PredecessorsAt15872To16000 PredecessorsAt16000To16128
theorem PredecessorsAt16128To16256 : ∀ i, 16128 ≤ i → i < 16256 → goodGap i=true := check_join PredecessorsAt16128 PredecessorsAt16192
theorem PredecessorsAt16256To16384 : ∀ i, 16256 ≤ i → i < 16384 → goodGap i=true := check_join PredecessorsAt16256 PredecessorsAt16320
theorem PredecessorsAt16128To16384 : ∀ i, 16128 ≤ i → i < 16384 → goodGap i=true := check_join PredecessorsAt16128To16256 PredecessorsAt16256To16384
theorem PredecessorsAt15872To16384 : ∀ i, 15872 ≤ i → i < 16384 → goodGap i=true := check_join PredecessorsAt15872To16128 PredecessorsAt16128To16384
theorem PredecessorsAt15360To16384 : ∀ i, 15360 ≤ i → i < 16384 → goodGap i=true := check_join PredecessorsAt15360To15872 PredecessorsAt15872To16384
theorem PredecessorsAt14336To16384 : ∀ i, 14336 ≤ i → i < 16384 → goodGap i=true := check_join PredecessorsAt14336To15360 PredecessorsAt15360To16384
end FiroozCount.BaseLookups15
