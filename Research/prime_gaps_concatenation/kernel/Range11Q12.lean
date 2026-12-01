import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp96 : List ℕ := eval% desc sel 102947 1024
theorem ql96 : desc sel 102947 1024=qp96 := by decide +kernel
def qv96 : ℕ := eval% sumValues valAt qp96
theorem qc96 : querySum sel valAt 102947 1024=qv96 := by
  unfold querySum;rw [ql96];decide +kernel
def qp97 : List ℕ := eval% desc sel 103971 1024
theorem ql97 : desc sel 103971 1024=qp97 := by decide +kernel
def qv97 : ℕ := eval% sumValues valAt qp97
theorem qc97 : querySum sel valAt 103971 1024=qv97 := by
  unfold querySum;rw [ql97];decide +kernel
def qp98 : List ℕ := eval% desc sel 104995 1024
theorem ql98 : desc sel 104995 1024=qp98 := by decide +kernel
def qv98 : ℕ := eval% sumValues valAt qp98
theorem qc98 : querySum sel valAt 104995 1024=qv98 := by
  unfold querySum;rw [ql98];decide +kernel
def qp99 : List ℕ := eval% desc sel 106019 1024
theorem ql99 : desc sel 106019 1024=qp99 := by decide +kernel
def qv99 : ℕ := eval% sumValues valAt qp99
theorem qc99 : querySum sel valAt 106019 1024=qv99 := by
  unfold querySum;rw [ql99];decide +kernel
def qp100 : List ℕ := eval% desc sel 107043 1024
theorem ql100 : desc sel 107043 1024=qp100 := by decide +kernel
def qv100 : ℕ := eval% sumValues valAt qp100
theorem qc100 : querySum sel valAt 107043 1024=qv100 := by
  unfold querySum;rw [ql100];decide +kernel
def qp101 : List ℕ := eval% desc sel 108067 1024
theorem ql101 : desc sel 108067 1024=qp101 := by decide +kernel
def qv101 : ℕ := eval% sumValues valAt qp101
theorem qc101 : querySum sel valAt 108067 1024=qv101 := by
  unfold querySum;rw [ql101];decide +kernel
def qp102 : List ℕ := eval% desc sel 109091 1024
theorem ql102 : desc sel 109091 1024=qp102 := by decide +kernel
def qv102 : ℕ := eval% sumValues valAt qp102
theorem qc102 : querySum sel valAt 109091 1024=qv102 := by
  unfold querySum;rw [ql102];decide +kernel
def qp103 : List ℕ := eval% desc sel 110115 1024
theorem ql103 : desc sel 110115 1024=qp103 := by decide +kernel
def qv103 : ℕ := eval% sumValues valAt qp103
theorem qc103 : querySum sel valAt 110115 1024=qv103 := by
  unfold querySum;rw [ql103];decide +kernel
end FiroozCount.R11
