import SharedLower5StepDone
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SharedLower5
theorem root_of_entries (gap : GapSound gate)
    (leaf : ∀ j<33,(terms j).val=phi (terms j).x (terms j).p.factorial)
    (loss : ∀ j<30,(deletions j).Valid) : phi 99999 (181:ℕ).factorial=10163 := by
  have h:=linked_loss_sound gap leaf loss allStep 61 (by decide)
  have coords : (rows 61).x=99999 ∧ (rows 61).p=181 ∧ (rows 61).val=10163 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h;exact h.symm
end FiroozCount.SharedLower5
