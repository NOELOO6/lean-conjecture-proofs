import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp272 : List ℕ := eval% desc sel 283171 1024
theorem ql272 : desc sel 283171 1024=qp272 := by decide +kernel
def qv272 : ℕ := eval% sumValues valAt qp272
theorem qc272 : querySum sel valAt 283171 1024=qv272 := by
  unfold querySum;rw [ql272];decide +kernel
def qp273 : List ℕ := eval% desc sel 284195 1024
theorem ql273 : desc sel 284195 1024=qp273 := by decide +kernel
def qv273 : ℕ := eval% sumValues valAt qp273
theorem qc273 : querySum sel valAt 284195 1024=qv273 := by
  unfold querySum;rw [ql273];decide +kernel
def qp274 : List ℕ := eval% desc sel 285219 1024
theorem ql274 : desc sel 285219 1024=qp274 := by decide +kernel
def qv274 : ℕ := eval% sumValues valAt qp274
theorem qc274 : querySum sel valAt 285219 1024=qv274 := by
  unfold querySum;rw [ql274];decide +kernel
def qp275 : List ℕ := eval% desc sel 286243 1024
theorem ql275 : desc sel 286243 1024=qp275 := by decide +kernel
def qv275 : ℕ := eval% sumValues valAt qp275
theorem qc275 : querySum sel valAt 286243 1024=qv275 := by
  unfold querySum;rw [ql275];decide +kernel
def qp276 : List ℕ := eval% desc sel 287267 1024
theorem ql276 : desc sel 287267 1024=qp276 := by decide +kernel
def qv276 : ℕ := eval% sumValues valAt qp276
theorem qc276 : querySum sel valAt 287267 1024=qv276 := by
  unfold querySum;rw [ql276];decide +kernel
def qp277 : List ℕ := eval% desc sel 288291 1024
theorem ql277 : desc sel 288291 1024=qp277 := by decide +kernel
def qv277 : ℕ := eval% sumValues valAt qp277
theorem qc277 : querySum sel valAt 288291 1024=qv277 := by
  unfold querySum;rw [ql277];decide +kernel
def qp278 : List ℕ := eval% desc sel 289315 1024
theorem ql278 : desc sel 289315 1024=qp278 := by decide +kernel
def qv278 : ℕ := eval% sumValues valAt qp278
theorem qc278 : querySum sel valAt 289315 1024=qv278 := by
  unfold querySum;rw [ql278];decide +kernel
def qp279 : List ℕ := eval% desc sel 290339 1024
theorem ql279 : desc sel 290339 1024=qp279 := by decide +kernel
def qv279 : ℕ := eval% sumValues valAt qp279
theorem qc279 : querySum sel valAt 290339 1024=qv279 := by
  unfold querySum;rw [ql279];decide +kernel
end FiroozCount.R11
