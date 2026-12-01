import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt104448 : ∀ i, 104448 ≤ i → i < 104512 → goodGap i=true := batchCheck_ok _ 104448 64 (by decide +kernel)
theorem PredecessorsAt104512 : ∀ i, 104512 ≤ i → i < 104576 → goodGap i=true := batchCheck_ok _ 104512 64 (by decide +kernel)
theorem PredecessorsAt104576 : ∀ i, 104576 ≤ i → i < 104640 → goodGap i=true := batchCheck_ok _ 104576 64 (by decide +kernel)
theorem PredecessorsAt104640 : ∀ i, 104640 ≤ i → i < 104704 → goodGap i=true := batchCheck_ok _ 104640 64 (by decide +kernel)
theorem PredecessorsAt104704 : ∀ i, 104704 ≤ i → i < 104768 → goodGap i=true := batchCheck_ok _ 104704 64 (by decide +kernel)
theorem PredecessorsAt104768 : ∀ i, 104768 ≤ i → i < 104832 → goodGap i=true := batchCheck_ok _ 104768 64 (by decide +kernel)
theorem PredecessorsAt104832 : ∀ i, 104832 ≤ i → i < 104896 → goodGap i=true := batchCheck_ok _ 104832 64 (by decide +kernel)
theorem PredecessorsAt104896 : ∀ i, 104896 ≤ i → i < 104960 → goodGap i=true := batchCheck_ok _ 104896 64 (by decide +kernel)
theorem PredecessorsAt104960 : ∀ i, 104960 ≤ i → i < 105024 → goodGap i=true := batchCheck_ok _ 104960 64 (by decide +kernel)
theorem PredecessorsAt105024 : ∀ i, 105024 ≤ i → i < 105088 → goodGap i=true := batchCheck_ok _ 105024 64 (by decide +kernel)
theorem PredecessorsAt105088 : ∀ i, 105088 ≤ i → i < 105152 → goodGap i=true := batchCheck_ok _ 105088 64 (by decide +kernel)
theorem PredecessorsAt105152 : ∀ i, 105152 ≤ i → i < 105216 → goodGap i=true := batchCheck_ok _ 105152 64 (by decide +kernel)
theorem PredecessorsAt105216 : ∀ i, 105216 ≤ i → i < 105280 → goodGap i=true := batchCheck_ok _ 105216 64 (by decide +kernel)
theorem PredecessorsAt105280 : ∀ i, 105280 ≤ i → i < 105344 → goodGap i=true := batchCheck_ok _ 105280 64 (by decide +kernel)
theorem PredecessorsAt105344 : ∀ i, 105344 ≤ i → i < 105408 → goodGap i=true := batchCheck_ok _ 105344 64 (by decide +kernel)
theorem PredecessorsAt105408 : ∀ i, 105408 ≤ i → i < 105472 → goodGap i=true := batchCheck_ok _ 105408 64 (by decide +kernel)
theorem PredecessorsAt105472 : ∀ i, 105472 ≤ i → i < 105536 → goodGap i=true := batchCheck_ok _ 105472 64 (by decide +kernel)
theorem PredecessorsAt105536 : ∀ i, 105536 ≤ i → i < 105600 → goodGap i=true := batchCheck_ok _ 105536 64 (by decide +kernel)
theorem PredecessorsAt105600 : ∀ i, 105600 ≤ i → i < 105664 → goodGap i=true := batchCheck_ok _ 105600 64 (by decide +kernel)
theorem PredecessorsAt105664 : ∀ i, 105664 ≤ i → i < 105728 → goodGap i=true := batchCheck_ok _ 105664 64 (by decide +kernel)
theorem PredecessorsAt105728 : ∀ i, 105728 ≤ i → i < 105792 → goodGap i=true := batchCheck_ok _ 105728 64 (by decide +kernel)
theorem PredecessorsAt105792 : ∀ i, 105792 ≤ i → i < 105856 → goodGap i=true := batchCheck_ok _ 105792 64 (by decide +kernel)
theorem PredecessorsAt105856 : ∀ i, 105856 ≤ i → i < 105920 → goodGap i=true := batchCheck_ok _ 105856 64 (by decide +kernel)
theorem PredecessorsAt105920 : ∀ i, 105920 ≤ i → i < 105984 → goodGap i=true := batchCheck_ok _ 105920 64 (by decide +kernel)
theorem PredecessorsAt105984 : ∀ i, 105984 ≤ i → i < 106048 → goodGap i=true := batchCheck_ok _ 105984 64 (by decide +kernel)
theorem PredecessorsAt106048 : ∀ i, 106048 ≤ i → i < 106112 → goodGap i=true := batchCheck_ok _ 106048 64 (by decide +kernel)
theorem PredecessorsAt106112 : ∀ i, 106112 ≤ i → i < 106176 → goodGap i=true := batchCheck_ok _ 106112 64 (by decide +kernel)
theorem PredecessorsAt106176 : ∀ i, 106176 ≤ i → i < 106240 → goodGap i=true := batchCheck_ok _ 106176 64 (by decide +kernel)
theorem PredecessorsAt106240 : ∀ i, 106240 ≤ i → i < 106304 → goodGap i=true := batchCheck_ok _ 106240 64 (by decide +kernel)
theorem PredecessorsAt106304 : ∀ i, 106304 ≤ i → i < 106368 → goodGap i=true := batchCheck_ok _ 106304 64 (by decide +kernel)
theorem PredecessorsAt106368 : ∀ i, 106368 ≤ i → i < 106432 → goodGap i=true := batchCheck_ok _ 106368 64 (by decide +kernel)
theorem PredecessorsAt106432 : ∀ i, 106432 ≤ i → i < 106496 → goodGap i=true := batchCheck_ok _ 106432 64 (by decide +kernel)
theorem PredecessorsAt104448To104576 : ∀ i, 104448 ≤ i → i < 104576 → goodGap i=true := check_join PredecessorsAt104448 PredecessorsAt104512
theorem PredecessorsAt104576To104704 : ∀ i, 104576 ≤ i → i < 104704 → goodGap i=true := check_join PredecessorsAt104576 PredecessorsAt104640
theorem PredecessorsAt104448To104704 : ∀ i, 104448 ≤ i → i < 104704 → goodGap i=true := check_join PredecessorsAt104448To104576 PredecessorsAt104576To104704
theorem PredecessorsAt104704To104832 : ∀ i, 104704 ≤ i → i < 104832 → goodGap i=true := check_join PredecessorsAt104704 PredecessorsAt104768
theorem PredecessorsAt104832To104960 : ∀ i, 104832 ≤ i → i < 104960 → goodGap i=true := check_join PredecessorsAt104832 PredecessorsAt104896
theorem PredecessorsAt104704To104960 : ∀ i, 104704 ≤ i → i < 104960 → goodGap i=true := check_join PredecessorsAt104704To104832 PredecessorsAt104832To104960
theorem PredecessorsAt104448To104960 : ∀ i, 104448 ≤ i → i < 104960 → goodGap i=true := check_join PredecessorsAt104448To104704 PredecessorsAt104704To104960
theorem PredecessorsAt104960To105088 : ∀ i, 104960 ≤ i → i < 105088 → goodGap i=true := check_join PredecessorsAt104960 PredecessorsAt105024
theorem PredecessorsAt105088To105216 : ∀ i, 105088 ≤ i → i < 105216 → goodGap i=true := check_join PredecessorsAt105088 PredecessorsAt105152
theorem PredecessorsAt104960To105216 : ∀ i, 104960 ≤ i → i < 105216 → goodGap i=true := check_join PredecessorsAt104960To105088 PredecessorsAt105088To105216
theorem PredecessorsAt105216To105344 : ∀ i, 105216 ≤ i → i < 105344 → goodGap i=true := check_join PredecessorsAt105216 PredecessorsAt105280
theorem PredecessorsAt105344To105472 : ∀ i, 105344 ≤ i → i < 105472 → goodGap i=true := check_join PredecessorsAt105344 PredecessorsAt105408
theorem PredecessorsAt105216To105472 : ∀ i, 105216 ≤ i → i < 105472 → goodGap i=true := check_join PredecessorsAt105216To105344 PredecessorsAt105344To105472
theorem PredecessorsAt104960To105472 : ∀ i, 104960 ≤ i → i < 105472 → goodGap i=true := check_join PredecessorsAt104960To105216 PredecessorsAt105216To105472
theorem PredecessorsAt104448To105472 : ∀ i, 104448 ≤ i → i < 105472 → goodGap i=true := check_join PredecessorsAt104448To104960 PredecessorsAt104960To105472
theorem PredecessorsAt105472To105600 : ∀ i, 105472 ≤ i → i < 105600 → goodGap i=true := check_join PredecessorsAt105472 PredecessorsAt105536
theorem PredecessorsAt105600To105728 : ∀ i, 105600 ≤ i → i < 105728 → goodGap i=true := check_join PredecessorsAt105600 PredecessorsAt105664
theorem PredecessorsAt105472To105728 : ∀ i, 105472 ≤ i → i < 105728 → goodGap i=true := check_join PredecessorsAt105472To105600 PredecessorsAt105600To105728
theorem PredecessorsAt105728To105856 : ∀ i, 105728 ≤ i → i < 105856 → goodGap i=true := check_join PredecessorsAt105728 PredecessorsAt105792
theorem PredecessorsAt105856To105984 : ∀ i, 105856 ≤ i → i < 105984 → goodGap i=true := check_join PredecessorsAt105856 PredecessorsAt105920
theorem PredecessorsAt105728To105984 : ∀ i, 105728 ≤ i → i < 105984 → goodGap i=true := check_join PredecessorsAt105728To105856 PredecessorsAt105856To105984
theorem PredecessorsAt105472To105984 : ∀ i, 105472 ≤ i → i < 105984 → goodGap i=true := check_join PredecessorsAt105472To105728 PredecessorsAt105728To105984
theorem PredecessorsAt105984To106112 : ∀ i, 105984 ≤ i → i < 106112 → goodGap i=true := check_join PredecessorsAt105984 PredecessorsAt106048
theorem PredecessorsAt106112To106240 : ∀ i, 106112 ≤ i → i < 106240 → goodGap i=true := check_join PredecessorsAt106112 PredecessorsAt106176
theorem PredecessorsAt105984To106240 : ∀ i, 105984 ≤ i → i < 106240 → goodGap i=true := check_join PredecessorsAt105984To106112 PredecessorsAt106112To106240
theorem PredecessorsAt106240To106368 : ∀ i, 106240 ≤ i → i < 106368 → goodGap i=true := check_join PredecessorsAt106240 PredecessorsAt106304
theorem PredecessorsAt106368To106496 : ∀ i, 106368 ≤ i → i < 106496 → goodGap i=true := check_join PredecessorsAt106368 PredecessorsAt106432
theorem PredecessorsAt106240To106496 : ∀ i, 106240 ≤ i → i < 106496 → goodGap i=true := check_join PredecessorsAt106240To106368 PredecessorsAt106368To106496
theorem PredecessorsAt105984To106496 : ∀ i, 105984 ≤ i → i < 106496 → goodGap i=true := check_join PredecessorsAt105984To106240 PredecessorsAt106240To106496
theorem PredecessorsAt105472To106496 : ∀ i, 105472 ≤ i → i < 106496 → goodGap i=true := check_join PredecessorsAt105472To105984 PredecessorsAt105984To106496
theorem PredecessorsAt104448To106496 : ∀ i, 104448 ≤ i → i < 106496 → goodGap i=true := check_join PredecessorsAt104448To105472 PredecessorsAt105472To106496
end FiroozCount.BaseLookups15
