import BaseLookups15GapInput
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.BaseLookups15
theorem PredecessorsAt260096 : ∀ i, 260096 ≤ i → i < 260160 → goodGap i=true := batchCheck_ok _ 260096 64 (by decide +kernel)
theorem PredecessorsAt260160 : ∀ i, 260160 ≤ i → i < 260224 → goodGap i=true := batchCheck_ok _ 260160 64 (by decide +kernel)
theorem PredecessorsAt260224 : ∀ i, 260224 ≤ i → i < 260288 → goodGap i=true := batchCheck_ok _ 260224 64 (by decide +kernel)
theorem PredecessorsAt260288 : ∀ i, 260288 ≤ i → i < 260352 → goodGap i=true := batchCheck_ok _ 260288 64 (by decide +kernel)
theorem PredecessorsAt260352 : ∀ i, 260352 ≤ i → i < 260416 → goodGap i=true := batchCheck_ok _ 260352 64 (by decide +kernel)
theorem PredecessorsAt260416 : ∀ i, 260416 ≤ i → i < 260480 → goodGap i=true := batchCheck_ok _ 260416 64 (by decide +kernel)
theorem PredecessorsAt260480 : ∀ i, 260480 ≤ i → i < 260544 → goodGap i=true := batchCheck_ok _ 260480 64 (by decide +kernel)
theorem PredecessorsAt260544 : ∀ i, 260544 ≤ i → i < 260608 → goodGap i=true := batchCheck_ok _ 260544 64 (by decide +kernel)
theorem PredecessorsAt260608 : ∀ i, 260608 ≤ i → i < 260672 → goodGap i=true := batchCheck_ok _ 260608 64 (by decide +kernel)
theorem PredecessorsAt260672 : ∀ i, 260672 ≤ i → i < 260736 → goodGap i=true := batchCheck_ok _ 260672 64 (by decide +kernel)
theorem PredecessorsAt260736 : ∀ i, 260736 ≤ i → i < 260800 → goodGap i=true := batchCheck_ok _ 260736 64 (by decide +kernel)
theorem PredecessorsAt260800 : ∀ i, 260800 ≤ i → i < 260864 → goodGap i=true := batchCheck_ok _ 260800 64 (by decide +kernel)
theorem PredecessorsAt260864 : ∀ i, 260864 ≤ i → i < 260928 → goodGap i=true := batchCheck_ok _ 260864 64 (by decide +kernel)
theorem PredecessorsAt260928 : ∀ i, 260928 ≤ i → i < 260992 → goodGap i=true := batchCheck_ok _ 260928 64 (by decide +kernel)
theorem PredecessorsAt260992 : ∀ i, 260992 ≤ i → i < 261056 → goodGap i=true := batchCheck_ok _ 260992 64 (by decide +kernel)
theorem PredecessorsAt261056 : ∀ i, 261056 ≤ i → i < 261120 → goodGap i=true := batchCheck_ok _ 261056 64 (by decide +kernel)
theorem PredecessorsAt261120 : ∀ i, 261120 ≤ i → i < 261184 → goodGap i=true := batchCheck_ok _ 261120 64 (by decide +kernel)
theorem PredecessorsAt261184 : ∀ i, 261184 ≤ i → i < 261248 → goodGap i=true := batchCheck_ok _ 261184 64 (by decide +kernel)
theorem PredecessorsAt261248 : ∀ i, 261248 ≤ i → i < 261312 → goodGap i=true := batchCheck_ok _ 261248 64 (by decide +kernel)
theorem PredecessorsAt261312 : ∀ i, 261312 ≤ i → i < 261376 → goodGap i=true := batchCheck_ok _ 261312 64 (by decide +kernel)
theorem PredecessorsAt261376 : ∀ i, 261376 ≤ i → i < 261440 → goodGap i=true := batchCheck_ok _ 261376 64 (by decide +kernel)
theorem PredecessorsAt261440 : ∀ i, 261440 ≤ i → i < 261504 → goodGap i=true := batchCheck_ok _ 261440 64 (by decide +kernel)
theorem PredecessorsAt261504 : ∀ i, 261504 ≤ i → i < 261568 → goodGap i=true := batchCheck_ok _ 261504 64 (by decide +kernel)
theorem PredecessorsAt261568 : ∀ i, 261568 ≤ i → i < 261632 → goodGap i=true := batchCheck_ok _ 261568 64 (by decide +kernel)
theorem PredecessorsAt261632 : ∀ i, 261632 ≤ i → i < 261696 → goodGap i=true := batchCheck_ok _ 261632 64 (by decide +kernel)
theorem PredecessorsAt261696 : ∀ i, 261696 ≤ i → i < 261760 → goodGap i=true := batchCheck_ok _ 261696 64 (by decide +kernel)
theorem PredecessorsAt261760 : ∀ i, 261760 ≤ i → i < 261824 → goodGap i=true := batchCheck_ok _ 261760 64 (by decide +kernel)
theorem PredecessorsAt261824 : ∀ i, 261824 ≤ i → i < 261888 → goodGap i=true := batchCheck_ok _ 261824 64 (by decide +kernel)
theorem PredecessorsAt261888 : ∀ i, 261888 ≤ i → i < 261952 → goodGap i=true := batchCheck_ok _ 261888 64 (by decide +kernel)
theorem PredecessorsAt261952 : ∀ i, 261952 ≤ i → i < 262016 → goodGap i=true := batchCheck_ok _ 261952 64 (by decide +kernel)
theorem PredecessorsAt262016 : ∀ i, 262016 ≤ i → i < 262080 → goodGap i=true := batchCheck_ok _ 262016 64 (by decide +kernel)
theorem PredecessorsAt262080 : ∀ i, 262080 ≤ i → i < 262144 → goodGap i=true := batchCheck_ok _ 262080 64 (by decide +kernel)
theorem PredecessorsAt260096To260224 : ∀ i, 260096 ≤ i → i < 260224 → goodGap i=true := check_join PredecessorsAt260096 PredecessorsAt260160
theorem PredecessorsAt260224To260352 : ∀ i, 260224 ≤ i → i < 260352 → goodGap i=true := check_join PredecessorsAt260224 PredecessorsAt260288
theorem PredecessorsAt260096To260352 : ∀ i, 260096 ≤ i → i < 260352 → goodGap i=true := check_join PredecessorsAt260096To260224 PredecessorsAt260224To260352
theorem PredecessorsAt260352To260480 : ∀ i, 260352 ≤ i → i < 260480 → goodGap i=true := check_join PredecessorsAt260352 PredecessorsAt260416
theorem PredecessorsAt260480To260608 : ∀ i, 260480 ≤ i → i < 260608 → goodGap i=true := check_join PredecessorsAt260480 PredecessorsAt260544
theorem PredecessorsAt260352To260608 : ∀ i, 260352 ≤ i → i < 260608 → goodGap i=true := check_join PredecessorsAt260352To260480 PredecessorsAt260480To260608
theorem PredecessorsAt260096To260608 : ∀ i, 260096 ≤ i → i < 260608 → goodGap i=true := check_join PredecessorsAt260096To260352 PredecessorsAt260352To260608
theorem PredecessorsAt260608To260736 : ∀ i, 260608 ≤ i → i < 260736 → goodGap i=true := check_join PredecessorsAt260608 PredecessorsAt260672
theorem PredecessorsAt260736To260864 : ∀ i, 260736 ≤ i → i < 260864 → goodGap i=true := check_join PredecessorsAt260736 PredecessorsAt260800
theorem PredecessorsAt260608To260864 : ∀ i, 260608 ≤ i → i < 260864 → goodGap i=true := check_join PredecessorsAt260608To260736 PredecessorsAt260736To260864
theorem PredecessorsAt260864To260992 : ∀ i, 260864 ≤ i → i < 260992 → goodGap i=true := check_join PredecessorsAt260864 PredecessorsAt260928
theorem PredecessorsAt260992To261120 : ∀ i, 260992 ≤ i → i < 261120 → goodGap i=true := check_join PredecessorsAt260992 PredecessorsAt261056
theorem PredecessorsAt260864To261120 : ∀ i, 260864 ≤ i → i < 261120 → goodGap i=true := check_join PredecessorsAt260864To260992 PredecessorsAt260992To261120
theorem PredecessorsAt260608To261120 : ∀ i, 260608 ≤ i → i < 261120 → goodGap i=true := check_join PredecessorsAt260608To260864 PredecessorsAt260864To261120
theorem PredecessorsAt260096To261120 : ∀ i, 260096 ≤ i → i < 261120 → goodGap i=true := check_join PredecessorsAt260096To260608 PredecessorsAt260608To261120
theorem PredecessorsAt261120To261248 : ∀ i, 261120 ≤ i → i < 261248 → goodGap i=true := check_join PredecessorsAt261120 PredecessorsAt261184
theorem PredecessorsAt261248To261376 : ∀ i, 261248 ≤ i → i < 261376 → goodGap i=true := check_join PredecessorsAt261248 PredecessorsAt261312
theorem PredecessorsAt261120To261376 : ∀ i, 261120 ≤ i → i < 261376 → goodGap i=true := check_join PredecessorsAt261120To261248 PredecessorsAt261248To261376
theorem PredecessorsAt261376To261504 : ∀ i, 261376 ≤ i → i < 261504 → goodGap i=true := check_join PredecessorsAt261376 PredecessorsAt261440
theorem PredecessorsAt261504To261632 : ∀ i, 261504 ≤ i → i < 261632 → goodGap i=true := check_join PredecessorsAt261504 PredecessorsAt261568
theorem PredecessorsAt261376To261632 : ∀ i, 261376 ≤ i → i < 261632 → goodGap i=true := check_join PredecessorsAt261376To261504 PredecessorsAt261504To261632
theorem PredecessorsAt261120To261632 : ∀ i, 261120 ≤ i → i < 261632 → goodGap i=true := check_join PredecessorsAt261120To261376 PredecessorsAt261376To261632
theorem PredecessorsAt261632To261760 : ∀ i, 261632 ≤ i → i < 261760 → goodGap i=true := check_join PredecessorsAt261632 PredecessorsAt261696
theorem PredecessorsAt261760To261888 : ∀ i, 261760 ≤ i → i < 261888 → goodGap i=true := check_join PredecessorsAt261760 PredecessorsAt261824
theorem PredecessorsAt261632To261888 : ∀ i, 261632 ≤ i → i < 261888 → goodGap i=true := check_join PredecessorsAt261632To261760 PredecessorsAt261760To261888
theorem PredecessorsAt261888To262016 : ∀ i, 261888 ≤ i → i < 262016 → goodGap i=true := check_join PredecessorsAt261888 PredecessorsAt261952
theorem PredecessorsAt262016To262144 : ∀ i, 262016 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt262016 PredecessorsAt262080
theorem PredecessorsAt261888To262144 : ∀ i, 261888 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt261888To262016 PredecessorsAt262016To262144
theorem PredecessorsAt261632To262144 : ∀ i, 261632 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt261632To261888 PredecessorsAt261888To262144
theorem PredecessorsAt261120To262144 : ∀ i, 261120 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt261120To261632 PredecessorsAt261632To262144
theorem PredecessorsAt260096To262144 : ∀ i, 260096 ≤ i → i < 262144 → goodGap i=true := check_join PredecessorsAt260096To261120 PredecessorsAt261120To262144
end FiroozCount.BaseLookups15
