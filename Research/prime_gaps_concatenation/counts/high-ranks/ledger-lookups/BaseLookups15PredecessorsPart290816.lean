import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt290816 : ∀ i, 290816 ≤ i → i < 290880 → goodGap i=true := batchCheck_ok _ 290816 64 (by decide +kernel)
theorem PredecessorsAt290880 : ∀ i, 290880 ≤ i → i < 290944 → goodGap i=true := batchCheck_ok _ 290880 64 (by decide +kernel)
theorem PredecessorsAt290944 : ∀ i, 290944 ≤ i → i < 291008 → goodGap i=true := batchCheck_ok _ 290944 64 (by decide +kernel)
theorem PredecessorsAt291008 : ∀ i, 291008 ≤ i → i < 291072 → goodGap i=true := batchCheck_ok _ 291008 64 (by decide +kernel)
theorem PredecessorsAt291072 : ∀ i, 291072 ≤ i → i < 291136 → goodGap i=true := batchCheck_ok _ 291072 64 (by decide +kernel)
theorem PredecessorsAt291136 : ∀ i, 291136 ≤ i → i < 291200 → goodGap i=true := batchCheck_ok _ 291136 64 (by decide +kernel)
theorem PredecessorsAt291200 : ∀ i, 291200 ≤ i → i < 291264 → goodGap i=true := batchCheck_ok _ 291200 64 (by decide +kernel)
theorem PredecessorsAt291264 : ∀ i, 291264 ≤ i → i < 291328 → goodGap i=true := batchCheck_ok _ 291264 64 (by decide +kernel)
theorem PredecessorsAt291328 : ∀ i, 291328 ≤ i → i < 291392 → goodGap i=true := batchCheck_ok _ 291328 64 (by decide +kernel)
theorem PredecessorsAt291392 : ∀ i, 291392 ≤ i → i < 291456 → goodGap i=true := batchCheck_ok _ 291392 64 (by decide +kernel)
theorem PredecessorsAt291456 : ∀ i, 291456 ≤ i → i < 291520 → goodGap i=true := batchCheck_ok _ 291456 64 (by decide +kernel)
theorem PredecessorsAt291520 : ∀ i, 291520 ≤ i → i < 291584 → goodGap i=true := batchCheck_ok _ 291520 64 (by decide +kernel)
theorem PredecessorsAt291584 : ∀ i, 291584 ≤ i → i < 291648 → goodGap i=true := batchCheck_ok _ 291584 64 (by decide +kernel)
theorem PredecessorsAt291648 : ∀ i, 291648 ≤ i → i < 291712 → goodGap i=true := batchCheck_ok _ 291648 64 (by decide +kernel)
theorem PredecessorsAt291712 : ∀ i, 291712 ≤ i → i < 291776 → goodGap i=true := batchCheck_ok _ 291712 64 (by decide +kernel)
theorem PredecessorsAt291776 : ∀ i, 291776 ≤ i → i < 291840 → goodGap i=true := batchCheck_ok _ 291776 64 (by decide +kernel)
theorem PredecessorsAt291840 : ∀ i, 291840 ≤ i → i < 291904 → goodGap i=true := batchCheck_ok _ 291840 64 (by decide +kernel)
theorem PredecessorsAt291904 : ∀ i, 291904 ≤ i → i < 291968 → goodGap i=true := batchCheck_ok _ 291904 64 (by decide +kernel)
theorem PredecessorsAt291968 : ∀ i, 291968 ≤ i → i < 292032 → goodGap i=true := batchCheck_ok _ 291968 64 (by decide +kernel)
theorem PredecessorsAt292032 : ∀ i, 292032 ≤ i → i < 292096 → goodGap i=true := batchCheck_ok _ 292032 64 (by decide +kernel)
theorem PredecessorsAt292096 : ∀ i, 292096 ≤ i → i < 292160 → goodGap i=true := batchCheck_ok _ 292096 64 (by decide +kernel)
theorem PredecessorsAt292160 : ∀ i, 292160 ≤ i → i < 292224 → goodGap i=true := batchCheck_ok _ 292160 64 (by decide +kernel)
theorem PredecessorsAt292224 : ∀ i, 292224 ≤ i → i < 292288 → goodGap i=true := batchCheck_ok _ 292224 64 (by decide +kernel)
theorem PredecessorsAt292288 : ∀ i, 292288 ≤ i → i < 292352 → goodGap i=true := batchCheck_ok _ 292288 64 (by decide +kernel)
theorem PredecessorsAt292352 : ∀ i, 292352 ≤ i → i < 292416 → goodGap i=true := batchCheck_ok _ 292352 64 (by decide +kernel)
theorem PredecessorsAt292416 : ∀ i, 292416 ≤ i → i < 292480 → goodGap i=true := batchCheck_ok _ 292416 64 (by decide +kernel)
theorem PredecessorsAt292480 : ∀ i, 292480 ≤ i → i < 292544 → goodGap i=true := batchCheck_ok _ 292480 64 (by decide +kernel)
theorem PredecessorsAt292544 : ∀ i, 292544 ≤ i → i < 292608 → goodGap i=true := batchCheck_ok _ 292544 64 (by decide +kernel)
theorem PredecessorsAt292608 : ∀ i, 292608 ≤ i → i < 292672 → goodGap i=true := batchCheck_ok _ 292608 64 (by decide +kernel)
theorem PredecessorsAt292672 : ∀ i, 292672 ≤ i → i < 292736 → goodGap i=true := batchCheck_ok _ 292672 64 (by decide +kernel)
theorem PredecessorsAt292736 : ∀ i, 292736 ≤ i → i < 292800 → goodGap i=true := batchCheck_ok _ 292736 64 (by decide +kernel)
theorem PredecessorsAt292800 : ∀ i, 292800 ≤ i → i < 292864 → goodGap i=true := batchCheck_ok _ 292800 64 (by decide +kernel)
theorem PredecessorsAt290816To290944 : ∀ i, 290816 ≤ i → i < 290944 → goodGap i=true := check_join PredecessorsAt290816 PredecessorsAt290880
theorem PredecessorsAt290944To291072 : ∀ i, 290944 ≤ i → i < 291072 → goodGap i=true := check_join PredecessorsAt290944 PredecessorsAt291008
theorem PredecessorsAt290816To291072 : ∀ i, 290816 ≤ i → i < 291072 → goodGap i=true := check_join PredecessorsAt290816To290944 PredecessorsAt290944To291072
theorem PredecessorsAt291072To291200 : ∀ i, 291072 ≤ i → i < 291200 → goodGap i=true := check_join PredecessorsAt291072 PredecessorsAt291136
theorem PredecessorsAt291200To291328 : ∀ i, 291200 ≤ i → i < 291328 → goodGap i=true := check_join PredecessorsAt291200 PredecessorsAt291264
theorem PredecessorsAt291072To291328 : ∀ i, 291072 ≤ i → i < 291328 → goodGap i=true := check_join PredecessorsAt291072To291200 PredecessorsAt291200To291328
theorem PredecessorsAt290816To291328 : ∀ i, 290816 ≤ i → i < 291328 → goodGap i=true := check_join PredecessorsAt290816To291072 PredecessorsAt291072To291328
theorem PredecessorsAt291328To291456 : ∀ i, 291328 ≤ i → i < 291456 → goodGap i=true := check_join PredecessorsAt291328 PredecessorsAt291392
theorem PredecessorsAt291456To291584 : ∀ i, 291456 ≤ i → i < 291584 → goodGap i=true := check_join PredecessorsAt291456 PredecessorsAt291520
theorem PredecessorsAt291328To291584 : ∀ i, 291328 ≤ i → i < 291584 → goodGap i=true := check_join PredecessorsAt291328To291456 PredecessorsAt291456To291584
theorem PredecessorsAt291584To291712 : ∀ i, 291584 ≤ i → i < 291712 → goodGap i=true := check_join PredecessorsAt291584 PredecessorsAt291648
theorem PredecessorsAt291712To291840 : ∀ i, 291712 ≤ i → i < 291840 → goodGap i=true := check_join PredecessorsAt291712 PredecessorsAt291776
theorem PredecessorsAt291584To291840 : ∀ i, 291584 ≤ i → i < 291840 → goodGap i=true := check_join PredecessorsAt291584To291712 PredecessorsAt291712To291840
theorem PredecessorsAt291328To291840 : ∀ i, 291328 ≤ i → i < 291840 → goodGap i=true := check_join PredecessorsAt291328To291584 PredecessorsAt291584To291840
theorem PredecessorsAt290816To291840 : ∀ i, 290816 ≤ i → i < 291840 → goodGap i=true := check_join PredecessorsAt290816To291328 PredecessorsAt291328To291840
theorem PredecessorsAt291840To291968 : ∀ i, 291840 ≤ i → i < 291968 → goodGap i=true := check_join PredecessorsAt291840 PredecessorsAt291904
theorem PredecessorsAt291968To292096 : ∀ i, 291968 ≤ i → i < 292096 → goodGap i=true := check_join PredecessorsAt291968 PredecessorsAt292032
theorem PredecessorsAt291840To292096 : ∀ i, 291840 ≤ i → i < 292096 → goodGap i=true := check_join PredecessorsAt291840To291968 PredecessorsAt291968To292096
theorem PredecessorsAt292096To292224 : ∀ i, 292096 ≤ i → i < 292224 → goodGap i=true := check_join PredecessorsAt292096 PredecessorsAt292160
theorem PredecessorsAt292224To292352 : ∀ i, 292224 ≤ i → i < 292352 → goodGap i=true := check_join PredecessorsAt292224 PredecessorsAt292288
theorem PredecessorsAt292096To292352 : ∀ i, 292096 ≤ i → i < 292352 → goodGap i=true := check_join PredecessorsAt292096To292224 PredecessorsAt292224To292352
theorem PredecessorsAt291840To292352 : ∀ i, 291840 ≤ i → i < 292352 → goodGap i=true := check_join PredecessorsAt291840To292096 PredecessorsAt292096To292352
theorem PredecessorsAt292352To292480 : ∀ i, 292352 ≤ i → i < 292480 → goodGap i=true := check_join PredecessorsAt292352 PredecessorsAt292416
theorem PredecessorsAt292480To292608 : ∀ i, 292480 ≤ i → i < 292608 → goodGap i=true := check_join PredecessorsAt292480 PredecessorsAt292544
theorem PredecessorsAt292352To292608 : ∀ i, 292352 ≤ i → i < 292608 → goodGap i=true := check_join PredecessorsAt292352To292480 PredecessorsAt292480To292608
theorem PredecessorsAt292608To292736 : ∀ i, 292608 ≤ i → i < 292736 → goodGap i=true := check_join PredecessorsAt292608 PredecessorsAt292672
theorem PredecessorsAt292736To292864 : ∀ i, 292736 ≤ i → i < 292864 → goodGap i=true := check_join PredecessorsAt292736 PredecessorsAt292800
theorem PredecessorsAt292608To292864 : ∀ i, 292608 ≤ i → i < 292864 → goodGap i=true := check_join PredecessorsAt292608To292736 PredecessorsAt292736To292864
theorem PredecessorsAt292352To292864 : ∀ i, 292352 ≤ i → i < 292864 → goodGap i=true := check_join PredecessorsAt292352To292608 PredecessorsAt292608To292864
theorem PredecessorsAt291840To292864 : ∀ i, 291840 ≤ i → i < 292864 → goodGap i=true := check_join PredecessorsAt291840To292352 PredecessorsAt292352To292864
theorem PredecessorsAt290816To292864 : ∀ i, 290816 ≤ i → i < 292864 → goodGap i=true := check_join PredecessorsAt290816To291840 PredecessorsAt291840To292864
end FiroozCount.BaseLookups15
