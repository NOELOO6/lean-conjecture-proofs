import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt114688 : ∀ i, 114688 ≤ i → i < 114752 → goodGap i=true := batchCheck_ok _ 114688 64 (by decide +kernel)
theorem PredecessorsAt114752 : ∀ i, 114752 ≤ i → i < 114816 → goodGap i=true := batchCheck_ok _ 114752 64 (by decide +kernel)
theorem PredecessorsAt114816 : ∀ i, 114816 ≤ i → i < 114880 → goodGap i=true := batchCheck_ok _ 114816 64 (by decide +kernel)
theorem PredecessorsAt114880 : ∀ i, 114880 ≤ i → i < 114944 → goodGap i=true := batchCheck_ok _ 114880 64 (by decide +kernel)
theorem PredecessorsAt114944 : ∀ i, 114944 ≤ i → i < 115008 → goodGap i=true := batchCheck_ok _ 114944 64 (by decide +kernel)
theorem PredecessorsAt115008 : ∀ i, 115008 ≤ i → i < 115072 → goodGap i=true := batchCheck_ok _ 115008 64 (by decide +kernel)
theorem PredecessorsAt115072 : ∀ i, 115072 ≤ i → i < 115136 → goodGap i=true := batchCheck_ok _ 115072 64 (by decide +kernel)
theorem PredecessorsAt115136 : ∀ i, 115136 ≤ i → i < 115200 → goodGap i=true := batchCheck_ok _ 115136 64 (by decide +kernel)
theorem PredecessorsAt115200 : ∀ i, 115200 ≤ i → i < 115264 → goodGap i=true := batchCheck_ok _ 115200 64 (by decide +kernel)
theorem PredecessorsAt115264 : ∀ i, 115264 ≤ i → i < 115328 → goodGap i=true := batchCheck_ok _ 115264 64 (by decide +kernel)
theorem PredecessorsAt115328 : ∀ i, 115328 ≤ i → i < 115392 → goodGap i=true := batchCheck_ok _ 115328 64 (by decide +kernel)
theorem PredecessorsAt115392 : ∀ i, 115392 ≤ i → i < 115456 → goodGap i=true := batchCheck_ok _ 115392 64 (by decide +kernel)
theorem PredecessorsAt115456 : ∀ i, 115456 ≤ i → i < 115520 → goodGap i=true := batchCheck_ok _ 115456 64 (by decide +kernel)
theorem PredecessorsAt115520 : ∀ i, 115520 ≤ i → i < 115584 → goodGap i=true := batchCheck_ok _ 115520 64 (by decide +kernel)
theorem PredecessorsAt115584 : ∀ i, 115584 ≤ i → i < 115648 → goodGap i=true := batchCheck_ok _ 115584 64 (by decide +kernel)
theorem PredecessorsAt115648 : ∀ i, 115648 ≤ i → i < 115712 → goodGap i=true := batchCheck_ok _ 115648 64 (by decide +kernel)
theorem PredecessorsAt115712 : ∀ i, 115712 ≤ i → i < 115776 → goodGap i=true := batchCheck_ok _ 115712 64 (by decide +kernel)
theorem PredecessorsAt115776 : ∀ i, 115776 ≤ i → i < 115840 → goodGap i=true := batchCheck_ok _ 115776 64 (by decide +kernel)
theorem PredecessorsAt115840 : ∀ i, 115840 ≤ i → i < 115904 → goodGap i=true := batchCheck_ok _ 115840 64 (by decide +kernel)
theorem PredecessorsAt115904 : ∀ i, 115904 ≤ i → i < 115968 → goodGap i=true := batchCheck_ok _ 115904 64 (by decide +kernel)
theorem PredecessorsAt115968 : ∀ i, 115968 ≤ i → i < 116032 → goodGap i=true := batchCheck_ok _ 115968 64 (by decide +kernel)
theorem PredecessorsAt116032 : ∀ i, 116032 ≤ i → i < 116096 → goodGap i=true := batchCheck_ok _ 116032 64 (by decide +kernel)
theorem PredecessorsAt116096 : ∀ i, 116096 ≤ i → i < 116160 → goodGap i=true := batchCheck_ok _ 116096 64 (by decide +kernel)
theorem PredecessorsAt116160 : ∀ i, 116160 ≤ i → i < 116224 → goodGap i=true := batchCheck_ok _ 116160 64 (by decide +kernel)
theorem PredecessorsAt116224 : ∀ i, 116224 ≤ i → i < 116288 → goodGap i=true := batchCheck_ok _ 116224 64 (by decide +kernel)
theorem PredecessorsAt116288 : ∀ i, 116288 ≤ i → i < 116352 → goodGap i=true := batchCheck_ok _ 116288 64 (by decide +kernel)
theorem PredecessorsAt116352 : ∀ i, 116352 ≤ i → i < 116416 → goodGap i=true := batchCheck_ok _ 116352 64 (by decide +kernel)
theorem PredecessorsAt116416 : ∀ i, 116416 ≤ i → i < 116480 → goodGap i=true := batchCheck_ok _ 116416 64 (by decide +kernel)
theorem PredecessorsAt116480 : ∀ i, 116480 ≤ i → i < 116544 → goodGap i=true := batchCheck_ok _ 116480 64 (by decide +kernel)
theorem PredecessorsAt116544 : ∀ i, 116544 ≤ i → i < 116608 → goodGap i=true := batchCheck_ok _ 116544 64 (by decide +kernel)
theorem PredecessorsAt116608 : ∀ i, 116608 ≤ i → i < 116672 → goodGap i=true := batchCheck_ok _ 116608 64 (by decide +kernel)
theorem PredecessorsAt116672 : ∀ i, 116672 ≤ i → i < 116736 → goodGap i=true := batchCheck_ok _ 116672 64 (by decide +kernel)
theorem PredecessorsAt114688To114816 : ∀ i, 114688 ≤ i → i < 114816 → goodGap i=true := check_join PredecessorsAt114688 PredecessorsAt114752
theorem PredecessorsAt114816To114944 : ∀ i, 114816 ≤ i → i < 114944 → goodGap i=true := check_join PredecessorsAt114816 PredecessorsAt114880
theorem PredecessorsAt114688To114944 : ∀ i, 114688 ≤ i → i < 114944 → goodGap i=true := check_join PredecessorsAt114688To114816 PredecessorsAt114816To114944
theorem PredecessorsAt114944To115072 : ∀ i, 114944 ≤ i → i < 115072 → goodGap i=true := check_join PredecessorsAt114944 PredecessorsAt115008
theorem PredecessorsAt115072To115200 : ∀ i, 115072 ≤ i → i < 115200 → goodGap i=true := check_join PredecessorsAt115072 PredecessorsAt115136
theorem PredecessorsAt114944To115200 : ∀ i, 114944 ≤ i → i < 115200 → goodGap i=true := check_join PredecessorsAt114944To115072 PredecessorsAt115072To115200
theorem PredecessorsAt114688To115200 : ∀ i, 114688 ≤ i → i < 115200 → goodGap i=true := check_join PredecessorsAt114688To114944 PredecessorsAt114944To115200
theorem PredecessorsAt115200To115328 : ∀ i, 115200 ≤ i → i < 115328 → goodGap i=true := check_join PredecessorsAt115200 PredecessorsAt115264
theorem PredecessorsAt115328To115456 : ∀ i, 115328 ≤ i → i < 115456 → goodGap i=true := check_join PredecessorsAt115328 PredecessorsAt115392
theorem PredecessorsAt115200To115456 : ∀ i, 115200 ≤ i → i < 115456 → goodGap i=true := check_join PredecessorsAt115200To115328 PredecessorsAt115328To115456
theorem PredecessorsAt115456To115584 : ∀ i, 115456 ≤ i → i < 115584 → goodGap i=true := check_join PredecessorsAt115456 PredecessorsAt115520
theorem PredecessorsAt115584To115712 : ∀ i, 115584 ≤ i → i < 115712 → goodGap i=true := check_join PredecessorsAt115584 PredecessorsAt115648
theorem PredecessorsAt115456To115712 : ∀ i, 115456 ≤ i → i < 115712 → goodGap i=true := check_join PredecessorsAt115456To115584 PredecessorsAt115584To115712
theorem PredecessorsAt115200To115712 : ∀ i, 115200 ≤ i → i < 115712 → goodGap i=true := check_join PredecessorsAt115200To115456 PredecessorsAt115456To115712
theorem PredecessorsAt114688To115712 : ∀ i, 114688 ≤ i → i < 115712 → goodGap i=true := check_join PredecessorsAt114688To115200 PredecessorsAt115200To115712
theorem PredecessorsAt115712To115840 : ∀ i, 115712 ≤ i → i < 115840 → goodGap i=true := check_join PredecessorsAt115712 PredecessorsAt115776
theorem PredecessorsAt115840To115968 : ∀ i, 115840 ≤ i → i < 115968 → goodGap i=true := check_join PredecessorsAt115840 PredecessorsAt115904
theorem PredecessorsAt115712To115968 : ∀ i, 115712 ≤ i → i < 115968 → goodGap i=true := check_join PredecessorsAt115712To115840 PredecessorsAt115840To115968
theorem PredecessorsAt115968To116096 : ∀ i, 115968 ≤ i → i < 116096 → goodGap i=true := check_join PredecessorsAt115968 PredecessorsAt116032
theorem PredecessorsAt116096To116224 : ∀ i, 116096 ≤ i → i < 116224 → goodGap i=true := check_join PredecessorsAt116096 PredecessorsAt116160
theorem PredecessorsAt115968To116224 : ∀ i, 115968 ≤ i → i < 116224 → goodGap i=true := check_join PredecessorsAt115968To116096 PredecessorsAt116096To116224
theorem PredecessorsAt115712To116224 : ∀ i, 115712 ≤ i → i < 116224 → goodGap i=true := check_join PredecessorsAt115712To115968 PredecessorsAt115968To116224
theorem PredecessorsAt116224To116352 : ∀ i, 116224 ≤ i → i < 116352 → goodGap i=true := check_join PredecessorsAt116224 PredecessorsAt116288
theorem PredecessorsAt116352To116480 : ∀ i, 116352 ≤ i → i < 116480 → goodGap i=true := check_join PredecessorsAt116352 PredecessorsAt116416
theorem PredecessorsAt116224To116480 : ∀ i, 116224 ≤ i → i < 116480 → goodGap i=true := check_join PredecessorsAt116224To116352 PredecessorsAt116352To116480
theorem PredecessorsAt116480To116608 : ∀ i, 116480 ≤ i → i < 116608 → goodGap i=true := check_join PredecessorsAt116480 PredecessorsAt116544
theorem PredecessorsAt116608To116736 : ∀ i, 116608 ≤ i → i < 116736 → goodGap i=true := check_join PredecessorsAt116608 PredecessorsAt116672
theorem PredecessorsAt116480To116736 : ∀ i, 116480 ≤ i → i < 116736 → goodGap i=true := check_join PredecessorsAt116480To116608 PredecessorsAt116608To116736
theorem PredecessorsAt116224To116736 : ∀ i, 116224 ≤ i → i < 116736 → goodGap i=true := check_join PredecessorsAt116224To116480 PredecessorsAt116480To116736
theorem PredecessorsAt115712To116736 : ∀ i, 115712 ≤ i → i < 116736 → goodGap i=true := check_join PredecessorsAt115712To116224 PredecessorsAt116224To116736
theorem PredecessorsAt114688To116736 : ∀ i, 114688 ≤ i → i < 116736 → goodGap i=true := check_join PredecessorsAt114688To115712 PredecessorsAt115712To116736
end FiroozCount.BaseLookups15
