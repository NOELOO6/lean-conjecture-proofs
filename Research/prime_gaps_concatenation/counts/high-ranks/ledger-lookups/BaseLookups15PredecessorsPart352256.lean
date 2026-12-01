import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt352256 : ∀ i, 352256 ≤ i → i < 352320 → goodGap i=true := batchCheck_ok _ 352256 64 (by decide +kernel)
theorem PredecessorsAt352320 : ∀ i, 352320 ≤ i → i < 352384 → goodGap i=true := batchCheck_ok _ 352320 64 (by decide +kernel)
theorem PredecessorsAt352384 : ∀ i, 352384 ≤ i → i < 352448 → goodGap i=true := batchCheck_ok _ 352384 64 (by decide +kernel)
theorem PredecessorsAt352448 : ∀ i, 352448 ≤ i → i < 352512 → goodGap i=true := batchCheck_ok _ 352448 64 (by decide +kernel)
theorem PredecessorsAt352512 : ∀ i, 352512 ≤ i → i < 352576 → goodGap i=true := batchCheck_ok _ 352512 64 (by decide +kernel)
theorem PredecessorsAt352576 : ∀ i, 352576 ≤ i → i < 352640 → goodGap i=true := batchCheck_ok _ 352576 64 (by decide +kernel)
theorem PredecessorsAt352640 : ∀ i, 352640 ≤ i → i < 352704 → goodGap i=true := batchCheck_ok _ 352640 64 (by decide +kernel)
theorem PredecessorsAt352704 : ∀ i, 352704 ≤ i → i < 352768 → goodGap i=true := batchCheck_ok _ 352704 64 (by decide +kernel)
theorem PredecessorsAt352768 : ∀ i, 352768 ≤ i → i < 352832 → goodGap i=true := batchCheck_ok _ 352768 64 (by decide +kernel)
theorem PredecessorsAt352832 : ∀ i, 352832 ≤ i → i < 352896 → goodGap i=true := batchCheck_ok _ 352832 64 (by decide +kernel)
theorem PredecessorsAt352896 : ∀ i, 352896 ≤ i → i < 352960 → goodGap i=true := batchCheck_ok _ 352896 64 (by decide +kernel)
theorem PredecessorsAt352960 : ∀ i, 352960 ≤ i → i < 353024 → goodGap i=true := batchCheck_ok _ 352960 64 (by decide +kernel)
theorem PredecessorsAt353024 : ∀ i, 353024 ≤ i → i < 353088 → goodGap i=true := batchCheck_ok _ 353024 64 (by decide +kernel)
theorem PredecessorsAt353088 : ∀ i, 353088 ≤ i → i < 353152 → goodGap i=true := batchCheck_ok _ 353088 64 (by decide +kernel)
theorem PredecessorsAt353152 : ∀ i, 353152 ≤ i → i < 353216 → goodGap i=true := batchCheck_ok _ 353152 64 (by decide +kernel)
theorem PredecessorsAt353216 : ∀ i, 353216 ≤ i → i < 353280 → goodGap i=true := batchCheck_ok _ 353216 64 (by decide +kernel)
theorem PredecessorsAt353280 : ∀ i, 353280 ≤ i → i < 353344 → goodGap i=true := batchCheck_ok _ 353280 64 (by decide +kernel)
theorem PredecessorsAt353344 : ∀ i, 353344 ≤ i → i < 353408 → goodGap i=true := batchCheck_ok _ 353344 64 (by decide +kernel)
theorem PredecessorsAt353408 : ∀ i, 353408 ≤ i → i < 353472 → goodGap i=true := batchCheck_ok _ 353408 64 (by decide +kernel)
theorem PredecessorsAt353472 : ∀ i, 353472 ≤ i → i < 353536 → goodGap i=true := batchCheck_ok _ 353472 64 (by decide +kernel)
theorem PredecessorsAt353536 : ∀ i, 353536 ≤ i → i < 353600 → goodGap i=true := batchCheck_ok _ 353536 64 (by decide +kernel)
theorem PredecessorsAt353600 : ∀ i, 353600 ≤ i → i < 353664 → goodGap i=true := batchCheck_ok _ 353600 64 (by decide +kernel)
theorem PredecessorsAt353664 : ∀ i, 353664 ≤ i → i < 353728 → goodGap i=true := batchCheck_ok _ 353664 64 (by decide +kernel)
theorem PredecessorsAt353728 : ∀ i, 353728 ≤ i → i < 353792 → goodGap i=true := batchCheck_ok _ 353728 64 (by decide +kernel)
theorem PredecessorsAt353792 : ∀ i, 353792 ≤ i → i < 353856 → goodGap i=true := batchCheck_ok _ 353792 64 (by decide +kernel)
theorem PredecessorsAt353856 : ∀ i, 353856 ≤ i → i < 353920 → goodGap i=true := batchCheck_ok _ 353856 64 (by decide +kernel)
theorem PredecessorsAt353920 : ∀ i, 353920 ≤ i → i < 353984 → goodGap i=true := batchCheck_ok _ 353920 64 (by decide +kernel)
theorem PredecessorsAt353984 : ∀ i, 353984 ≤ i → i < 354048 → goodGap i=true := batchCheck_ok _ 353984 64 (by decide +kernel)
theorem PredecessorsAt354048 : ∀ i, 354048 ≤ i → i < 354112 → goodGap i=true := batchCheck_ok _ 354048 64 (by decide +kernel)
theorem PredecessorsAt354112 : ∀ i, 354112 ≤ i → i < 354176 → goodGap i=true := batchCheck_ok _ 354112 64 (by decide +kernel)
theorem PredecessorsAt354176 : ∀ i, 354176 ≤ i → i < 354240 → goodGap i=true := batchCheck_ok _ 354176 64 (by decide +kernel)
theorem PredecessorsAt354240 : ∀ i, 354240 ≤ i → i < 354304 → goodGap i=true := batchCheck_ok _ 354240 64 (by decide +kernel)
theorem PredecessorsAt352256To352384 : ∀ i, 352256 ≤ i → i < 352384 → goodGap i=true := check_join PredecessorsAt352256 PredecessorsAt352320
theorem PredecessorsAt352384To352512 : ∀ i, 352384 ≤ i → i < 352512 → goodGap i=true := check_join PredecessorsAt352384 PredecessorsAt352448
theorem PredecessorsAt352256To352512 : ∀ i, 352256 ≤ i → i < 352512 → goodGap i=true := check_join PredecessorsAt352256To352384 PredecessorsAt352384To352512
theorem PredecessorsAt352512To352640 : ∀ i, 352512 ≤ i → i < 352640 → goodGap i=true := check_join PredecessorsAt352512 PredecessorsAt352576
theorem PredecessorsAt352640To352768 : ∀ i, 352640 ≤ i → i < 352768 → goodGap i=true := check_join PredecessorsAt352640 PredecessorsAt352704
theorem PredecessorsAt352512To352768 : ∀ i, 352512 ≤ i → i < 352768 → goodGap i=true := check_join PredecessorsAt352512To352640 PredecessorsAt352640To352768
theorem PredecessorsAt352256To352768 : ∀ i, 352256 ≤ i → i < 352768 → goodGap i=true := check_join PredecessorsAt352256To352512 PredecessorsAt352512To352768
theorem PredecessorsAt352768To352896 : ∀ i, 352768 ≤ i → i < 352896 → goodGap i=true := check_join PredecessorsAt352768 PredecessorsAt352832
theorem PredecessorsAt352896To353024 : ∀ i, 352896 ≤ i → i < 353024 → goodGap i=true := check_join PredecessorsAt352896 PredecessorsAt352960
theorem PredecessorsAt352768To353024 : ∀ i, 352768 ≤ i → i < 353024 → goodGap i=true := check_join PredecessorsAt352768To352896 PredecessorsAt352896To353024
theorem PredecessorsAt353024To353152 : ∀ i, 353024 ≤ i → i < 353152 → goodGap i=true := check_join PredecessorsAt353024 PredecessorsAt353088
theorem PredecessorsAt353152To353280 : ∀ i, 353152 ≤ i → i < 353280 → goodGap i=true := check_join PredecessorsAt353152 PredecessorsAt353216
theorem PredecessorsAt353024To353280 : ∀ i, 353024 ≤ i → i < 353280 → goodGap i=true := check_join PredecessorsAt353024To353152 PredecessorsAt353152To353280
theorem PredecessorsAt352768To353280 : ∀ i, 352768 ≤ i → i < 353280 → goodGap i=true := check_join PredecessorsAt352768To353024 PredecessorsAt353024To353280
theorem PredecessorsAt352256To353280 : ∀ i, 352256 ≤ i → i < 353280 → goodGap i=true := check_join PredecessorsAt352256To352768 PredecessorsAt352768To353280
theorem PredecessorsAt353280To353408 : ∀ i, 353280 ≤ i → i < 353408 → goodGap i=true := check_join PredecessorsAt353280 PredecessorsAt353344
theorem PredecessorsAt353408To353536 : ∀ i, 353408 ≤ i → i < 353536 → goodGap i=true := check_join PredecessorsAt353408 PredecessorsAt353472
theorem PredecessorsAt353280To353536 : ∀ i, 353280 ≤ i → i < 353536 → goodGap i=true := check_join PredecessorsAt353280To353408 PredecessorsAt353408To353536
theorem PredecessorsAt353536To353664 : ∀ i, 353536 ≤ i → i < 353664 → goodGap i=true := check_join PredecessorsAt353536 PredecessorsAt353600
theorem PredecessorsAt353664To353792 : ∀ i, 353664 ≤ i → i < 353792 → goodGap i=true := check_join PredecessorsAt353664 PredecessorsAt353728
theorem PredecessorsAt353536To353792 : ∀ i, 353536 ≤ i → i < 353792 → goodGap i=true := check_join PredecessorsAt353536To353664 PredecessorsAt353664To353792
theorem PredecessorsAt353280To353792 : ∀ i, 353280 ≤ i → i < 353792 → goodGap i=true := check_join PredecessorsAt353280To353536 PredecessorsAt353536To353792
theorem PredecessorsAt353792To353920 : ∀ i, 353792 ≤ i → i < 353920 → goodGap i=true := check_join PredecessorsAt353792 PredecessorsAt353856
theorem PredecessorsAt353920To354048 : ∀ i, 353920 ≤ i → i < 354048 → goodGap i=true := check_join PredecessorsAt353920 PredecessorsAt353984
theorem PredecessorsAt353792To354048 : ∀ i, 353792 ≤ i → i < 354048 → goodGap i=true := check_join PredecessorsAt353792To353920 PredecessorsAt353920To354048
theorem PredecessorsAt354048To354176 : ∀ i, 354048 ≤ i → i < 354176 → goodGap i=true := check_join PredecessorsAt354048 PredecessorsAt354112
theorem PredecessorsAt354176To354304 : ∀ i, 354176 ≤ i → i < 354304 → goodGap i=true := check_join PredecessorsAt354176 PredecessorsAt354240
theorem PredecessorsAt354048To354304 : ∀ i, 354048 ≤ i → i < 354304 → goodGap i=true := check_join PredecessorsAt354048To354176 PredecessorsAt354176To354304
theorem PredecessorsAt353792To354304 : ∀ i, 353792 ≤ i → i < 354304 → goodGap i=true := check_join PredecessorsAt353792To354048 PredecessorsAt354048To354304
theorem PredecessorsAt353280To354304 : ∀ i, 353280 ≤ i → i < 354304 → goodGap i=true := check_join PredecessorsAt353280To353792 PredecessorsAt353792To354304
theorem PredecessorsAt352256To354304 : ∀ i, 352256 ≤ i → i < 354304 → goodGap i=true := check_join PredecessorsAt352256To353280 PredecessorsAt353280To354304
end FiroozCount.BaseLookups15
