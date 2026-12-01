import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt18432 : ∀ i, 18432 ≤ i → i < 18496 → goodGap i=true := batchCheck_ok _ 18432 64 (by decide +kernel)
theorem PredecessorsAt18496 : ∀ i, 18496 ≤ i → i < 18560 → goodGap i=true := batchCheck_ok _ 18496 64 (by decide +kernel)
theorem PredecessorsAt18560 : ∀ i, 18560 ≤ i → i < 18624 → goodGap i=true := batchCheck_ok _ 18560 64 (by decide +kernel)
theorem PredecessorsAt18624 : ∀ i, 18624 ≤ i → i < 18688 → goodGap i=true := batchCheck_ok _ 18624 64 (by decide +kernel)
theorem PredecessorsAt18688 : ∀ i, 18688 ≤ i → i < 18752 → goodGap i=true := batchCheck_ok _ 18688 64 (by decide +kernel)
theorem PredecessorsAt18752 : ∀ i, 18752 ≤ i → i < 18816 → goodGap i=true := batchCheck_ok _ 18752 64 (by decide +kernel)
theorem PredecessorsAt18816 : ∀ i, 18816 ≤ i → i < 18880 → goodGap i=true := batchCheck_ok _ 18816 64 (by decide +kernel)
theorem PredecessorsAt18880 : ∀ i, 18880 ≤ i → i < 18944 → goodGap i=true := batchCheck_ok _ 18880 64 (by decide +kernel)
theorem PredecessorsAt18944 : ∀ i, 18944 ≤ i → i < 19008 → goodGap i=true := batchCheck_ok _ 18944 64 (by decide +kernel)
theorem PredecessorsAt19008 : ∀ i, 19008 ≤ i → i < 19072 → goodGap i=true := batchCheck_ok _ 19008 64 (by decide +kernel)
theorem PredecessorsAt19072 : ∀ i, 19072 ≤ i → i < 19136 → goodGap i=true := batchCheck_ok _ 19072 64 (by decide +kernel)
theorem PredecessorsAt19136 : ∀ i, 19136 ≤ i → i < 19200 → goodGap i=true := batchCheck_ok _ 19136 64 (by decide +kernel)
theorem PredecessorsAt19200 : ∀ i, 19200 ≤ i → i < 19264 → goodGap i=true := batchCheck_ok _ 19200 64 (by decide +kernel)
theorem PredecessorsAt19264 : ∀ i, 19264 ≤ i → i < 19328 → goodGap i=true := batchCheck_ok _ 19264 64 (by decide +kernel)
theorem PredecessorsAt19328 : ∀ i, 19328 ≤ i → i < 19392 → goodGap i=true := batchCheck_ok _ 19328 64 (by decide +kernel)
theorem PredecessorsAt19392 : ∀ i, 19392 ≤ i → i < 19456 → goodGap i=true := batchCheck_ok _ 19392 64 (by decide +kernel)
theorem PredecessorsAt19456 : ∀ i, 19456 ≤ i → i < 19520 → goodGap i=true := batchCheck_ok _ 19456 64 (by decide +kernel)
theorem PredecessorsAt19520 : ∀ i, 19520 ≤ i → i < 19584 → goodGap i=true := batchCheck_ok _ 19520 64 (by decide +kernel)
theorem PredecessorsAt19584 : ∀ i, 19584 ≤ i → i < 19648 → goodGap i=true := batchCheck_ok _ 19584 64 (by decide +kernel)
theorem PredecessorsAt19648 : ∀ i, 19648 ≤ i → i < 19712 → goodGap i=true := batchCheck_ok _ 19648 64 (by decide +kernel)
theorem PredecessorsAt19712 : ∀ i, 19712 ≤ i → i < 19776 → goodGap i=true := batchCheck_ok _ 19712 64 (by decide +kernel)
theorem PredecessorsAt19776 : ∀ i, 19776 ≤ i → i < 19840 → goodGap i=true := batchCheck_ok _ 19776 64 (by decide +kernel)
theorem PredecessorsAt19840 : ∀ i, 19840 ≤ i → i < 19904 → goodGap i=true := batchCheck_ok _ 19840 64 (by decide +kernel)
theorem PredecessorsAt19904 : ∀ i, 19904 ≤ i → i < 19968 → goodGap i=true := batchCheck_ok _ 19904 64 (by decide +kernel)
theorem PredecessorsAt19968 : ∀ i, 19968 ≤ i → i < 20032 → goodGap i=true := batchCheck_ok _ 19968 64 (by decide +kernel)
theorem PredecessorsAt20032 : ∀ i, 20032 ≤ i → i < 20096 → goodGap i=true := batchCheck_ok _ 20032 64 (by decide +kernel)
theorem PredecessorsAt20096 : ∀ i, 20096 ≤ i → i < 20160 → goodGap i=true := batchCheck_ok _ 20096 64 (by decide +kernel)
theorem PredecessorsAt20160 : ∀ i, 20160 ≤ i → i < 20224 → goodGap i=true := batchCheck_ok _ 20160 64 (by decide +kernel)
theorem PredecessorsAt20224 : ∀ i, 20224 ≤ i → i < 20288 → goodGap i=true := batchCheck_ok _ 20224 64 (by decide +kernel)
theorem PredecessorsAt20288 : ∀ i, 20288 ≤ i → i < 20352 → goodGap i=true := batchCheck_ok _ 20288 64 (by decide +kernel)
theorem PredecessorsAt20352 : ∀ i, 20352 ≤ i → i < 20416 → goodGap i=true := batchCheck_ok _ 20352 64 (by decide +kernel)
theorem PredecessorsAt20416 : ∀ i, 20416 ≤ i → i < 20480 → goodGap i=true := batchCheck_ok _ 20416 64 (by decide +kernel)
theorem PredecessorsAt18432To18560 : ∀ i, 18432 ≤ i → i < 18560 → goodGap i=true := check_join PredecessorsAt18432 PredecessorsAt18496
theorem PredecessorsAt18560To18688 : ∀ i, 18560 ≤ i → i < 18688 → goodGap i=true := check_join PredecessorsAt18560 PredecessorsAt18624
theorem PredecessorsAt18432To18688 : ∀ i, 18432 ≤ i → i < 18688 → goodGap i=true := check_join PredecessorsAt18432To18560 PredecessorsAt18560To18688
theorem PredecessorsAt18688To18816 : ∀ i, 18688 ≤ i → i < 18816 → goodGap i=true := check_join PredecessorsAt18688 PredecessorsAt18752
theorem PredecessorsAt18816To18944 : ∀ i, 18816 ≤ i → i < 18944 → goodGap i=true := check_join PredecessorsAt18816 PredecessorsAt18880
theorem PredecessorsAt18688To18944 : ∀ i, 18688 ≤ i → i < 18944 → goodGap i=true := check_join PredecessorsAt18688To18816 PredecessorsAt18816To18944
theorem PredecessorsAt18432To18944 : ∀ i, 18432 ≤ i → i < 18944 → goodGap i=true := check_join PredecessorsAt18432To18688 PredecessorsAt18688To18944
theorem PredecessorsAt18944To19072 : ∀ i, 18944 ≤ i → i < 19072 → goodGap i=true := check_join PredecessorsAt18944 PredecessorsAt19008
theorem PredecessorsAt19072To19200 : ∀ i, 19072 ≤ i → i < 19200 → goodGap i=true := check_join PredecessorsAt19072 PredecessorsAt19136
theorem PredecessorsAt18944To19200 : ∀ i, 18944 ≤ i → i < 19200 → goodGap i=true := check_join PredecessorsAt18944To19072 PredecessorsAt19072To19200
theorem PredecessorsAt19200To19328 : ∀ i, 19200 ≤ i → i < 19328 → goodGap i=true := check_join PredecessorsAt19200 PredecessorsAt19264
theorem PredecessorsAt19328To19456 : ∀ i, 19328 ≤ i → i < 19456 → goodGap i=true := check_join PredecessorsAt19328 PredecessorsAt19392
theorem PredecessorsAt19200To19456 : ∀ i, 19200 ≤ i → i < 19456 → goodGap i=true := check_join PredecessorsAt19200To19328 PredecessorsAt19328To19456
theorem PredecessorsAt18944To19456 : ∀ i, 18944 ≤ i → i < 19456 → goodGap i=true := check_join PredecessorsAt18944To19200 PredecessorsAt19200To19456
theorem PredecessorsAt18432To19456 : ∀ i, 18432 ≤ i → i < 19456 → goodGap i=true := check_join PredecessorsAt18432To18944 PredecessorsAt18944To19456
theorem PredecessorsAt19456To19584 : ∀ i, 19456 ≤ i → i < 19584 → goodGap i=true := check_join PredecessorsAt19456 PredecessorsAt19520
theorem PredecessorsAt19584To19712 : ∀ i, 19584 ≤ i → i < 19712 → goodGap i=true := check_join PredecessorsAt19584 PredecessorsAt19648
theorem PredecessorsAt19456To19712 : ∀ i, 19456 ≤ i → i < 19712 → goodGap i=true := check_join PredecessorsAt19456To19584 PredecessorsAt19584To19712
theorem PredecessorsAt19712To19840 : ∀ i, 19712 ≤ i → i < 19840 → goodGap i=true := check_join PredecessorsAt19712 PredecessorsAt19776
theorem PredecessorsAt19840To19968 : ∀ i, 19840 ≤ i → i < 19968 → goodGap i=true := check_join PredecessorsAt19840 PredecessorsAt19904
theorem PredecessorsAt19712To19968 : ∀ i, 19712 ≤ i → i < 19968 → goodGap i=true := check_join PredecessorsAt19712To19840 PredecessorsAt19840To19968
theorem PredecessorsAt19456To19968 : ∀ i, 19456 ≤ i → i < 19968 → goodGap i=true := check_join PredecessorsAt19456To19712 PredecessorsAt19712To19968
theorem PredecessorsAt19968To20096 : ∀ i, 19968 ≤ i → i < 20096 → goodGap i=true := check_join PredecessorsAt19968 PredecessorsAt20032
theorem PredecessorsAt20096To20224 : ∀ i, 20096 ≤ i → i < 20224 → goodGap i=true := check_join PredecessorsAt20096 PredecessorsAt20160
theorem PredecessorsAt19968To20224 : ∀ i, 19968 ≤ i → i < 20224 → goodGap i=true := check_join PredecessorsAt19968To20096 PredecessorsAt20096To20224
theorem PredecessorsAt20224To20352 : ∀ i, 20224 ≤ i → i < 20352 → goodGap i=true := check_join PredecessorsAt20224 PredecessorsAt20288
theorem PredecessorsAt20352To20480 : ∀ i, 20352 ≤ i → i < 20480 → goodGap i=true := check_join PredecessorsAt20352 PredecessorsAt20416
theorem PredecessorsAt20224To20480 : ∀ i, 20224 ≤ i → i < 20480 → goodGap i=true := check_join PredecessorsAt20224To20352 PredecessorsAt20352To20480
theorem PredecessorsAt19968To20480 : ∀ i, 19968 ≤ i → i < 20480 → goodGap i=true := check_join PredecessorsAt19968To20224 PredecessorsAt20224To20480
theorem PredecessorsAt19456To20480 : ∀ i, 19456 ≤ i → i < 20480 → goodGap i=true := check_join PredecessorsAt19456To19968 PredecessorsAt19968To20480
theorem PredecessorsAt18432To20480 : ∀ i, 18432 ≤ i → i < 20480 → goodGap i=true := check_join PredecessorsAt18432To19456 PredecessorsAt19456To20480
end FiroozCount.BaseLookups15
