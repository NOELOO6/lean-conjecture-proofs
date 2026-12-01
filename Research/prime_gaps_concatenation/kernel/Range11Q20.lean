import Range11Table
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def qp160 : List ℕ := eval% desc sel 168483 1024
theorem ql160 : desc sel 168483 1024=qp160 := by decide +kernel
def qv160 : ℕ := eval% sumValues valAt qp160
theorem qc160 : querySum sel valAt 168483 1024=qv160 := by
  unfold querySum;rw [ql160];decide +kernel
def qp161 : List ℕ := eval% desc sel 169507 1024
theorem ql161 : desc sel 169507 1024=qp161 := by decide +kernel
def qv161 : ℕ := eval% sumValues valAt qp161
theorem qc161 : querySum sel valAt 169507 1024=qv161 := by
  unfold querySum;rw [ql161];decide +kernel
def qp162 : List ℕ := eval% desc sel 170531 1024
theorem ql162 : desc sel 170531 1024=qp162 := by decide +kernel
def qv162 : ℕ := eval% sumValues valAt qp162
theorem qc162 : querySum sel valAt 170531 1024=qv162 := by
  unfold querySum;rw [ql162];decide +kernel
def qp163 : List ℕ := eval% desc sel 171555 1024
theorem ql163 : desc sel 171555 1024=qp163 := by decide +kernel
def qv163 : ℕ := eval% sumValues valAt qp163
theorem qc163 : querySum sel valAt 171555 1024=qv163 := by
  unfold querySum;rw [ql163];decide +kernel
def qp164 : List ℕ := eval% desc sel 172579 1024
theorem ql164 : desc sel 172579 1024=qp164 := by decide +kernel
def qv164 : ℕ := eval% sumValues valAt qp164
theorem qc164 : querySum sel valAt 172579 1024=qv164 := by
  unfold querySum;rw [ql164];decide +kernel
def qp165 : List ℕ := eval% desc sel 173603 1024
theorem ql165 : desc sel 173603 1024=qp165 := by decide +kernel
def qv165 : ℕ := eval% sumValues valAt qp165
theorem qc165 : querySum sel valAt 173603 1024=qv165 := by
  unfold querySum;rw [ql165];decide +kernel
def qp166 : List ℕ := eval% desc sel 174627 1024
theorem ql166 : desc sel 174627 1024=qp166 := by decide +kernel
def qv166 : ℕ := eval% sumValues valAt qp166
theorem qc166 : querySum sel valAt 174627 1024=qv166 := by
  unfold querySum;rw [ql166];decide +kernel
def qp167 : List ℕ := eval% desc sel 175651 1024
theorem ql167 : desc sel 175651 1024=qp167 := by decide +kernel
def qv167 : ℕ := eval% sumValues valAt qp167
theorem qc167 : querySum sel valAt 175651 1024=qv167 := by
  unfold querySum;rw [ql167];decide +kernel
end FiroozCount.R11
