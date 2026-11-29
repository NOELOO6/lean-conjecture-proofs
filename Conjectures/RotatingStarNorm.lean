module

public import Conjectures.RotatingStarGrid
public import Mathlib.NumberTheory.Padics.PadicNorm

/-! # The exact power of two in the denominators of rotating stars -/

@[expose] public section
namespace Conjectures.RotatingStars

theorem fraction_norm (j : ℤ) (m : ℕ) (hm : 0 < m) : padicNorm 2 ((j:ℚ)/m) ≤ m := by
  have h : (m:ℚ)≠0 := by exact_mod_cast hm.ne'
  have nrm : (padicNorm 2 (m:ℚ))⁻¹=(2:ℚ)^(padicValNat 2 m) := by
    rw [padicNorm.eq_zpow_of_nonzero h,← padicValRat_of_nat]
    simp
  rw [padicNorm.div,div_eq_mul_inv,nrm]
  have bound : 2^padicValNat 2 m ≤ m := Nat.le_of_dvd hm pow_padicValNat_dvd
  calc
    _ ≤ 1*(2:ℚ)^padicValNat 2 m := mul_le_mul_of_nonneg_right (padicNorm.of_int j) (by positivity)
    _ ≤ _ := by simpa only [one_mul] using (show (2:ℚ)^padicValNat 2 m ≤ m by exact_mod_cast bound)

theorem grid_level {s : Star} {e : ℕ} (pos : 0 < s.order) (ord : s.order < 2^e)
    (phase : padicNorm 2 s.phase=(2:ℚ)^e) {q : ℚ} (mem : onGrid s q) :
    padicNorm 2 q=(2:ℚ)^e := by
  obtain ⟨j,rfl⟩:=mem
  have lt : padicNorm 2 ((j:ℚ)/s.order) < (2:ℚ)^e :=
    (fraction_norm j _ pos).trans_lt (by exact_mod_cast ord)
  rw [padicNorm.add_eq_max_of_ne (by rw [phase];exact lt.ne'),phase,max_eq_left lt.le]

theorem order_lt_power (t : ℕ) (h : 2 ≤ t) : t+1 < 2^t := by
  obtain ⟨r,rfl⟩:=Nat.exists_eq_add_of_le h
  clear h
  induction r with
  | zero => decide
  | succ r ih => change (2+r)+1+1 < 2^((2+r)+1);rw [pow_succ];omega

theorem neighbor_old (t : ℕ) (ht : 1 ≤ t) :
    let s:=stage (t+1)
    let u:=nextPoint s.current s.older (lastPoint s.current)
    ∃ z∈s.older, onGrid z u := by
  let s:=stage (t+1)
  let l:=lastPoint s.current
  let u:=nextPoint s.current s.older l
  let p:=(stage t).current
  have between := previous_between t ht
  have posp : 0 < p.order := by dsimp [p];rw [order_at];omega
  have pos : (0:ℚ)<s.current.order := by dsimp [s];rw [order_at];positivity
  have less : u < s.current.phase := by
    have le:=next_old_le s.current p s.older l (by exact List.mem_cons_self)
    exact lt_of_le_of_lt (le.trans (next_min _ posp between.1 (on_last _))) between.2
  have gt : l < u := (advance (t+1)).1
  obtain ⟨z,hz,e⟩:=next_mem s.current s.older l
  rcases List.mem_cons.mp hz with eq|mem
  · subst z
    have hit : onGrid s.current u := by change onGrid _ (nextPoint _ _ _);rw [e];exact next_on _ _
    obtain ⟨j,hj⟩:=hit
    have a : -1 < (j:ℚ) := by
      unfold l lastPoint at gt
      rw [hj] at gt
      have frac : (-1:ℚ)/s.current.order < j/s.current.order := by rw [neg_div];linarith
      exact (div_lt_div_iff_of_pos_right pos).mp frac
    have b : (j:ℚ)<0 := by
      rw [hj] at less
      have frac : (j:ℚ)/s.current.order < 0 := by linarith
      exact (div_neg_iff.mp frac).resolve_left (by intro h;linarith [h.2]) |>.1
    exfalso
    have aa : (-1:ℤ)<j := by exact_mod_cast a
    have bb : j<0 := by exact_mod_cast b
    omega
  · refine ⟨z,mem,?_⟩
    change onGrid z (nextPoint _ _ _)
    rw [e];exact next_on _ _

end Conjectures.RotatingStars
