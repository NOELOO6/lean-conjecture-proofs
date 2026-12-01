import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt96256 : ∀ i, 96256 ≤ i → i < 96320 → goodGap i=true := batchCheck_ok _ 96256 64 (by decide +kernel)
theorem PredecessorsAt96320 : ∀ i, 96320 ≤ i → i < 96384 → goodGap i=true := batchCheck_ok _ 96320 64 (by decide +kernel)
theorem PredecessorsAt96384 : ∀ i, 96384 ≤ i → i < 96448 → goodGap i=true := batchCheck_ok _ 96384 64 (by decide +kernel)
theorem PredecessorsAt96448 : ∀ i, 96448 ≤ i → i < 96512 → goodGap i=true := batchCheck_ok _ 96448 64 (by decide +kernel)
theorem PredecessorsAt96512 : ∀ i, 96512 ≤ i → i < 96576 → goodGap i=true := batchCheck_ok _ 96512 64 (by decide +kernel)
theorem PredecessorsAt96576 : ∀ i, 96576 ≤ i → i < 96640 → goodGap i=true := batchCheck_ok _ 96576 64 (by decide +kernel)
theorem PredecessorsAt96640 : ∀ i, 96640 ≤ i → i < 96704 → goodGap i=true := batchCheck_ok _ 96640 64 (by decide +kernel)
theorem PredecessorsAt96704 : ∀ i, 96704 ≤ i → i < 96768 → goodGap i=true := batchCheck_ok _ 96704 64 (by decide +kernel)
theorem PredecessorsAt96768 : ∀ i, 96768 ≤ i → i < 96832 → goodGap i=true := batchCheck_ok _ 96768 64 (by decide +kernel)
theorem PredecessorsAt96832 : ∀ i, 96832 ≤ i → i < 96896 → goodGap i=true := batchCheck_ok _ 96832 64 (by decide +kernel)
theorem PredecessorsAt96896 : ∀ i, 96896 ≤ i → i < 96960 → goodGap i=true := batchCheck_ok _ 96896 64 (by decide +kernel)
theorem PredecessorsAt96960 : ∀ i, 96960 ≤ i → i < 97024 → goodGap i=true := batchCheck_ok _ 96960 64 (by decide +kernel)
theorem PredecessorsAt97024 : ∀ i, 97024 ≤ i → i < 97088 → goodGap i=true := batchCheck_ok _ 97024 64 (by decide +kernel)
theorem PredecessorsAt97088 : ∀ i, 97088 ≤ i → i < 97152 → goodGap i=true := batchCheck_ok _ 97088 64 (by decide +kernel)
theorem PredecessorsAt97152 : ∀ i, 97152 ≤ i → i < 97216 → goodGap i=true := batchCheck_ok _ 97152 64 (by decide +kernel)
theorem PredecessorsAt97216 : ∀ i, 97216 ≤ i → i < 97280 → goodGap i=true := batchCheck_ok _ 97216 64 (by decide +kernel)
theorem PredecessorsAt97280 : ∀ i, 97280 ≤ i → i < 97344 → goodGap i=true := batchCheck_ok _ 97280 64 (by decide +kernel)
theorem PredecessorsAt97344 : ∀ i, 97344 ≤ i → i < 97408 → goodGap i=true := batchCheck_ok _ 97344 64 (by decide +kernel)
theorem PredecessorsAt97408 : ∀ i, 97408 ≤ i → i < 97472 → goodGap i=true := batchCheck_ok _ 97408 64 (by decide +kernel)
theorem PredecessorsAt97472 : ∀ i, 97472 ≤ i → i < 97536 → goodGap i=true := batchCheck_ok _ 97472 64 (by decide +kernel)
theorem PredecessorsAt97536 : ∀ i, 97536 ≤ i → i < 97600 → goodGap i=true := batchCheck_ok _ 97536 64 (by decide +kernel)
theorem PredecessorsAt97600 : ∀ i, 97600 ≤ i → i < 97664 → goodGap i=true := batchCheck_ok _ 97600 64 (by decide +kernel)
theorem PredecessorsAt97664 : ∀ i, 97664 ≤ i → i < 97728 → goodGap i=true := batchCheck_ok _ 97664 64 (by decide +kernel)
theorem PredecessorsAt97728 : ∀ i, 97728 ≤ i → i < 97792 → goodGap i=true := batchCheck_ok _ 97728 64 (by decide +kernel)
theorem PredecessorsAt97792 : ∀ i, 97792 ≤ i → i < 97856 → goodGap i=true := batchCheck_ok _ 97792 64 (by decide +kernel)
theorem PredecessorsAt97856 : ∀ i, 97856 ≤ i → i < 97920 → goodGap i=true := batchCheck_ok _ 97856 64 (by decide +kernel)
theorem PredecessorsAt97920 : ∀ i, 97920 ≤ i → i < 97984 → goodGap i=true := batchCheck_ok _ 97920 64 (by decide +kernel)
theorem PredecessorsAt97984 : ∀ i, 97984 ≤ i → i < 98048 → goodGap i=true := batchCheck_ok _ 97984 64 (by decide +kernel)
theorem PredecessorsAt98048 : ∀ i, 98048 ≤ i → i < 98112 → goodGap i=true := batchCheck_ok _ 98048 64 (by decide +kernel)
theorem PredecessorsAt98112 : ∀ i, 98112 ≤ i → i < 98176 → goodGap i=true := batchCheck_ok _ 98112 64 (by decide +kernel)
theorem PredecessorsAt98176 : ∀ i, 98176 ≤ i → i < 98240 → goodGap i=true := batchCheck_ok _ 98176 64 (by decide +kernel)
theorem PredecessorsAt98240 : ∀ i, 98240 ≤ i → i < 98304 → goodGap i=true := batchCheck_ok _ 98240 64 (by decide +kernel)
theorem PredecessorsAt96256To96384 : ∀ i, 96256 ≤ i → i < 96384 → goodGap i=true := check_join PredecessorsAt96256 PredecessorsAt96320
theorem PredecessorsAt96384To96512 : ∀ i, 96384 ≤ i → i < 96512 → goodGap i=true := check_join PredecessorsAt96384 PredecessorsAt96448
theorem PredecessorsAt96256To96512 : ∀ i, 96256 ≤ i → i < 96512 → goodGap i=true := check_join PredecessorsAt96256To96384 PredecessorsAt96384To96512
theorem PredecessorsAt96512To96640 : ∀ i, 96512 ≤ i → i < 96640 → goodGap i=true := check_join PredecessorsAt96512 PredecessorsAt96576
theorem PredecessorsAt96640To96768 : ∀ i, 96640 ≤ i → i < 96768 → goodGap i=true := check_join PredecessorsAt96640 PredecessorsAt96704
theorem PredecessorsAt96512To96768 : ∀ i, 96512 ≤ i → i < 96768 → goodGap i=true := check_join PredecessorsAt96512To96640 PredecessorsAt96640To96768
theorem PredecessorsAt96256To96768 : ∀ i, 96256 ≤ i → i < 96768 → goodGap i=true := check_join PredecessorsAt96256To96512 PredecessorsAt96512To96768
theorem PredecessorsAt96768To96896 : ∀ i, 96768 ≤ i → i < 96896 → goodGap i=true := check_join PredecessorsAt96768 PredecessorsAt96832
theorem PredecessorsAt96896To97024 : ∀ i, 96896 ≤ i → i < 97024 → goodGap i=true := check_join PredecessorsAt96896 PredecessorsAt96960
theorem PredecessorsAt96768To97024 : ∀ i, 96768 ≤ i → i < 97024 → goodGap i=true := check_join PredecessorsAt96768To96896 PredecessorsAt96896To97024
theorem PredecessorsAt97024To97152 : ∀ i, 97024 ≤ i → i < 97152 → goodGap i=true := check_join PredecessorsAt97024 PredecessorsAt97088
theorem PredecessorsAt97152To97280 : ∀ i, 97152 ≤ i → i < 97280 → goodGap i=true := check_join PredecessorsAt97152 PredecessorsAt97216
theorem PredecessorsAt97024To97280 : ∀ i, 97024 ≤ i → i < 97280 → goodGap i=true := check_join PredecessorsAt97024To97152 PredecessorsAt97152To97280
theorem PredecessorsAt96768To97280 : ∀ i, 96768 ≤ i → i < 97280 → goodGap i=true := check_join PredecessorsAt96768To97024 PredecessorsAt97024To97280
theorem PredecessorsAt96256To97280 : ∀ i, 96256 ≤ i → i < 97280 → goodGap i=true := check_join PredecessorsAt96256To96768 PredecessorsAt96768To97280
theorem PredecessorsAt97280To97408 : ∀ i, 97280 ≤ i → i < 97408 → goodGap i=true := check_join PredecessorsAt97280 PredecessorsAt97344
theorem PredecessorsAt97408To97536 : ∀ i, 97408 ≤ i → i < 97536 → goodGap i=true := check_join PredecessorsAt97408 PredecessorsAt97472
theorem PredecessorsAt97280To97536 : ∀ i, 97280 ≤ i → i < 97536 → goodGap i=true := check_join PredecessorsAt97280To97408 PredecessorsAt97408To97536
theorem PredecessorsAt97536To97664 : ∀ i, 97536 ≤ i → i < 97664 → goodGap i=true := check_join PredecessorsAt97536 PredecessorsAt97600
theorem PredecessorsAt97664To97792 : ∀ i, 97664 ≤ i → i < 97792 → goodGap i=true := check_join PredecessorsAt97664 PredecessorsAt97728
theorem PredecessorsAt97536To97792 : ∀ i, 97536 ≤ i → i < 97792 → goodGap i=true := check_join PredecessorsAt97536To97664 PredecessorsAt97664To97792
theorem PredecessorsAt97280To97792 : ∀ i, 97280 ≤ i → i < 97792 → goodGap i=true := check_join PredecessorsAt97280To97536 PredecessorsAt97536To97792
theorem PredecessorsAt97792To97920 : ∀ i, 97792 ≤ i → i < 97920 → goodGap i=true := check_join PredecessorsAt97792 PredecessorsAt97856
theorem PredecessorsAt97920To98048 : ∀ i, 97920 ≤ i → i < 98048 → goodGap i=true := check_join PredecessorsAt97920 PredecessorsAt97984
theorem PredecessorsAt97792To98048 : ∀ i, 97792 ≤ i → i < 98048 → goodGap i=true := check_join PredecessorsAt97792To97920 PredecessorsAt97920To98048
theorem PredecessorsAt98048To98176 : ∀ i, 98048 ≤ i → i < 98176 → goodGap i=true := check_join PredecessorsAt98048 PredecessorsAt98112
theorem PredecessorsAt98176To98304 : ∀ i, 98176 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt98176 PredecessorsAt98240
theorem PredecessorsAt98048To98304 : ∀ i, 98048 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt98048To98176 PredecessorsAt98176To98304
theorem PredecessorsAt97792To98304 : ∀ i, 97792 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt97792To98048 PredecessorsAt98048To98304
theorem PredecessorsAt97280To98304 : ∀ i, 97280 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt97280To97792 PredecessorsAt97792To98304
theorem PredecessorsAt96256To98304 : ∀ i, 96256 ≤ i → i < 98304 → goodGap i=true := check_join PredecessorsAt96256To97280 PredecessorsAt97280To98304
end FiroozCount.BaseLookups15
