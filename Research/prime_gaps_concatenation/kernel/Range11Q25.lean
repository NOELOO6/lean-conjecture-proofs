import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp200 : List ℕ := eval% desc sel 209443 1024
theorem ql200 : desc sel 209443 1024=qp200 := by decide +kernel
def qv200 : ℕ := eval% sumValues valAt qp200
theorem qc200 : querySum sel valAt 209443 1024=qv200 := by
  unfold querySum;rw [ql200];decide +kernel
def qp201 : List ℕ := eval% desc sel 210467 1024
theorem ql201 : desc sel 210467 1024=qp201 := by decide +kernel
def qv201 : ℕ := eval% sumValues valAt qp201
theorem qc201 : querySum sel valAt 210467 1024=qv201 := by
  unfold querySum;rw [ql201];decide +kernel
def qp202 : List ℕ := eval% desc sel 211491 1024
theorem ql202 : desc sel 211491 1024=qp202 := by decide +kernel
def qv202 : ℕ := eval% sumValues valAt qp202
theorem qc202 : querySum sel valAt 211491 1024=qv202 := by
  unfold querySum;rw [ql202];decide +kernel
def qp203 : List ℕ := eval% desc sel 212515 1024
theorem ql203 : desc sel 212515 1024=qp203 := by decide +kernel
def qv203 : ℕ := eval% sumValues valAt qp203
theorem qc203 : querySum sel valAt 212515 1024=qv203 := by
  unfold querySum;rw [ql203];decide +kernel
def qp204 : List ℕ := eval% desc sel 213539 1024
theorem ql204 : desc sel 213539 1024=qp204 := by decide +kernel
def qv204 : ℕ := eval% sumValues valAt qp204
theorem qc204 : querySum sel valAt 213539 1024=qv204 := by
  unfold querySum;rw [ql204];decide +kernel
def qp205 : List ℕ := eval% desc sel 214563 1024
theorem ql205 : desc sel 214563 1024=qp205 := by decide +kernel
def qv205 : ℕ := eval% sumValues valAt qp205
theorem qc205 : querySum sel valAt 214563 1024=qv205 := by
  unfold querySum;rw [ql205];decide +kernel
def qp206 : List ℕ := eval% desc sel 215587 1024
theorem ql206 : desc sel 215587 1024=qp206 := by decide +kernel
def qv206 : ℕ := eval% sumValues valAt qp206
theorem qc206 : querySum sel valAt 215587 1024=qv206 := by
  unfold querySum;rw [ql206];decide +kernel
def qp207 : List ℕ := eval% desc sel 216611 1024
theorem ql207 : desc sel 216611 1024=qp207 := by decide +kernel
def qv207 : ℕ := eval% sumValues valAt qp207
theorem qc207 : querySum sel valAt 216611 1024=qv207 := by
  unfold querySum;rw [ql207];decide +kernel
end FiroozCount.R11
