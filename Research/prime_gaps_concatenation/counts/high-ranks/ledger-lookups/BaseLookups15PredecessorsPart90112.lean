import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt90112 : ∀ i, 90112 ≤ i → i < 90176 → goodGap i=true := batchCheck_ok _ 90112 64 (by decide +kernel)
theorem PredecessorsAt90176 : ∀ i, 90176 ≤ i → i < 90240 → goodGap i=true := batchCheck_ok _ 90176 64 (by decide +kernel)
theorem PredecessorsAt90240 : ∀ i, 90240 ≤ i → i < 90304 → goodGap i=true := batchCheck_ok _ 90240 64 (by decide +kernel)
theorem PredecessorsAt90304 : ∀ i, 90304 ≤ i → i < 90368 → goodGap i=true := batchCheck_ok _ 90304 64 (by decide +kernel)
theorem PredecessorsAt90368 : ∀ i, 90368 ≤ i → i < 90432 → goodGap i=true := batchCheck_ok _ 90368 64 (by decide +kernel)
theorem PredecessorsAt90432 : ∀ i, 90432 ≤ i → i < 90496 → goodGap i=true := batchCheck_ok _ 90432 64 (by decide +kernel)
theorem PredecessorsAt90496 : ∀ i, 90496 ≤ i → i < 90560 → goodGap i=true := batchCheck_ok _ 90496 64 (by decide +kernel)
theorem PredecessorsAt90560 : ∀ i, 90560 ≤ i → i < 90624 → goodGap i=true := batchCheck_ok _ 90560 64 (by decide +kernel)
theorem PredecessorsAt90624 : ∀ i, 90624 ≤ i → i < 90688 → goodGap i=true := batchCheck_ok _ 90624 64 (by decide +kernel)
theorem PredecessorsAt90688 : ∀ i, 90688 ≤ i → i < 90752 → goodGap i=true := batchCheck_ok _ 90688 64 (by decide +kernel)
theorem PredecessorsAt90752 : ∀ i, 90752 ≤ i → i < 90816 → goodGap i=true := batchCheck_ok _ 90752 64 (by decide +kernel)
theorem PredecessorsAt90816 : ∀ i, 90816 ≤ i → i < 90880 → goodGap i=true := batchCheck_ok _ 90816 64 (by decide +kernel)
theorem PredecessorsAt90880 : ∀ i, 90880 ≤ i → i < 90944 → goodGap i=true := batchCheck_ok _ 90880 64 (by decide +kernel)
theorem PredecessorsAt90944 : ∀ i, 90944 ≤ i → i < 91008 → goodGap i=true := batchCheck_ok _ 90944 64 (by decide +kernel)
theorem PredecessorsAt91008 : ∀ i, 91008 ≤ i → i < 91072 → goodGap i=true := batchCheck_ok _ 91008 64 (by decide +kernel)
theorem PredecessorsAt91072 : ∀ i, 91072 ≤ i → i < 91136 → goodGap i=true := batchCheck_ok _ 91072 64 (by decide +kernel)
theorem PredecessorsAt91136 : ∀ i, 91136 ≤ i → i < 91200 → goodGap i=true := batchCheck_ok _ 91136 64 (by decide +kernel)
theorem PredecessorsAt91200 : ∀ i, 91200 ≤ i → i < 91264 → goodGap i=true := batchCheck_ok _ 91200 64 (by decide +kernel)
theorem PredecessorsAt91264 : ∀ i, 91264 ≤ i → i < 91328 → goodGap i=true := batchCheck_ok _ 91264 64 (by decide +kernel)
theorem PredecessorsAt91328 : ∀ i, 91328 ≤ i → i < 91392 → goodGap i=true := batchCheck_ok _ 91328 64 (by decide +kernel)
theorem PredecessorsAt91392 : ∀ i, 91392 ≤ i → i < 91456 → goodGap i=true := batchCheck_ok _ 91392 64 (by decide +kernel)
theorem PredecessorsAt91456 : ∀ i, 91456 ≤ i → i < 91520 → goodGap i=true := batchCheck_ok _ 91456 64 (by decide +kernel)
theorem PredecessorsAt91520 : ∀ i, 91520 ≤ i → i < 91584 → goodGap i=true := batchCheck_ok _ 91520 64 (by decide +kernel)
theorem PredecessorsAt91584 : ∀ i, 91584 ≤ i → i < 91648 → goodGap i=true := batchCheck_ok _ 91584 64 (by decide +kernel)
theorem PredecessorsAt91648 : ∀ i, 91648 ≤ i → i < 91712 → goodGap i=true := batchCheck_ok _ 91648 64 (by decide +kernel)
theorem PredecessorsAt91712 : ∀ i, 91712 ≤ i → i < 91776 → goodGap i=true := batchCheck_ok _ 91712 64 (by decide +kernel)
theorem PredecessorsAt91776 : ∀ i, 91776 ≤ i → i < 91840 → goodGap i=true := batchCheck_ok _ 91776 64 (by decide +kernel)
theorem PredecessorsAt91840 : ∀ i, 91840 ≤ i → i < 91904 → goodGap i=true := batchCheck_ok _ 91840 64 (by decide +kernel)
theorem PredecessorsAt91904 : ∀ i, 91904 ≤ i → i < 91968 → goodGap i=true := batchCheck_ok _ 91904 64 (by decide +kernel)
theorem PredecessorsAt91968 : ∀ i, 91968 ≤ i → i < 92032 → goodGap i=true := batchCheck_ok _ 91968 64 (by decide +kernel)
theorem PredecessorsAt92032 : ∀ i, 92032 ≤ i → i < 92096 → goodGap i=true := batchCheck_ok _ 92032 64 (by decide +kernel)
theorem PredecessorsAt92096 : ∀ i, 92096 ≤ i → i < 92160 → goodGap i=true := batchCheck_ok _ 92096 64 (by decide +kernel)
theorem PredecessorsAt90112To90240 : ∀ i, 90112 ≤ i → i < 90240 → goodGap i=true := check_join PredecessorsAt90112 PredecessorsAt90176
theorem PredecessorsAt90240To90368 : ∀ i, 90240 ≤ i → i < 90368 → goodGap i=true := check_join PredecessorsAt90240 PredecessorsAt90304
theorem PredecessorsAt90112To90368 : ∀ i, 90112 ≤ i → i < 90368 → goodGap i=true := check_join PredecessorsAt90112To90240 PredecessorsAt90240To90368
theorem PredecessorsAt90368To90496 : ∀ i, 90368 ≤ i → i < 90496 → goodGap i=true := check_join PredecessorsAt90368 PredecessorsAt90432
theorem PredecessorsAt90496To90624 : ∀ i, 90496 ≤ i → i < 90624 → goodGap i=true := check_join PredecessorsAt90496 PredecessorsAt90560
theorem PredecessorsAt90368To90624 : ∀ i, 90368 ≤ i → i < 90624 → goodGap i=true := check_join PredecessorsAt90368To90496 PredecessorsAt90496To90624
theorem PredecessorsAt90112To90624 : ∀ i, 90112 ≤ i → i < 90624 → goodGap i=true := check_join PredecessorsAt90112To90368 PredecessorsAt90368To90624
theorem PredecessorsAt90624To90752 : ∀ i, 90624 ≤ i → i < 90752 → goodGap i=true := check_join PredecessorsAt90624 PredecessorsAt90688
theorem PredecessorsAt90752To90880 : ∀ i, 90752 ≤ i → i < 90880 → goodGap i=true := check_join PredecessorsAt90752 PredecessorsAt90816
theorem PredecessorsAt90624To90880 : ∀ i, 90624 ≤ i → i < 90880 → goodGap i=true := check_join PredecessorsAt90624To90752 PredecessorsAt90752To90880
theorem PredecessorsAt90880To91008 : ∀ i, 90880 ≤ i → i < 91008 → goodGap i=true := check_join PredecessorsAt90880 PredecessorsAt90944
theorem PredecessorsAt91008To91136 : ∀ i, 91008 ≤ i → i < 91136 → goodGap i=true := check_join PredecessorsAt91008 PredecessorsAt91072
theorem PredecessorsAt90880To91136 : ∀ i, 90880 ≤ i → i < 91136 → goodGap i=true := check_join PredecessorsAt90880To91008 PredecessorsAt91008To91136
theorem PredecessorsAt90624To91136 : ∀ i, 90624 ≤ i → i < 91136 → goodGap i=true := check_join PredecessorsAt90624To90880 PredecessorsAt90880To91136
theorem PredecessorsAt90112To91136 : ∀ i, 90112 ≤ i → i < 91136 → goodGap i=true := check_join PredecessorsAt90112To90624 PredecessorsAt90624To91136
theorem PredecessorsAt91136To91264 : ∀ i, 91136 ≤ i → i < 91264 → goodGap i=true := check_join PredecessorsAt91136 PredecessorsAt91200
theorem PredecessorsAt91264To91392 : ∀ i, 91264 ≤ i → i < 91392 → goodGap i=true := check_join PredecessorsAt91264 PredecessorsAt91328
theorem PredecessorsAt91136To91392 : ∀ i, 91136 ≤ i → i < 91392 → goodGap i=true := check_join PredecessorsAt91136To91264 PredecessorsAt91264To91392
theorem PredecessorsAt91392To91520 : ∀ i, 91392 ≤ i → i < 91520 → goodGap i=true := check_join PredecessorsAt91392 PredecessorsAt91456
theorem PredecessorsAt91520To91648 : ∀ i, 91520 ≤ i → i < 91648 → goodGap i=true := check_join PredecessorsAt91520 PredecessorsAt91584
theorem PredecessorsAt91392To91648 : ∀ i, 91392 ≤ i → i < 91648 → goodGap i=true := check_join PredecessorsAt91392To91520 PredecessorsAt91520To91648
theorem PredecessorsAt91136To91648 : ∀ i, 91136 ≤ i → i < 91648 → goodGap i=true := check_join PredecessorsAt91136To91392 PredecessorsAt91392To91648
theorem PredecessorsAt91648To91776 : ∀ i, 91648 ≤ i → i < 91776 → goodGap i=true := check_join PredecessorsAt91648 PredecessorsAt91712
theorem PredecessorsAt91776To91904 : ∀ i, 91776 ≤ i → i < 91904 → goodGap i=true := check_join PredecessorsAt91776 PredecessorsAt91840
theorem PredecessorsAt91648To91904 : ∀ i, 91648 ≤ i → i < 91904 → goodGap i=true := check_join PredecessorsAt91648To91776 PredecessorsAt91776To91904
theorem PredecessorsAt91904To92032 : ∀ i, 91904 ≤ i → i < 92032 → goodGap i=true := check_join PredecessorsAt91904 PredecessorsAt91968
theorem PredecessorsAt92032To92160 : ∀ i, 92032 ≤ i → i < 92160 → goodGap i=true := check_join PredecessorsAt92032 PredecessorsAt92096
theorem PredecessorsAt91904To92160 : ∀ i, 91904 ≤ i → i < 92160 → goodGap i=true := check_join PredecessorsAt91904To92032 PredecessorsAt92032To92160
theorem PredecessorsAt91648To92160 : ∀ i, 91648 ≤ i → i < 92160 → goodGap i=true := check_join PredecessorsAt91648To91904 PredecessorsAt91904To92160
theorem PredecessorsAt91136To92160 : ∀ i, 91136 ≤ i → i < 92160 → goodGap i=true := check_join PredecessorsAt91136To91648 PredecessorsAt91648To92160
theorem PredecessorsAt90112To92160 : ∀ i, 90112 ≤ i → i < 92160 → goodGap i=true := check_join PredecessorsAt90112To91136 PredecessorsAt91136To92160
end FiroozCount.BaseLookups15
