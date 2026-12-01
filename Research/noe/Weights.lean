import Mathlib.Data.Rat.BigOperators
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Tactic.Linarith

namespace NoeDyadic

structure Term where
  scale : ℕ
  index : ℤ
  exponent : ℕ
  deriving DecidableEq, Repr

def Term.weight (w : Term) : ℤ := w.scale * w.index
def Term.score (w : Term) : ℤ := -w.index * ((w.exponent:ℤ) + if 0 < w.index then 1 else 0)
abbrev Gate := ℕ × ℕ

def kernel (ws : List Term) (r : ℕ) : ℤ :=
  (ws.map fun w => w.weight * ((r/w.scale : ℕ):ℤ)).sum

def budget (gs : List Gate) (r : ℕ) : ℤ :=
  (gs.map fun g => if g.1 ≤ r then (g.2:ℤ) else 0).sum

def wanted (u : ℤ) (r : ℕ) : ℤ := if r=1 then u else 0

def raw (ws : List Term) (gs : List Gate) (u : ℤ) (r : ℕ) : Bool :=
  decide (kernel ws r ≤ wanted u r + budget gs r)

def rows (f : ℕ → Bool) (start : ℕ) : ℕ → Bool
  | 0 => true
  | k+1 => rows f start k && f (start+k)

theorem rows_sound {f : ℕ → Bool} {start k : ℕ} (h : rows f start k) {j : ℕ}
    (hl : start ≤ j) (hu : j < start+k) : f j := by
  induction k with
  | zero => omega
  | succ k ih =>
    obtain ⟨prior,last⟩ := Bool.and_eq_true_iff.mp h
    by_cases hj : j = start+k
    · simpa only [hj] using last
    · exact ih prior (by omega)

def kernelCap (ws : List Term) : ℤ :=
  (ws.map fun w => max (-w.index) 0 * ((w.scale-1 : ℕ):ℤ)).sum

theorem far_row (w : Term) (r : ℕ) (h : 0 < w.scale) :
    w.weight * ((r/w.scale : ℕ):ℤ) ≤ w.index*(r:ℤ) + max (-w.index) 0 * ((w.scale-1 : ℕ):ℤ) := by
  have he := Nat.mod_add_div r w.scale
  have hmod := Nat.mod_lt r h
  have h1 : ((r%w.scale:ℕ):ℤ) + (w.scale:ℤ)*((r/w.scale:ℕ):ℤ) = r := by exact_mod_cast he
  have h2 : ((r%w.scale:ℕ):ℤ) ≤ ((w.scale-1:ℕ):ℤ) := by exact_mod_cast (show r%w.scale ≤ w.scale-1 by omega)
  have hc : 0 ≤ ((r%w.scale:ℕ):ℤ) := by positivity
  change (w.scale:ℤ)*w.index*((r/w.scale:ℕ):ℤ) ≤ _
  have hh := congrArg (fun z : ℤ => w.index*z) h1
  by_cases hn : 0 ≤ w.index
  · rw [max_eq_right (by omega : -w.index ≤ 0)]
    nlinarith only [hh,mul_nonneg hn hc]
  · rw [max_eq_left (by omega : 0 ≤ -w.index)]
    nlinarith only [hh,mul_nonneg (by omega : 0 ≤ -w.index) (sub_nonneg.mpr h2)]

theorem far_kernel (ws : List Term) (r : ℕ) (h : ∀ w ∈ ws, 0 < w.scale) :
    kernel ws r ≤ (ws.map Term.index).sum * (r:ℤ) + kernelCap ws := by
  induction ws with
  | nil => simp [kernel,kernelCap]
  | cons w t ih =>
    have hw := far_row w r (h w (by simp))
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp only [kernel,kernelCap,List.map_cons,List.sum_cons,add_mul] at *
    linarith

theorem full_budget (gs : List Gate) {D r : ℕ} (h : ∀ g ∈ gs, g.1 ≤ D) (hr : D ≤ r) :
    budget gs r = ((gs.map Prod.snd).sum : ℕ) := by
  induction gs with
  | nil => simp [budget]
  | cons g t ih =>
    have hg := (h g (by simp)).trans hr
    have hh := ih (fun v hv => h v (by simp [hv]))
    simp only [budget,List.map_cons,List.sum_cons,if_pos hg,Nat.cast_add] at *
    rw [hh]
end NoeDyadic
