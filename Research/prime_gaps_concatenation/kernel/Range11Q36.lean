import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp288 : List ℕ := eval% desc sel 299555 1024
theorem ql288 : desc sel 299555 1024=qp288 := by decide +kernel
def qv288 : ℕ := eval% sumValues valAt qp288
theorem qc288 : querySum sel valAt 299555 1024=qv288 := by
  unfold querySum;rw [ql288];decide +kernel
def qp289 : List ℕ := eval% desc sel 300579 1024
theorem ql289 : desc sel 300579 1024=qp289 := by decide +kernel
def qv289 : ℕ := eval% sumValues valAt qp289
theorem qc289 : querySum sel valAt 300579 1024=qv289 := by
  unfold querySum;rw [ql289];decide +kernel
def qp290 : List ℕ := eval% desc sel 301603 1024
theorem ql290 : desc sel 301603 1024=qp290 := by decide +kernel
def qv290 : ℕ := eval% sumValues valAt qp290
theorem qc290 : querySum sel valAt 301603 1024=qv290 := by
  unfold querySum;rw [ql290];decide +kernel
def qp291 : List ℕ := eval% desc sel 302627 1024
theorem ql291 : desc sel 302627 1024=qp291 := by decide +kernel
def qv291 : ℕ := eval% sumValues valAt qp291
theorem qc291 : querySum sel valAt 302627 1024=qv291 := by
  unfold querySum;rw [ql291];decide +kernel
def qp292 : List ℕ := eval% desc sel 303651 1024
theorem ql292 : desc sel 303651 1024=qp292 := by decide +kernel
def qv292 : ℕ := eval% sumValues valAt qp292
theorem qc292 : querySum sel valAt 303651 1024=qv292 := by
  unfold querySum;rw [ql292];decide +kernel
def qp293 : List ℕ := eval% desc sel 304675 1024
theorem ql293 : desc sel 304675 1024=qp293 := by decide +kernel
def qv293 : ℕ := eval% sumValues valAt qp293
theorem qc293 : querySum sel valAt 304675 1024=qv293 := by
  unfold querySum;rw [ql293];decide +kernel
def qp294 : List ℕ := eval% desc sel 305699 1024
theorem ql294 : desc sel 305699 1024=qp294 := by decide +kernel
def qv294 : ℕ := eval% sumValues valAt qp294
theorem qc294 : querySum sel valAt 305699 1024=qv294 := by
  unfold querySum;rw [ql294];decide +kernel
def qp295 : List ℕ := eval% desc sel 306723 1024
theorem ql295 : desc sel 306723 1024=qp295 := by decide +kernel
def qv295 : ℕ := eval% sumValues valAt qp295
theorem qc295 : querySum sel valAt 306723 1024=qv295 := by
  unfold querySum;rw [ql295];decide +kernel
end FiroozCount.R11
