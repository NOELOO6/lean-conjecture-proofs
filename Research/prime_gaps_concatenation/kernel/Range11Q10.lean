import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp80 : List ℕ := eval% desc sel 86563 1024
theorem ql80 : desc sel 86563 1024=qp80 := by decide +kernel
def qv80 : ℕ := eval% sumValues valAt qp80
theorem qc80 : querySum sel valAt 86563 1024=qv80 := by
  unfold querySum;rw [ql80];decide +kernel
def qp81 : List ℕ := eval% desc sel 87587 1024
theorem ql81 : desc sel 87587 1024=qp81 := by decide +kernel
def qv81 : ℕ := eval% sumValues valAt qp81
theorem qc81 : querySum sel valAt 87587 1024=qv81 := by
  unfold querySum;rw [ql81];decide +kernel
def qp82 : List ℕ := eval% desc sel 88611 1024
theorem ql82 : desc sel 88611 1024=qp82 := by decide +kernel
def qv82 : ℕ := eval% sumValues valAt qp82
theorem qc82 : querySum sel valAt 88611 1024=qv82 := by
  unfold querySum;rw [ql82];decide +kernel
def qp83 : List ℕ := eval% desc sel 89635 1024
theorem ql83 : desc sel 89635 1024=qp83 := by decide +kernel
def qv83 : ℕ := eval% sumValues valAt qp83
theorem qc83 : querySum sel valAt 89635 1024=qv83 := by
  unfold querySum;rw [ql83];decide +kernel
def qp84 : List ℕ := eval% desc sel 90659 1024
theorem ql84 : desc sel 90659 1024=qp84 := by decide +kernel
def qv84 : ℕ := eval% sumValues valAt qp84
theorem qc84 : querySum sel valAt 90659 1024=qv84 := by
  unfold querySum;rw [ql84];decide +kernel
def qp85 : List ℕ := eval% desc sel 91683 1024
theorem ql85 : desc sel 91683 1024=qp85 := by decide +kernel
def qv85 : ℕ := eval% sumValues valAt qp85
theorem qc85 : querySum sel valAt 91683 1024=qv85 := by
  unfold querySum;rw [ql85];decide +kernel
def qp86 : List ℕ := eval% desc sel 92707 1024
theorem ql86 : desc sel 92707 1024=qp86 := by decide +kernel
def qv86 : ℕ := eval% sumValues valAt qp86
theorem qc86 : querySum sel valAt 92707 1024=qv86 := by
  unfold querySum;rw [ql86];decide +kernel
def qp87 : List ℕ := eval% desc sel 93731 1024
theorem ql87 : desc sel 93731 1024=qp87 := by decide +kernel
def qv87 : ℕ := eval% sumValues valAt qp87
theorem qc87 : querySum sel valAt 93731 1024=qv87 := by
  unfold querySum;rw [ql87];decide +kernel
end FiroozCount.R11
