import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp120 : List ℕ := eval% desc sel 127523 1024
theorem ql120 : desc sel 127523 1024=qp120 := by decide +kernel
def qv120 : ℕ := eval% sumValues valAt qp120
theorem qc120 : querySum sel valAt 127523 1024=qv120 := by
  unfold querySum;rw [ql120];decide +kernel
def qp121 : List ℕ := eval% desc sel 128547 1024
theorem ql121 : desc sel 128547 1024=qp121 := by decide +kernel
def qv121 : ℕ := eval% sumValues valAt qp121
theorem qc121 : querySum sel valAt 128547 1024=qv121 := by
  unfold querySum;rw [ql121];decide +kernel
def qp122 : List ℕ := eval% desc sel 129571 1024
theorem ql122 : desc sel 129571 1024=qp122 := by decide +kernel
def qv122 : ℕ := eval% sumValues valAt qp122
theorem qc122 : querySum sel valAt 129571 1024=qv122 := by
  unfold querySum;rw [ql122];decide +kernel
def qp123 : List ℕ := eval% desc sel 130595 1024
theorem ql123 : desc sel 130595 1024=qp123 := by decide +kernel
def qv123 : ℕ := eval% sumValues valAt qp123
theorem qc123 : querySum sel valAt 130595 1024=qv123 := by
  unfold querySum;rw [ql123];decide +kernel
def qp124 : List ℕ := eval% desc sel 131619 1024
theorem ql124 : desc sel 131619 1024=qp124 := by decide +kernel
def qv124 : ℕ := eval% sumValues valAt qp124
theorem qc124 : querySum sel valAt 131619 1024=qv124 := by
  unfold querySum;rw [ql124];decide +kernel
def qp125 : List ℕ := eval% desc sel 132643 1024
theorem ql125 : desc sel 132643 1024=qp125 := by decide +kernel
def qv125 : ℕ := eval% sumValues valAt qp125
theorem qc125 : querySum sel valAt 132643 1024=qv125 := by
  unfold querySum;rw [ql125];decide +kernel
def qp126 : List ℕ := eval% desc sel 133667 1024
theorem ql126 : desc sel 133667 1024=qp126 := by decide +kernel
def qv126 : ℕ := eval% sumValues valAt qp126
theorem qc126 : querySum sel valAt 133667 1024=qv126 := by
  unfold querySum;rw [ql126];decide +kernel
def qp127 : List ℕ := eval% desc sel 134691 1024
theorem ql127 : desc sel 134691 1024=qp127 := by decide +kernel
def qv127 : ℕ := eval% sumValues valAt qp127
theorem qc127 : querySum sel valAt 134691 1024=qv127 := by
  unfold querySum;rw [ql127];decide +kernel
end FiroozCount.R11
