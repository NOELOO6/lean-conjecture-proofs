import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp8 : List ℕ := eval% desc sel 12835 1024
theorem ql8 : desc sel 12835 1024=qp8 := by decide +kernel
def qv8 : ℕ := eval% sumValues valAt qp8
theorem qc8 : querySum sel valAt 12835 1024=qv8 := by
  unfold querySum;rw [ql8];decide +kernel
def qp9 : List ℕ := eval% desc sel 13859 1024
theorem ql9 : desc sel 13859 1024=qp9 := by decide +kernel
def qv9 : ℕ := eval% sumValues valAt qp9
theorem qc9 : querySum sel valAt 13859 1024=qv9 := by
  unfold querySum;rw [ql9];decide +kernel
def qp10 : List ℕ := eval% desc sel 14883 1024
theorem ql10 : desc sel 14883 1024=qp10 := by decide +kernel
def qv10 : ℕ := eval% sumValues valAt qp10
theorem qc10 : querySum sel valAt 14883 1024=qv10 := by
  unfold querySum;rw [ql10];decide +kernel
def qp11 : List ℕ := eval% desc sel 15907 1024
theorem ql11 : desc sel 15907 1024=qp11 := by decide +kernel
def qv11 : ℕ := eval% sumValues valAt qp11
theorem qc11 : querySum sel valAt 15907 1024=qv11 := by
  unfold querySum;rw [ql11];decide +kernel
def qp12 : List ℕ := eval% desc sel 16931 1024
theorem ql12 : desc sel 16931 1024=qp12 := by decide +kernel
def qv12 : ℕ := eval% sumValues valAt qp12
theorem qc12 : querySum sel valAt 16931 1024=qv12 := by
  unfold querySum;rw [ql12];decide +kernel
def qp13 : List ℕ := eval% desc sel 17955 1024
theorem ql13 : desc sel 17955 1024=qp13 := by decide +kernel
def qv13 : ℕ := eval% sumValues valAt qp13
theorem qc13 : querySum sel valAt 17955 1024=qv13 := by
  unfold querySum;rw [ql13];decide +kernel
def qp14 : List ℕ := eval% desc sel 18979 1024
theorem ql14 : desc sel 18979 1024=qp14 := by decide +kernel
def qv14 : ℕ := eval% sumValues valAt qp14
theorem qc14 : querySum sel valAt 18979 1024=qv14 := by
  unfold querySum;rw [ql14];decide +kernel
def qp15 : List ℕ := eval% desc sel 20003 1024
theorem ql15 : desc sel 20003 1024=qp15 := by decide +kernel
def qv15 : ℕ := eval% sumValues valAt qp15
theorem qc15 : querySum sel valAt 20003 1024=qv15 := by
  unfold querySum;rw [ql15];decide +kernel
end FiroozCount.R11
