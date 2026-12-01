import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt112640 : ∀ i, 112640 ≤ i → i < 112704 → goodGap i=true := batchCheck_ok _ 112640 64 (by decide +kernel)
theorem PredecessorsAt112704 : ∀ i, 112704 ≤ i → i < 112768 → goodGap i=true := batchCheck_ok _ 112704 64 (by decide +kernel)
theorem PredecessorsAt112768 : ∀ i, 112768 ≤ i → i < 112832 → goodGap i=true := batchCheck_ok _ 112768 64 (by decide +kernel)
theorem PredecessorsAt112832 : ∀ i, 112832 ≤ i → i < 112896 → goodGap i=true := batchCheck_ok _ 112832 64 (by decide +kernel)
theorem PredecessorsAt112896 : ∀ i, 112896 ≤ i → i < 112960 → goodGap i=true := batchCheck_ok _ 112896 64 (by decide +kernel)
theorem PredecessorsAt112960 : ∀ i, 112960 ≤ i → i < 113024 → goodGap i=true := batchCheck_ok _ 112960 64 (by decide +kernel)
theorem PredecessorsAt113024 : ∀ i, 113024 ≤ i → i < 113088 → goodGap i=true := batchCheck_ok _ 113024 64 (by decide +kernel)
theorem PredecessorsAt113088 : ∀ i, 113088 ≤ i → i < 113152 → goodGap i=true := batchCheck_ok _ 113088 64 (by decide +kernel)
theorem PredecessorsAt113152 : ∀ i, 113152 ≤ i → i < 113216 → goodGap i=true := batchCheck_ok _ 113152 64 (by decide +kernel)
theorem PredecessorsAt113216 : ∀ i, 113216 ≤ i → i < 113280 → goodGap i=true := batchCheck_ok _ 113216 64 (by decide +kernel)
theorem PredecessorsAt113280 : ∀ i, 113280 ≤ i → i < 113344 → goodGap i=true := batchCheck_ok _ 113280 64 (by decide +kernel)
theorem PredecessorsAt113344 : ∀ i, 113344 ≤ i → i < 113408 → goodGap i=true := batchCheck_ok _ 113344 64 (by decide +kernel)
theorem PredecessorsAt113408 : ∀ i, 113408 ≤ i → i < 113472 → goodGap i=true := batchCheck_ok _ 113408 64 (by decide +kernel)
theorem PredecessorsAt113472 : ∀ i, 113472 ≤ i → i < 113536 → goodGap i=true := batchCheck_ok _ 113472 64 (by decide +kernel)
theorem PredecessorsAt113536 : ∀ i, 113536 ≤ i → i < 113600 → goodGap i=true := batchCheck_ok _ 113536 64 (by decide +kernel)
theorem PredecessorsAt113600 : ∀ i, 113600 ≤ i → i < 113664 → goodGap i=true := batchCheck_ok _ 113600 64 (by decide +kernel)
theorem PredecessorsAt113664 : ∀ i, 113664 ≤ i → i < 113728 → goodGap i=true := batchCheck_ok _ 113664 64 (by decide +kernel)
theorem PredecessorsAt113728 : ∀ i, 113728 ≤ i → i < 113792 → goodGap i=true := batchCheck_ok _ 113728 64 (by decide +kernel)
theorem PredecessorsAt113792 : ∀ i, 113792 ≤ i → i < 113856 → goodGap i=true := batchCheck_ok _ 113792 64 (by decide +kernel)
theorem PredecessorsAt113856 : ∀ i, 113856 ≤ i → i < 113920 → goodGap i=true := batchCheck_ok _ 113856 64 (by decide +kernel)
theorem PredecessorsAt113920 : ∀ i, 113920 ≤ i → i < 113984 → goodGap i=true := batchCheck_ok _ 113920 64 (by decide +kernel)
theorem PredecessorsAt113984 : ∀ i, 113984 ≤ i → i < 114048 → goodGap i=true := batchCheck_ok _ 113984 64 (by decide +kernel)
theorem PredecessorsAt114048 : ∀ i, 114048 ≤ i → i < 114112 → goodGap i=true := batchCheck_ok _ 114048 64 (by decide +kernel)
theorem PredecessorsAt114112 : ∀ i, 114112 ≤ i → i < 114176 → goodGap i=true := batchCheck_ok _ 114112 64 (by decide +kernel)
theorem PredecessorsAt114176 : ∀ i, 114176 ≤ i → i < 114240 → goodGap i=true := batchCheck_ok _ 114176 64 (by decide +kernel)
theorem PredecessorsAt114240 : ∀ i, 114240 ≤ i → i < 114304 → goodGap i=true := batchCheck_ok _ 114240 64 (by decide +kernel)
theorem PredecessorsAt114304 : ∀ i, 114304 ≤ i → i < 114368 → goodGap i=true := batchCheck_ok _ 114304 64 (by decide +kernel)
theorem PredecessorsAt114368 : ∀ i, 114368 ≤ i → i < 114432 → goodGap i=true := batchCheck_ok _ 114368 64 (by decide +kernel)
theorem PredecessorsAt114432 : ∀ i, 114432 ≤ i → i < 114496 → goodGap i=true := batchCheck_ok _ 114432 64 (by decide +kernel)
theorem PredecessorsAt114496 : ∀ i, 114496 ≤ i → i < 114560 → goodGap i=true := batchCheck_ok _ 114496 64 (by decide +kernel)
theorem PredecessorsAt114560 : ∀ i, 114560 ≤ i → i < 114624 → goodGap i=true := batchCheck_ok _ 114560 64 (by decide +kernel)
theorem PredecessorsAt114624 : ∀ i, 114624 ≤ i → i < 114688 → goodGap i=true := batchCheck_ok _ 114624 64 (by decide +kernel)
theorem PredecessorsAt112640To112768 : ∀ i, 112640 ≤ i → i < 112768 → goodGap i=true := check_join PredecessorsAt112640 PredecessorsAt112704
theorem PredecessorsAt112768To112896 : ∀ i, 112768 ≤ i → i < 112896 → goodGap i=true := check_join PredecessorsAt112768 PredecessorsAt112832
theorem PredecessorsAt112640To112896 : ∀ i, 112640 ≤ i → i < 112896 → goodGap i=true := check_join PredecessorsAt112640To112768 PredecessorsAt112768To112896
theorem PredecessorsAt112896To113024 : ∀ i, 112896 ≤ i → i < 113024 → goodGap i=true := check_join PredecessorsAt112896 PredecessorsAt112960
theorem PredecessorsAt113024To113152 : ∀ i, 113024 ≤ i → i < 113152 → goodGap i=true := check_join PredecessorsAt113024 PredecessorsAt113088
theorem PredecessorsAt112896To113152 : ∀ i, 112896 ≤ i → i < 113152 → goodGap i=true := check_join PredecessorsAt112896To113024 PredecessorsAt113024To113152
theorem PredecessorsAt112640To113152 : ∀ i, 112640 ≤ i → i < 113152 → goodGap i=true := check_join PredecessorsAt112640To112896 PredecessorsAt112896To113152
theorem PredecessorsAt113152To113280 : ∀ i, 113152 ≤ i → i < 113280 → goodGap i=true := check_join PredecessorsAt113152 PredecessorsAt113216
theorem PredecessorsAt113280To113408 : ∀ i, 113280 ≤ i → i < 113408 → goodGap i=true := check_join PredecessorsAt113280 PredecessorsAt113344
theorem PredecessorsAt113152To113408 : ∀ i, 113152 ≤ i → i < 113408 → goodGap i=true := check_join PredecessorsAt113152To113280 PredecessorsAt113280To113408
theorem PredecessorsAt113408To113536 : ∀ i, 113408 ≤ i → i < 113536 → goodGap i=true := check_join PredecessorsAt113408 PredecessorsAt113472
theorem PredecessorsAt113536To113664 : ∀ i, 113536 ≤ i → i < 113664 → goodGap i=true := check_join PredecessorsAt113536 PredecessorsAt113600
theorem PredecessorsAt113408To113664 : ∀ i, 113408 ≤ i → i < 113664 → goodGap i=true := check_join PredecessorsAt113408To113536 PredecessorsAt113536To113664
theorem PredecessorsAt113152To113664 : ∀ i, 113152 ≤ i → i < 113664 → goodGap i=true := check_join PredecessorsAt113152To113408 PredecessorsAt113408To113664
theorem PredecessorsAt112640To113664 : ∀ i, 112640 ≤ i → i < 113664 → goodGap i=true := check_join PredecessorsAt112640To113152 PredecessorsAt113152To113664
theorem PredecessorsAt113664To113792 : ∀ i, 113664 ≤ i → i < 113792 → goodGap i=true := check_join PredecessorsAt113664 PredecessorsAt113728
theorem PredecessorsAt113792To113920 : ∀ i, 113792 ≤ i → i < 113920 → goodGap i=true := check_join PredecessorsAt113792 PredecessorsAt113856
theorem PredecessorsAt113664To113920 : ∀ i, 113664 ≤ i → i < 113920 → goodGap i=true := check_join PredecessorsAt113664To113792 PredecessorsAt113792To113920
theorem PredecessorsAt113920To114048 : ∀ i, 113920 ≤ i → i < 114048 → goodGap i=true := check_join PredecessorsAt113920 PredecessorsAt113984
theorem PredecessorsAt114048To114176 : ∀ i, 114048 ≤ i → i < 114176 → goodGap i=true := check_join PredecessorsAt114048 PredecessorsAt114112
theorem PredecessorsAt113920To114176 : ∀ i, 113920 ≤ i → i < 114176 → goodGap i=true := check_join PredecessorsAt113920To114048 PredecessorsAt114048To114176
theorem PredecessorsAt113664To114176 : ∀ i, 113664 ≤ i → i < 114176 → goodGap i=true := check_join PredecessorsAt113664To113920 PredecessorsAt113920To114176
theorem PredecessorsAt114176To114304 : ∀ i, 114176 ≤ i → i < 114304 → goodGap i=true := check_join PredecessorsAt114176 PredecessorsAt114240
theorem PredecessorsAt114304To114432 : ∀ i, 114304 ≤ i → i < 114432 → goodGap i=true := check_join PredecessorsAt114304 PredecessorsAt114368
theorem PredecessorsAt114176To114432 : ∀ i, 114176 ≤ i → i < 114432 → goodGap i=true := check_join PredecessorsAt114176To114304 PredecessorsAt114304To114432
theorem PredecessorsAt114432To114560 : ∀ i, 114432 ≤ i → i < 114560 → goodGap i=true := check_join PredecessorsAt114432 PredecessorsAt114496
theorem PredecessorsAt114560To114688 : ∀ i, 114560 ≤ i → i < 114688 → goodGap i=true := check_join PredecessorsAt114560 PredecessorsAt114624
theorem PredecessorsAt114432To114688 : ∀ i, 114432 ≤ i → i < 114688 → goodGap i=true := check_join PredecessorsAt114432To114560 PredecessorsAt114560To114688
theorem PredecessorsAt114176To114688 : ∀ i, 114176 ≤ i → i < 114688 → goodGap i=true := check_join PredecessorsAt114176To114432 PredecessorsAt114432To114688
theorem PredecessorsAt113664To114688 : ∀ i, 113664 ≤ i → i < 114688 → goodGap i=true := check_join PredecessorsAt113664To114176 PredecessorsAt114176To114688
theorem PredecessorsAt112640To114688 : ∀ i, 112640 ≤ i → i < 114688 → goodGap i=true := check_join PredecessorsAt112640To113664 PredecessorsAt113664To114688
end FiroozCount.BaseLookups15
