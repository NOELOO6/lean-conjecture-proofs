import Conjectures.GreedyReciprocalPrefix
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Rat.Lemmas

namespace Conjectures.GreedyReciprocal

/-- Every odd positive integer through the indicated bound divides the denominator. -/
def OddFactors (n D : ℕ) := ∀ m : ℕ, Odd m → m ≤ n → m ∣ D

/-- Only the power-of-two part of the gap needs to be tested at each step. -/
theorem odd_step (n D : ℕ) (h : OddFactors (2*n+31) D)
    (ht : ∀ k : ℕ, 2^k ∣ gap (2*n+33) D → 2^k ∣ D^2) :
    gap (2*n+33) D ∣ D^2 ∧
    OddFactors (2*n+33) (D + D^2/gap (2*n+33) D) := by
  let c := 2*n+33
  let u := gap c D
  have hc : 0 < c := by dsimp [c]; omega
  have hu : 0 < u := gap_pos _ _ hc
  obtain ⟨k,b,hb,huf⟩ := Nat.exists_eq_two_pow_mul_odd hu.ne'
  have huc : u ≤ c := Nat.sub_le _ _
  have hbpos : 0 < b := by rcases hb with ⟨j,hj⟩; omega
  have hbu : b ≤ u := by rw [huf]; exact Nat.le_mul_of_pos_left b (by positivity)
  have hbD : b ∣ D := by
    by_cases eq : b = c
    · have ueq : u = c := by omega
      have hm := Nat.mod_lt D hc
      change c - D % c = c at ueq
      rw [eq]
      exact Nat.dvd_of_mod_eq_zero (by omega)
    · apply h _ hb
      obtain ⟨j,hj⟩ := hb
      dsimp [c] at eq huc
      omega
  have hpow := ht k (by change 2^k ∣ u; rw [huf]; exact dvd_mul_right _ _)
  have bpow : b ∣ D^2 := hbD.trans (by rw [pow_two]; exact dvd_mul_right _ _)
  have hud : u ∣ D^2 := by
    rw [huf]
    exact (hb.coprime_two_left.pow_left k).mul_dvd_of_dvd_of_dvd hpow bpow
  refine ⟨hud, ?_⟩
  change OddFactors c (D+D^2/u)
  obtain ⟨w,hw⟩ := hbD
  have qid : 2^k*(D^2/u) = w*D := by
    apply Nat.eq_of_mul_eq_mul_left hbpos
    calc
      b*(2^k*(D^2/u)) = u*(D^2/u) := by rw [huf]; ring
      _ = D^2 := Nat.mul_div_cancel' hud
      _ = b*(w*D) := by conv_lhs => rw [pow_two, hw]; rw [hw]; ring
  have cid : c ∣ D+u := by
    rw [← chosen_multiple c D hc]; exact dvd_mul_right _ _
  intro m hm hmc
  apply (hm.coprime_two_right.pow_right k).dvd_of_dvd_mul_left
  rw [Nat.mul_add, qid]
  by_cases eq : m=c
  · rw [eq]
    have eqn : 2^k*D+w*D = w*(D+u) := by rw [huf,hw]; ring
    rw [eqn]; exact dvd_mul_of_dvd_right cid _
  · have hmold : m ∣ D := by
      apply h m hm
      obtain ⟨j,hj⟩ := hm
      dsimp [c] at hmc eq
      omega
    exact dvd_add (dvd_mul_of_dvd_right hmold _) (dvd_mul_of_dvd_right hmold _)

theorem num_gap_of_unit (s : ℚ) (D : ℕ) (hD : 0 < D) (hs : 1-s=1/(D : ℚ)) :
    (s.den : ℤ)-s.num=1 := by
  have hDc : (D : ℚ) ≠ 0 := by positivity
  have heq : s = (((D-1 : ℕ) : ℤ) : ℚ) / ((D : ℤ) : ℚ) := by
    push_cast [Nat.cast_sub (show 1 ≤ D from hD)]
    field_simp at hs ⊢
    linarith
  have hcop : Nat.Coprime (D-1) D := (Nat.coprime_self_sub_left hD).2 (by simp)
  have hcop' : Nat.Coprime ((D-1 : ℕ) : ℤ).natAbs (D : ℤ).natAbs := by simpa using hcop
  have hDZ : (0 : ℤ) < D := by exact_mod_cast hD
  rw [heq, Rat.num_div_eq_of_coprime hDZ hcop', Rat.den_div_eq_of_coprime hDZ hcop']
  simp only [Int.natAbs_natCast]
  omega

#print axioms odd_step
#print axioms num_gap_of_unit

end Conjectures.GreedyReciprocal
