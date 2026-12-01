import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp192 : List ℕ := eval% desc sel 201251 1024
theorem ql192 : desc sel 201251 1024=qp192 := by decide +kernel
def qv192 : ℕ := eval% sumValues valAt qp192
theorem qc192 : querySum sel valAt 201251 1024=qv192 := by
  unfold querySum;rw [ql192];decide +kernel
def qp193 : List ℕ := eval% desc sel 202275 1024
theorem ql193 : desc sel 202275 1024=qp193 := by decide +kernel
def qv193 : ℕ := eval% sumValues valAt qp193
theorem qc193 : querySum sel valAt 202275 1024=qv193 := by
  unfold querySum;rw [ql193];decide +kernel
def qp194 : List ℕ := eval% desc sel 203299 1024
theorem ql194 : desc sel 203299 1024=qp194 := by decide +kernel
def qv194 : ℕ := eval% sumValues valAt qp194
theorem qc194 : querySum sel valAt 203299 1024=qv194 := by
  unfold querySum;rw [ql194];decide +kernel
def qp195 : List ℕ := eval% desc sel 204323 1024
theorem ql195 : desc sel 204323 1024=qp195 := by decide +kernel
def qv195 : ℕ := eval% sumValues valAt qp195
theorem qc195 : querySum sel valAt 204323 1024=qv195 := by
  unfold querySum;rw [ql195];decide +kernel
def qp196 : List ℕ := eval% desc sel 205347 1024
theorem ql196 : desc sel 205347 1024=qp196 := by decide +kernel
def qv196 : ℕ := eval% sumValues valAt qp196
theorem qc196 : querySum sel valAt 205347 1024=qv196 := by
  unfold querySum;rw [ql196];decide +kernel
def qp197 : List ℕ := eval% desc sel 206371 1024
theorem ql197 : desc sel 206371 1024=qp197 := by decide +kernel
def qv197 : ℕ := eval% sumValues valAt qp197
theorem qc197 : querySum sel valAt 206371 1024=qv197 := by
  unfold querySum;rw [ql197];decide +kernel
def qp198 : List ℕ := eval% desc sel 207395 1024
theorem ql198 : desc sel 207395 1024=qp198 := by decide +kernel
def qv198 : ℕ := eval% sumValues valAt qp198
theorem qc198 : querySum sel valAt 207395 1024=qv198 := by
  unfold querySum;rw [ql198];decide +kernel
def qp199 : List ℕ := eval% desc sel 208419 1024
theorem ql199 : desc sel 208419 1024=qp199 := by decide +kernel
def qv199 : ℕ := eval% sumValues valAt qp199
theorem qc199 : querySum sel valAt 208419 1024=qv199 := by
  unfold querySum;rw [ql199];decide +kernel
end FiroozCount.R11
