import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp280 : List ℕ := eval% desc sel 291363 1024
theorem ql280 : desc sel 291363 1024=qp280 := by decide +kernel
def qv280 : ℕ := eval% sumValues valAt qp280
theorem qc280 : querySum sel valAt 291363 1024=qv280 := by
  unfold querySum;rw [ql280];decide +kernel
def qp281 : List ℕ := eval% desc sel 292387 1024
theorem ql281 : desc sel 292387 1024=qp281 := by decide +kernel
def qv281 : ℕ := eval% sumValues valAt qp281
theorem qc281 : querySum sel valAt 292387 1024=qv281 := by
  unfold querySum;rw [ql281];decide +kernel
def qp282 : List ℕ := eval% desc sel 293411 1024
theorem ql282 : desc sel 293411 1024=qp282 := by decide +kernel
def qv282 : ℕ := eval% sumValues valAt qp282
theorem qc282 : querySum sel valAt 293411 1024=qv282 := by
  unfold querySum;rw [ql282];decide +kernel
def qp283 : List ℕ := eval% desc sel 294435 1024
theorem ql283 : desc sel 294435 1024=qp283 := by decide +kernel
def qv283 : ℕ := eval% sumValues valAt qp283
theorem qc283 : querySum sel valAt 294435 1024=qv283 := by
  unfold querySum;rw [ql283];decide +kernel
def qp284 : List ℕ := eval% desc sel 295459 1024
theorem ql284 : desc sel 295459 1024=qp284 := by decide +kernel
def qv284 : ℕ := eval% sumValues valAt qp284
theorem qc284 : querySum sel valAt 295459 1024=qv284 := by
  unfold querySum;rw [ql284];decide +kernel
def qp285 : List ℕ := eval% desc sel 296483 1024
theorem ql285 : desc sel 296483 1024=qp285 := by decide +kernel
def qv285 : ℕ := eval% sumValues valAt qp285
theorem qc285 : querySum sel valAt 296483 1024=qv285 := by
  unfold querySum;rw [ql285];decide +kernel
def qp286 : List ℕ := eval% desc sel 297507 1024
theorem ql286 : desc sel 297507 1024=qp286 := by decide +kernel
def qv286 : ℕ := eval% sumValues valAt qp286
theorem qc286 : querySum sel valAt 297507 1024=qv286 := by
  unfold querySum;rw [ql286];decide +kernel
def qp287 : List ℕ := eval% desc sel 298531 1024
theorem ql287 : desc sel 298531 1024=qp287 := by decide +kernel
def qv287 : ℕ := eval% sumValues valAt qp287
theorem qc287 : querySum sel valAt 298531 1024=qv287 := by
  unfold querySum;rw [ql287];decide +kernel
end FiroozCount.R11
