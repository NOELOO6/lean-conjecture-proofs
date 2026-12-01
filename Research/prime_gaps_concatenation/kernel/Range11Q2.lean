import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp16 : List ℕ := eval% desc sel 21027 1024
theorem ql16 : desc sel 21027 1024=qp16 := by decide +kernel
def qv16 : ℕ := eval% sumValues valAt qp16
theorem qc16 : querySum sel valAt 21027 1024=qv16 := by
  unfold querySum;rw [ql16];decide +kernel
def qp17 : List ℕ := eval% desc sel 22051 1024
theorem ql17 : desc sel 22051 1024=qp17 := by decide +kernel
def qv17 : ℕ := eval% sumValues valAt qp17
theorem qc17 : querySum sel valAt 22051 1024=qv17 := by
  unfold querySum;rw [ql17];decide +kernel
def qp18 : List ℕ := eval% desc sel 23075 1024
theorem ql18 : desc sel 23075 1024=qp18 := by decide +kernel
def qv18 : ℕ := eval% sumValues valAt qp18
theorem qc18 : querySum sel valAt 23075 1024=qv18 := by
  unfold querySum;rw [ql18];decide +kernel
def qp19 : List ℕ := eval% desc sel 24099 1024
theorem ql19 : desc sel 24099 1024=qp19 := by decide +kernel
def qv19 : ℕ := eval% sumValues valAt qp19
theorem qc19 : querySum sel valAt 24099 1024=qv19 := by
  unfold querySum;rw [ql19];decide +kernel
def qp20 : List ℕ := eval% desc sel 25123 1024
theorem ql20 : desc sel 25123 1024=qp20 := by decide +kernel
def qv20 : ℕ := eval% sumValues valAt qp20
theorem qc20 : querySum sel valAt 25123 1024=qv20 := by
  unfold querySum;rw [ql20];decide +kernel
def qp21 : List ℕ := eval% desc sel 26147 1024
theorem ql21 : desc sel 26147 1024=qp21 := by decide +kernel
def qv21 : ℕ := eval% sumValues valAt qp21
theorem qc21 : querySum sel valAt 26147 1024=qv21 := by
  unfold querySum;rw [ql21];decide +kernel
def qp22 : List ℕ := eval% desc sel 27171 1024
theorem ql22 : desc sel 27171 1024=qp22 := by decide +kernel
def qv22 : ℕ := eval% sumValues valAt qp22
theorem qc22 : querySum sel valAt 27171 1024=qv22 := by
  unfold querySum;rw [ql22];decide +kernel
def qp23 : List ℕ := eval% desc sel 28195 1024
theorem ql23 : desc sel 28195 1024=qp23 := by decide +kernel
def qv23 : ℕ := eval% sumValues valAt qp23
theorem qc23 : querySum sel valAt 28195 1024=qv23 := by
  unfold querySum;rw [ql23];decide +kernel
end FiroozCount.R11
