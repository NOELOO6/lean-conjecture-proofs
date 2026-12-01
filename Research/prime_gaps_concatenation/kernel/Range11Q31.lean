import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp248 : List ℕ := eval% desc sel 258595 1024
theorem ql248 : desc sel 258595 1024=qp248 := by decide +kernel
def qv248 : ℕ := eval% sumValues valAt qp248
theorem qc248 : querySum sel valAt 258595 1024=qv248 := by
  unfold querySum;rw [ql248];decide +kernel
def qp249 : List ℕ := eval% desc sel 259619 1024
theorem ql249 : desc sel 259619 1024=qp249 := by decide +kernel
def qv249 : ℕ := eval% sumValues valAt qp249
theorem qc249 : querySum sel valAt 259619 1024=qv249 := by
  unfold querySum;rw [ql249];decide +kernel
def qp250 : List ℕ := eval% desc sel 260643 1024
theorem ql250 : desc sel 260643 1024=qp250 := by decide +kernel
def qv250 : ℕ := eval% sumValues valAt qp250
theorem qc250 : querySum sel valAt 260643 1024=qv250 := by
  unfold querySum;rw [ql250];decide +kernel
def qp251 : List ℕ := eval% desc sel 261667 1024
theorem ql251 : desc sel 261667 1024=qp251 := by decide +kernel
def qv251 : ℕ := eval% sumValues valAt qp251
theorem qc251 : querySum sel valAt 261667 1024=qv251 := by
  unfold querySum;rw [ql251];decide +kernel
def qp252 : List ℕ := eval% desc sel 262691 1024
theorem ql252 : desc sel 262691 1024=qp252 := by decide +kernel
def qv252 : ℕ := eval% sumValues valAt qp252
theorem qc252 : querySum sel valAt 262691 1024=qv252 := by
  unfold querySum;rw [ql252];decide +kernel
def qp253 : List ℕ := eval% desc sel 263715 1024
theorem ql253 : desc sel 263715 1024=qp253 := by decide +kernel
def qv253 : ℕ := eval% sumValues valAt qp253
theorem qc253 : querySum sel valAt 263715 1024=qv253 := by
  unfold querySum;rw [ql253];decide +kernel
def qp254 : List ℕ := eval% desc sel 264739 1024
theorem ql254 : desc sel 264739 1024=qp254 := by decide +kernel
def qv254 : ℕ := eval% sumValues valAt qp254
theorem qc254 : querySum sel valAt 264739 1024=qv254 := by
  unfold querySum;rw [ql254];decide +kernel
def qp255 : List ℕ := eval% desc sel 265763 1024
theorem ql255 : desc sel 265763 1024=qp255 := by decide +kernel
def qv255 : ℕ := eval% sumValues valAt qp255
theorem qc255 : querySum sel valAt 265763 1024=qv255 := by
  unfold querySum;rw [ql255];decide +kernel
end FiroozCount.R11
