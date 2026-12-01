import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt362496 : ∀ i, 362496 ≤ i → i < 362560 → goodGap i=true := batchCheck_ok _ 362496 64 (by decide +kernel)
theorem PredecessorsAt362560 : ∀ i, 362560 ≤ i → i < 362624 → goodGap i=true := batchCheck_ok _ 362560 64 (by decide +kernel)
theorem PredecessorsAt362624 : ∀ i, 362624 ≤ i → i < 362688 → goodGap i=true := batchCheck_ok _ 362624 64 (by decide +kernel)
theorem PredecessorsAt362688 : ∀ i, 362688 ≤ i → i < 362752 → goodGap i=true := batchCheck_ok _ 362688 64 (by decide +kernel)
theorem PredecessorsAt362752 : ∀ i, 362752 ≤ i → i < 362816 → goodGap i=true := batchCheck_ok _ 362752 64 (by decide +kernel)
theorem PredecessorsAt362816 : ∀ i, 362816 ≤ i → i < 362880 → goodGap i=true := batchCheck_ok _ 362816 64 (by decide +kernel)
theorem PredecessorsAt362880 : ∀ i, 362880 ≤ i → i < 362944 → goodGap i=true := batchCheck_ok _ 362880 64 (by decide +kernel)
theorem PredecessorsAt362944 : ∀ i, 362944 ≤ i → i < 363008 → goodGap i=true := batchCheck_ok _ 362944 64 (by decide +kernel)
theorem PredecessorsAt363008 : ∀ i, 363008 ≤ i → i < 363072 → goodGap i=true := batchCheck_ok _ 363008 64 (by decide +kernel)
theorem PredecessorsAt363072 : ∀ i, 363072 ≤ i → i < 363136 → goodGap i=true := batchCheck_ok _ 363072 64 (by decide +kernel)
theorem PredecessorsAt363136 : ∀ i, 363136 ≤ i → i < 363200 → goodGap i=true := batchCheck_ok _ 363136 64 (by decide +kernel)
theorem PredecessorsAt363200 : ∀ i, 363200 ≤ i → i < 363264 → goodGap i=true := batchCheck_ok _ 363200 64 (by decide +kernel)
theorem PredecessorsAt363264 : ∀ i, 363264 ≤ i → i < 363328 → goodGap i=true := batchCheck_ok _ 363264 64 (by decide +kernel)
theorem PredecessorsAt363328 : ∀ i, 363328 ≤ i → i < 363392 → goodGap i=true := batchCheck_ok _ 363328 64 (by decide +kernel)
theorem PredecessorsAt363392 : ∀ i, 363392 ≤ i → i < 363456 → goodGap i=true := batchCheck_ok _ 363392 64 (by decide +kernel)
theorem PredecessorsAt363456 : ∀ i, 363456 ≤ i → i < 363520 → goodGap i=true := batchCheck_ok _ 363456 64 (by decide +kernel)
theorem PredecessorsAt363520 : ∀ i, 363520 ≤ i → i < 363584 → goodGap i=true := batchCheck_ok _ 363520 64 (by decide +kernel)
theorem PredecessorsAt363584 : ∀ i, 363584 ≤ i → i < 363648 → goodGap i=true := batchCheck_ok _ 363584 64 (by decide +kernel)
theorem PredecessorsAt363648 : ∀ i, 363648 ≤ i → i < 363712 → goodGap i=true := batchCheck_ok _ 363648 64 (by decide +kernel)
theorem PredecessorsAt363712 : ∀ i, 363712 ≤ i → i < 363776 → goodGap i=true := batchCheck_ok _ 363712 64 (by decide +kernel)
theorem PredecessorsAt363776 : ∀ i, 363776 ≤ i → i < 363840 → goodGap i=true := batchCheck_ok _ 363776 64 (by decide +kernel)
theorem PredecessorsAt363840 : ∀ i, 363840 ≤ i → i < 363904 → goodGap i=true := batchCheck_ok _ 363840 64 (by decide +kernel)
theorem PredecessorsAt363904 : ∀ i, 363904 ≤ i → i < 363968 → goodGap i=true := batchCheck_ok _ 363904 64 (by decide +kernel)
theorem PredecessorsAt363968 : ∀ i, 363968 ≤ i → i < 364032 → goodGap i=true := batchCheck_ok _ 363968 64 (by decide +kernel)
theorem PredecessorsAt364032 : ∀ i, 364032 ≤ i → i < 364096 → goodGap i=true := batchCheck_ok _ 364032 64 (by decide +kernel)
theorem PredecessorsAt364096 : ∀ i, 364096 ≤ i → i < 364160 → goodGap i=true := batchCheck_ok _ 364096 64 (by decide +kernel)
theorem PredecessorsAt364160 : ∀ i, 364160 ≤ i → i < 364224 → goodGap i=true := batchCheck_ok _ 364160 64 (by decide +kernel)
theorem PredecessorsAt364224 : ∀ i, 364224 ≤ i → i < 364288 → goodGap i=true := batchCheck_ok _ 364224 64 (by decide +kernel)
theorem PredecessorsAt364288 : ∀ i, 364288 ≤ i → i < 364352 → goodGap i=true := batchCheck_ok _ 364288 64 (by decide +kernel)
theorem PredecessorsAt364352 : ∀ i, 364352 ≤ i → i < 364416 → goodGap i=true := batchCheck_ok _ 364352 64 (by decide +kernel)
theorem PredecessorsAt364416 : ∀ i, 364416 ≤ i → i < 364480 → goodGap i=true := batchCheck_ok _ 364416 64 (by decide +kernel)
theorem PredecessorsAt364480 : ∀ i, 364480 ≤ i → i < 364544 → goodGap i=true := batchCheck_ok _ 364480 64 (by decide +kernel)
theorem PredecessorsAt362496To362624 : ∀ i, 362496 ≤ i → i < 362624 → goodGap i=true := check_join PredecessorsAt362496 PredecessorsAt362560
theorem PredecessorsAt362624To362752 : ∀ i, 362624 ≤ i → i < 362752 → goodGap i=true := check_join PredecessorsAt362624 PredecessorsAt362688
theorem PredecessorsAt362496To362752 : ∀ i, 362496 ≤ i → i < 362752 → goodGap i=true := check_join PredecessorsAt362496To362624 PredecessorsAt362624To362752
theorem PredecessorsAt362752To362880 : ∀ i, 362752 ≤ i → i < 362880 → goodGap i=true := check_join PredecessorsAt362752 PredecessorsAt362816
theorem PredecessorsAt362880To363008 : ∀ i, 362880 ≤ i → i < 363008 → goodGap i=true := check_join PredecessorsAt362880 PredecessorsAt362944
theorem PredecessorsAt362752To363008 : ∀ i, 362752 ≤ i → i < 363008 → goodGap i=true := check_join PredecessorsAt362752To362880 PredecessorsAt362880To363008
theorem PredecessorsAt362496To363008 : ∀ i, 362496 ≤ i → i < 363008 → goodGap i=true := check_join PredecessorsAt362496To362752 PredecessorsAt362752To363008
theorem PredecessorsAt363008To363136 : ∀ i, 363008 ≤ i → i < 363136 → goodGap i=true := check_join PredecessorsAt363008 PredecessorsAt363072
theorem PredecessorsAt363136To363264 : ∀ i, 363136 ≤ i → i < 363264 → goodGap i=true := check_join PredecessorsAt363136 PredecessorsAt363200
theorem PredecessorsAt363008To363264 : ∀ i, 363008 ≤ i → i < 363264 → goodGap i=true := check_join PredecessorsAt363008To363136 PredecessorsAt363136To363264
theorem PredecessorsAt363264To363392 : ∀ i, 363264 ≤ i → i < 363392 → goodGap i=true := check_join PredecessorsAt363264 PredecessorsAt363328
theorem PredecessorsAt363392To363520 : ∀ i, 363392 ≤ i → i < 363520 → goodGap i=true := check_join PredecessorsAt363392 PredecessorsAt363456
theorem PredecessorsAt363264To363520 : ∀ i, 363264 ≤ i → i < 363520 → goodGap i=true := check_join PredecessorsAt363264To363392 PredecessorsAt363392To363520
theorem PredecessorsAt363008To363520 : ∀ i, 363008 ≤ i → i < 363520 → goodGap i=true := check_join PredecessorsAt363008To363264 PredecessorsAt363264To363520
theorem PredecessorsAt362496To363520 : ∀ i, 362496 ≤ i → i < 363520 → goodGap i=true := check_join PredecessorsAt362496To363008 PredecessorsAt363008To363520
theorem PredecessorsAt363520To363648 : ∀ i, 363520 ≤ i → i < 363648 → goodGap i=true := check_join PredecessorsAt363520 PredecessorsAt363584
theorem PredecessorsAt363648To363776 : ∀ i, 363648 ≤ i → i < 363776 → goodGap i=true := check_join PredecessorsAt363648 PredecessorsAt363712
theorem PredecessorsAt363520To363776 : ∀ i, 363520 ≤ i → i < 363776 → goodGap i=true := check_join PredecessorsAt363520To363648 PredecessorsAt363648To363776
theorem PredecessorsAt363776To363904 : ∀ i, 363776 ≤ i → i < 363904 → goodGap i=true := check_join PredecessorsAt363776 PredecessorsAt363840
theorem PredecessorsAt363904To364032 : ∀ i, 363904 ≤ i → i < 364032 → goodGap i=true := check_join PredecessorsAt363904 PredecessorsAt363968
theorem PredecessorsAt363776To364032 : ∀ i, 363776 ≤ i → i < 364032 → goodGap i=true := check_join PredecessorsAt363776To363904 PredecessorsAt363904To364032
theorem PredecessorsAt363520To364032 : ∀ i, 363520 ≤ i → i < 364032 → goodGap i=true := check_join PredecessorsAt363520To363776 PredecessorsAt363776To364032
theorem PredecessorsAt364032To364160 : ∀ i, 364032 ≤ i → i < 364160 → goodGap i=true := check_join PredecessorsAt364032 PredecessorsAt364096
theorem PredecessorsAt364160To364288 : ∀ i, 364160 ≤ i → i < 364288 → goodGap i=true := check_join PredecessorsAt364160 PredecessorsAt364224
theorem PredecessorsAt364032To364288 : ∀ i, 364032 ≤ i → i < 364288 → goodGap i=true := check_join PredecessorsAt364032To364160 PredecessorsAt364160To364288
theorem PredecessorsAt364288To364416 : ∀ i, 364288 ≤ i → i < 364416 → goodGap i=true := check_join PredecessorsAt364288 PredecessorsAt364352
theorem PredecessorsAt364416To364544 : ∀ i, 364416 ≤ i → i < 364544 → goodGap i=true := check_join PredecessorsAt364416 PredecessorsAt364480
theorem PredecessorsAt364288To364544 : ∀ i, 364288 ≤ i → i < 364544 → goodGap i=true := check_join PredecessorsAt364288To364416 PredecessorsAt364416To364544
theorem PredecessorsAt364032To364544 : ∀ i, 364032 ≤ i → i < 364544 → goodGap i=true := check_join PredecessorsAt364032To364288 PredecessorsAt364288To364544
theorem PredecessorsAt363520To364544 : ∀ i, 363520 ≤ i → i < 364544 → goodGap i=true := check_join PredecessorsAt363520To364032 PredecessorsAt364032To364544
theorem PredecessorsAt362496To364544 : ∀ i, 362496 ≤ i → i < 364544 → goodGap i=true := check_join PredecessorsAt362496To363520 PredecessorsAt363520To364544
end FiroozCount.BaseLookups15
