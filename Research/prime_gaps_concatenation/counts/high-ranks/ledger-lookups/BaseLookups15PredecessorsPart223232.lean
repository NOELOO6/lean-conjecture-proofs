import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt223232 : ∀ i, 223232 ≤ i → i < 223296 → goodGap i=true := batchCheck_ok _ 223232 64 (by decide +kernel)
theorem PredecessorsAt223296 : ∀ i, 223296 ≤ i → i < 223360 → goodGap i=true := batchCheck_ok _ 223296 64 (by decide +kernel)
theorem PredecessorsAt223360 : ∀ i, 223360 ≤ i → i < 223424 → goodGap i=true := batchCheck_ok _ 223360 64 (by decide +kernel)
theorem PredecessorsAt223424 : ∀ i, 223424 ≤ i → i < 223488 → goodGap i=true := batchCheck_ok _ 223424 64 (by decide +kernel)
theorem PredecessorsAt223488 : ∀ i, 223488 ≤ i → i < 223552 → goodGap i=true := batchCheck_ok _ 223488 64 (by decide +kernel)
theorem PredecessorsAt223552 : ∀ i, 223552 ≤ i → i < 223616 → goodGap i=true := batchCheck_ok _ 223552 64 (by decide +kernel)
theorem PredecessorsAt223616 : ∀ i, 223616 ≤ i → i < 223680 → goodGap i=true := batchCheck_ok _ 223616 64 (by decide +kernel)
theorem PredecessorsAt223680 : ∀ i, 223680 ≤ i → i < 223744 → goodGap i=true := batchCheck_ok _ 223680 64 (by decide +kernel)
theorem PredecessorsAt223744 : ∀ i, 223744 ≤ i → i < 223808 → goodGap i=true := batchCheck_ok _ 223744 64 (by decide +kernel)
theorem PredecessorsAt223808 : ∀ i, 223808 ≤ i → i < 223872 → goodGap i=true := batchCheck_ok _ 223808 64 (by decide +kernel)
theorem PredecessorsAt223872 : ∀ i, 223872 ≤ i → i < 223936 → goodGap i=true := batchCheck_ok _ 223872 64 (by decide +kernel)
theorem PredecessorsAt223936 : ∀ i, 223936 ≤ i → i < 224000 → goodGap i=true := batchCheck_ok _ 223936 64 (by decide +kernel)
theorem PredecessorsAt224000 : ∀ i, 224000 ≤ i → i < 224064 → goodGap i=true := batchCheck_ok _ 224000 64 (by decide +kernel)
theorem PredecessorsAt224064 : ∀ i, 224064 ≤ i → i < 224128 → goodGap i=true := batchCheck_ok _ 224064 64 (by decide +kernel)
theorem PredecessorsAt224128 : ∀ i, 224128 ≤ i → i < 224192 → goodGap i=true := batchCheck_ok _ 224128 64 (by decide +kernel)
theorem PredecessorsAt224192 : ∀ i, 224192 ≤ i → i < 224256 → goodGap i=true := batchCheck_ok _ 224192 64 (by decide +kernel)
theorem PredecessorsAt224256 : ∀ i, 224256 ≤ i → i < 224320 → goodGap i=true := batchCheck_ok _ 224256 64 (by decide +kernel)
theorem PredecessorsAt224320 : ∀ i, 224320 ≤ i → i < 224384 → goodGap i=true := batchCheck_ok _ 224320 64 (by decide +kernel)
theorem PredecessorsAt224384 : ∀ i, 224384 ≤ i → i < 224448 → goodGap i=true := batchCheck_ok _ 224384 64 (by decide +kernel)
theorem PredecessorsAt224448 : ∀ i, 224448 ≤ i → i < 224512 → goodGap i=true := batchCheck_ok _ 224448 64 (by decide +kernel)
theorem PredecessorsAt224512 : ∀ i, 224512 ≤ i → i < 224576 → goodGap i=true := batchCheck_ok _ 224512 64 (by decide +kernel)
theorem PredecessorsAt224576 : ∀ i, 224576 ≤ i → i < 224640 → goodGap i=true := batchCheck_ok _ 224576 64 (by decide +kernel)
theorem PredecessorsAt224640 : ∀ i, 224640 ≤ i → i < 224704 → goodGap i=true := batchCheck_ok _ 224640 64 (by decide +kernel)
theorem PredecessorsAt224704 : ∀ i, 224704 ≤ i → i < 224768 → goodGap i=true := batchCheck_ok _ 224704 64 (by decide +kernel)
theorem PredecessorsAt224768 : ∀ i, 224768 ≤ i → i < 224832 → goodGap i=true := batchCheck_ok _ 224768 64 (by decide +kernel)
theorem PredecessorsAt224832 : ∀ i, 224832 ≤ i → i < 224896 → goodGap i=true := batchCheck_ok _ 224832 64 (by decide +kernel)
theorem PredecessorsAt224896 : ∀ i, 224896 ≤ i → i < 224960 → goodGap i=true := batchCheck_ok _ 224896 64 (by decide +kernel)
theorem PredecessorsAt224960 : ∀ i, 224960 ≤ i → i < 225024 → goodGap i=true := batchCheck_ok _ 224960 64 (by decide +kernel)
theorem PredecessorsAt225024 : ∀ i, 225024 ≤ i → i < 225088 → goodGap i=true := batchCheck_ok _ 225024 64 (by decide +kernel)
theorem PredecessorsAt225088 : ∀ i, 225088 ≤ i → i < 225152 → goodGap i=true := batchCheck_ok _ 225088 64 (by decide +kernel)
theorem PredecessorsAt225152 : ∀ i, 225152 ≤ i → i < 225216 → goodGap i=true := batchCheck_ok _ 225152 64 (by decide +kernel)
theorem PredecessorsAt225216 : ∀ i, 225216 ≤ i → i < 225280 → goodGap i=true := batchCheck_ok _ 225216 64 (by decide +kernel)
theorem PredecessorsAt223232To223360 : ∀ i, 223232 ≤ i → i < 223360 → goodGap i=true := check_join PredecessorsAt223232 PredecessorsAt223296
theorem PredecessorsAt223360To223488 : ∀ i, 223360 ≤ i → i < 223488 → goodGap i=true := check_join PredecessorsAt223360 PredecessorsAt223424
theorem PredecessorsAt223232To223488 : ∀ i, 223232 ≤ i → i < 223488 → goodGap i=true := check_join PredecessorsAt223232To223360 PredecessorsAt223360To223488
theorem PredecessorsAt223488To223616 : ∀ i, 223488 ≤ i → i < 223616 → goodGap i=true := check_join PredecessorsAt223488 PredecessorsAt223552
theorem PredecessorsAt223616To223744 : ∀ i, 223616 ≤ i → i < 223744 → goodGap i=true := check_join PredecessorsAt223616 PredecessorsAt223680
theorem PredecessorsAt223488To223744 : ∀ i, 223488 ≤ i → i < 223744 → goodGap i=true := check_join PredecessorsAt223488To223616 PredecessorsAt223616To223744
theorem PredecessorsAt223232To223744 : ∀ i, 223232 ≤ i → i < 223744 → goodGap i=true := check_join PredecessorsAt223232To223488 PredecessorsAt223488To223744
theorem PredecessorsAt223744To223872 : ∀ i, 223744 ≤ i → i < 223872 → goodGap i=true := check_join PredecessorsAt223744 PredecessorsAt223808
theorem PredecessorsAt223872To224000 : ∀ i, 223872 ≤ i → i < 224000 → goodGap i=true := check_join PredecessorsAt223872 PredecessorsAt223936
theorem PredecessorsAt223744To224000 : ∀ i, 223744 ≤ i → i < 224000 → goodGap i=true := check_join PredecessorsAt223744To223872 PredecessorsAt223872To224000
theorem PredecessorsAt224000To224128 : ∀ i, 224000 ≤ i → i < 224128 → goodGap i=true := check_join PredecessorsAt224000 PredecessorsAt224064
theorem PredecessorsAt224128To224256 : ∀ i, 224128 ≤ i → i < 224256 → goodGap i=true := check_join PredecessorsAt224128 PredecessorsAt224192
theorem PredecessorsAt224000To224256 : ∀ i, 224000 ≤ i → i < 224256 → goodGap i=true := check_join PredecessorsAt224000To224128 PredecessorsAt224128To224256
theorem PredecessorsAt223744To224256 : ∀ i, 223744 ≤ i → i < 224256 → goodGap i=true := check_join PredecessorsAt223744To224000 PredecessorsAt224000To224256
theorem PredecessorsAt223232To224256 : ∀ i, 223232 ≤ i → i < 224256 → goodGap i=true := check_join PredecessorsAt223232To223744 PredecessorsAt223744To224256
theorem PredecessorsAt224256To224384 : ∀ i, 224256 ≤ i → i < 224384 → goodGap i=true := check_join PredecessorsAt224256 PredecessorsAt224320
theorem PredecessorsAt224384To224512 : ∀ i, 224384 ≤ i → i < 224512 → goodGap i=true := check_join PredecessorsAt224384 PredecessorsAt224448
theorem PredecessorsAt224256To224512 : ∀ i, 224256 ≤ i → i < 224512 → goodGap i=true := check_join PredecessorsAt224256To224384 PredecessorsAt224384To224512
theorem PredecessorsAt224512To224640 : ∀ i, 224512 ≤ i → i < 224640 → goodGap i=true := check_join PredecessorsAt224512 PredecessorsAt224576
theorem PredecessorsAt224640To224768 : ∀ i, 224640 ≤ i → i < 224768 → goodGap i=true := check_join PredecessorsAt224640 PredecessorsAt224704
theorem PredecessorsAt224512To224768 : ∀ i, 224512 ≤ i → i < 224768 → goodGap i=true := check_join PredecessorsAt224512To224640 PredecessorsAt224640To224768
theorem PredecessorsAt224256To224768 : ∀ i, 224256 ≤ i → i < 224768 → goodGap i=true := check_join PredecessorsAt224256To224512 PredecessorsAt224512To224768
theorem PredecessorsAt224768To224896 : ∀ i, 224768 ≤ i → i < 224896 → goodGap i=true := check_join PredecessorsAt224768 PredecessorsAt224832
theorem PredecessorsAt224896To225024 : ∀ i, 224896 ≤ i → i < 225024 → goodGap i=true := check_join PredecessorsAt224896 PredecessorsAt224960
theorem PredecessorsAt224768To225024 : ∀ i, 224768 ≤ i → i < 225024 → goodGap i=true := check_join PredecessorsAt224768To224896 PredecessorsAt224896To225024
theorem PredecessorsAt225024To225152 : ∀ i, 225024 ≤ i → i < 225152 → goodGap i=true := check_join PredecessorsAt225024 PredecessorsAt225088
theorem PredecessorsAt225152To225280 : ∀ i, 225152 ≤ i → i < 225280 → goodGap i=true := check_join PredecessorsAt225152 PredecessorsAt225216
theorem PredecessorsAt225024To225280 : ∀ i, 225024 ≤ i → i < 225280 → goodGap i=true := check_join PredecessorsAt225024To225152 PredecessorsAt225152To225280
theorem PredecessorsAt224768To225280 : ∀ i, 224768 ≤ i → i < 225280 → goodGap i=true := check_join PredecessorsAt224768To225024 PredecessorsAt225024To225280
theorem PredecessorsAt224256To225280 : ∀ i, 224256 ≤ i → i < 225280 → goodGap i=true := check_join PredecessorsAt224256To224768 PredecessorsAt224768To225280
theorem PredecessorsAt223232To225280 : ∀ i, 223232 ≤ i → i < 225280 → goodGap i=true := check_join PredecessorsAt223232To224256 PredecessorsAt224256To225280
end FiroozCount.BaseLookups15
