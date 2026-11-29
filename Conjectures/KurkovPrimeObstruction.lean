module

public import Conjectures.KurkovPartitionMatrix
public import Mathlib.Data.Nat.Choose.Lucas
public import Mathlib.Tactic

/-! # Prime-index obstructions to the divisibility prediction in OEIS A381810 -/

@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

/-- Action on the vector supported at coordinate zero. -/
private def powerDelta : ℕ → ℕ → ℕ
  | 0, j => if j=0 then 1 else 0
  | t+1, j => ∑ s ∈ range (j+1), matrix j s * powerDelta t s

private def strictDelta : ℕ → ℕ → ℕ
  | 0, j => if j=0 then 1 else 0
  | t+1, j => ∑ s ∈ range j, matrix j s * strictDelta t s

private lemma delta_expansion (t j : ℕ) :
    powerDelta t j=∑ r ∈ range (t+1), t.choose r * strictDelta r j := by
  induction t generalizing j with
  | zero => simp [powerDelta,strictDelta]
  | succ t ih =>
    rw [powerDelta,sum_range_succ,matrix_diag,one_mul,ih]
    conv_lhs =>
      arg 1; arg 2; ext s
      rw [ih s,Finset.mul_sum]
    rw [sum_comm]
    have h : ∀ r, (∑ s ∈ range j, matrix j s * (t.choose r * strictDelta r s)) =
        t.choose r * strictDelta (r+1) j := by
      intro r
      rw [strictDelta,Finset.mul_sum]
      exact sum_congr rfl fun s _ => by ring
    simp_rw [h]
    have hp : ∀ r, (t+1).choose (r+1)*strictDelta (r+1) j =
        t.choose r*strictDelta (r+1) j+t.choose (r+1)*strictDelta (r+1) j := by
      intro r; rw [Nat.choose_succ_succ,add_mul]
    conv_rhs => rw [sum_range_succ',Nat.choose_zero_right,one_mul]
    simp_rw [hp]
    rw [sum_add_distrib,add_assoc]
    congr 1
    rw [sum_range_succ',sum_range_succ]
    simp


private lemma delta_powers (t j : ℕ) : (powerDelta (t+1) j:ℚ)=powers t j := by
  induction t generalizing j with
  | zero =>
    rw [powerDelta,sum_range_succ']
    simp [powerDelta,powers,matrix_zero]
  | succ t ih =>
    rw [powerDelta,powers,applyRow,Nat.cast_sum]
    apply sum_congr rfl
    intro s _
    rw [Nat.cast_mul,ih]

private lemma delta_zero (r j : ℕ) (hr : j< r) : strictDelta r j=0 := by
  induction r generalizing j with
  | zero => omega
  | succ r ih =>
    exact sum_eq_zero fun s hs => by
      have := mem_range.mp hs
      rw [ih s (by omega),mul_zero]

private lemma delta_top (j : ℕ) : strictDelta (j+1) (j+1)=2^j * strictDelta j j := by
  rw [strictDelta,sum_range_succ,matrix_subdiag]
  have h : ∑ s ∈ range j, matrix (j+1) s * strictDelta j s=0 :=
    sum_eq_zero fun s hs => by rw [delta_zero j s (mem_range.mp hs),mul_zero]
  rw [h,zero_add]

private lemma top_coprime (p j : ℕ) (hp : p.Prime) (hp2 : 2< p) : ¬p ∣ strictDelta j j := by
  induction j with
  | zero => simpa [strictDelta] using hp.not_dvd_one
  | succ j ih =>
    rw [delta_top,hp.dvd_mul]
    exact not_or_intro (fun h => (Nat.le_of_dvd (by decide : 0<2) (hp.dvd_of_dvd_pow h)).not_gt hp2) ih

/-- In row 2^(p−1), column p−1 fails divisibility by p for every odd
prime p. In particular every prime greater than seven supplies an allowed
index p coprime to 105. -/
theorem prime_obstruction (p : ℕ) (hp : p.Prime) (hp2 : 2 < p) :
    ¬ ∃ z : ℤ, array (2^(p-1)) (p-1)=(p:ℚ)*z := by
  let _ : Fact p.Prime := ⟨hp⟩
  have ha : array (2^(p-1)) (p-1)=(powerDelta (2*p) p:ℚ) := by
    rw [array,Nat.log2_eq_log_two,Nat.log_pow (by decide : 1 < 2),
      Nat.factorization_def _ Nat.prime_two,padicValNat.prime_pow,Nat.sub_self,digits,
      show p-1+1=p by omega,←delta_powers,show 2*(p-1)+1+1=2*p by omega]
  have hc (i : ℕ) := Choose.choose_modEq_choose_mod_mul_choose_div_nat (n:=2*p) (k:=i) (p:=p)
  have hv : (powerDelta (2*p) p : ZMod p) = (2:ZMod p)*(strictDelta p p:ℕ) := by
    rw [delta_expansion,Nat.cast_sum]
    let v := fun i => (((2*p).choose i * strictDelta i p : ℕ):ZMod p)
    have hterm : ∀ i ∈ range (2*p+1), i≠p → v i=0 := by
      intro i _ hi
      rcases lt_or_gt_of_ne hi with hl|hl
      · by_cases hz : i=0
        · subst i; simp [v,strictDelta,show p≠0 by omega]
        have hx := hc i
        simp [Nat.mod_eq_of_lt hl,Nat.div_eq_of_lt hl,hp.pos.ne'] at hx
        have hcast := (ZMod.natCast_eq_natCast_iff _ _ _).mpr hx
        have hi0 : (0:ℕ).choose i=0 := Nat.choose_eq_zero_of_lt (Nat.pos_of_ne_zero hz)
        simp only [v,Nat.cast_mul,hcast,hi0,Nat.cast_zero,zero_mul]
      · simp [v,delta_zero i p hl]
    change ∑ i ∈ range (2*p+1), v i=_
    rw [sum_eq_single p (fun i hi hp' => hterm i hi hp') (by simp;omega)]
    have hh := hc p
    have hm : (2*p).choose p ≡ 2 [MOD p] := by simpa [hp.pos,hp.pos.ne'] using hh
    rw [show v p=(((2*p).choose p:ℕ):ZMod p)*(strictDelta p p:ℕ) by simp [v],
      (ZMod.natCast_eq_natCast_iff _ _ _).mpr hm]
    norm_num
  rintro ⟨z,hz⟩
  rw [ha] at hz
  have hzi : (powerDelta (2*p) p:ℤ)=(p:ℤ)*z := by exact_mod_cast hz
  have h : p ∣ powerDelta (2*p) p := Int.natCast_dvd_natCast.mp ⟨z,hzi⟩
  have hz' : (powerDelta (2*p) p:ZMod p)=0 := (ZMod.natCast_eq_zero_iff _ _).mpr h
  rw [hv] at hz'
  rcases mul_eq_zero.mp hz' with h|h
  · have hx : p∣2 := (ZMod.natCast_eq_zero_iff 2 p).mp (by exact_mod_cast h)
    exact (Nat.le_of_dvd (by decide) hx).not_gt hp2
  · exact top_coprime p p hp hp2 ((ZMod.natCast_eq_zero_iff _ _).mp h)

end Conjectures.KurkovPartitions
