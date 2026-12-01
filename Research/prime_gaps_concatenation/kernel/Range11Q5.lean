import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp40 : List ℕ := eval% desc sel 45603 1024
theorem ql40 : desc sel 45603 1024=qp40 := by decide +kernel
def qv40 : ℕ := eval% sumValues valAt qp40
theorem qc40 : querySum sel valAt 45603 1024=qv40 := by
  unfold querySum;rw [ql40];decide +kernel
def qp41 : List ℕ := eval% desc sel 46627 1024
theorem ql41 : desc sel 46627 1024=qp41 := by decide +kernel
def qv41 : ℕ := eval% sumValues valAt qp41
theorem qc41 : querySum sel valAt 46627 1024=qv41 := by
  unfold querySum;rw [ql41];decide +kernel
def qp42 : List ℕ := eval% desc sel 47651 1024
theorem ql42 : desc sel 47651 1024=qp42 := by decide +kernel
def qv42 : ℕ := eval% sumValues valAt qp42
theorem qc42 : querySum sel valAt 47651 1024=qv42 := by
  unfold querySum;rw [ql42];decide +kernel
def qp43 : List ℕ := eval% desc sel 48675 1024
theorem ql43 : desc sel 48675 1024=qp43 := by decide +kernel
def qv43 : ℕ := eval% sumValues valAt qp43
theorem qc43 : querySum sel valAt 48675 1024=qv43 := by
  unfold querySum;rw [ql43];decide +kernel
def qp44 : List ℕ := eval% desc sel 49699 1024
theorem ql44 : desc sel 49699 1024=qp44 := by decide +kernel
def qv44 : ℕ := eval% sumValues valAt qp44
theorem qc44 : querySum sel valAt 49699 1024=qv44 := by
  unfold querySum;rw [ql44];decide +kernel
def qp45 : List ℕ := eval% desc sel 50723 1024
theorem ql45 : desc sel 50723 1024=qp45 := by decide +kernel
def qv45 : ℕ := eval% sumValues valAt qp45
theorem qc45 : querySum sel valAt 50723 1024=qv45 := by
  unfold querySum;rw [ql45];decide +kernel
def qp46 : List ℕ := eval% desc sel 51747 1024
theorem ql46 : desc sel 51747 1024=qp46 := by decide +kernel
def qv46 : ℕ := eval% sumValues valAt qp46
theorem qc46 : querySum sel valAt 51747 1024=qv46 := by
  unfold querySum;rw [ql46];decide +kernel
def qp47 : List ℕ := eval% desc sel 52771 1024
theorem ql47 : desc sel 52771 1024=qp47 := by decide +kernel
def qv47 : ℕ := eval% sumValues valAt qp47
theorem qc47 : querySum sel valAt 52771 1024=qv47 := by
  unfold querySum;rw [ql47];decide +kernel
end FiroozCount.R11
