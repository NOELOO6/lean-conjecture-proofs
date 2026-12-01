import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp168 : List ℕ := eval% desc sel 176675 1024
theorem ql168 : desc sel 176675 1024=qp168 := by decide +kernel
def qv168 : ℕ := eval% sumValues valAt qp168
theorem qc168 : querySum sel valAt 176675 1024=qv168 := by
  unfold querySum;rw [ql168];decide +kernel
def qp169 : List ℕ := eval% desc sel 177699 1024
theorem ql169 : desc sel 177699 1024=qp169 := by decide +kernel
def qv169 : ℕ := eval% sumValues valAt qp169
theorem qc169 : querySum sel valAt 177699 1024=qv169 := by
  unfold querySum;rw [ql169];decide +kernel
def qp170 : List ℕ := eval% desc sel 178723 1024
theorem ql170 : desc sel 178723 1024=qp170 := by decide +kernel
def qv170 : ℕ := eval% sumValues valAt qp170
theorem qc170 : querySum sel valAt 178723 1024=qv170 := by
  unfold querySum;rw [ql170];decide +kernel
def qp171 : List ℕ := eval% desc sel 179747 1024
theorem ql171 : desc sel 179747 1024=qp171 := by decide +kernel
def qv171 : ℕ := eval% sumValues valAt qp171
theorem qc171 : querySum sel valAt 179747 1024=qv171 := by
  unfold querySum;rw [ql171];decide +kernel
def qp172 : List ℕ := eval% desc sel 180771 1024
theorem ql172 : desc sel 180771 1024=qp172 := by decide +kernel
def qv172 : ℕ := eval% sumValues valAt qp172
theorem qc172 : querySum sel valAt 180771 1024=qv172 := by
  unfold querySum;rw [ql172];decide +kernel
def qp173 : List ℕ := eval% desc sel 181795 1024
theorem ql173 : desc sel 181795 1024=qp173 := by decide +kernel
def qv173 : ℕ := eval% sumValues valAt qp173
theorem qc173 : querySum sel valAt 181795 1024=qv173 := by
  unfold querySum;rw [ql173];decide +kernel
def qp174 : List ℕ := eval% desc sel 182819 1024
theorem ql174 : desc sel 182819 1024=qp174 := by decide +kernel
def qv174 : ℕ := eval% sumValues valAt qp174
theorem qc174 : querySum sel valAt 182819 1024=qv174 := by
  unfold querySum;rw [ql174];decide +kernel
def qp175 : List ℕ := eval% desc sel 183843 1024
theorem ql175 : desc sel 183843 1024=qp175 := by decide +kernel
def qv175 : ℕ := eval% sumValues valAt qp175
theorem qc175 : querySum sel valAt 183843 1024=qv175 := by
  unfold querySum;rw [ql175];decide +kernel
end FiroozCount.R11
