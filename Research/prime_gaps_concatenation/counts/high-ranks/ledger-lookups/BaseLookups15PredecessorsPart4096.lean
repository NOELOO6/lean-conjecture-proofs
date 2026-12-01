import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt4096 : ∀ i, 4096 ≤ i → i < 4160 → goodGap i=true := batchCheck_ok _ 4096 64 (by decide +kernel)
theorem PredecessorsAt4160 : ∀ i, 4160 ≤ i → i < 4224 → goodGap i=true := batchCheck_ok _ 4160 64 (by decide +kernel)
theorem PredecessorsAt4224 : ∀ i, 4224 ≤ i → i < 4288 → goodGap i=true := batchCheck_ok _ 4224 64 (by decide +kernel)
theorem PredecessorsAt4288 : ∀ i, 4288 ≤ i → i < 4352 → goodGap i=true := batchCheck_ok _ 4288 64 (by decide +kernel)
theorem PredecessorsAt4352 : ∀ i, 4352 ≤ i → i < 4416 → goodGap i=true := batchCheck_ok _ 4352 64 (by decide +kernel)
theorem PredecessorsAt4416 : ∀ i, 4416 ≤ i → i < 4480 → goodGap i=true := batchCheck_ok _ 4416 64 (by decide +kernel)
theorem PredecessorsAt4480 : ∀ i, 4480 ≤ i → i < 4544 → goodGap i=true := batchCheck_ok _ 4480 64 (by decide +kernel)
theorem PredecessorsAt4544 : ∀ i, 4544 ≤ i → i < 4608 → goodGap i=true := batchCheck_ok _ 4544 64 (by decide +kernel)
theorem PredecessorsAt4608 : ∀ i, 4608 ≤ i → i < 4672 → goodGap i=true := batchCheck_ok _ 4608 64 (by decide +kernel)
theorem PredecessorsAt4672 : ∀ i, 4672 ≤ i → i < 4736 → goodGap i=true := batchCheck_ok _ 4672 64 (by decide +kernel)
theorem PredecessorsAt4736 : ∀ i, 4736 ≤ i → i < 4800 → goodGap i=true := batchCheck_ok _ 4736 64 (by decide +kernel)
theorem PredecessorsAt4800 : ∀ i, 4800 ≤ i → i < 4864 → goodGap i=true := batchCheck_ok _ 4800 64 (by decide +kernel)
theorem PredecessorsAt4864 : ∀ i, 4864 ≤ i → i < 4928 → goodGap i=true := batchCheck_ok _ 4864 64 (by decide +kernel)
theorem PredecessorsAt4928 : ∀ i, 4928 ≤ i → i < 4992 → goodGap i=true := batchCheck_ok _ 4928 64 (by decide +kernel)
theorem PredecessorsAt4992 : ∀ i, 4992 ≤ i → i < 5056 → goodGap i=true := batchCheck_ok _ 4992 64 (by decide +kernel)
theorem PredecessorsAt5056 : ∀ i, 5056 ≤ i → i < 5120 → goodGap i=true := batchCheck_ok _ 5056 64 (by decide +kernel)
theorem PredecessorsAt5120 : ∀ i, 5120 ≤ i → i < 5184 → goodGap i=true := batchCheck_ok _ 5120 64 (by decide +kernel)
theorem PredecessorsAt5184 : ∀ i, 5184 ≤ i → i < 5248 → goodGap i=true := batchCheck_ok _ 5184 64 (by decide +kernel)
theorem PredecessorsAt5248 : ∀ i, 5248 ≤ i → i < 5312 → goodGap i=true := batchCheck_ok _ 5248 64 (by decide +kernel)
theorem PredecessorsAt5312 : ∀ i, 5312 ≤ i → i < 5376 → goodGap i=true := batchCheck_ok _ 5312 64 (by decide +kernel)
theorem PredecessorsAt5376 : ∀ i, 5376 ≤ i → i < 5440 → goodGap i=true := batchCheck_ok _ 5376 64 (by decide +kernel)
theorem PredecessorsAt5440 : ∀ i, 5440 ≤ i → i < 5504 → goodGap i=true := batchCheck_ok _ 5440 64 (by decide +kernel)
theorem PredecessorsAt5504 : ∀ i, 5504 ≤ i → i < 5568 → goodGap i=true := batchCheck_ok _ 5504 64 (by decide +kernel)
theorem PredecessorsAt5568 : ∀ i, 5568 ≤ i → i < 5632 → goodGap i=true := batchCheck_ok _ 5568 64 (by decide +kernel)
theorem PredecessorsAt5632 : ∀ i, 5632 ≤ i → i < 5696 → goodGap i=true := batchCheck_ok _ 5632 64 (by decide +kernel)
theorem PredecessorsAt5696 : ∀ i, 5696 ≤ i → i < 5760 → goodGap i=true := batchCheck_ok _ 5696 64 (by decide +kernel)
theorem PredecessorsAt5760 : ∀ i, 5760 ≤ i → i < 5824 → goodGap i=true := batchCheck_ok _ 5760 64 (by decide +kernel)
theorem PredecessorsAt5824 : ∀ i, 5824 ≤ i → i < 5888 → goodGap i=true := batchCheck_ok _ 5824 64 (by decide +kernel)
theorem PredecessorsAt5888 : ∀ i, 5888 ≤ i → i < 5952 → goodGap i=true := batchCheck_ok _ 5888 64 (by decide +kernel)
theorem PredecessorsAt5952 : ∀ i, 5952 ≤ i → i < 6016 → goodGap i=true := batchCheck_ok _ 5952 64 (by decide +kernel)
theorem PredecessorsAt6016 : ∀ i, 6016 ≤ i → i < 6080 → goodGap i=true := batchCheck_ok _ 6016 64 (by decide +kernel)
theorem PredecessorsAt6080 : ∀ i, 6080 ≤ i → i < 6144 → goodGap i=true := batchCheck_ok _ 6080 64 (by decide +kernel)
theorem PredecessorsAt4096To4224 : ∀ i, 4096 ≤ i → i < 4224 → goodGap i=true := check_join PredecessorsAt4096 PredecessorsAt4160
theorem PredecessorsAt4224To4352 : ∀ i, 4224 ≤ i → i < 4352 → goodGap i=true := check_join PredecessorsAt4224 PredecessorsAt4288
theorem PredecessorsAt4096To4352 : ∀ i, 4096 ≤ i → i < 4352 → goodGap i=true := check_join PredecessorsAt4096To4224 PredecessorsAt4224To4352
theorem PredecessorsAt4352To4480 : ∀ i, 4352 ≤ i → i < 4480 → goodGap i=true := check_join PredecessorsAt4352 PredecessorsAt4416
theorem PredecessorsAt4480To4608 : ∀ i, 4480 ≤ i → i < 4608 → goodGap i=true := check_join PredecessorsAt4480 PredecessorsAt4544
theorem PredecessorsAt4352To4608 : ∀ i, 4352 ≤ i → i < 4608 → goodGap i=true := check_join PredecessorsAt4352To4480 PredecessorsAt4480To4608
theorem PredecessorsAt4096To4608 : ∀ i, 4096 ≤ i → i < 4608 → goodGap i=true := check_join PredecessorsAt4096To4352 PredecessorsAt4352To4608
theorem PredecessorsAt4608To4736 : ∀ i, 4608 ≤ i → i < 4736 → goodGap i=true := check_join PredecessorsAt4608 PredecessorsAt4672
theorem PredecessorsAt4736To4864 : ∀ i, 4736 ≤ i → i < 4864 → goodGap i=true := check_join PredecessorsAt4736 PredecessorsAt4800
theorem PredecessorsAt4608To4864 : ∀ i, 4608 ≤ i → i < 4864 → goodGap i=true := check_join PredecessorsAt4608To4736 PredecessorsAt4736To4864
theorem PredecessorsAt4864To4992 : ∀ i, 4864 ≤ i → i < 4992 → goodGap i=true := check_join PredecessorsAt4864 PredecessorsAt4928
theorem PredecessorsAt4992To5120 : ∀ i, 4992 ≤ i → i < 5120 → goodGap i=true := check_join PredecessorsAt4992 PredecessorsAt5056
theorem PredecessorsAt4864To5120 : ∀ i, 4864 ≤ i → i < 5120 → goodGap i=true := check_join PredecessorsAt4864To4992 PredecessorsAt4992To5120
theorem PredecessorsAt4608To5120 : ∀ i, 4608 ≤ i → i < 5120 → goodGap i=true := check_join PredecessorsAt4608To4864 PredecessorsAt4864To5120
theorem PredecessorsAt4096To5120 : ∀ i, 4096 ≤ i → i < 5120 → goodGap i=true := check_join PredecessorsAt4096To4608 PredecessorsAt4608To5120
theorem PredecessorsAt5120To5248 : ∀ i, 5120 ≤ i → i < 5248 → goodGap i=true := check_join PredecessorsAt5120 PredecessorsAt5184
theorem PredecessorsAt5248To5376 : ∀ i, 5248 ≤ i → i < 5376 → goodGap i=true := check_join PredecessorsAt5248 PredecessorsAt5312
theorem PredecessorsAt5120To5376 : ∀ i, 5120 ≤ i → i < 5376 → goodGap i=true := check_join PredecessorsAt5120To5248 PredecessorsAt5248To5376
theorem PredecessorsAt5376To5504 : ∀ i, 5376 ≤ i → i < 5504 → goodGap i=true := check_join PredecessorsAt5376 PredecessorsAt5440
theorem PredecessorsAt5504To5632 : ∀ i, 5504 ≤ i → i < 5632 → goodGap i=true := check_join PredecessorsAt5504 PredecessorsAt5568
theorem PredecessorsAt5376To5632 : ∀ i, 5376 ≤ i → i < 5632 → goodGap i=true := check_join PredecessorsAt5376To5504 PredecessorsAt5504To5632
theorem PredecessorsAt5120To5632 : ∀ i, 5120 ≤ i → i < 5632 → goodGap i=true := check_join PredecessorsAt5120To5376 PredecessorsAt5376To5632
theorem PredecessorsAt5632To5760 : ∀ i, 5632 ≤ i → i < 5760 → goodGap i=true := check_join PredecessorsAt5632 PredecessorsAt5696
theorem PredecessorsAt5760To5888 : ∀ i, 5760 ≤ i → i < 5888 → goodGap i=true := check_join PredecessorsAt5760 PredecessorsAt5824
theorem PredecessorsAt5632To5888 : ∀ i, 5632 ≤ i → i < 5888 → goodGap i=true := check_join PredecessorsAt5632To5760 PredecessorsAt5760To5888
theorem PredecessorsAt5888To6016 : ∀ i, 5888 ≤ i → i < 6016 → goodGap i=true := check_join PredecessorsAt5888 PredecessorsAt5952
theorem PredecessorsAt6016To6144 : ∀ i, 6016 ≤ i → i < 6144 → goodGap i=true := check_join PredecessorsAt6016 PredecessorsAt6080
theorem PredecessorsAt5888To6144 : ∀ i, 5888 ≤ i → i < 6144 → goodGap i=true := check_join PredecessorsAt5888To6016 PredecessorsAt6016To6144
theorem PredecessorsAt5632To6144 : ∀ i, 5632 ≤ i → i < 6144 → goodGap i=true := check_join PredecessorsAt5632To5888 PredecessorsAt5888To6144
theorem PredecessorsAt5120To6144 : ∀ i, 5120 ≤ i → i < 6144 → goodGap i=true := check_join PredecessorsAt5120To5632 PredecessorsAt5632To6144
theorem PredecessorsAt4096To6144 : ∀ i, 4096 ≤ i → i < 6144 → goodGap i=true := check_join PredecessorsAt4096To5120 PredecessorsAt5120To6144
end FiroozCount.BaseLookups15
