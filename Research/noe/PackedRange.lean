import PackedKernel
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Order.BigOperators.Group.List

namespace NoeDyadic.Packing
private abbrev radix : ℤ := 1125899906842624

def weightSize (ws : List Term) : ℤ := (ws.map fun w => |w.weight|).sum
def gateSize (gs : List Gate) : ℤ := (gs.map fun g => (g.2:ℤ)).sum

theorem kernel_bound (ws : List Term) (r : ℕ) : |kernel ws r| ≤ weightSize ws*r := by
  induction ws with
  | nil => simp [kernel,weightSize]
  | cons w t ih =>
    have h : ((r/w.scale : ℕ):ℤ) ≤ r := by exact_mod_cast Nat.div_le_self r w.scale
    have nonneg : 0 ≤ ((r/w.scale:ℕ):ℤ) := by positivity
    simp only [kernel,weightSize,List.map_cons,List.sum_cons,add_mul] at *
    calc
      _ ≤ |w.weight * ((r/w.scale:ℕ):ℤ)| + _ := abs_add_le .. 
      _ ≤ _ := by rw [abs_mul,abs_of_nonneg nonneg]; exact add_le_add (mul_le_mul_of_nonneg_left h (abs_nonneg _)) ih

theorem gate_bound (gs : List Gate) (r : ℕ) : |budget gs r| ≤ gateSize gs := by
  induction gs with
  | nil => simp [budget,gateSize]
  | cons g t ih =>
    simp only [budget,gateSize,List.map_cons,List.sum_cons] at *
    apply (abs_add_le ..).trans
    apply add_le_add _ ih
    split <;> simp

theorem slack_bound (ws : List Term) (gs : List Gate) (u : ℤ) (r cap : ℕ) (hc : r≤cap) :
    |slack ws gs u r| ≤ |u|+gateSize gs+weightSize ws*cap := by
  have wu : |wanted u r| ≤ |u| := by unfold wanted; split <;> simp
  have h := (abs_add_le (wanted u r) (budget gs r)).trans (add_le_add wu (gate_bound gs r))
  have nw : 0 ≤ weightSize ws := by
    unfold weightSize; apply List.sum_nonneg; intro z hz
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp hz; exact abs_nonneg _
  have hc' : (r:ℤ) ≤ cap := by exact_mod_cast hc
  have bound := (kernel_bound ws r).trans (mul_le_mul_of_nonneg_left hc' nw)
  unfold slack
  rw [sub_eq_add_neg]
  simpa only [abs_neg] using (abs_add_le (wanted u r + budget gs r) (-kernel ws r)).trans (by simpa using add_le_add h bound)

theorem packed_range {ws : List Term} {gs : List Gate} {u : ℤ} {cap a len r : ℕ}
    (scales : ∀ w ∈ ws, 0<w.scale)
    (bound : |u|+gateSize gs+weightSize ws*cap < radix/2)
    (up : a+len ≤ cap) (ok : fits (packedSlack ws gs u a len) len)
    (lo : a≤r) (hi : r<a+len) : kernel ws r ≤ wanted u r + budget gs r := by
  rw [slack_eq _ _ _ _ _ scales] at ok
  have b (j : ℕ) (hj : j<len) : -radix/2 < slack ws gs u (a+j) ∧ slack ws gs u (a+j)<radix/2 := by
    have z := (slack_bound ws gs u (a+j) cap (by omega)).trans_lt bound
    have h := abs_lt.mp z
    constructor
    · exact h.1
    · exact h.2
  have s := fits_sound (slack ws gs u) a len b ok (r-a) (by omega)
  rw [show a+(r-a)=r by omega] at s
  change 0 ≤ wanted u r + budget gs r - kernel ws r at s
  omega

end NoeDyadic.Packing
