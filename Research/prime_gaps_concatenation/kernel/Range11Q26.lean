import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp208 : List ℕ := eval% desc sel 217635 1024
theorem ql208 : desc sel 217635 1024=qp208 := by decide +kernel
def qv208 : ℕ := eval% sumValues valAt qp208
theorem qc208 : querySum sel valAt 217635 1024=qv208 := by
  unfold querySum;rw [ql208];decide +kernel
def qp209 : List ℕ := eval% desc sel 218659 1024
theorem ql209 : desc sel 218659 1024=qp209 := by decide +kernel
def qv209 : ℕ := eval% sumValues valAt qp209
theorem qc209 : querySum sel valAt 218659 1024=qv209 := by
  unfold querySum;rw [ql209];decide +kernel
def qp210 : List ℕ := eval% desc sel 219683 1024
theorem ql210 : desc sel 219683 1024=qp210 := by decide +kernel
def qv210 : ℕ := eval% sumValues valAt qp210
theorem qc210 : querySum sel valAt 219683 1024=qv210 := by
  unfold querySum;rw [ql210];decide +kernel
def qp211 : List ℕ := eval% desc sel 220707 1024
theorem ql211 : desc sel 220707 1024=qp211 := by decide +kernel
def qv211 : ℕ := eval% sumValues valAt qp211
theorem qc211 : querySum sel valAt 220707 1024=qv211 := by
  unfold querySum;rw [ql211];decide +kernel
def qp212 : List ℕ := eval% desc sel 221731 1024
theorem ql212 : desc sel 221731 1024=qp212 := by decide +kernel
def qv212 : ℕ := eval% sumValues valAt qp212
theorem qc212 : querySum sel valAt 221731 1024=qv212 := by
  unfold querySum;rw [ql212];decide +kernel
def qp213 : List ℕ := eval% desc sel 222755 1024
theorem ql213 : desc sel 222755 1024=qp213 := by decide +kernel
def qv213 : ℕ := eval% sumValues valAt qp213
theorem qc213 : querySum sel valAt 222755 1024=qv213 := by
  unfold querySum;rw [ql213];decide +kernel
def qp214 : List ℕ := eval% desc sel 223779 1024
theorem ql214 : desc sel 223779 1024=qp214 := by decide +kernel
def qv214 : ℕ := eval% sumValues valAt qp214
theorem qc214 : querySum sel valAt 223779 1024=qv214 := by
  unfold querySum;rw [ql214];decide +kernel
def qp215 : List ℕ := eval% desc sel 224803 1024
theorem ql215 : desc sel 224803 1024=qp215 := by decide +kernel
def qv215 : ℕ := eval% sumValues valAt qp215
theorem qc215 : querySum sel valAt 224803 1024=qv215 := by
  unfold querySum;rw [ql215];decide +kernel
end FiroozCount.R11
