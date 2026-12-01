import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt210944 : ∀ i, 210944 ≤ i → i < 211008 → goodGap i=true := batchCheck_ok _ 210944 64 (by decide +kernel)
theorem PredecessorsAt211008 : ∀ i, 211008 ≤ i → i < 211072 → goodGap i=true := batchCheck_ok _ 211008 64 (by decide +kernel)
theorem PredecessorsAt211072 : ∀ i, 211072 ≤ i → i < 211136 → goodGap i=true := batchCheck_ok _ 211072 64 (by decide +kernel)
theorem PredecessorsAt211136 : ∀ i, 211136 ≤ i → i < 211200 → goodGap i=true := batchCheck_ok _ 211136 64 (by decide +kernel)
theorem PredecessorsAt211200 : ∀ i, 211200 ≤ i → i < 211264 → goodGap i=true := batchCheck_ok _ 211200 64 (by decide +kernel)
theorem PredecessorsAt211264 : ∀ i, 211264 ≤ i → i < 211328 → goodGap i=true := batchCheck_ok _ 211264 64 (by decide +kernel)
theorem PredecessorsAt211328 : ∀ i, 211328 ≤ i → i < 211392 → goodGap i=true := batchCheck_ok _ 211328 64 (by decide +kernel)
theorem PredecessorsAt211392 : ∀ i, 211392 ≤ i → i < 211456 → goodGap i=true := batchCheck_ok _ 211392 64 (by decide +kernel)
theorem PredecessorsAt211456 : ∀ i, 211456 ≤ i → i < 211520 → goodGap i=true := batchCheck_ok _ 211456 64 (by decide +kernel)
theorem PredecessorsAt211520 : ∀ i, 211520 ≤ i → i < 211584 → goodGap i=true := batchCheck_ok _ 211520 64 (by decide +kernel)
theorem PredecessorsAt211584 : ∀ i, 211584 ≤ i → i < 211648 → goodGap i=true := batchCheck_ok _ 211584 64 (by decide +kernel)
theorem PredecessorsAt211648 : ∀ i, 211648 ≤ i → i < 211712 → goodGap i=true := batchCheck_ok _ 211648 64 (by decide +kernel)
theorem PredecessorsAt211712 : ∀ i, 211712 ≤ i → i < 211776 → goodGap i=true := batchCheck_ok _ 211712 64 (by decide +kernel)
theorem PredecessorsAt211776 : ∀ i, 211776 ≤ i → i < 211840 → goodGap i=true := batchCheck_ok _ 211776 64 (by decide +kernel)
theorem PredecessorsAt211840 : ∀ i, 211840 ≤ i → i < 211904 → goodGap i=true := batchCheck_ok _ 211840 64 (by decide +kernel)
theorem PredecessorsAt211904 : ∀ i, 211904 ≤ i → i < 211968 → goodGap i=true := batchCheck_ok _ 211904 64 (by decide +kernel)
theorem PredecessorsAt211968 : ∀ i, 211968 ≤ i → i < 212032 → goodGap i=true := batchCheck_ok _ 211968 64 (by decide +kernel)
theorem PredecessorsAt212032 : ∀ i, 212032 ≤ i → i < 212096 → goodGap i=true := batchCheck_ok _ 212032 64 (by decide +kernel)
theorem PredecessorsAt212096 : ∀ i, 212096 ≤ i → i < 212160 → goodGap i=true := batchCheck_ok _ 212096 64 (by decide +kernel)
theorem PredecessorsAt212160 : ∀ i, 212160 ≤ i → i < 212224 → goodGap i=true := batchCheck_ok _ 212160 64 (by decide +kernel)
theorem PredecessorsAt212224 : ∀ i, 212224 ≤ i → i < 212288 → goodGap i=true := batchCheck_ok _ 212224 64 (by decide +kernel)
theorem PredecessorsAt212288 : ∀ i, 212288 ≤ i → i < 212352 → goodGap i=true := batchCheck_ok _ 212288 64 (by decide +kernel)
theorem PredecessorsAt212352 : ∀ i, 212352 ≤ i → i < 212416 → goodGap i=true := batchCheck_ok _ 212352 64 (by decide +kernel)
theorem PredecessorsAt212416 : ∀ i, 212416 ≤ i → i < 212480 → goodGap i=true := batchCheck_ok _ 212416 64 (by decide +kernel)
theorem PredecessorsAt212480 : ∀ i, 212480 ≤ i → i < 212544 → goodGap i=true := batchCheck_ok _ 212480 64 (by decide +kernel)
theorem PredecessorsAt212544 : ∀ i, 212544 ≤ i → i < 212608 → goodGap i=true := batchCheck_ok _ 212544 64 (by decide +kernel)
theorem PredecessorsAt212608 : ∀ i, 212608 ≤ i → i < 212672 → goodGap i=true := batchCheck_ok _ 212608 64 (by decide +kernel)
theorem PredecessorsAt212672 : ∀ i, 212672 ≤ i → i < 212736 → goodGap i=true := batchCheck_ok _ 212672 64 (by decide +kernel)
theorem PredecessorsAt212736 : ∀ i, 212736 ≤ i → i < 212800 → goodGap i=true := batchCheck_ok _ 212736 64 (by decide +kernel)
theorem PredecessorsAt212800 : ∀ i, 212800 ≤ i → i < 212864 → goodGap i=true := batchCheck_ok _ 212800 64 (by decide +kernel)
theorem PredecessorsAt212864 : ∀ i, 212864 ≤ i → i < 212928 → goodGap i=true := batchCheck_ok _ 212864 64 (by decide +kernel)
theorem PredecessorsAt212928 : ∀ i, 212928 ≤ i → i < 212992 → goodGap i=true := batchCheck_ok _ 212928 64 (by decide +kernel)
theorem PredecessorsAt210944To211072 : ∀ i, 210944 ≤ i → i < 211072 → goodGap i=true := check_join PredecessorsAt210944 PredecessorsAt211008
theorem PredecessorsAt211072To211200 : ∀ i, 211072 ≤ i → i < 211200 → goodGap i=true := check_join PredecessorsAt211072 PredecessorsAt211136
theorem PredecessorsAt210944To211200 : ∀ i, 210944 ≤ i → i < 211200 → goodGap i=true := check_join PredecessorsAt210944To211072 PredecessorsAt211072To211200
theorem PredecessorsAt211200To211328 : ∀ i, 211200 ≤ i → i < 211328 → goodGap i=true := check_join PredecessorsAt211200 PredecessorsAt211264
theorem PredecessorsAt211328To211456 : ∀ i, 211328 ≤ i → i < 211456 → goodGap i=true := check_join PredecessorsAt211328 PredecessorsAt211392
theorem PredecessorsAt211200To211456 : ∀ i, 211200 ≤ i → i < 211456 → goodGap i=true := check_join PredecessorsAt211200To211328 PredecessorsAt211328To211456
theorem PredecessorsAt210944To211456 : ∀ i, 210944 ≤ i → i < 211456 → goodGap i=true := check_join PredecessorsAt210944To211200 PredecessorsAt211200To211456
theorem PredecessorsAt211456To211584 : ∀ i, 211456 ≤ i → i < 211584 → goodGap i=true := check_join PredecessorsAt211456 PredecessorsAt211520
theorem PredecessorsAt211584To211712 : ∀ i, 211584 ≤ i → i < 211712 → goodGap i=true := check_join PredecessorsAt211584 PredecessorsAt211648
theorem PredecessorsAt211456To211712 : ∀ i, 211456 ≤ i → i < 211712 → goodGap i=true := check_join PredecessorsAt211456To211584 PredecessorsAt211584To211712
theorem PredecessorsAt211712To211840 : ∀ i, 211712 ≤ i → i < 211840 → goodGap i=true := check_join PredecessorsAt211712 PredecessorsAt211776
theorem PredecessorsAt211840To211968 : ∀ i, 211840 ≤ i → i < 211968 → goodGap i=true := check_join PredecessorsAt211840 PredecessorsAt211904
theorem PredecessorsAt211712To211968 : ∀ i, 211712 ≤ i → i < 211968 → goodGap i=true := check_join PredecessorsAt211712To211840 PredecessorsAt211840To211968
theorem PredecessorsAt211456To211968 : ∀ i, 211456 ≤ i → i < 211968 → goodGap i=true := check_join PredecessorsAt211456To211712 PredecessorsAt211712To211968
theorem PredecessorsAt210944To211968 : ∀ i, 210944 ≤ i → i < 211968 → goodGap i=true := check_join PredecessorsAt210944To211456 PredecessorsAt211456To211968
theorem PredecessorsAt211968To212096 : ∀ i, 211968 ≤ i → i < 212096 → goodGap i=true := check_join PredecessorsAt211968 PredecessorsAt212032
theorem PredecessorsAt212096To212224 : ∀ i, 212096 ≤ i → i < 212224 → goodGap i=true := check_join PredecessorsAt212096 PredecessorsAt212160
theorem PredecessorsAt211968To212224 : ∀ i, 211968 ≤ i → i < 212224 → goodGap i=true := check_join PredecessorsAt211968To212096 PredecessorsAt212096To212224
theorem PredecessorsAt212224To212352 : ∀ i, 212224 ≤ i → i < 212352 → goodGap i=true := check_join PredecessorsAt212224 PredecessorsAt212288
theorem PredecessorsAt212352To212480 : ∀ i, 212352 ≤ i → i < 212480 → goodGap i=true := check_join PredecessorsAt212352 PredecessorsAt212416
theorem PredecessorsAt212224To212480 : ∀ i, 212224 ≤ i → i < 212480 → goodGap i=true := check_join PredecessorsAt212224To212352 PredecessorsAt212352To212480
theorem PredecessorsAt211968To212480 : ∀ i, 211968 ≤ i → i < 212480 → goodGap i=true := check_join PredecessorsAt211968To212224 PredecessorsAt212224To212480
theorem PredecessorsAt212480To212608 : ∀ i, 212480 ≤ i → i < 212608 → goodGap i=true := check_join PredecessorsAt212480 PredecessorsAt212544
theorem PredecessorsAt212608To212736 : ∀ i, 212608 ≤ i → i < 212736 → goodGap i=true := check_join PredecessorsAt212608 PredecessorsAt212672
theorem PredecessorsAt212480To212736 : ∀ i, 212480 ≤ i → i < 212736 → goodGap i=true := check_join PredecessorsAt212480To212608 PredecessorsAt212608To212736
theorem PredecessorsAt212736To212864 : ∀ i, 212736 ≤ i → i < 212864 → goodGap i=true := check_join PredecessorsAt212736 PredecessorsAt212800
theorem PredecessorsAt212864To212992 : ∀ i, 212864 ≤ i → i < 212992 → goodGap i=true := check_join PredecessorsAt212864 PredecessorsAt212928
theorem PredecessorsAt212736To212992 : ∀ i, 212736 ≤ i → i < 212992 → goodGap i=true := check_join PredecessorsAt212736To212864 PredecessorsAt212864To212992
theorem PredecessorsAt212480To212992 : ∀ i, 212480 ≤ i → i < 212992 → goodGap i=true := check_join PredecessorsAt212480To212736 PredecessorsAt212736To212992
theorem PredecessorsAt211968To212992 : ∀ i, 211968 ≤ i → i < 212992 → goodGap i=true := check_join PredecessorsAt211968To212480 PredecessorsAt212480To212992
theorem PredecessorsAt210944To212992 : ∀ i, 210944 ≤ i → i < 212992 → goodGap i=true := check_join PredecessorsAt210944To211968 PredecessorsAt211968To212992
end FiroozCount.BaseLookups15
