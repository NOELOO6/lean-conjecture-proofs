import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt122880 : ∀ i, 122880 ≤ i → i < 122944 → goodGap i=true := batchCheck_ok _ 122880 64 (by decide +kernel)
theorem PredecessorsAt122944 : ∀ i, 122944 ≤ i → i < 123008 → goodGap i=true := batchCheck_ok _ 122944 64 (by decide +kernel)
theorem PredecessorsAt123008 : ∀ i, 123008 ≤ i → i < 123072 → goodGap i=true := batchCheck_ok _ 123008 64 (by decide +kernel)
theorem PredecessorsAt123072 : ∀ i, 123072 ≤ i → i < 123136 → goodGap i=true := batchCheck_ok _ 123072 64 (by decide +kernel)
theorem PredecessorsAt123136 : ∀ i, 123136 ≤ i → i < 123200 → goodGap i=true := batchCheck_ok _ 123136 64 (by decide +kernel)
theorem PredecessorsAt123200 : ∀ i, 123200 ≤ i → i < 123264 → goodGap i=true := batchCheck_ok _ 123200 64 (by decide +kernel)
theorem PredecessorsAt123264 : ∀ i, 123264 ≤ i → i < 123328 → goodGap i=true := batchCheck_ok _ 123264 64 (by decide +kernel)
theorem PredecessorsAt123328 : ∀ i, 123328 ≤ i → i < 123392 → goodGap i=true := batchCheck_ok _ 123328 64 (by decide +kernel)
theorem PredecessorsAt123392 : ∀ i, 123392 ≤ i → i < 123456 → goodGap i=true := batchCheck_ok _ 123392 64 (by decide +kernel)
theorem PredecessorsAt123456 : ∀ i, 123456 ≤ i → i < 123520 → goodGap i=true := batchCheck_ok _ 123456 64 (by decide +kernel)
theorem PredecessorsAt123520 : ∀ i, 123520 ≤ i → i < 123584 → goodGap i=true := batchCheck_ok _ 123520 64 (by decide +kernel)
theorem PredecessorsAt123584 : ∀ i, 123584 ≤ i → i < 123648 → goodGap i=true := batchCheck_ok _ 123584 64 (by decide +kernel)
theorem PredecessorsAt123648 : ∀ i, 123648 ≤ i → i < 123712 → goodGap i=true := batchCheck_ok _ 123648 64 (by decide +kernel)
theorem PredecessorsAt123712 : ∀ i, 123712 ≤ i → i < 123776 → goodGap i=true := batchCheck_ok _ 123712 64 (by decide +kernel)
theorem PredecessorsAt123776 : ∀ i, 123776 ≤ i → i < 123840 → goodGap i=true := batchCheck_ok _ 123776 64 (by decide +kernel)
theorem PredecessorsAt123840 : ∀ i, 123840 ≤ i → i < 123904 → goodGap i=true := batchCheck_ok _ 123840 64 (by decide +kernel)
theorem PredecessorsAt123904 : ∀ i, 123904 ≤ i → i < 123968 → goodGap i=true := batchCheck_ok _ 123904 64 (by decide +kernel)
theorem PredecessorsAt123968 : ∀ i, 123968 ≤ i → i < 124032 → goodGap i=true := batchCheck_ok _ 123968 64 (by decide +kernel)
theorem PredecessorsAt124032 : ∀ i, 124032 ≤ i → i < 124096 → goodGap i=true := batchCheck_ok _ 124032 64 (by decide +kernel)
theorem PredecessorsAt124096 : ∀ i, 124096 ≤ i → i < 124160 → goodGap i=true := batchCheck_ok _ 124096 64 (by decide +kernel)
theorem PredecessorsAt124160 : ∀ i, 124160 ≤ i → i < 124224 → goodGap i=true := batchCheck_ok _ 124160 64 (by decide +kernel)
theorem PredecessorsAt124224 : ∀ i, 124224 ≤ i → i < 124288 → goodGap i=true := batchCheck_ok _ 124224 64 (by decide +kernel)
theorem PredecessorsAt124288 : ∀ i, 124288 ≤ i → i < 124352 → goodGap i=true := batchCheck_ok _ 124288 64 (by decide +kernel)
theorem PredecessorsAt124352 : ∀ i, 124352 ≤ i → i < 124416 → goodGap i=true := batchCheck_ok _ 124352 64 (by decide +kernel)
theorem PredecessorsAt124416 : ∀ i, 124416 ≤ i → i < 124480 → goodGap i=true := batchCheck_ok _ 124416 64 (by decide +kernel)
theorem PredecessorsAt124480 : ∀ i, 124480 ≤ i → i < 124544 → goodGap i=true := batchCheck_ok _ 124480 64 (by decide +kernel)
theorem PredecessorsAt124544 : ∀ i, 124544 ≤ i → i < 124608 → goodGap i=true := batchCheck_ok _ 124544 64 (by decide +kernel)
theorem PredecessorsAt124608 : ∀ i, 124608 ≤ i → i < 124672 → goodGap i=true := batchCheck_ok _ 124608 64 (by decide +kernel)
theorem PredecessorsAt124672 : ∀ i, 124672 ≤ i → i < 124736 → goodGap i=true := batchCheck_ok _ 124672 64 (by decide +kernel)
theorem PredecessorsAt124736 : ∀ i, 124736 ≤ i → i < 124800 → goodGap i=true := batchCheck_ok _ 124736 64 (by decide +kernel)
theorem PredecessorsAt124800 : ∀ i, 124800 ≤ i → i < 124864 → goodGap i=true := batchCheck_ok _ 124800 64 (by decide +kernel)
theorem PredecessorsAt124864 : ∀ i, 124864 ≤ i → i < 124928 → goodGap i=true := batchCheck_ok _ 124864 64 (by decide +kernel)
theorem PredecessorsAt122880To123008 : ∀ i, 122880 ≤ i → i < 123008 → goodGap i=true := check_join PredecessorsAt122880 PredecessorsAt122944
theorem PredecessorsAt123008To123136 : ∀ i, 123008 ≤ i → i < 123136 → goodGap i=true := check_join PredecessorsAt123008 PredecessorsAt123072
theorem PredecessorsAt122880To123136 : ∀ i, 122880 ≤ i → i < 123136 → goodGap i=true := check_join PredecessorsAt122880To123008 PredecessorsAt123008To123136
theorem PredecessorsAt123136To123264 : ∀ i, 123136 ≤ i → i < 123264 → goodGap i=true := check_join PredecessorsAt123136 PredecessorsAt123200
theorem PredecessorsAt123264To123392 : ∀ i, 123264 ≤ i → i < 123392 → goodGap i=true := check_join PredecessorsAt123264 PredecessorsAt123328
theorem PredecessorsAt123136To123392 : ∀ i, 123136 ≤ i → i < 123392 → goodGap i=true := check_join PredecessorsAt123136To123264 PredecessorsAt123264To123392
theorem PredecessorsAt122880To123392 : ∀ i, 122880 ≤ i → i < 123392 → goodGap i=true := check_join PredecessorsAt122880To123136 PredecessorsAt123136To123392
theorem PredecessorsAt123392To123520 : ∀ i, 123392 ≤ i → i < 123520 → goodGap i=true := check_join PredecessorsAt123392 PredecessorsAt123456
theorem PredecessorsAt123520To123648 : ∀ i, 123520 ≤ i → i < 123648 → goodGap i=true := check_join PredecessorsAt123520 PredecessorsAt123584
theorem PredecessorsAt123392To123648 : ∀ i, 123392 ≤ i → i < 123648 → goodGap i=true := check_join PredecessorsAt123392To123520 PredecessorsAt123520To123648
theorem PredecessorsAt123648To123776 : ∀ i, 123648 ≤ i → i < 123776 → goodGap i=true := check_join PredecessorsAt123648 PredecessorsAt123712
theorem PredecessorsAt123776To123904 : ∀ i, 123776 ≤ i → i < 123904 → goodGap i=true := check_join PredecessorsAt123776 PredecessorsAt123840
theorem PredecessorsAt123648To123904 : ∀ i, 123648 ≤ i → i < 123904 → goodGap i=true := check_join PredecessorsAt123648To123776 PredecessorsAt123776To123904
theorem PredecessorsAt123392To123904 : ∀ i, 123392 ≤ i → i < 123904 → goodGap i=true := check_join PredecessorsAt123392To123648 PredecessorsAt123648To123904
theorem PredecessorsAt122880To123904 : ∀ i, 122880 ≤ i → i < 123904 → goodGap i=true := check_join PredecessorsAt122880To123392 PredecessorsAt123392To123904
theorem PredecessorsAt123904To124032 : ∀ i, 123904 ≤ i → i < 124032 → goodGap i=true := check_join PredecessorsAt123904 PredecessorsAt123968
theorem PredecessorsAt124032To124160 : ∀ i, 124032 ≤ i → i < 124160 → goodGap i=true := check_join PredecessorsAt124032 PredecessorsAt124096
theorem PredecessorsAt123904To124160 : ∀ i, 123904 ≤ i → i < 124160 → goodGap i=true := check_join PredecessorsAt123904To124032 PredecessorsAt124032To124160
theorem PredecessorsAt124160To124288 : ∀ i, 124160 ≤ i → i < 124288 → goodGap i=true := check_join PredecessorsAt124160 PredecessorsAt124224
theorem PredecessorsAt124288To124416 : ∀ i, 124288 ≤ i → i < 124416 → goodGap i=true := check_join PredecessorsAt124288 PredecessorsAt124352
theorem PredecessorsAt124160To124416 : ∀ i, 124160 ≤ i → i < 124416 → goodGap i=true := check_join PredecessorsAt124160To124288 PredecessorsAt124288To124416
theorem PredecessorsAt123904To124416 : ∀ i, 123904 ≤ i → i < 124416 → goodGap i=true := check_join PredecessorsAt123904To124160 PredecessorsAt124160To124416
theorem PredecessorsAt124416To124544 : ∀ i, 124416 ≤ i → i < 124544 → goodGap i=true := check_join PredecessorsAt124416 PredecessorsAt124480
theorem PredecessorsAt124544To124672 : ∀ i, 124544 ≤ i → i < 124672 → goodGap i=true := check_join PredecessorsAt124544 PredecessorsAt124608
theorem PredecessorsAt124416To124672 : ∀ i, 124416 ≤ i → i < 124672 → goodGap i=true := check_join PredecessorsAt124416To124544 PredecessorsAt124544To124672
theorem PredecessorsAt124672To124800 : ∀ i, 124672 ≤ i → i < 124800 → goodGap i=true := check_join PredecessorsAt124672 PredecessorsAt124736
theorem PredecessorsAt124800To124928 : ∀ i, 124800 ≤ i → i < 124928 → goodGap i=true := check_join PredecessorsAt124800 PredecessorsAt124864
theorem PredecessorsAt124672To124928 : ∀ i, 124672 ≤ i → i < 124928 → goodGap i=true := check_join PredecessorsAt124672To124800 PredecessorsAt124800To124928
theorem PredecessorsAt124416To124928 : ∀ i, 124416 ≤ i → i < 124928 → goodGap i=true := check_join PredecessorsAt124416To124672 PredecessorsAt124672To124928
theorem PredecessorsAt123904To124928 : ∀ i, 123904 ≤ i → i < 124928 → goodGap i=true := check_join PredecessorsAt123904To124416 PredecessorsAt124416To124928
theorem PredecessorsAt122880To124928 : ∀ i, 122880 ≤ i → i < 124928 → goodGap i=true := check_join PredecessorsAt122880To123904 PredecessorsAt123904To124928
end FiroozCount.BaseLookups15
