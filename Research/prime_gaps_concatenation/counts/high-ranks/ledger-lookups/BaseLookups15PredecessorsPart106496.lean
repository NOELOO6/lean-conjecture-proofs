import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt106496 : ∀ i, 106496 ≤ i → i < 106560 → goodGap i=true := batchCheck_ok _ 106496 64 (by decide +kernel)
theorem PredecessorsAt106560 : ∀ i, 106560 ≤ i → i < 106624 → goodGap i=true := batchCheck_ok _ 106560 64 (by decide +kernel)
theorem PredecessorsAt106624 : ∀ i, 106624 ≤ i → i < 106688 → goodGap i=true := batchCheck_ok _ 106624 64 (by decide +kernel)
theorem PredecessorsAt106688 : ∀ i, 106688 ≤ i → i < 106752 → goodGap i=true := batchCheck_ok _ 106688 64 (by decide +kernel)
theorem PredecessorsAt106752 : ∀ i, 106752 ≤ i → i < 106816 → goodGap i=true := batchCheck_ok _ 106752 64 (by decide +kernel)
theorem PredecessorsAt106816 : ∀ i, 106816 ≤ i → i < 106880 → goodGap i=true := batchCheck_ok _ 106816 64 (by decide +kernel)
theorem PredecessorsAt106880 : ∀ i, 106880 ≤ i → i < 106944 → goodGap i=true := batchCheck_ok _ 106880 64 (by decide +kernel)
theorem PredecessorsAt106944 : ∀ i, 106944 ≤ i → i < 107008 → goodGap i=true := batchCheck_ok _ 106944 64 (by decide +kernel)
theorem PredecessorsAt107008 : ∀ i, 107008 ≤ i → i < 107072 → goodGap i=true := batchCheck_ok _ 107008 64 (by decide +kernel)
theorem PredecessorsAt107072 : ∀ i, 107072 ≤ i → i < 107136 → goodGap i=true := batchCheck_ok _ 107072 64 (by decide +kernel)
theorem PredecessorsAt107136 : ∀ i, 107136 ≤ i → i < 107200 → goodGap i=true := batchCheck_ok _ 107136 64 (by decide +kernel)
theorem PredecessorsAt107200 : ∀ i, 107200 ≤ i → i < 107264 → goodGap i=true := batchCheck_ok _ 107200 64 (by decide +kernel)
theorem PredecessorsAt107264 : ∀ i, 107264 ≤ i → i < 107328 → goodGap i=true := batchCheck_ok _ 107264 64 (by decide +kernel)
theorem PredecessorsAt107328 : ∀ i, 107328 ≤ i → i < 107392 → goodGap i=true := batchCheck_ok _ 107328 64 (by decide +kernel)
theorem PredecessorsAt107392 : ∀ i, 107392 ≤ i → i < 107456 → goodGap i=true := batchCheck_ok _ 107392 64 (by decide +kernel)
theorem PredecessorsAt107456 : ∀ i, 107456 ≤ i → i < 107520 → goodGap i=true := batchCheck_ok _ 107456 64 (by decide +kernel)
theorem PredecessorsAt107520 : ∀ i, 107520 ≤ i → i < 107584 → goodGap i=true := batchCheck_ok _ 107520 64 (by decide +kernel)
theorem PredecessorsAt107584 : ∀ i, 107584 ≤ i → i < 107648 → goodGap i=true := batchCheck_ok _ 107584 64 (by decide +kernel)
theorem PredecessorsAt107648 : ∀ i, 107648 ≤ i → i < 107712 → goodGap i=true := batchCheck_ok _ 107648 64 (by decide +kernel)
theorem PredecessorsAt107712 : ∀ i, 107712 ≤ i → i < 107776 → goodGap i=true := batchCheck_ok _ 107712 64 (by decide +kernel)
theorem PredecessorsAt107776 : ∀ i, 107776 ≤ i → i < 107840 → goodGap i=true := batchCheck_ok _ 107776 64 (by decide +kernel)
theorem PredecessorsAt107840 : ∀ i, 107840 ≤ i → i < 107904 → goodGap i=true := batchCheck_ok _ 107840 64 (by decide +kernel)
theorem PredecessorsAt107904 : ∀ i, 107904 ≤ i → i < 107968 → goodGap i=true := batchCheck_ok _ 107904 64 (by decide +kernel)
theorem PredecessorsAt107968 : ∀ i, 107968 ≤ i → i < 108032 → goodGap i=true := batchCheck_ok _ 107968 64 (by decide +kernel)
theorem PredecessorsAt108032 : ∀ i, 108032 ≤ i → i < 108096 → goodGap i=true := batchCheck_ok _ 108032 64 (by decide +kernel)
theorem PredecessorsAt108096 : ∀ i, 108096 ≤ i → i < 108160 → goodGap i=true := batchCheck_ok _ 108096 64 (by decide +kernel)
theorem PredecessorsAt108160 : ∀ i, 108160 ≤ i → i < 108224 → goodGap i=true := batchCheck_ok _ 108160 64 (by decide +kernel)
theorem PredecessorsAt108224 : ∀ i, 108224 ≤ i → i < 108288 → goodGap i=true := batchCheck_ok _ 108224 64 (by decide +kernel)
theorem PredecessorsAt108288 : ∀ i, 108288 ≤ i → i < 108352 → goodGap i=true := batchCheck_ok _ 108288 64 (by decide +kernel)
theorem PredecessorsAt108352 : ∀ i, 108352 ≤ i → i < 108416 → goodGap i=true := batchCheck_ok _ 108352 64 (by decide +kernel)
theorem PredecessorsAt108416 : ∀ i, 108416 ≤ i → i < 108480 → goodGap i=true := batchCheck_ok _ 108416 64 (by decide +kernel)
theorem PredecessorsAt108480 : ∀ i, 108480 ≤ i → i < 108544 → goodGap i=true := batchCheck_ok _ 108480 64 (by decide +kernel)
theorem PredecessorsAt106496To106624 : ∀ i, 106496 ≤ i → i < 106624 → goodGap i=true := check_join PredecessorsAt106496 PredecessorsAt106560
theorem PredecessorsAt106624To106752 : ∀ i, 106624 ≤ i → i < 106752 → goodGap i=true := check_join PredecessorsAt106624 PredecessorsAt106688
theorem PredecessorsAt106496To106752 : ∀ i, 106496 ≤ i → i < 106752 → goodGap i=true := check_join PredecessorsAt106496To106624 PredecessorsAt106624To106752
theorem PredecessorsAt106752To106880 : ∀ i, 106752 ≤ i → i < 106880 → goodGap i=true := check_join PredecessorsAt106752 PredecessorsAt106816
theorem PredecessorsAt106880To107008 : ∀ i, 106880 ≤ i → i < 107008 → goodGap i=true := check_join PredecessorsAt106880 PredecessorsAt106944
theorem PredecessorsAt106752To107008 : ∀ i, 106752 ≤ i → i < 107008 → goodGap i=true := check_join PredecessorsAt106752To106880 PredecessorsAt106880To107008
theorem PredecessorsAt106496To107008 : ∀ i, 106496 ≤ i → i < 107008 → goodGap i=true := check_join PredecessorsAt106496To106752 PredecessorsAt106752To107008
theorem PredecessorsAt107008To107136 : ∀ i, 107008 ≤ i → i < 107136 → goodGap i=true := check_join PredecessorsAt107008 PredecessorsAt107072
theorem PredecessorsAt107136To107264 : ∀ i, 107136 ≤ i → i < 107264 → goodGap i=true := check_join PredecessorsAt107136 PredecessorsAt107200
theorem PredecessorsAt107008To107264 : ∀ i, 107008 ≤ i → i < 107264 → goodGap i=true := check_join PredecessorsAt107008To107136 PredecessorsAt107136To107264
theorem PredecessorsAt107264To107392 : ∀ i, 107264 ≤ i → i < 107392 → goodGap i=true := check_join PredecessorsAt107264 PredecessorsAt107328
theorem PredecessorsAt107392To107520 : ∀ i, 107392 ≤ i → i < 107520 → goodGap i=true := check_join PredecessorsAt107392 PredecessorsAt107456
theorem PredecessorsAt107264To107520 : ∀ i, 107264 ≤ i → i < 107520 → goodGap i=true := check_join PredecessorsAt107264To107392 PredecessorsAt107392To107520
theorem PredecessorsAt107008To107520 : ∀ i, 107008 ≤ i → i < 107520 → goodGap i=true := check_join PredecessorsAt107008To107264 PredecessorsAt107264To107520
theorem PredecessorsAt106496To107520 : ∀ i, 106496 ≤ i → i < 107520 → goodGap i=true := check_join PredecessorsAt106496To107008 PredecessorsAt107008To107520
theorem PredecessorsAt107520To107648 : ∀ i, 107520 ≤ i → i < 107648 → goodGap i=true := check_join PredecessorsAt107520 PredecessorsAt107584
theorem PredecessorsAt107648To107776 : ∀ i, 107648 ≤ i → i < 107776 → goodGap i=true := check_join PredecessorsAt107648 PredecessorsAt107712
theorem PredecessorsAt107520To107776 : ∀ i, 107520 ≤ i → i < 107776 → goodGap i=true := check_join PredecessorsAt107520To107648 PredecessorsAt107648To107776
theorem PredecessorsAt107776To107904 : ∀ i, 107776 ≤ i → i < 107904 → goodGap i=true := check_join PredecessorsAt107776 PredecessorsAt107840
theorem PredecessorsAt107904To108032 : ∀ i, 107904 ≤ i → i < 108032 → goodGap i=true := check_join PredecessorsAt107904 PredecessorsAt107968
theorem PredecessorsAt107776To108032 : ∀ i, 107776 ≤ i → i < 108032 → goodGap i=true := check_join PredecessorsAt107776To107904 PredecessorsAt107904To108032
theorem PredecessorsAt107520To108032 : ∀ i, 107520 ≤ i → i < 108032 → goodGap i=true := check_join PredecessorsAt107520To107776 PredecessorsAt107776To108032
theorem PredecessorsAt108032To108160 : ∀ i, 108032 ≤ i → i < 108160 → goodGap i=true := check_join PredecessorsAt108032 PredecessorsAt108096
theorem PredecessorsAt108160To108288 : ∀ i, 108160 ≤ i → i < 108288 → goodGap i=true := check_join PredecessorsAt108160 PredecessorsAt108224
theorem PredecessorsAt108032To108288 : ∀ i, 108032 ≤ i → i < 108288 → goodGap i=true := check_join PredecessorsAt108032To108160 PredecessorsAt108160To108288
theorem PredecessorsAt108288To108416 : ∀ i, 108288 ≤ i → i < 108416 → goodGap i=true := check_join PredecessorsAt108288 PredecessorsAt108352
theorem PredecessorsAt108416To108544 : ∀ i, 108416 ≤ i → i < 108544 → goodGap i=true := check_join PredecessorsAt108416 PredecessorsAt108480
theorem PredecessorsAt108288To108544 : ∀ i, 108288 ≤ i → i < 108544 → goodGap i=true := check_join PredecessorsAt108288To108416 PredecessorsAt108416To108544
theorem PredecessorsAt108032To108544 : ∀ i, 108032 ≤ i → i < 108544 → goodGap i=true := check_join PredecessorsAt108032To108288 PredecessorsAt108288To108544
theorem PredecessorsAt107520To108544 : ∀ i, 107520 ≤ i → i < 108544 → goodGap i=true := check_join PredecessorsAt107520To108032 PredecessorsAt108032To108544
theorem PredecessorsAt106496To108544 : ∀ i, 106496 ≤ i → i < 108544 → goodGap i=true := check_join PredecessorsAt106496To107520 PredecessorsAt107520To108544
end FiroozCount.BaseLookups15
