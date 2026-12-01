import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt245760 : ∀ i, 245760 ≤ i → i < 245824 → goodGap i=true := batchCheck_ok _ 245760 64 (by decide +kernel)
theorem PredecessorsAt245824 : ∀ i, 245824 ≤ i → i < 245888 → goodGap i=true := batchCheck_ok _ 245824 64 (by decide +kernel)
theorem PredecessorsAt245888 : ∀ i, 245888 ≤ i → i < 245952 → goodGap i=true := batchCheck_ok _ 245888 64 (by decide +kernel)
theorem PredecessorsAt245952 : ∀ i, 245952 ≤ i → i < 246016 → goodGap i=true := batchCheck_ok _ 245952 64 (by decide +kernel)
theorem PredecessorsAt246016 : ∀ i, 246016 ≤ i → i < 246080 → goodGap i=true := batchCheck_ok _ 246016 64 (by decide +kernel)
theorem PredecessorsAt246080 : ∀ i, 246080 ≤ i → i < 246144 → goodGap i=true := batchCheck_ok _ 246080 64 (by decide +kernel)
theorem PredecessorsAt246144 : ∀ i, 246144 ≤ i → i < 246208 → goodGap i=true := batchCheck_ok _ 246144 64 (by decide +kernel)
theorem PredecessorsAt246208 : ∀ i, 246208 ≤ i → i < 246272 → goodGap i=true := batchCheck_ok _ 246208 64 (by decide +kernel)
theorem PredecessorsAt246272 : ∀ i, 246272 ≤ i → i < 246336 → goodGap i=true := batchCheck_ok _ 246272 64 (by decide +kernel)
theorem PredecessorsAt246336 : ∀ i, 246336 ≤ i → i < 246400 → goodGap i=true := batchCheck_ok _ 246336 64 (by decide +kernel)
theorem PredecessorsAt246400 : ∀ i, 246400 ≤ i → i < 246464 → goodGap i=true := batchCheck_ok _ 246400 64 (by decide +kernel)
theorem PredecessorsAt246464 : ∀ i, 246464 ≤ i → i < 246528 → goodGap i=true := batchCheck_ok _ 246464 64 (by decide +kernel)
theorem PredecessorsAt246528 : ∀ i, 246528 ≤ i → i < 246592 → goodGap i=true := batchCheck_ok _ 246528 64 (by decide +kernel)
theorem PredecessorsAt246592 : ∀ i, 246592 ≤ i → i < 246656 → goodGap i=true := batchCheck_ok _ 246592 64 (by decide +kernel)
theorem PredecessorsAt246656 : ∀ i, 246656 ≤ i → i < 246720 → goodGap i=true := batchCheck_ok _ 246656 64 (by decide +kernel)
theorem PredecessorsAt246720 : ∀ i, 246720 ≤ i → i < 246784 → goodGap i=true := batchCheck_ok _ 246720 64 (by decide +kernel)
theorem PredecessorsAt246784 : ∀ i, 246784 ≤ i → i < 246848 → goodGap i=true := batchCheck_ok _ 246784 64 (by decide +kernel)
theorem PredecessorsAt246848 : ∀ i, 246848 ≤ i → i < 246912 → goodGap i=true := batchCheck_ok _ 246848 64 (by decide +kernel)
theorem PredecessorsAt246912 : ∀ i, 246912 ≤ i → i < 246976 → goodGap i=true := batchCheck_ok _ 246912 64 (by decide +kernel)
theorem PredecessorsAt246976 : ∀ i, 246976 ≤ i → i < 247040 → goodGap i=true := batchCheck_ok _ 246976 64 (by decide +kernel)
theorem PredecessorsAt247040 : ∀ i, 247040 ≤ i → i < 247104 → goodGap i=true := batchCheck_ok _ 247040 64 (by decide +kernel)
theorem PredecessorsAt247104 : ∀ i, 247104 ≤ i → i < 247168 → goodGap i=true := batchCheck_ok _ 247104 64 (by decide +kernel)
theorem PredecessorsAt247168 : ∀ i, 247168 ≤ i → i < 247232 → goodGap i=true := batchCheck_ok _ 247168 64 (by decide +kernel)
theorem PredecessorsAt247232 : ∀ i, 247232 ≤ i → i < 247296 → goodGap i=true := batchCheck_ok _ 247232 64 (by decide +kernel)
theorem PredecessorsAt247296 : ∀ i, 247296 ≤ i → i < 247360 → goodGap i=true := batchCheck_ok _ 247296 64 (by decide +kernel)
theorem PredecessorsAt247360 : ∀ i, 247360 ≤ i → i < 247424 → goodGap i=true := batchCheck_ok _ 247360 64 (by decide +kernel)
theorem PredecessorsAt247424 : ∀ i, 247424 ≤ i → i < 247488 → goodGap i=true := batchCheck_ok _ 247424 64 (by decide +kernel)
theorem PredecessorsAt247488 : ∀ i, 247488 ≤ i → i < 247552 → goodGap i=true := batchCheck_ok _ 247488 64 (by decide +kernel)
theorem PredecessorsAt247552 : ∀ i, 247552 ≤ i → i < 247616 → goodGap i=true := batchCheck_ok _ 247552 64 (by decide +kernel)
theorem PredecessorsAt247616 : ∀ i, 247616 ≤ i → i < 247680 → goodGap i=true := batchCheck_ok _ 247616 64 (by decide +kernel)
theorem PredecessorsAt247680 : ∀ i, 247680 ≤ i → i < 247744 → goodGap i=true := batchCheck_ok _ 247680 64 (by decide +kernel)
theorem PredecessorsAt247744 : ∀ i, 247744 ≤ i → i < 247808 → goodGap i=true := batchCheck_ok _ 247744 64 (by decide +kernel)
theorem PredecessorsAt245760To245888 : ∀ i, 245760 ≤ i → i < 245888 → goodGap i=true := check_join PredecessorsAt245760 PredecessorsAt245824
theorem PredecessorsAt245888To246016 : ∀ i, 245888 ≤ i → i < 246016 → goodGap i=true := check_join PredecessorsAt245888 PredecessorsAt245952
theorem PredecessorsAt245760To246016 : ∀ i, 245760 ≤ i → i < 246016 → goodGap i=true := check_join PredecessorsAt245760To245888 PredecessorsAt245888To246016
theorem PredecessorsAt246016To246144 : ∀ i, 246016 ≤ i → i < 246144 → goodGap i=true := check_join PredecessorsAt246016 PredecessorsAt246080
theorem PredecessorsAt246144To246272 : ∀ i, 246144 ≤ i → i < 246272 → goodGap i=true := check_join PredecessorsAt246144 PredecessorsAt246208
theorem PredecessorsAt246016To246272 : ∀ i, 246016 ≤ i → i < 246272 → goodGap i=true := check_join PredecessorsAt246016To246144 PredecessorsAt246144To246272
theorem PredecessorsAt245760To246272 : ∀ i, 245760 ≤ i → i < 246272 → goodGap i=true := check_join PredecessorsAt245760To246016 PredecessorsAt246016To246272
theorem PredecessorsAt246272To246400 : ∀ i, 246272 ≤ i → i < 246400 → goodGap i=true := check_join PredecessorsAt246272 PredecessorsAt246336
theorem PredecessorsAt246400To246528 : ∀ i, 246400 ≤ i → i < 246528 → goodGap i=true := check_join PredecessorsAt246400 PredecessorsAt246464
theorem PredecessorsAt246272To246528 : ∀ i, 246272 ≤ i → i < 246528 → goodGap i=true := check_join PredecessorsAt246272To246400 PredecessorsAt246400To246528
theorem PredecessorsAt246528To246656 : ∀ i, 246528 ≤ i → i < 246656 → goodGap i=true := check_join PredecessorsAt246528 PredecessorsAt246592
theorem PredecessorsAt246656To246784 : ∀ i, 246656 ≤ i → i < 246784 → goodGap i=true := check_join PredecessorsAt246656 PredecessorsAt246720
theorem PredecessorsAt246528To246784 : ∀ i, 246528 ≤ i → i < 246784 → goodGap i=true := check_join PredecessorsAt246528To246656 PredecessorsAt246656To246784
theorem PredecessorsAt246272To246784 : ∀ i, 246272 ≤ i → i < 246784 → goodGap i=true := check_join PredecessorsAt246272To246528 PredecessorsAt246528To246784
theorem PredecessorsAt245760To246784 : ∀ i, 245760 ≤ i → i < 246784 → goodGap i=true := check_join PredecessorsAt245760To246272 PredecessorsAt246272To246784
theorem PredecessorsAt246784To246912 : ∀ i, 246784 ≤ i → i < 246912 → goodGap i=true := check_join PredecessorsAt246784 PredecessorsAt246848
theorem PredecessorsAt246912To247040 : ∀ i, 246912 ≤ i → i < 247040 → goodGap i=true := check_join PredecessorsAt246912 PredecessorsAt246976
theorem PredecessorsAt246784To247040 : ∀ i, 246784 ≤ i → i < 247040 → goodGap i=true := check_join PredecessorsAt246784To246912 PredecessorsAt246912To247040
theorem PredecessorsAt247040To247168 : ∀ i, 247040 ≤ i → i < 247168 → goodGap i=true := check_join PredecessorsAt247040 PredecessorsAt247104
theorem PredecessorsAt247168To247296 : ∀ i, 247168 ≤ i → i < 247296 → goodGap i=true := check_join PredecessorsAt247168 PredecessorsAt247232
theorem PredecessorsAt247040To247296 : ∀ i, 247040 ≤ i → i < 247296 → goodGap i=true := check_join PredecessorsAt247040To247168 PredecessorsAt247168To247296
theorem PredecessorsAt246784To247296 : ∀ i, 246784 ≤ i → i < 247296 → goodGap i=true := check_join PredecessorsAt246784To247040 PredecessorsAt247040To247296
theorem PredecessorsAt247296To247424 : ∀ i, 247296 ≤ i → i < 247424 → goodGap i=true := check_join PredecessorsAt247296 PredecessorsAt247360
theorem PredecessorsAt247424To247552 : ∀ i, 247424 ≤ i → i < 247552 → goodGap i=true := check_join PredecessorsAt247424 PredecessorsAt247488
theorem PredecessorsAt247296To247552 : ∀ i, 247296 ≤ i → i < 247552 → goodGap i=true := check_join PredecessorsAt247296To247424 PredecessorsAt247424To247552
theorem PredecessorsAt247552To247680 : ∀ i, 247552 ≤ i → i < 247680 → goodGap i=true := check_join PredecessorsAt247552 PredecessorsAt247616
theorem PredecessorsAt247680To247808 : ∀ i, 247680 ≤ i → i < 247808 → goodGap i=true := check_join PredecessorsAt247680 PredecessorsAt247744
theorem PredecessorsAt247552To247808 : ∀ i, 247552 ≤ i → i < 247808 → goodGap i=true := check_join PredecessorsAt247552To247680 PredecessorsAt247680To247808
theorem PredecessorsAt247296To247808 : ∀ i, 247296 ≤ i → i < 247808 → goodGap i=true := check_join PredecessorsAt247296To247552 PredecessorsAt247552To247808
theorem PredecessorsAt246784To247808 : ∀ i, 246784 ≤ i → i < 247808 → goodGap i=true := check_join PredecessorsAt246784To247296 PredecessorsAt247296To247808
theorem PredecessorsAt245760To247808 : ∀ i, 245760 ≤ i → i < 247808 → goodGap i=true := check_join PredecessorsAt245760To246784 PredecessorsAt246784To247808
end FiroozCount.BaseLookups15
