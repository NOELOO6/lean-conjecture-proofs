import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt159744 : ∀ i, 159744 ≤ i → i < 159808 → goodGap i=true := batchCheck_ok _ 159744 64 (by decide +kernel)
theorem PredecessorsAt159808 : ∀ i, 159808 ≤ i → i < 159872 → goodGap i=true := batchCheck_ok _ 159808 64 (by decide +kernel)
theorem PredecessorsAt159872 : ∀ i, 159872 ≤ i → i < 159936 → goodGap i=true := batchCheck_ok _ 159872 64 (by decide +kernel)
theorem PredecessorsAt159936 : ∀ i, 159936 ≤ i → i < 160000 → goodGap i=true := batchCheck_ok _ 159936 64 (by decide +kernel)
theorem PredecessorsAt160000 : ∀ i, 160000 ≤ i → i < 160064 → goodGap i=true := batchCheck_ok _ 160000 64 (by decide +kernel)
theorem PredecessorsAt160064 : ∀ i, 160064 ≤ i → i < 160128 → goodGap i=true := batchCheck_ok _ 160064 64 (by decide +kernel)
theorem PredecessorsAt160128 : ∀ i, 160128 ≤ i → i < 160192 → goodGap i=true := batchCheck_ok _ 160128 64 (by decide +kernel)
theorem PredecessorsAt160192 : ∀ i, 160192 ≤ i → i < 160256 → goodGap i=true := batchCheck_ok _ 160192 64 (by decide +kernel)
theorem PredecessorsAt160256 : ∀ i, 160256 ≤ i → i < 160320 → goodGap i=true := batchCheck_ok _ 160256 64 (by decide +kernel)
theorem PredecessorsAt160320 : ∀ i, 160320 ≤ i → i < 160384 → goodGap i=true := batchCheck_ok _ 160320 64 (by decide +kernel)
theorem PredecessorsAt160384 : ∀ i, 160384 ≤ i → i < 160448 → goodGap i=true := batchCheck_ok _ 160384 64 (by decide +kernel)
theorem PredecessorsAt160448 : ∀ i, 160448 ≤ i → i < 160512 → goodGap i=true := batchCheck_ok _ 160448 64 (by decide +kernel)
theorem PredecessorsAt160512 : ∀ i, 160512 ≤ i → i < 160576 → goodGap i=true := batchCheck_ok _ 160512 64 (by decide +kernel)
theorem PredecessorsAt160576 : ∀ i, 160576 ≤ i → i < 160640 → goodGap i=true := batchCheck_ok _ 160576 64 (by decide +kernel)
theorem PredecessorsAt160640 : ∀ i, 160640 ≤ i → i < 160704 → goodGap i=true := batchCheck_ok _ 160640 64 (by decide +kernel)
theorem PredecessorsAt160704 : ∀ i, 160704 ≤ i → i < 160768 → goodGap i=true := batchCheck_ok _ 160704 64 (by decide +kernel)
theorem PredecessorsAt160768 : ∀ i, 160768 ≤ i → i < 160832 → goodGap i=true := batchCheck_ok _ 160768 64 (by decide +kernel)
theorem PredecessorsAt160832 : ∀ i, 160832 ≤ i → i < 160896 → goodGap i=true := batchCheck_ok _ 160832 64 (by decide +kernel)
theorem PredecessorsAt160896 : ∀ i, 160896 ≤ i → i < 160960 → goodGap i=true := batchCheck_ok _ 160896 64 (by decide +kernel)
theorem PredecessorsAt160960 : ∀ i, 160960 ≤ i → i < 161024 → goodGap i=true := batchCheck_ok _ 160960 64 (by decide +kernel)
theorem PredecessorsAt161024 : ∀ i, 161024 ≤ i → i < 161088 → goodGap i=true := batchCheck_ok _ 161024 64 (by decide +kernel)
theorem PredecessorsAt161088 : ∀ i, 161088 ≤ i → i < 161152 → goodGap i=true := batchCheck_ok _ 161088 64 (by decide +kernel)
theorem PredecessorsAt161152 : ∀ i, 161152 ≤ i → i < 161216 → goodGap i=true := batchCheck_ok _ 161152 64 (by decide +kernel)
theorem PredecessorsAt161216 : ∀ i, 161216 ≤ i → i < 161280 → goodGap i=true := batchCheck_ok _ 161216 64 (by decide +kernel)
theorem PredecessorsAt161280 : ∀ i, 161280 ≤ i → i < 161344 → goodGap i=true := batchCheck_ok _ 161280 64 (by decide +kernel)
theorem PredecessorsAt161344 : ∀ i, 161344 ≤ i → i < 161408 → goodGap i=true := batchCheck_ok _ 161344 64 (by decide +kernel)
theorem PredecessorsAt161408 : ∀ i, 161408 ≤ i → i < 161472 → goodGap i=true := batchCheck_ok _ 161408 64 (by decide +kernel)
theorem PredecessorsAt161472 : ∀ i, 161472 ≤ i → i < 161536 → goodGap i=true := batchCheck_ok _ 161472 64 (by decide +kernel)
theorem PredecessorsAt161536 : ∀ i, 161536 ≤ i → i < 161600 → goodGap i=true := batchCheck_ok _ 161536 64 (by decide +kernel)
theorem PredecessorsAt161600 : ∀ i, 161600 ≤ i → i < 161664 → goodGap i=true := batchCheck_ok _ 161600 64 (by decide +kernel)
theorem PredecessorsAt161664 : ∀ i, 161664 ≤ i → i < 161728 → goodGap i=true := batchCheck_ok _ 161664 64 (by decide +kernel)
theorem PredecessorsAt161728 : ∀ i, 161728 ≤ i → i < 161792 → goodGap i=true := batchCheck_ok _ 161728 64 (by decide +kernel)
theorem PredecessorsAt159744To159872 : ∀ i, 159744 ≤ i → i < 159872 → goodGap i=true := check_join PredecessorsAt159744 PredecessorsAt159808
theorem PredecessorsAt159872To160000 : ∀ i, 159872 ≤ i → i < 160000 → goodGap i=true := check_join PredecessorsAt159872 PredecessorsAt159936
theorem PredecessorsAt159744To160000 : ∀ i, 159744 ≤ i → i < 160000 → goodGap i=true := check_join PredecessorsAt159744To159872 PredecessorsAt159872To160000
theorem PredecessorsAt160000To160128 : ∀ i, 160000 ≤ i → i < 160128 → goodGap i=true := check_join PredecessorsAt160000 PredecessorsAt160064
theorem PredecessorsAt160128To160256 : ∀ i, 160128 ≤ i → i < 160256 → goodGap i=true := check_join PredecessorsAt160128 PredecessorsAt160192
theorem PredecessorsAt160000To160256 : ∀ i, 160000 ≤ i → i < 160256 → goodGap i=true := check_join PredecessorsAt160000To160128 PredecessorsAt160128To160256
theorem PredecessorsAt159744To160256 : ∀ i, 159744 ≤ i → i < 160256 → goodGap i=true := check_join PredecessorsAt159744To160000 PredecessorsAt160000To160256
theorem PredecessorsAt160256To160384 : ∀ i, 160256 ≤ i → i < 160384 → goodGap i=true := check_join PredecessorsAt160256 PredecessorsAt160320
theorem PredecessorsAt160384To160512 : ∀ i, 160384 ≤ i → i < 160512 → goodGap i=true := check_join PredecessorsAt160384 PredecessorsAt160448
theorem PredecessorsAt160256To160512 : ∀ i, 160256 ≤ i → i < 160512 → goodGap i=true := check_join PredecessorsAt160256To160384 PredecessorsAt160384To160512
theorem PredecessorsAt160512To160640 : ∀ i, 160512 ≤ i → i < 160640 → goodGap i=true := check_join PredecessorsAt160512 PredecessorsAt160576
theorem PredecessorsAt160640To160768 : ∀ i, 160640 ≤ i → i < 160768 → goodGap i=true := check_join PredecessorsAt160640 PredecessorsAt160704
theorem PredecessorsAt160512To160768 : ∀ i, 160512 ≤ i → i < 160768 → goodGap i=true := check_join PredecessorsAt160512To160640 PredecessorsAt160640To160768
theorem PredecessorsAt160256To160768 : ∀ i, 160256 ≤ i → i < 160768 → goodGap i=true := check_join PredecessorsAt160256To160512 PredecessorsAt160512To160768
theorem PredecessorsAt159744To160768 : ∀ i, 159744 ≤ i → i < 160768 → goodGap i=true := check_join PredecessorsAt159744To160256 PredecessorsAt160256To160768
theorem PredecessorsAt160768To160896 : ∀ i, 160768 ≤ i → i < 160896 → goodGap i=true := check_join PredecessorsAt160768 PredecessorsAt160832
theorem PredecessorsAt160896To161024 : ∀ i, 160896 ≤ i → i < 161024 → goodGap i=true := check_join PredecessorsAt160896 PredecessorsAt160960
theorem PredecessorsAt160768To161024 : ∀ i, 160768 ≤ i → i < 161024 → goodGap i=true := check_join PredecessorsAt160768To160896 PredecessorsAt160896To161024
theorem PredecessorsAt161024To161152 : ∀ i, 161024 ≤ i → i < 161152 → goodGap i=true := check_join PredecessorsAt161024 PredecessorsAt161088
theorem PredecessorsAt161152To161280 : ∀ i, 161152 ≤ i → i < 161280 → goodGap i=true := check_join PredecessorsAt161152 PredecessorsAt161216
theorem PredecessorsAt161024To161280 : ∀ i, 161024 ≤ i → i < 161280 → goodGap i=true := check_join PredecessorsAt161024To161152 PredecessorsAt161152To161280
theorem PredecessorsAt160768To161280 : ∀ i, 160768 ≤ i → i < 161280 → goodGap i=true := check_join PredecessorsAt160768To161024 PredecessorsAt161024To161280
theorem PredecessorsAt161280To161408 : ∀ i, 161280 ≤ i → i < 161408 → goodGap i=true := check_join PredecessorsAt161280 PredecessorsAt161344
theorem PredecessorsAt161408To161536 : ∀ i, 161408 ≤ i → i < 161536 → goodGap i=true := check_join PredecessorsAt161408 PredecessorsAt161472
theorem PredecessorsAt161280To161536 : ∀ i, 161280 ≤ i → i < 161536 → goodGap i=true := check_join PredecessorsAt161280To161408 PredecessorsAt161408To161536
theorem PredecessorsAt161536To161664 : ∀ i, 161536 ≤ i → i < 161664 → goodGap i=true := check_join PredecessorsAt161536 PredecessorsAt161600
theorem PredecessorsAt161664To161792 : ∀ i, 161664 ≤ i → i < 161792 → goodGap i=true := check_join PredecessorsAt161664 PredecessorsAt161728
theorem PredecessorsAt161536To161792 : ∀ i, 161536 ≤ i → i < 161792 → goodGap i=true := check_join PredecessorsAt161536To161664 PredecessorsAt161664To161792
theorem PredecessorsAt161280To161792 : ∀ i, 161280 ≤ i → i < 161792 → goodGap i=true := check_join PredecessorsAt161280To161536 PredecessorsAt161536To161792
theorem PredecessorsAt160768To161792 : ∀ i, 160768 ≤ i → i < 161792 → goodGap i=true := check_join PredecessorsAt160768To161280 PredecessorsAt161280To161792
theorem PredecessorsAt159744To161792 : ∀ i, 159744 ≤ i → i < 161792 → goodGap i=true := check_join PredecessorsAt159744To160768 PredecessorsAt160768To161792
end FiroozCount.BaseLookups15
