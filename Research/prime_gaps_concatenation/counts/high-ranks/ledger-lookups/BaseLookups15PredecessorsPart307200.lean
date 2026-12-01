import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt307200 : ∀ i, 307200 ≤ i → i < 307264 → goodGap i=true := batchCheck_ok _ 307200 64 (by decide +kernel)
theorem PredecessorsAt307264 : ∀ i, 307264 ≤ i → i < 307328 → goodGap i=true := batchCheck_ok _ 307264 64 (by decide +kernel)
theorem PredecessorsAt307328 : ∀ i, 307328 ≤ i → i < 307392 → goodGap i=true := batchCheck_ok _ 307328 64 (by decide +kernel)
theorem PredecessorsAt307392 : ∀ i, 307392 ≤ i → i < 307456 → goodGap i=true := batchCheck_ok _ 307392 64 (by decide +kernel)
theorem PredecessorsAt307456 : ∀ i, 307456 ≤ i → i < 307520 → goodGap i=true := batchCheck_ok _ 307456 64 (by decide +kernel)
theorem PredecessorsAt307520 : ∀ i, 307520 ≤ i → i < 307584 → goodGap i=true := batchCheck_ok _ 307520 64 (by decide +kernel)
theorem PredecessorsAt307584 : ∀ i, 307584 ≤ i → i < 307648 → goodGap i=true := batchCheck_ok _ 307584 64 (by decide +kernel)
theorem PredecessorsAt307648 : ∀ i, 307648 ≤ i → i < 307712 → goodGap i=true := batchCheck_ok _ 307648 64 (by decide +kernel)
theorem PredecessorsAt307712 : ∀ i, 307712 ≤ i → i < 307776 → goodGap i=true := batchCheck_ok _ 307712 64 (by decide +kernel)
theorem PredecessorsAt307776 : ∀ i, 307776 ≤ i → i < 307840 → goodGap i=true := batchCheck_ok _ 307776 64 (by decide +kernel)
theorem PredecessorsAt307840 : ∀ i, 307840 ≤ i → i < 307904 → goodGap i=true := batchCheck_ok _ 307840 64 (by decide +kernel)
theorem PredecessorsAt307904 : ∀ i, 307904 ≤ i → i < 307968 → goodGap i=true := batchCheck_ok _ 307904 64 (by decide +kernel)
theorem PredecessorsAt307968 : ∀ i, 307968 ≤ i → i < 308032 → goodGap i=true := batchCheck_ok _ 307968 64 (by decide +kernel)
theorem PredecessorsAt308032 : ∀ i, 308032 ≤ i → i < 308096 → goodGap i=true := batchCheck_ok _ 308032 64 (by decide +kernel)
theorem PredecessorsAt308096 : ∀ i, 308096 ≤ i → i < 308160 → goodGap i=true := batchCheck_ok _ 308096 64 (by decide +kernel)
theorem PredecessorsAt308160 : ∀ i, 308160 ≤ i → i < 308224 → goodGap i=true := batchCheck_ok _ 308160 64 (by decide +kernel)
theorem PredecessorsAt308224 : ∀ i, 308224 ≤ i → i < 308288 → goodGap i=true := batchCheck_ok _ 308224 64 (by decide +kernel)
theorem PredecessorsAt308288 : ∀ i, 308288 ≤ i → i < 308352 → goodGap i=true := batchCheck_ok _ 308288 64 (by decide +kernel)
theorem PredecessorsAt308352 : ∀ i, 308352 ≤ i → i < 308416 → goodGap i=true := batchCheck_ok _ 308352 64 (by decide +kernel)
theorem PredecessorsAt308416 : ∀ i, 308416 ≤ i → i < 308480 → goodGap i=true := batchCheck_ok _ 308416 64 (by decide +kernel)
theorem PredecessorsAt308480 : ∀ i, 308480 ≤ i → i < 308544 → goodGap i=true := batchCheck_ok _ 308480 64 (by decide +kernel)
theorem PredecessorsAt308544 : ∀ i, 308544 ≤ i → i < 308608 → goodGap i=true := batchCheck_ok _ 308544 64 (by decide +kernel)
theorem PredecessorsAt308608 : ∀ i, 308608 ≤ i → i < 308672 → goodGap i=true := batchCheck_ok _ 308608 64 (by decide +kernel)
theorem PredecessorsAt308672 : ∀ i, 308672 ≤ i → i < 308736 → goodGap i=true := batchCheck_ok _ 308672 64 (by decide +kernel)
theorem PredecessorsAt308736 : ∀ i, 308736 ≤ i → i < 308800 → goodGap i=true := batchCheck_ok _ 308736 64 (by decide +kernel)
theorem PredecessorsAt308800 : ∀ i, 308800 ≤ i → i < 308864 → goodGap i=true := batchCheck_ok _ 308800 64 (by decide +kernel)
theorem PredecessorsAt308864 : ∀ i, 308864 ≤ i → i < 308928 → goodGap i=true := batchCheck_ok _ 308864 64 (by decide +kernel)
theorem PredecessorsAt308928 : ∀ i, 308928 ≤ i → i < 308992 → goodGap i=true := batchCheck_ok _ 308928 64 (by decide +kernel)
theorem PredecessorsAt308992 : ∀ i, 308992 ≤ i → i < 309056 → goodGap i=true := batchCheck_ok _ 308992 64 (by decide +kernel)
theorem PredecessorsAt309056 : ∀ i, 309056 ≤ i → i < 309120 → goodGap i=true := batchCheck_ok _ 309056 64 (by decide +kernel)
theorem PredecessorsAt309120 : ∀ i, 309120 ≤ i → i < 309184 → goodGap i=true := batchCheck_ok _ 309120 64 (by decide +kernel)
theorem PredecessorsAt309184 : ∀ i, 309184 ≤ i → i < 309248 → goodGap i=true := batchCheck_ok _ 309184 64 (by decide +kernel)
theorem PredecessorsAt307200To307328 : ∀ i, 307200 ≤ i → i < 307328 → goodGap i=true := check_join PredecessorsAt307200 PredecessorsAt307264
theorem PredecessorsAt307328To307456 : ∀ i, 307328 ≤ i → i < 307456 → goodGap i=true := check_join PredecessorsAt307328 PredecessorsAt307392
theorem PredecessorsAt307200To307456 : ∀ i, 307200 ≤ i → i < 307456 → goodGap i=true := check_join PredecessorsAt307200To307328 PredecessorsAt307328To307456
theorem PredecessorsAt307456To307584 : ∀ i, 307456 ≤ i → i < 307584 → goodGap i=true := check_join PredecessorsAt307456 PredecessorsAt307520
theorem PredecessorsAt307584To307712 : ∀ i, 307584 ≤ i → i < 307712 → goodGap i=true := check_join PredecessorsAt307584 PredecessorsAt307648
theorem PredecessorsAt307456To307712 : ∀ i, 307456 ≤ i → i < 307712 → goodGap i=true := check_join PredecessorsAt307456To307584 PredecessorsAt307584To307712
theorem PredecessorsAt307200To307712 : ∀ i, 307200 ≤ i → i < 307712 → goodGap i=true := check_join PredecessorsAt307200To307456 PredecessorsAt307456To307712
theorem PredecessorsAt307712To307840 : ∀ i, 307712 ≤ i → i < 307840 → goodGap i=true := check_join PredecessorsAt307712 PredecessorsAt307776
theorem PredecessorsAt307840To307968 : ∀ i, 307840 ≤ i → i < 307968 → goodGap i=true := check_join PredecessorsAt307840 PredecessorsAt307904
theorem PredecessorsAt307712To307968 : ∀ i, 307712 ≤ i → i < 307968 → goodGap i=true := check_join PredecessorsAt307712To307840 PredecessorsAt307840To307968
theorem PredecessorsAt307968To308096 : ∀ i, 307968 ≤ i → i < 308096 → goodGap i=true := check_join PredecessorsAt307968 PredecessorsAt308032
theorem PredecessorsAt308096To308224 : ∀ i, 308096 ≤ i → i < 308224 → goodGap i=true := check_join PredecessorsAt308096 PredecessorsAt308160
theorem PredecessorsAt307968To308224 : ∀ i, 307968 ≤ i → i < 308224 → goodGap i=true := check_join PredecessorsAt307968To308096 PredecessorsAt308096To308224
theorem PredecessorsAt307712To308224 : ∀ i, 307712 ≤ i → i < 308224 → goodGap i=true := check_join PredecessorsAt307712To307968 PredecessorsAt307968To308224
theorem PredecessorsAt307200To308224 : ∀ i, 307200 ≤ i → i < 308224 → goodGap i=true := check_join PredecessorsAt307200To307712 PredecessorsAt307712To308224
theorem PredecessorsAt308224To308352 : ∀ i, 308224 ≤ i → i < 308352 → goodGap i=true := check_join PredecessorsAt308224 PredecessorsAt308288
theorem PredecessorsAt308352To308480 : ∀ i, 308352 ≤ i → i < 308480 → goodGap i=true := check_join PredecessorsAt308352 PredecessorsAt308416
theorem PredecessorsAt308224To308480 : ∀ i, 308224 ≤ i → i < 308480 → goodGap i=true := check_join PredecessorsAt308224To308352 PredecessorsAt308352To308480
theorem PredecessorsAt308480To308608 : ∀ i, 308480 ≤ i → i < 308608 → goodGap i=true := check_join PredecessorsAt308480 PredecessorsAt308544
theorem PredecessorsAt308608To308736 : ∀ i, 308608 ≤ i → i < 308736 → goodGap i=true := check_join PredecessorsAt308608 PredecessorsAt308672
theorem PredecessorsAt308480To308736 : ∀ i, 308480 ≤ i → i < 308736 → goodGap i=true := check_join PredecessorsAt308480To308608 PredecessorsAt308608To308736
theorem PredecessorsAt308224To308736 : ∀ i, 308224 ≤ i → i < 308736 → goodGap i=true := check_join PredecessorsAt308224To308480 PredecessorsAt308480To308736
theorem PredecessorsAt308736To308864 : ∀ i, 308736 ≤ i → i < 308864 → goodGap i=true := check_join PredecessorsAt308736 PredecessorsAt308800
theorem PredecessorsAt308864To308992 : ∀ i, 308864 ≤ i → i < 308992 → goodGap i=true := check_join PredecessorsAt308864 PredecessorsAt308928
theorem PredecessorsAt308736To308992 : ∀ i, 308736 ≤ i → i < 308992 → goodGap i=true := check_join PredecessorsAt308736To308864 PredecessorsAt308864To308992
theorem PredecessorsAt308992To309120 : ∀ i, 308992 ≤ i → i < 309120 → goodGap i=true := check_join PredecessorsAt308992 PredecessorsAt309056
theorem PredecessorsAt309120To309248 : ∀ i, 309120 ≤ i → i < 309248 → goodGap i=true := check_join PredecessorsAt309120 PredecessorsAt309184
theorem PredecessorsAt308992To309248 : ∀ i, 308992 ≤ i → i < 309248 → goodGap i=true := check_join PredecessorsAt308992To309120 PredecessorsAt309120To309248
theorem PredecessorsAt308736To309248 : ∀ i, 308736 ≤ i → i < 309248 → goodGap i=true := check_join PredecessorsAt308736To308992 PredecessorsAt308992To309248
theorem PredecessorsAt308224To309248 : ∀ i, 308224 ≤ i → i < 309248 → goodGap i=true := check_join PredecessorsAt308224To308736 PredecessorsAt308736To309248
theorem PredecessorsAt307200To309248 : ∀ i, 307200 ≤ i → i < 309248 → goodGap i=true := check_join PredecessorsAt307200To308224 PredecessorsAt308224To309248
end FiroozCount.BaseLookups15
