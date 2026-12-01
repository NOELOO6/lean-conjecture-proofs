import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt200704 : ∀ i, 200704 ≤ i → i < 200768 → goodGap i=true := batchCheck_ok _ 200704 64 (by decide +kernel)
theorem PredecessorsAt200768 : ∀ i, 200768 ≤ i → i < 200832 → goodGap i=true := batchCheck_ok _ 200768 64 (by decide +kernel)
theorem PredecessorsAt200832 : ∀ i, 200832 ≤ i → i < 200896 → goodGap i=true := batchCheck_ok _ 200832 64 (by decide +kernel)
theorem PredecessorsAt200896 : ∀ i, 200896 ≤ i → i < 200960 → goodGap i=true := batchCheck_ok _ 200896 64 (by decide +kernel)
theorem PredecessorsAt200960 : ∀ i, 200960 ≤ i → i < 201024 → goodGap i=true := batchCheck_ok _ 200960 64 (by decide +kernel)
theorem PredecessorsAt201024 : ∀ i, 201024 ≤ i → i < 201088 → goodGap i=true := batchCheck_ok _ 201024 64 (by decide +kernel)
theorem PredecessorsAt201088 : ∀ i, 201088 ≤ i → i < 201152 → goodGap i=true := batchCheck_ok _ 201088 64 (by decide +kernel)
theorem PredecessorsAt201152 : ∀ i, 201152 ≤ i → i < 201216 → goodGap i=true := batchCheck_ok _ 201152 64 (by decide +kernel)
theorem PredecessorsAt201216 : ∀ i, 201216 ≤ i → i < 201280 → goodGap i=true := batchCheck_ok _ 201216 64 (by decide +kernel)
theorem PredecessorsAt201280 : ∀ i, 201280 ≤ i → i < 201344 → goodGap i=true := batchCheck_ok _ 201280 64 (by decide +kernel)
theorem PredecessorsAt201344 : ∀ i, 201344 ≤ i → i < 201408 → goodGap i=true := batchCheck_ok _ 201344 64 (by decide +kernel)
theorem PredecessorsAt201408 : ∀ i, 201408 ≤ i → i < 201472 → goodGap i=true := batchCheck_ok _ 201408 64 (by decide +kernel)
theorem PredecessorsAt201472 : ∀ i, 201472 ≤ i → i < 201536 → goodGap i=true := batchCheck_ok _ 201472 64 (by decide +kernel)
theorem PredecessorsAt201536 : ∀ i, 201536 ≤ i → i < 201600 → goodGap i=true := batchCheck_ok _ 201536 64 (by decide +kernel)
theorem PredecessorsAt201600 : ∀ i, 201600 ≤ i → i < 201664 → goodGap i=true := batchCheck_ok _ 201600 64 (by decide +kernel)
theorem PredecessorsAt201664 : ∀ i, 201664 ≤ i → i < 201728 → goodGap i=true := batchCheck_ok _ 201664 64 (by decide +kernel)
theorem PredecessorsAt201728 : ∀ i, 201728 ≤ i → i < 201792 → goodGap i=true := batchCheck_ok _ 201728 64 (by decide +kernel)
theorem PredecessorsAt201792 : ∀ i, 201792 ≤ i → i < 201856 → goodGap i=true := batchCheck_ok _ 201792 64 (by decide +kernel)
theorem PredecessorsAt201856 : ∀ i, 201856 ≤ i → i < 201920 → goodGap i=true := batchCheck_ok _ 201856 64 (by decide +kernel)
theorem PredecessorsAt201920 : ∀ i, 201920 ≤ i → i < 201984 → goodGap i=true := batchCheck_ok _ 201920 64 (by decide +kernel)
theorem PredecessorsAt201984 : ∀ i, 201984 ≤ i → i < 202048 → goodGap i=true := batchCheck_ok _ 201984 64 (by decide +kernel)
theorem PredecessorsAt202048 : ∀ i, 202048 ≤ i → i < 202112 → goodGap i=true := batchCheck_ok _ 202048 64 (by decide +kernel)
theorem PredecessorsAt202112 : ∀ i, 202112 ≤ i → i < 202176 → goodGap i=true := batchCheck_ok _ 202112 64 (by decide +kernel)
theorem PredecessorsAt202176 : ∀ i, 202176 ≤ i → i < 202240 → goodGap i=true := batchCheck_ok _ 202176 64 (by decide +kernel)
theorem PredecessorsAt202240 : ∀ i, 202240 ≤ i → i < 202304 → goodGap i=true := batchCheck_ok _ 202240 64 (by decide +kernel)
theorem PredecessorsAt202304 : ∀ i, 202304 ≤ i → i < 202368 → goodGap i=true := batchCheck_ok _ 202304 64 (by decide +kernel)
theorem PredecessorsAt202368 : ∀ i, 202368 ≤ i → i < 202432 → goodGap i=true := batchCheck_ok _ 202368 64 (by decide +kernel)
theorem PredecessorsAt202432 : ∀ i, 202432 ≤ i → i < 202496 → goodGap i=true := batchCheck_ok _ 202432 64 (by decide +kernel)
theorem PredecessorsAt202496 : ∀ i, 202496 ≤ i → i < 202560 → goodGap i=true := batchCheck_ok _ 202496 64 (by decide +kernel)
theorem PredecessorsAt202560 : ∀ i, 202560 ≤ i → i < 202624 → goodGap i=true := batchCheck_ok _ 202560 64 (by decide +kernel)
theorem PredecessorsAt202624 : ∀ i, 202624 ≤ i → i < 202688 → goodGap i=true := batchCheck_ok _ 202624 64 (by decide +kernel)
theorem PredecessorsAt202688 : ∀ i, 202688 ≤ i → i < 202752 → goodGap i=true := batchCheck_ok _ 202688 64 (by decide +kernel)
theorem PredecessorsAt200704To200832 : ∀ i, 200704 ≤ i → i < 200832 → goodGap i=true := check_join PredecessorsAt200704 PredecessorsAt200768
theorem PredecessorsAt200832To200960 : ∀ i, 200832 ≤ i → i < 200960 → goodGap i=true := check_join PredecessorsAt200832 PredecessorsAt200896
theorem PredecessorsAt200704To200960 : ∀ i, 200704 ≤ i → i < 200960 → goodGap i=true := check_join PredecessorsAt200704To200832 PredecessorsAt200832To200960
theorem PredecessorsAt200960To201088 : ∀ i, 200960 ≤ i → i < 201088 → goodGap i=true := check_join PredecessorsAt200960 PredecessorsAt201024
theorem PredecessorsAt201088To201216 : ∀ i, 201088 ≤ i → i < 201216 → goodGap i=true := check_join PredecessorsAt201088 PredecessorsAt201152
theorem PredecessorsAt200960To201216 : ∀ i, 200960 ≤ i → i < 201216 → goodGap i=true := check_join PredecessorsAt200960To201088 PredecessorsAt201088To201216
theorem PredecessorsAt200704To201216 : ∀ i, 200704 ≤ i → i < 201216 → goodGap i=true := check_join PredecessorsAt200704To200960 PredecessorsAt200960To201216
theorem PredecessorsAt201216To201344 : ∀ i, 201216 ≤ i → i < 201344 → goodGap i=true := check_join PredecessorsAt201216 PredecessorsAt201280
theorem PredecessorsAt201344To201472 : ∀ i, 201344 ≤ i → i < 201472 → goodGap i=true := check_join PredecessorsAt201344 PredecessorsAt201408
theorem PredecessorsAt201216To201472 : ∀ i, 201216 ≤ i → i < 201472 → goodGap i=true := check_join PredecessorsAt201216To201344 PredecessorsAt201344To201472
theorem PredecessorsAt201472To201600 : ∀ i, 201472 ≤ i → i < 201600 → goodGap i=true := check_join PredecessorsAt201472 PredecessorsAt201536
theorem PredecessorsAt201600To201728 : ∀ i, 201600 ≤ i → i < 201728 → goodGap i=true := check_join PredecessorsAt201600 PredecessorsAt201664
theorem PredecessorsAt201472To201728 : ∀ i, 201472 ≤ i → i < 201728 → goodGap i=true := check_join PredecessorsAt201472To201600 PredecessorsAt201600To201728
theorem PredecessorsAt201216To201728 : ∀ i, 201216 ≤ i → i < 201728 → goodGap i=true := check_join PredecessorsAt201216To201472 PredecessorsAt201472To201728
theorem PredecessorsAt200704To201728 : ∀ i, 200704 ≤ i → i < 201728 → goodGap i=true := check_join PredecessorsAt200704To201216 PredecessorsAt201216To201728
theorem PredecessorsAt201728To201856 : ∀ i, 201728 ≤ i → i < 201856 → goodGap i=true := check_join PredecessorsAt201728 PredecessorsAt201792
theorem PredecessorsAt201856To201984 : ∀ i, 201856 ≤ i → i < 201984 → goodGap i=true := check_join PredecessorsAt201856 PredecessorsAt201920
theorem PredecessorsAt201728To201984 : ∀ i, 201728 ≤ i → i < 201984 → goodGap i=true := check_join PredecessorsAt201728To201856 PredecessorsAt201856To201984
theorem PredecessorsAt201984To202112 : ∀ i, 201984 ≤ i → i < 202112 → goodGap i=true := check_join PredecessorsAt201984 PredecessorsAt202048
theorem PredecessorsAt202112To202240 : ∀ i, 202112 ≤ i → i < 202240 → goodGap i=true := check_join PredecessorsAt202112 PredecessorsAt202176
theorem PredecessorsAt201984To202240 : ∀ i, 201984 ≤ i → i < 202240 → goodGap i=true := check_join PredecessorsAt201984To202112 PredecessorsAt202112To202240
theorem PredecessorsAt201728To202240 : ∀ i, 201728 ≤ i → i < 202240 → goodGap i=true := check_join PredecessorsAt201728To201984 PredecessorsAt201984To202240
theorem PredecessorsAt202240To202368 : ∀ i, 202240 ≤ i → i < 202368 → goodGap i=true := check_join PredecessorsAt202240 PredecessorsAt202304
theorem PredecessorsAt202368To202496 : ∀ i, 202368 ≤ i → i < 202496 → goodGap i=true := check_join PredecessorsAt202368 PredecessorsAt202432
theorem PredecessorsAt202240To202496 : ∀ i, 202240 ≤ i → i < 202496 → goodGap i=true := check_join PredecessorsAt202240To202368 PredecessorsAt202368To202496
theorem PredecessorsAt202496To202624 : ∀ i, 202496 ≤ i → i < 202624 → goodGap i=true := check_join PredecessorsAt202496 PredecessorsAt202560
theorem PredecessorsAt202624To202752 : ∀ i, 202624 ≤ i → i < 202752 → goodGap i=true := check_join PredecessorsAt202624 PredecessorsAt202688
theorem PredecessorsAt202496To202752 : ∀ i, 202496 ≤ i → i < 202752 → goodGap i=true := check_join PredecessorsAt202496To202624 PredecessorsAt202624To202752
theorem PredecessorsAt202240To202752 : ∀ i, 202240 ≤ i → i < 202752 → goodGap i=true := check_join PredecessorsAt202240To202496 PredecessorsAt202496To202752
theorem PredecessorsAt201728To202752 : ∀ i, 201728 ≤ i → i < 202752 → goodGap i=true := check_join PredecessorsAt201728To202240 PredecessorsAt202240To202752
theorem PredecessorsAt200704To202752 : ∀ i, 200704 ≤ i → i < 202752 → goodGap i=true := check_join PredecessorsAt200704To201728 PredecessorsAt201728To202752
end FiroozCount.BaseLookups15
