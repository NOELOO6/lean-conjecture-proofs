import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp176 : List ℕ := eval% desc sel 184867 1024
theorem ql176 : desc sel 184867 1024=qp176 := by decide +kernel
def qv176 : ℕ := eval% sumValues valAt qp176
theorem qc176 : querySum sel valAt 184867 1024=qv176 := by
  unfold querySum;rw [ql176];decide +kernel
def qp177 : List ℕ := eval% desc sel 185891 1024
theorem ql177 : desc sel 185891 1024=qp177 := by decide +kernel
def qv177 : ℕ := eval% sumValues valAt qp177
theorem qc177 : querySum sel valAt 185891 1024=qv177 := by
  unfold querySum;rw [ql177];decide +kernel
def qp178 : List ℕ := eval% desc sel 186915 1024
theorem ql178 : desc sel 186915 1024=qp178 := by decide +kernel
def qv178 : ℕ := eval% sumValues valAt qp178
theorem qc178 : querySum sel valAt 186915 1024=qv178 := by
  unfold querySum;rw [ql178];decide +kernel
def qp179 : List ℕ := eval% desc sel 187939 1024
theorem ql179 : desc sel 187939 1024=qp179 := by decide +kernel
def qv179 : ℕ := eval% sumValues valAt qp179
theorem qc179 : querySum sel valAt 187939 1024=qv179 := by
  unfold querySum;rw [ql179];decide +kernel
def qp180 : List ℕ := eval% desc sel 188963 1024
theorem ql180 : desc sel 188963 1024=qp180 := by decide +kernel
def qv180 : ℕ := eval% sumValues valAt qp180
theorem qc180 : querySum sel valAt 188963 1024=qv180 := by
  unfold querySum;rw [ql180];decide +kernel
def qp181 : List ℕ := eval% desc sel 189987 1024
theorem ql181 : desc sel 189987 1024=qp181 := by decide +kernel
def qv181 : ℕ := eval% sumValues valAt qp181
theorem qc181 : querySum sel valAt 189987 1024=qv181 := by
  unfold querySum;rw [ql181];decide +kernel
def qp182 : List ℕ := eval% desc sel 191011 1024
theorem ql182 : desc sel 191011 1024=qp182 := by decide +kernel
def qv182 : ℕ := eval% sumValues valAt qp182
theorem qc182 : querySum sel valAt 191011 1024=qv182 := by
  unfold querySum;rw [ql182];decide +kernel
def qp183 : List ℕ := eval% desc sel 192035 1024
theorem ql183 : desc sel 192035 1024=qp183 := by decide +kernel
def qv183 : ℕ := eval% sumValues valAt qp183
theorem qc183 : querySum sel valAt 192035 1024=qv183 := by
  unfold querySum;rw [ql183];decide +kernel
end FiroozCount.R11
