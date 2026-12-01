import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp24 : List ℕ := eval% desc sel 29219 1024
theorem ql24 : desc sel 29219 1024=qp24 := by decide +kernel
def qv24 : ℕ := eval% sumValues valAt qp24
theorem qc24 : querySum sel valAt 29219 1024=qv24 := by
  unfold querySum;rw [ql24];decide +kernel
def qp25 : List ℕ := eval% desc sel 30243 1024
theorem ql25 : desc sel 30243 1024=qp25 := by decide +kernel
def qv25 : ℕ := eval% sumValues valAt qp25
theorem qc25 : querySum sel valAt 30243 1024=qv25 := by
  unfold querySum;rw [ql25];decide +kernel
def qp26 : List ℕ := eval% desc sel 31267 1024
theorem ql26 : desc sel 31267 1024=qp26 := by decide +kernel
def qv26 : ℕ := eval% sumValues valAt qp26
theorem qc26 : querySum sel valAt 31267 1024=qv26 := by
  unfold querySum;rw [ql26];decide +kernel
def qp27 : List ℕ := eval% desc sel 32291 1024
theorem ql27 : desc sel 32291 1024=qp27 := by decide +kernel
def qv27 : ℕ := eval% sumValues valAt qp27
theorem qc27 : querySum sel valAt 32291 1024=qv27 := by
  unfold querySum;rw [ql27];decide +kernel
def qp28 : List ℕ := eval% desc sel 33315 1024
theorem ql28 : desc sel 33315 1024=qp28 := by decide +kernel
def qv28 : ℕ := eval% sumValues valAt qp28
theorem qc28 : querySum sel valAt 33315 1024=qv28 := by
  unfold querySum;rw [ql28];decide +kernel
def qp29 : List ℕ := eval% desc sel 34339 1024
theorem ql29 : desc sel 34339 1024=qp29 := by decide +kernel
def qv29 : ℕ := eval% sumValues valAt qp29
theorem qc29 : querySum sel valAt 34339 1024=qv29 := by
  unfold querySum;rw [ql29];decide +kernel
def qp30 : List ℕ := eval% desc sel 35363 1024
theorem ql30 : desc sel 35363 1024=qp30 := by decide +kernel
def qv30 : ℕ := eval% sumValues valAt qp30
theorem qc30 : querySum sel valAt 35363 1024=qv30 := by
  unfold querySum;rw [ql30];decide +kernel
def qp31 : List ℕ := eval% desc sel 36387 1024
theorem ql31 : desc sel 36387 1024=qp31 := by decide +kernel
def qv31 : ℕ := eval% sumValues valAt qp31
theorem qc31 : querySum sel valAt 36387 1024=qv31 := by
  unfold querySum;rw [ql31];decide +kernel
end FiroozCount.R11
