import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp232 : List ℕ := eval% desc sel 242211 1024
theorem ql232 : desc sel 242211 1024=qp232 := by decide +kernel
def qv232 : ℕ := eval% sumValues valAt qp232
theorem qc232 : querySum sel valAt 242211 1024=qv232 := by
  unfold querySum;rw [ql232];decide +kernel
def qp233 : List ℕ := eval% desc sel 243235 1024
theorem ql233 : desc sel 243235 1024=qp233 := by decide +kernel
def qv233 : ℕ := eval% sumValues valAt qp233
theorem qc233 : querySum sel valAt 243235 1024=qv233 := by
  unfold querySum;rw [ql233];decide +kernel
def qp234 : List ℕ := eval% desc sel 244259 1024
theorem ql234 : desc sel 244259 1024=qp234 := by decide +kernel
def qv234 : ℕ := eval% sumValues valAt qp234
theorem qc234 : querySum sel valAt 244259 1024=qv234 := by
  unfold querySum;rw [ql234];decide +kernel
def qp235 : List ℕ := eval% desc sel 245283 1024
theorem ql235 : desc sel 245283 1024=qp235 := by decide +kernel
def qv235 : ℕ := eval% sumValues valAt qp235
theorem qc235 : querySum sel valAt 245283 1024=qv235 := by
  unfold querySum;rw [ql235];decide +kernel
def qp236 : List ℕ := eval% desc sel 246307 1024
theorem ql236 : desc sel 246307 1024=qp236 := by decide +kernel
def qv236 : ℕ := eval% sumValues valAt qp236
theorem qc236 : querySum sel valAt 246307 1024=qv236 := by
  unfold querySum;rw [ql236];decide +kernel
def qp237 : List ℕ := eval% desc sel 247331 1024
theorem ql237 : desc sel 247331 1024=qp237 := by decide +kernel
def qv237 : ℕ := eval% sumValues valAt qp237
theorem qc237 : querySum sel valAt 247331 1024=qv237 := by
  unfold querySum;rw [ql237];decide +kernel
def qp238 : List ℕ := eval% desc sel 248355 1024
theorem ql238 : desc sel 248355 1024=qp238 := by decide +kernel
def qv238 : ℕ := eval% sumValues valAt qp238
theorem qc238 : querySum sel valAt 248355 1024=qv238 := by
  unfold querySum;rw [ql238];decide +kernel
def qp239 : List ℕ := eval% desc sel 249379 1024
theorem ql239 : desc sel 249379 1024=qp239 := by decide +kernel
def qv239 : ℕ := eval% sumValues valAt qp239
theorem qc239 : querySum sel valAt 249379 1024=qv239 := by
  unfold querySum;rw [ql239];decide +kernel
end FiroozCount.R11
