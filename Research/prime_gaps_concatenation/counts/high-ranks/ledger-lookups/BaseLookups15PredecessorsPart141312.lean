import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt141312 : ∀ i, 141312 ≤ i → i < 141376 → goodGap i=true := batchCheck_ok _ 141312 64 (by decide +kernel)
theorem PredecessorsAt141376 : ∀ i, 141376 ≤ i → i < 141440 → goodGap i=true := batchCheck_ok _ 141376 64 (by decide +kernel)
theorem PredecessorsAt141440 : ∀ i, 141440 ≤ i → i < 141504 → goodGap i=true := batchCheck_ok _ 141440 64 (by decide +kernel)
theorem PredecessorsAt141504 : ∀ i, 141504 ≤ i → i < 141568 → goodGap i=true := batchCheck_ok _ 141504 64 (by decide +kernel)
theorem PredecessorsAt141568 : ∀ i, 141568 ≤ i → i < 141632 → goodGap i=true := batchCheck_ok _ 141568 64 (by decide +kernel)
theorem PredecessorsAt141632 : ∀ i, 141632 ≤ i → i < 141696 → goodGap i=true := batchCheck_ok _ 141632 64 (by decide +kernel)
theorem PredecessorsAt141696 : ∀ i, 141696 ≤ i → i < 141760 → goodGap i=true := batchCheck_ok _ 141696 64 (by decide +kernel)
theorem PredecessorsAt141760 : ∀ i, 141760 ≤ i → i < 141824 → goodGap i=true := batchCheck_ok _ 141760 64 (by decide +kernel)
theorem PredecessorsAt141824 : ∀ i, 141824 ≤ i → i < 141888 → goodGap i=true := batchCheck_ok _ 141824 64 (by decide +kernel)
theorem PredecessorsAt141888 : ∀ i, 141888 ≤ i → i < 141952 → goodGap i=true := batchCheck_ok _ 141888 64 (by decide +kernel)
theorem PredecessorsAt141952 : ∀ i, 141952 ≤ i → i < 142016 → goodGap i=true := batchCheck_ok _ 141952 64 (by decide +kernel)
theorem PredecessorsAt142016 : ∀ i, 142016 ≤ i → i < 142080 → goodGap i=true := batchCheck_ok _ 142016 64 (by decide +kernel)
theorem PredecessorsAt142080 : ∀ i, 142080 ≤ i → i < 142144 → goodGap i=true := batchCheck_ok _ 142080 64 (by decide +kernel)
theorem PredecessorsAt142144 : ∀ i, 142144 ≤ i → i < 142208 → goodGap i=true := batchCheck_ok _ 142144 64 (by decide +kernel)
theorem PredecessorsAt142208 : ∀ i, 142208 ≤ i → i < 142272 → goodGap i=true := batchCheck_ok _ 142208 64 (by decide +kernel)
theorem PredecessorsAt142272 : ∀ i, 142272 ≤ i → i < 142336 → goodGap i=true := batchCheck_ok _ 142272 64 (by decide +kernel)
theorem PredecessorsAt142336 : ∀ i, 142336 ≤ i → i < 142400 → goodGap i=true := batchCheck_ok _ 142336 64 (by decide +kernel)
theorem PredecessorsAt142400 : ∀ i, 142400 ≤ i → i < 142464 → goodGap i=true := batchCheck_ok _ 142400 64 (by decide +kernel)
theorem PredecessorsAt142464 : ∀ i, 142464 ≤ i → i < 142528 → goodGap i=true := batchCheck_ok _ 142464 64 (by decide +kernel)
theorem PredecessorsAt142528 : ∀ i, 142528 ≤ i → i < 142592 → goodGap i=true := batchCheck_ok _ 142528 64 (by decide +kernel)
theorem PredecessorsAt142592 : ∀ i, 142592 ≤ i → i < 142656 → goodGap i=true := batchCheck_ok _ 142592 64 (by decide +kernel)
theorem PredecessorsAt142656 : ∀ i, 142656 ≤ i → i < 142720 → goodGap i=true := batchCheck_ok _ 142656 64 (by decide +kernel)
theorem PredecessorsAt142720 : ∀ i, 142720 ≤ i → i < 142784 → goodGap i=true := batchCheck_ok _ 142720 64 (by decide +kernel)
theorem PredecessorsAt142784 : ∀ i, 142784 ≤ i → i < 142848 → goodGap i=true := batchCheck_ok _ 142784 64 (by decide +kernel)
theorem PredecessorsAt142848 : ∀ i, 142848 ≤ i → i < 142912 → goodGap i=true := batchCheck_ok _ 142848 64 (by decide +kernel)
theorem PredecessorsAt142912 : ∀ i, 142912 ≤ i → i < 142976 → goodGap i=true := batchCheck_ok _ 142912 64 (by decide +kernel)
theorem PredecessorsAt142976 : ∀ i, 142976 ≤ i → i < 143040 → goodGap i=true := batchCheck_ok _ 142976 64 (by decide +kernel)
theorem PredecessorsAt143040 : ∀ i, 143040 ≤ i → i < 143104 → goodGap i=true := batchCheck_ok _ 143040 64 (by decide +kernel)
theorem PredecessorsAt143104 : ∀ i, 143104 ≤ i → i < 143168 → goodGap i=true := batchCheck_ok _ 143104 64 (by decide +kernel)
theorem PredecessorsAt143168 : ∀ i, 143168 ≤ i → i < 143232 → goodGap i=true := batchCheck_ok _ 143168 64 (by decide +kernel)
theorem PredecessorsAt143232 : ∀ i, 143232 ≤ i → i < 143296 → goodGap i=true := batchCheck_ok _ 143232 64 (by decide +kernel)
theorem PredecessorsAt143296 : ∀ i, 143296 ≤ i → i < 143360 → goodGap i=true := batchCheck_ok _ 143296 64 (by decide +kernel)
theorem PredecessorsAt141312To141440 : ∀ i, 141312 ≤ i → i < 141440 → goodGap i=true := check_join PredecessorsAt141312 PredecessorsAt141376
theorem PredecessorsAt141440To141568 : ∀ i, 141440 ≤ i → i < 141568 → goodGap i=true := check_join PredecessorsAt141440 PredecessorsAt141504
theorem PredecessorsAt141312To141568 : ∀ i, 141312 ≤ i → i < 141568 → goodGap i=true := check_join PredecessorsAt141312To141440 PredecessorsAt141440To141568
theorem PredecessorsAt141568To141696 : ∀ i, 141568 ≤ i → i < 141696 → goodGap i=true := check_join PredecessorsAt141568 PredecessorsAt141632
theorem PredecessorsAt141696To141824 : ∀ i, 141696 ≤ i → i < 141824 → goodGap i=true := check_join PredecessorsAt141696 PredecessorsAt141760
theorem PredecessorsAt141568To141824 : ∀ i, 141568 ≤ i → i < 141824 → goodGap i=true := check_join PredecessorsAt141568To141696 PredecessorsAt141696To141824
theorem PredecessorsAt141312To141824 : ∀ i, 141312 ≤ i → i < 141824 → goodGap i=true := check_join PredecessorsAt141312To141568 PredecessorsAt141568To141824
theorem PredecessorsAt141824To141952 : ∀ i, 141824 ≤ i → i < 141952 → goodGap i=true := check_join PredecessorsAt141824 PredecessorsAt141888
theorem PredecessorsAt141952To142080 : ∀ i, 141952 ≤ i → i < 142080 → goodGap i=true := check_join PredecessorsAt141952 PredecessorsAt142016
theorem PredecessorsAt141824To142080 : ∀ i, 141824 ≤ i → i < 142080 → goodGap i=true := check_join PredecessorsAt141824To141952 PredecessorsAt141952To142080
theorem PredecessorsAt142080To142208 : ∀ i, 142080 ≤ i → i < 142208 → goodGap i=true := check_join PredecessorsAt142080 PredecessorsAt142144
theorem PredecessorsAt142208To142336 : ∀ i, 142208 ≤ i → i < 142336 → goodGap i=true := check_join PredecessorsAt142208 PredecessorsAt142272
theorem PredecessorsAt142080To142336 : ∀ i, 142080 ≤ i → i < 142336 → goodGap i=true := check_join PredecessorsAt142080To142208 PredecessorsAt142208To142336
theorem PredecessorsAt141824To142336 : ∀ i, 141824 ≤ i → i < 142336 → goodGap i=true := check_join PredecessorsAt141824To142080 PredecessorsAt142080To142336
theorem PredecessorsAt141312To142336 : ∀ i, 141312 ≤ i → i < 142336 → goodGap i=true := check_join PredecessorsAt141312To141824 PredecessorsAt141824To142336
theorem PredecessorsAt142336To142464 : ∀ i, 142336 ≤ i → i < 142464 → goodGap i=true := check_join PredecessorsAt142336 PredecessorsAt142400
theorem PredecessorsAt142464To142592 : ∀ i, 142464 ≤ i → i < 142592 → goodGap i=true := check_join PredecessorsAt142464 PredecessorsAt142528
theorem PredecessorsAt142336To142592 : ∀ i, 142336 ≤ i → i < 142592 → goodGap i=true := check_join PredecessorsAt142336To142464 PredecessorsAt142464To142592
theorem PredecessorsAt142592To142720 : ∀ i, 142592 ≤ i → i < 142720 → goodGap i=true := check_join PredecessorsAt142592 PredecessorsAt142656
theorem PredecessorsAt142720To142848 : ∀ i, 142720 ≤ i → i < 142848 → goodGap i=true := check_join PredecessorsAt142720 PredecessorsAt142784
theorem PredecessorsAt142592To142848 : ∀ i, 142592 ≤ i → i < 142848 → goodGap i=true := check_join PredecessorsAt142592To142720 PredecessorsAt142720To142848
theorem PredecessorsAt142336To142848 : ∀ i, 142336 ≤ i → i < 142848 → goodGap i=true := check_join PredecessorsAt142336To142592 PredecessorsAt142592To142848
theorem PredecessorsAt142848To142976 : ∀ i, 142848 ≤ i → i < 142976 → goodGap i=true := check_join PredecessorsAt142848 PredecessorsAt142912
theorem PredecessorsAt142976To143104 : ∀ i, 142976 ≤ i → i < 143104 → goodGap i=true := check_join PredecessorsAt142976 PredecessorsAt143040
theorem PredecessorsAt142848To143104 : ∀ i, 142848 ≤ i → i < 143104 → goodGap i=true := check_join PredecessorsAt142848To142976 PredecessorsAt142976To143104
theorem PredecessorsAt143104To143232 : ∀ i, 143104 ≤ i → i < 143232 → goodGap i=true := check_join PredecessorsAt143104 PredecessorsAt143168
theorem PredecessorsAt143232To143360 : ∀ i, 143232 ≤ i → i < 143360 → goodGap i=true := check_join PredecessorsAt143232 PredecessorsAt143296
theorem PredecessorsAt143104To143360 : ∀ i, 143104 ≤ i → i < 143360 → goodGap i=true := check_join PredecessorsAt143104To143232 PredecessorsAt143232To143360
theorem PredecessorsAt142848To143360 : ∀ i, 142848 ≤ i → i < 143360 → goodGap i=true := check_join PredecessorsAt142848To143104 PredecessorsAt143104To143360
theorem PredecessorsAt142336To143360 : ∀ i, 142336 ≤ i → i < 143360 → goodGap i=true := check_join PredecessorsAt142336To142848 PredecessorsAt142848To143360
theorem PredecessorsAt141312To143360 : ∀ i, 141312 ≤ i → i < 143360 → goodGap i=true := check_join PredecessorsAt141312To142336 PredecessorsAt142336To143360
end FiroozCount.BaseLookups15
