import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt110592 : ∀ i, 110592 ≤ i → i < 110656 → goodGap i=true := batchCheck_ok _ 110592 64 (by decide +kernel)
theorem PredecessorsAt110656 : ∀ i, 110656 ≤ i → i < 110720 → goodGap i=true := batchCheck_ok _ 110656 64 (by decide +kernel)
theorem PredecessorsAt110720 : ∀ i, 110720 ≤ i → i < 110784 → goodGap i=true := batchCheck_ok _ 110720 64 (by decide +kernel)
theorem PredecessorsAt110784 : ∀ i, 110784 ≤ i → i < 110848 → goodGap i=true := batchCheck_ok _ 110784 64 (by decide +kernel)
theorem PredecessorsAt110848 : ∀ i, 110848 ≤ i → i < 110912 → goodGap i=true := batchCheck_ok _ 110848 64 (by decide +kernel)
theorem PredecessorsAt110912 : ∀ i, 110912 ≤ i → i < 110976 → goodGap i=true := batchCheck_ok _ 110912 64 (by decide +kernel)
theorem PredecessorsAt110976 : ∀ i, 110976 ≤ i → i < 111040 → goodGap i=true := batchCheck_ok _ 110976 64 (by decide +kernel)
theorem PredecessorsAt111040 : ∀ i, 111040 ≤ i → i < 111104 → goodGap i=true := batchCheck_ok _ 111040 64 (by decide +kernel)
theorem PredecessorsAt111104 : ∀ i, 111104 ≤ i → i < 111168 → goodGap i=true := batchCheck_ok _ 111104 64 (by decide +kernel)
theorem PredecessorsAt111168 : ∀ i, 111168 ≤ i → i < 111232 → goodGap i=true := batchCheck_ok _ 111168 64 (by decide +kernel)
theorem PredecessorsAt111232 : ∀ i, 111232 ≤ i → i < 111296 → goodGap i=true := batchCheck_ok _ 111232 64 (by decide +kernel)
theorem PredecessorsAt111296 : ∀ i, 111296 ≤ i → i < 111360 → goodGap i=true := batchCheck_ok _ 111296 64 (by decide +kernel)
theorem PredecessorsAt111360 : ∀ i, 111360 ≤ i → i < 111424 → goodGap i=true := batchCheck_ok _ 111360 64 (by decide +kernel)
theorem PredecessorsAt111424 : ∀ i, 111424 ≤ i → i < 111488 → goodGap i=true := batchCheck_ok _ 111424 64 (by decide +kernel)
theorem PredecessorsAt111488 : ∀ i, 111488 ≤ i → i < 111552 → goodGap i=true := batchCheck_ok _ 111488 64 (by decide +kernel)
theorem PredecessorsAt111552 : ∀ i, 111552 ≤ i → i < 111616 → goodGap i=true := batchCheck_ok _ 111552 64 (by decide +kernel)
theorem PredecessorsAt111616 : ∀ i, 111616 ≤ i → i < 111680 → goodGap i=true := batchCheck_ok _ 111616 64 (by decide +kernel)
theorem PredecessorsAt111680 : ∀ i, 111680 ≤ i → i < 111744 → goodGap i=true := batchCheck_ok _ 111680 64 (by decide +kernel)
theorem PredecessorsAt111744 : ∀ i, 111744 ≤ i → i < 111808 → goodGap i=true := batchCheck_ok _ 111744 64 (by decide +kernel)
theorem PredecessorsAt111808 : ∀ i, 111808 ≤ i → i < 111872 → goodGap i=true := batchCheck_ok _ 111808 64 (by decide +kernel)
theorem PredecessorsAt111872 : ∀ i, 111872 ≤ i → i < 111936 → goodGap i=true := batchCheck_ok _ 111872 64 (by decide +kernel)
theorem PredecessorsAt111936 : ∀ i, 111936 ≤ i → i < 112000 → goodGap i=true := batchCheck_ok _ 111936 64 (by decide +kernel)
theorem PredecessorsAt112000 : ∀ i, 112000 ≤ i → i < 112064 → goodGap i=true := batchCheck_ok _ 112000 64 (by decide +kernel)
theorem PredecessorsAt112064 : ∀ i, 112064 ≤ i → i < 112128 → goodGap i=true := batchCheck_ok _ 112064 64 (by decide +kernel)
theorem PredecessorsAt112128 : ∀ i, 112128 ≤ i → i < 112192 → goodGap i=true := batchCheck_ok _ 112128 64 (by decide +kernel)
theorem PredecessorsAt112192 : ∀ i, 112192 ≤ i → i < 112256 → goodGap i=true := batchCheck_ok _ 112192 64 (by decide +kernel)
theorem PredecessorsAt112256 : ∀ i, 112256 ≤ i → i < 112320 → goodGap i=true := batchCheck_ok _ 112256 64 (by decide +kernel)
theorem PredecessorsAt112320 : ∀ i, 112320 ≤ i → i < 112384 → goodGap i=true := batchCheck_ok _ 112320 64 (by decide +kernel)
theorem PredecessorsAt112384 : ∀ i, 112384 ≤ i → i < 112448 → goodGap i=true := batchCheck_ok _ 112384 64 (by decide +kernel)
theorem PredecessorsAt112448 : ∀ i, 112448 ≤ i → i < 112512 → goodGap i=true := batchCheck_ok _ 112448 64 (by decide +kernel)
theorem PredecessorsAt112512 : ∀ i, 112512 ≤ i → i < 112576 → goodGap i=true := batchCheck_ok _ 112512 64 (by decide +kernel)
theorem PredecessorsAt112576 : ∀ i, 112576 ≤ i → i < 112640 → goodGap i=true := batchCheck_ok _ 112576 64 (by decide +kernel)
theorem PredecessorsAt110592To110720 : ∀ i, 110592 ≤ i → i < 110720 → goodGap i=true := check_join PredecessorsAt110592 PredecessorsAt110656
theorem PredecessorsAt110720To110848 : ∀ i, 110720 ≤ i → i < 110848 → goodGap i=true := check_join PredecessorsAt110720 PredecessorsAt110784
theorem PredecessorsAt110592To110848 : ∀ i, 110592 ≤ i → i < 110848 → goodGap i=true := check_join PredecessorsAt110592To110720 PredecessorsAt110720To110848
theorem PredecessorsAt110848To110976 : ∀ i, 110848 ≤ i → i < 110976 → goodGap i=true := check_join PredecessorsAt110848 PredecessorsAt110912
theorem PredecessorsAt110976To111104 : ∀ i, 110976 ≤ i → i < 111104 → goodGap i=true := check_join PredecessorsAt110976 PredecessorsAt111040
theorem PredecessorsAt110848To111104 : ∀ i, 110848 ≤ i → i < 111104 → goodGap i=true := check_join PredecessorsAt110848To110976 PredecessorsAt110976To111104
theorem PredecessorsAt110592To111104 : ∀ i, 110592 ≤ i → i < 111104 → goodGap i=true := check_join PredecessorsAt110592To110848 PredecessorsAt110848To111104
theorem PredecessorsAt111104To111232 : ∀ i, 111104 ≤ i → i < 111232 → goodGap i=true := check_join PredecessorsAt111104 PredecessorsAt111168
theorem PredecessorsAt111232To111360 : ∀ i, 111232 ≤ i → i < 111360 → goodGap i=true := check_join PredecessorsAt111232 PredecessorsAt111296
theorem PredecessorsAt111104To111360 : ∀ i, 111104 ≤ i → i < 111360 → goodGap i=true := check_join PredecessorsAt111104To111232 PredecessorsAt111232To111360
theorem PredecessorsAt111360To111488 : ∀ i, 111360 ≤ i → i < 111488 → goodGap i=true := check_join PredecessorsAt111360 PredecessorsAt111424
theorem PredecessorsAt111488To111616 : ∀ i, 111488 ≤ i → i < 111616 → goodGap i=true := check_join PredecessorsAt111488 PredecessorsAt111552
theorem PredecessorsAt111360To111616 : ∀ i, 111360 ≤ i → i < 111616 → goodGap i=true := check_join PredecessorsAt111360To111488 PredecessorsAt111488To111616
theorem PredecessorsAt111104To111616 : ∀ i, 111104 ≤ i → i < 111616 → goodGap i=true := check_join PredecessorsAt111104To111360 PredecessorsAt111360To111616
theorem PredecessorsAt110592To111616 : ∀ i, 110592 ≤ i → i < 111616 → goodGap i=true := check_join PredecessorsAt110592To111104 PredecessorsAt111104To111616
theorem PredecessorsAt111616To111744 : ∀ i, 111616 ≤ i → i < 111744 → goodGap i=true := check_join PredecessorsAt111616 PredecessorsAt111680
theorem PredecessorsAt111744To111872 : ∀ i, 111744 ≤ i → i < 111872 → goodGap i=true := check_join PredecessorsAt111744 PredecessorsAt111808
theorem PredecessorsAt111616To111872 : ∀ i, 111616 ≤ i → i < 111872 → goodGap i=true := check_join PredecessorsAt111616To111744 PredecessorsAt111744To111872
theorem PredecessorsAt111872To112000 : ∀ i, 111872 ≤ i → i < 112000 → goodGap i=true := check_join PredecessorsAt111872 PredecessorsAt111936
theorem PredecessorsAt112000To112128 : ∀ i, 112000 ≤ i → i < 112128 → goodGap i=true := check_join PredecessorsAt112000 PredecessorsAt112064
theorem PredecessorsAt111872To112128 : ∀ i, 111872 ≤ i → i < 112128 → goodGap i=true := check_join PredecessorsAt111872To112000 PredecessorsAt112000To112128
theorem PredecessorsAt111616To112128 : ∀ i, 111616 ≤ i → i < 112128 → goodGap i=true := check_join PredecessorsAt111616To111872 PredecessorsAt111872To112128
theorem PredecessorsAt112128To112256 : ∀ i, 112128 ≤ i → i < 112256 → goodGap i=true := check_join PredecessorsAt112128 PredecessorsAt112192
theorem PredecessorsAt112256To112384 : ∀ i, 112256 ≤ i → i < 112384 → goodGap i=true := check_join PredecessorsAt112256 PredecessorsAt112320
theorem PredecessorsAt112128To112384 : ∀ i, 112128 ≤ i → i < 112384 → goodGap i=true := check_join PredecessorsAt112128To112256 PredecessorsAt112256To112384
theorem PredecessorsAt112384To112512 : ∀ i, 112384 ≤ i → i < 112512 → goodGap i=true := check_join PredecessorsAt112384 PredecessorsAt112448
theorem PredecessorsAt112512To112640 : ∀ i, 112512 ≤ i → i < 112640 → goodGap i=true := check_join PredecessorsAt112512 PredecessorsAt112576
theorem PredecessorsAt112384To112640 : ∀ i, 112384 ≤ i → i < 112640 → goodGap i=true := check_join PredecessorsAt112384To112512 PredecessorsAt112512To112640
theorem PredecessorsAt112128To112640 : ∀ i, 112128 ≤ i → i < 112640 → goodGap i=true := check_join PredecessorsAt112128To112384 PredecessorsAt112384To112640
theorem PredecessorsAt111616To112640 : ∀ i, 111616 ≤ i → i < 112640 → goodGap i=true := check_join PredecessorsAt111616To112128 PredecessorsAt112128To112640
theorem PredecessorsAt110592To112640 : ∀ i, 110592 ≤ i → i < 112640 → goodGap i=true := check_join PredecessorsAt110592To111616 PredecessorsAt111616To112640
end FiroozCount.BaseLookups15
