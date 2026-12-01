import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp296 : List ℕ := eval% desc sel 307747 1024
theorem ql296 : desc sel 307747 1024=qp296 := by decide +kernel
def qv296 : ℕ := eval% sumValues valAt qp296
theorem qc296 : querySum sel valAt 307747 1024=qv296 := by
  unfold querySum;rw [ql296];decide +kernel
def qp297 : List ℕ := eval% desc sel 308771 1024
theorem ql297 : desc sel 308771 1024=qp297 := by decide +kernel
def qv297 : ℕ := eval% sumValues valAt qp297
theorem qc297 : querySum sel valAt 308771 1024=qv297 := by
  unfold querySum;rw [ql297];decide +kernel
def qp298 : List ℕ := eval% desc sel 309795 1024
theorem ql298 : desc sel 309795 1024=qp298 := by decide +kernel
def qv298 : ℕ := eval% sumValues valAt qp298
theorem qc298 : querySum sel valAt 309795 1024=qv298 := by
  unfold querySum;rw [ql298];decide +kernel
def qp299 : List ℕ := eval% desc sel 310819 1024
theorem ql299 : desc sel 310819 1024=qp299 := by decide +kernel
def qv299 : ℕ := eval% sumValues valAt qp299
theorem qc299 : querySum sel valAt 310819 1024=qv299 := by
  unfold querySum;rw [ql299];decide +kernel
def qp300 : List ℕ := eval% desc sel 311843 1024
theorem ql300 : desc sel 311843 1024=qp300 := by decide +kernel
def qv300 : ℕ := eval% sumValues valAt qp300
theorem qc300 : querySum sel valAt 311843 1024=qv300 := by
  unfold querySum;rw [ql300];decide +kernel
def qp301 : List ℕ := eval% desc sel 312867 1024
theorem ql301 : desc sel 312867 1024=qp301 := by decide +kernel
def qv301 : ℕ := eval% sumValues valAt qp301
theorem qc301 : querySum sel valAt 312867 1024=qv301 := by
  unfold querySum;rw [ql301];decide +kernel
def qp302 : List ℕ := eval% desc sel 313891 1024
theorem ql302 : desc sel 313891 1024=qp302 := by decide +kernel
def qv302 : ℕ := eval% sumValues valAt qp302
theorem qc302 : querySum sel valAt 313891 1024=qv302 := by
  unfold querySum;rw [ql302];decide +kernel
def qp303 : List ℕ := eval% desc sel 314915 1024
theorem ql303 : desc sel 314915 1024=qp303 := by decide +kernel
def qv303 : ℕ := eval% sumValues valAt qp303
theorem qc303 : querySum sel valAt 314915 1024=qv303 := by
  unfold querySum;rw [ql303];decide +kernel
end FiroozCount.R11
