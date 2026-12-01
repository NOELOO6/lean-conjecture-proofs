import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt296960 : ∀ i, 296960 ≤ i → i < 297024 → goodGap i=true := batchCheck_ok _ 296960 64 (by decide +kernel)
theorem PredecessorsAt297024 : ∀ i, 297024 ≤ i → i < 297088 → goodGap i=true := batchCheck_ok _ 297024 64 (by decide +kernel)
theorem PredecessorsAt297088 : ∀ i, 297088 ≤ i → i < 297152 → goodGap i=true := batchCheck_ok _ 297088 64 (by decide +kernel)
theorem PredecessorsAt297152 : ∀ i, 297152 ≤ i → i < 297216 → goodGap i=true := batchCheck_ok _ 297152 64 (by decide +kernel)
theorem PredecessorsAt297216 : ∀ i, 297216 ≤ i → i < 297280 → goodGap i=true := batchCheck_ok _ 297216 64 (by decide +kernel)
theorem PredecessorsAt297280 : ∀ i, 297280 ≤ i → i < 297344 → goodGap i=true := batchCheck_ok _ 297280 64 (by decide +kernel)
theorem PredecessorsAt297344 : ∀ i, 297344 ≤ i → i < 297408 → goodGap i=true := batchCheck_ok _ 297344 64 (by decide +kernel)
theorem PredecessorsAt297408 : ∀ i, 297408 ≤ i → i < 297472 → goodGap i=true := batchCheck_ok _ 297408 64 (by decide +kernel)
theorem PredecessorsAt297472 : ∀ i, 297472 ≤ i → i < 297536 → goodGap i=true := batchCheck_ok _ 297472 64 (by decide +kernel)
theorem PredecessorsAt297536 : ∀ i, 297536 ≤ i → i < 297600 → goodGap i=true := batchCheck_ok _ 297536 64 (by decide +kernel)
theorem PredecessorsAt297600 : ∀ i, 297600 ≤ i → i < 297664 → goodGap i=true := batchCheck_ok _ 297600 64 (by decide +kernel)
theorem PredecessorsAt297664 : ∀ i, 297664 ≤ i → i < 297728 → goodGap i=true := batchCheck_ok _ 297664 64 (by decide +kernel)
theorem PredecessorsAt297728 : ∀ i, 297728 ≤ i → i < 297792 → goodGap i=true := batchCheck_ok _ 297728 64 (by decide +kernel)
theorem PredecessorsAt297792 : ∀ i, 297792 ≤ i → i < 297856 → goodGap i=true := batchCheck_ok _ 297792 64 (by decide +kernel)
theorem PredecessorsAt297856 : ∀ i, 297856 ≤ i → i < 297920 → goodGap i=true := batchCheck_ok _ 297856 64 (by decide +kernel)
theorem PredecessorsAt297920 : ∀ i, 297920 ≤ i → i < 297984 → goodGap i=true := batchCheck_ok _ 297920 64 (by decide +kernel)
theorem PredecessorsAt297984 : ∀ i, 297984 ≤ i → i < 298048 → goodGap i=true := batchCheck_ok _ 297984 64 (by decide +kernel)
theorem PredecessorsAt298048 : ∀ i, 298048 ≤ i → i < 298112 → goodGap i=true := batchCheck_ok _ 298048 64 (by decide +kernel)
theorem PredecessorsAt298112 : ∀ i, 298112 ≤ i → i < 298176 → goodGap i=true := batchCheck_ok _ 298112 64 (by decide +kernel)
theorem PredecessorsAt298176 : ∀ i, 298176 ≤ i → i < 298240 → goodGap i=true := batchCheck_ok _ 298176 64 (by decide +kernel)
theorem PredecessorsAt298240 : ∀ i, 298240 ≤ i → i < 298304 → goodGap i=true := batchCheck_ok _ 298240 64 (by decide +kernel)
theorem PredecessorsAt298304 : ∀ i, 298304 ≤ i → i < 298368 → goodGap i=true := batchCheck_ok _ 298304 64 (by decide +kernel)
theorem PredecessorsAt298368 : ∀ i, 298368 ≤ i → i < 298432 → goodGap i=true := batchCheck_ok _ 298368 64 (by decide +kernel)
theorem PredecessorsAt298432 : ∀ i, 298432 ≤ i → i < 298496 → goodGap i=true := batchCheck_ok _ 298432 64 (by decide +kernel)
theorem PredecessorsAt298496 : ∀ i, 298496 ≤ i → i < 298560 → goodGap i=true := batchCheck_ok _ 298496 64 (by decide +kernel)
theorem PredecessorsAt298560 : ∀ i, 298560 ≤ i → i < 298624 → goodGap i=true := batchCheck_ok _ 298560 64 (by decide +kernel)
theorem PredecessorsAt298624 : ∀ i, 298624 ≤ i → i < 298688 → goodGap i=true := batchCheck_ok _ 298624 64 (by decide +kernel)
theorem PredecessorsAt298688 : ∀ i, 298688 ≤ i → i < 298752 → goodGap i=true := batchCheck_ok _ 298688 64 (by decide +kernel)
theorem PredecessorsAt298752 : ∀ i, 298752 ≤ i → i < 298816 → goodGap i=true := batchCheck_ok _ 298752 64 (by decide +kernel)
theorem PredecessorsAt298816 : ∀ i, 298816 ≤ i → i < 298880 → goodGap i=true := batchCheck_ok _ 298816 64 (by decide +kernel)
theorem PredecessorsAt298880 : ∀ i, 298880 ≤ i → i < 298944 → goodGap i=true := batchCheck_ok _ 298880 64 (by decide +kernel)
theorem PredecessorsAt298944 : ∀ i, 298944 ≤ i → i < 299008 → goodGap i=true := batchCheck_ok _ 298944 64 (by decide +kernel)
theorem PredecessorsAt296960To297088 : ∀ i, 296960 ≤ i → i < 297088 → goodGap i=true := check_join PredecessorsAt296960 PredecessorsAt297024
theorem PredecessorsAt297088To297216 : ∀ i, 297088 ≤ i → i < 297216 → goodGap i=true := check_join PredecessorsAt297088 PredecessorsAt297152
theorem PredecessorsAt296960To297216 : ∀ i, 296960 ≤ i → i < 297216 → goodGap i=true := check_join PredecessorsAt296960To297088 PredecessorsAt297088To297216
theorem PredecessorsAt297216To297344 : ∀ i, 297216 ≤ i → i < 297344 → goodGap i=true := check_join PredecessorsAt297216 PredecessorsAt297280
theorem PredecessorsAt297344To297472 : ∀ i, 297344 ≤ i → i < 297472 → goodGap i=true := check_join PredecessorsAt297344 PredecessorsAt297408
theorem PredecessorsAt297216To297472 : ∀ i, 297216 ≤ i → i < 297472 → goodGap i=true := check_join PredecessorsAt297216To297344 PredecessorsAt297344To297472
theorem PredecessorsAt296960To297472 : ∀ i, 296960 ≤ i → i < 297472 → goodGap i=true := check_join PredecessorsAt296960To297216 PredecessorsAt297216To297472
theorem PredecessorsAt297472To297600 : ∀ i, 297472 ≤ i → i < 297600 → goodGap i=true := check_join PredecessorsAt297472 PredecessorsAt297536
theorem PredecessorsAt297600To297728 : ∀ i, 297600 ≤ i → i < 297728 → goodGap i=true := check_join PredecessorsAt297600 PredecessorsAt297664
theorem PredecessorsAt297472To297728 : ∀ i, 297472 ≤ i → i < 297728 → goodGap i=true := check_join PredecessorsAt297472To297600 PredecessorsAt297600To297728
theorem PredecessorsAt297728To297856 : ∀ i, 297728 ≤ i → i < 297856 → goodGap i=true := check_join PredecessorsAt297728 PredecessorsAt297792
theorem PredecessorsAt297856To297984 : ∀ i, 297856 ≤ i → i < 297984 → goodGap i=true := check_join PredecessorsAt297856 PredecessorsAt297920
theorem PredecessorsAt297728To297984 : ∀ i, 297728 ≤ i → i < 297984 → goodGap i=true := check_join PredecessorsAt297728To297856 PredecessorsAt297856To297984
theorem PredecessorsAt297472To297984 : ∀ i, 297472 ≤ i → i < 297984 → goodGap i=true := check_join PredecessorsAt297472To297728 PredecessorsAt297728To297984
theorem PredecessorsAt296960To297984 : ∀ i, 296960 ≤ i → i < 297984 → goodGap i=true := check_join PredecessorsAt296960To297472 PredecessorsAt297472To297984
theorem PredecessorsAt297984To298112 : ∀ i, 297984 ≤ i → i < 298112 → goodGap i=true := check_join PredecessorsAt297984 PredecessorsAt298048
theorem PredecessorsAt298112To298240 : ∀ i, 298112 ≤ i → i < 298240 → goodGap i=true := check_join PredecessorsAt298112 PredecessorsAt298176
theorem PredecessorsAt297984To298240 : ∀ i, 297984 ≤ i → i < 298240 → goodGap i=true := check_join PredecessorsAt297984To298112 PredecessorsAt298112To298240
theorem PredecessorsAt298240To298368 : ∀ i, 298240 ≤ i → i < 298368 → goodGap i=true := check_join PredecessorsAt298240 PredecessorsAt298304
theorem PredecessorsAt298368To298496 : ∀ i, 298368 ≤ i → i < 298496 → goodGap i=true := check_join PredecessorsAt298368 PredecessorsAt298432
theorem PredecessorsAt298240To298496 : ∀ i, 298240 ≤ i → i < 298496 → goodGap i=true := check_join PredecessorsAt298240To298368 PredecessorsAt298368To298496
theorem PredecessorsAt297984To298496 : ∀ i, 297984 ≤ i → i < 298496 → goodGap i=true := check_join PredecessorsAt297984To298240 PredecessorsAt298240To298496
theorem PredecessorsAt298496To298624 : ∀ i, 298496 ≤ i → i < 298624 → goodGap i=true := check_join PredecessorsAt298496 PredecessorsAt298560
theorem PredecessorsAt298624To298752 : ∀ i, 298624 ≤ i → i < 298752 → goodGap i=true := check_join PredecessorsAt298624 PredecessorsAt298688
theorem PredecessorsAt298496To298752 : ∀ i, 298496 ≤ i → i < 298752 → goodGap i=true := check_join PredecessorsAt298496To298624 PredecessorsAt298624To298752
theorem PredecessorsAt298752To298880 : ∀ i, 298752 ≤ i → i < 298880 → goodGap i=true := check_join PredecessorsAt298752 PredecessorsAt298816
theorem PredecessorsAt298880To299008 : ∀ i, 298880 ≤ i → i < 299008 → goodGap i=true := check_join PredecessorsAt298880 PredecessorsAt298944
theorem PredecessorsAt298752To299008 : ∀ i, 298752 ≤ i → i < 299008 → goodGap i=true := check_join PredecessorsAt298752To298880 PredecessorsAt298880To299008
theorem PredecessorsAt298496To299008 : ∀ i, 298496 ≤ i → i < 299008 → goodGap i=true := check_join PredecessorsAt298496To298752 PredecessorsAt298752To299008
theorem PredecessorsAt297984To299008 : ∀ i, 297984 ≤ i → i < 299008 → goodGap i=true := check_join PredecessorsAt297984To298496 PredecessorsAt298496To299008
theorem PredecessorsAt296960To299008 : ∀ i, 296960 ≤ i → i < 299008 → goodGap i=true := check_join PredecessorsAt296960To297984 PredecessorsAt297984To299008
end FiroozCount.BaseLookups15
