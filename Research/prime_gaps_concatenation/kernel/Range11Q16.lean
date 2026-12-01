import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp128 : List ℕ := eval% desc sel 135715 1024
theorem ql128 : desc sel 135715 1024=qp128 := by decide +kernel
def qv128 : ℕ := eval% sumValues valAt qp128
theorem qc128 : querySum sel valAt 135715 1024=qv128 := by
  unfold querySum;rw [ql128];decide +kernel
def qp129 : List ℕ := eval% desc sel 136739 1024
theorem ql129 : desc sel 136739 1024=qp129 := by decide +kernel
def qv129 : ℕ := eval% sumValues valAt qp129
theorem qc129 : querySum sel valAt 136739 1024=qv129 := by
  unfold querySum;rw [ql129];decide +kernel
def qp130 : List ℕ := eval% desc sel 137763 1024
theorem ql130 : desc sel 137763 1024=qp130 := by decide +kernel
def qv130 : ℕ := eval% sumValues valAt qp130
theorem qc130 : querySum sel valAt 137763 1024=qv130 := by
  unfold querySum;rw [ql130];decide +kernel
def qp131 : List ℕ := eval% desc sel 138787 1024
theorem ql131 : desc sel 138787 1024=qp131 := by decide +kernel
def qv131 : ℕ := eval% sumValues valAt qp131
theorem qc131 : querySum sel valAt 138787 1024=qv131 := by
  unfold querySum;rw [ql131];decide +kernel
def qp132 : List ℕ := eval% desc sel 139811 1024
theorem ql132 : desc sel 139811 1024=qp132 := by decide +kernel
def qv132 : ℕ := eval% sumValues valAt qp132
theorem qc132 : querySum sel valAt 139811 1024=qv132 := by
  unfold querySum;rw [ql132];decide +kernel
def qp133 : List ℕ := eval% desc sel 140835 1024
theorem ql133 : desc sel 140835 1024=qp133 := by decide +kernel
def qv133 : ℕ := eval% sumValues valAt qp133
theorem qc133 : querySum sel valAt 140835 1024=qv133 := by
  unfold querySum;rw [ql133];decide +kernel
def qp134 : List ℕ := eval% desc sel 141859 1024
theorem ql134 : desc sel 141859 1024=qp134 := by decide +kernel
def qv134 : ℕ := eval% sumValues valAt qp134
theorem qc134 : querySum sel valAt 141859 1024=qv134 := by
  unfold querySum;rw [ql134];decide +kernel
def qp135 : List ℕ := eval% desc sel 142883 1024
theorem ql135 : desc sel 142883 1024=qp135 := by decide +kernel
def qv135 : ℕ := eval% sumValues valAt qp135
theorem qc135 : querySum sel valAt 142883 1024=qv135 := by
  unfold querySum;rw [ql135];decide +kernel
end FiroozCount.R11
