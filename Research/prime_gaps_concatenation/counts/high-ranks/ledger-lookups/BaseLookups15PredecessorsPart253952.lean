import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt253952 : ∀ i, 253952 ≤ i → i < 254016 → goodGap i=true := batchCheck_ok _ 253952 64 (by decide +kernel)
theorem PredecessorsAt254016 : ∀ i, 254016 ≤ i → i < 254080 → goodGap i=true := batchCheck_ok _ 254016 64 (by decide +kernel)
theorem PredecessorsAt254080 : ∀ i, 254080 ≤ i → i < 254144 → goodGap i=true := batchCheck_ok _ 254080 64 (by decide +kernel)
theorem PredecessorsAt254144 : ∀ i, 254144 ≤ i → i < 254208 → goodGap i=true := batchCheck_ok _ 254144 64 (by decide +kernel)
theorem PredecessorsAt254208 : ∀ i, 254208 ≤ i → i < 254272 → goodGap i=true := batchCheck_ok _ 254208 64 (by decide +kernel)
theorem PredecessorsAt254272 : ∀ i, 254272 ≤ i → i < 254336 → goodGap i=true := batchCheck_ok _ 254272 64 (by decide +kernel)
theorem PredecessorsAt254336 : ∀ i, 254336 ≤ i → i < 254400 → goodGap i=true := batchCheck_ok _ 254336 64 (by decide +kernel)
theorem PredecessorsAt254400 : ∀ i, 254400 ≤ i → i < 254464 → goodGap i=true := batchCheck_ok _ 254400 64 (by decide +kernel)
theorem PredecessorsAt254464 : ∀ i, 254464 ≤ i → i < 254528 → goodGap i=true := batchCheck_ok _ 254464 64 (by decide +kernel)
theorem PredecessorsAt254528 : ∀ i, 254528 ≤ i → i < 254592 → goodGap i=true := batchCheck_ok _ 254528 64 (by decide +kernel)
theorem PredecessorsAt254592 : ∀ i, 254592 ≤ i → i < 254656 → goodGap i=true := batchCheck_ok _ 254592 64 (by decide +kernel)
theorem PredecessorsAt254656 : ∀ i, 254656 ≤ i → i < 254720 → goodGap i=true := batchCheck_ok _ 254656 64 (by decide +kernel)
theorem PredecessorsAt254720 : ∀ i, 254720 ≤ i → i < 254784 → goodGap i=true := batchCheck_ok _ 254720 64 (by decide +kernel)
theorem PredecessorsAt254784 : ∀ i, 254784 ≤ i → i < 254848 → goodGap i=true := batchCheck_ok _ 254784 64 (by decide +kernel)
theorem PredecessorsAt254848 : ∀ i, 254848 ≤ i → i < 254912 → goodGap i=true := batchCheck_ok _ 254848 64 (by decide +kernel)
theorem PredecessorsAt254912 : ∀ i, 254912 ≤ i → i < 254976 → goodGap i=true := batchCheck_ok _ 254912 64 (by decide +kernel)
theorem PredecessorsAt254976 : ∀ i, 254976 ≤ i → i < 255040 → goodGap i=true := batchCheck_ok _ 254976 64 (by decide +kernel)
theorem PredecessorsAt255040 : ∀ i, 255040 ≤ i → i < 255104 → goodGap i=true := batchCheck_ok _ 255040 64 (by decide +kernel)
theorem PredecessorsAt255104 : ∀ i, 255104 ≤ i → i < 255168 → goodGap i=true := batchCheck_ok _ 255104 64 (by decide +kernel)
theorem PredecessorsAt255168 : ∀ i, 255168 ≤ i → i < 255232 → goodGap i=true := batchCheck_ok _ 255168 64 (by decide +kernel)
theorem PredecessorsAt255232 : ∀ i, 255232 ≤ i → i < 255296 → goodGap i=true := batchCheck_ok _ 255232 64 (by decide +kernel)
theorem PredecessorsAt255296 : ∀ i, 255296 ≤ i → i < 255360 → goodGap i=true := batchCheck_ok _ 255296 64 (by decide +kernel)
theorem PredecessorsAt255360 : ∀ i, 255360 ≤ i → i < 255424 → goodGap i=true := batchCheck_ok _ 255360 64 (by decide +kernel)
theorem PredecessorsAt255424 : ∀ i, 255424 ≤ i → i < 255488 → goodGap i=true := batchCheck_ok _ 255424 64 (by decide +kernel)
theorem PredecessorsAt255488 : ∀ i, 255488 ≤ i → i < 255552 → goodGap i=true := batchCheck_ok _ 255488 64 (by decide +kernel)
theorem PredecessorsAt255552 : ∀ i, 255552 ≤ i → i < 255616 → goodGap i=true := batchCheck_ok _ 255552 64 (by decide +kernel)
theorem PredecessorsAt255616 : ∀ i, 255616 ≤ i → i < 255680 → goodGap i=true := batchCheck_ok _ 255616 64 (by decide +kernel)
theorem PredecessorsAt255680 : ∀ i, 255680 ≤ i → i < 255744 → goodGap i=true := batchCheck_ok _ 255680 64 (by decide +kernel)
theorem PredecessorsAt255744 : ∀ i, 255744 ≤ i → i < 255808 → goodGap i=true := batchCheck_ok _ 255744 64 (by decide +kernel)
theorem PredecessorsAt255808 : ∀ i, 255808 ≤ i → i < 255872 → goodGap i=true := batchCheck_ok _ 255808 64 (by decide +kernel)
theorem PredecessorsAt255872 : ∀ i, 255872 ≤ i → i < 255936 → goodGap i=true := batchCheck_ok _ 255872 64 (by decide +kernel)
theorem PredecessorsAt255936 : ∀ i, 255936 ≤ i → i < 256000 → goodGap i=true := batchCheck_ok _ 255936 64 (by decide +kernel)
theorem PredecessorsAt253952To254080 : ∀ i, 253952 ≤ i → i < 254080 → goodGap i=true := check_join PredecessorsAt253952 PredecessorsAt254016
theorem PredecessorsAt254080To254208 : ∀ i, 254080 ≤ i → i < 254208 → goodGap i=true := check_join PredecessorsAt254080 PredecessorsAt254144
theorem PredecessorsAt253952To254208 : ∀ i, 253952 ≤ i → i < 254208 → goodGap i=true := check_join PredecessorsAt253952To254080 PredecessorsAt254080To254208
theorem PredecessorsAt254208To254336 : ∀ i, 254208 ≤ i → i < 254336 → goodGap i=true := check_join PredecessorsAt254208 PredecessorsAt254272
theorem PredecessorsAt254336To254464 : ∀ i, 254336 ≤ i → i < 254464 → goodGap i=true := check_join PredecessorsAt254336 PredecessorsAt254400
theorem PredecessorsAt254208To254464 : ∀ i, 254208 ≤ i → i < 254464 → goodGap i=true := check_join PredecessorsAt254208To254336 PredecessorsAt254336To254464
theorem PredecessorsAt253952To254464 : ∀ i, 253952 ≤ i → i < 254464 → goodGap i=true := check_join PredecessorsAt253952To254208 PredecessorsAt254208To254464
theorem PredecessorsAt254464To254592 : ∀ i, 254464 ≤ i → i < 254592 → goodGap i=true := check_join PredecessorsAt254464 PredecessorsAt254528
theorem PredecessorsAt254592To254720 : ∀ i, 254592 ≤ i → i < 254720 → goodGap i=true := check_join PredecessorsAt254592 PredecessorsAt254656
theorem PredecessorsAt254464To254720 : ∀ i, 254464 ≤ i → i < 254720 → goodGap i=true := check_join PredecessorsAt254464To254592 PredecessorsAt254592To254720
theorem PredecessorsAt254720To254848 : ∀ i, 254720 ≤ i → i < 254848 → goodGap i=true := check_join PredecessorsAt254720 PredecessorsAt254784
theorem PredecessorsAt254848To254976 : ∀ i, 254848 ≤ i → i < 254976 → goodGap i=true := check_join PredecessorsAt254848 PredecessorsAt254912
theorem PredecessorsAt254720To254976 : ∀ i, 254720 ≤ i → i < 254976 → goodGap i=true := check_join PredecessorsAt254720To254848 PredecessorsAt254848To254976
theorem PredecessorsAt254464To254976 : ∀ i, 254464 ≤ i → i < 254976 → goodGap i=true := check_join PredecessorsAt254464To254720 PredecessorsAt254720To254976
theorem PredecessorsAt253952To254976 : ∀ i, 253952 ≤ i → i < 254976 → goodGap i=true := check_join PredecessorsAt253952To254464 PredecessorsAt254464To254976
theorem PredecessorsAt254976To255104 : ∀ i, 254976 ≤ i → i < 255104 → goodGap i=true := check_join PredecessorsAt254976 PredecessorsAt255040
theorem PredecessorsAt255104To255232 : ∀ i, 255104 ≤ i → i < 255232 → goodGap i=true := check_join PredecessorsAt255104 PredecessorsAt255168
theorem PredecessorsAt254976To255232 : ∀ i, 254976 ≤ i → i < 255232 → goodGap i=true := check_join PredecessorsAt254976To255104 PredecessorsAt255104To255232
theorem PredecessorsAt255232To255360 : ∀ i, 255232 ≤ i → i < 255360 → goodGap i=true := check_join PredecessorsAt255232 PredecessorsAt255296
theorem PredecessorsAt255360To255488 : ∀ i, 255360 ≤ i → i < 255488 → goodGap i=true := check_join PredecessorsAt255360 PredecessorsAt255424
theorem PredecessorsAt255232To255488 : ∀ i, 255232 ≤ i → i < 255488 → goodGap i=true := check_join PredecessorsAt255232To255360 PredecessorsAt255360To255488
theorem PredecessorsAt254976To255488 : ∀ i, 254976 ≤ i → i < 255488 → goodGap i=true := check_join PredecessorsAt254976To255232 PredecessorsAt255232To255488
theorem PredecessorsAt255488To255616 : ∀ i, 255488 ≤ i → i < 255616 → goodGap i=true := check_join PredecessorsAt255488 PredecessorsAt255552
theorem PredecessorsAt255616To255744 : ∀ i, 255616 ≤ i → i < 255744 → goodGap i=true := check_join PredecessorsAt255616 PredecessorsAt255680
theorem PredecessorsAt255488To255744 : ∀ i, 255488 ≤ i → i < 255744 → goodGap i=true := check_join PredecessorsAt255488To255616 PredecessorsAt255616To255744
theorem PredecessorsAt255744To255872 : ∀ i, 255744 ≤ i → i < 255872 → goodGap i=true := check_join PredecessorsAt255744 PredecessorsAt255808
theorem PredecessorsAt255872To256000 : ∀ i, 255872 ≤ i → i < 256000 → goodGap i=true := check_join PredecessorsAt255872 PredecessorsAt255936
theorem PredecessorsAt255744To256000 : ∀ i, 255744 ≤ i → i < 256000 → goodGap i=true := check_join PredecessorsAt255744To255872 PredecessorsAt255872To256000
theorem PredecessorsAt255488To256000 : ∀ i, 255488 ≤ i → i < 256000 → goodGap i=true := check_join PredecessorsAt255488To255744 PredecessorsAt255744To256000
theorem PredecessorsAt254976To256000 : ∀ i, 254976 ≤ i → i < 256000 → goodGap i=true := check_join PredecessorsAt254976To255488 PredecessorsAt255488To256000
theorem PredecessorsAt253952To256000 : ∀ i, 253952 ≤ i → i < 256000 → goodGap i=true := check_join PredecessorsAt253952To254976 PredecessorsAt254976To256000
end FiroozCount.BaseLookups15
