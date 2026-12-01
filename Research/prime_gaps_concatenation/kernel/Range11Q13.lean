import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp104 : List ℕ := eval% desc sel 111139 1024
theorem ql104 : desc sel 111139 1024=qp104 := by decide +kernel
def qv104 : ℕ := eval% sumValues valAt qp104
theorem qc104 : querySum sel valAt 111139 1024=qv104 := by
  unfold querySum;rw [ql104];decide +kernel
def qp105 : List ℕ := eval% desc sel 112163 1024
theorem ql105 : desc sel 112163 1024=qp105 := by decide +kernel
def qv105 : ℕ := eval% sumValues valAt qp105
theorem qc105 : querySum sel valAt 112163 1024=qv105 := by
  unfold querySum;rw [ql105];decide +kernel
def qp106 : List ℕ := eval% desc sel 113187 1024
theorem ql106 : desc sel 113187 1024=qp106 := by decide +kernel
def qv106 : ℕ := eval% sumValues valAt qp106
theorem qc106 : querySum sel valAt 113187 1024=qv106 := by
  unfold querySum;rw [ql106];decide +kernel
def qp107 : List ℕ := eval% desc sel 114211 1024
theorem ql107 : desc sel 114211 1024=qp107 := by decide +kernel
def qv107 : ℕ := eval% sumValues valAt qp107
theorem qc107 : querySum sel valAt 114211 1024=qv107 := by
  unfold querySum;rw [ql107];decide +kernel
def qp108 : List ℕ := eval% desc sel 115235 1024
theorem ql108 : desc sel 115235 1024=qp108 := by decide +kernel
def qv108 : ℕ := eval% sumValues valAt qp108
theorem qc108 : querySum sel valAt 115235 1024=qv108 := by
  unfold querySum;rw [ql108];decide +kernel
def qp109 : List ℕ := eval% desc sel 116259 1024
theorem ql109 : desc sel 116259 1024=qp109 := by decide +kernel
def qv109 : ℕ := eval% sumValues valAt qp109
theorem qc109 : querySum sel valAt 116259 1024=qv109 := by
  unfold querySum;rw [ql109];decide +kernel
def qp110 : List ℕ := eval% desc sel 117283 1024
theorem ql110 : desc sel 117283 1024=qp110 := by decide +kernel
def qv110 : ℕ := eval% sumValues valAt qp110
theorem qc110 : querySum sel valAt 117283 1024=qv110 := by
  unfold querySum;rw [ql110];decide +kernel
def qp111 : List ℕ := eval% desc sel 118307 1024
theorem ql111 : desc sel 118307 1024=qp111 := by decide +kernel
def qv111 : ℕ := eval% sumValues valAt qp111
theorem qc111 : querySum sel valAt 118307 1024=qv111 := by
  unfold querySum;rw [ql111];decide +kernel
end FiroozCount.R11
