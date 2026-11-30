module
public import Mathlib.Tactic
public import Mathlib.Data.Nat.Prime.Basic

@[expose] public section
namespace NormalizedWalk

/-- The odd cofactor of x+1 in x^(2j+1)+1, written without subtraction of powers. -/
def cofactor (x : ℕ) : ℕ → ℕ
  | 0 => 1
  | j+1 => x^(2*j+1)*(x-1) + cofactor x j

theorem cofactor_mul {x : ℕ} (hx : 1 ≤ x) (j : ℕ) :
    (x+1)*cofactor x j = x^(2*j+1)+1 := by
  induction j with
  | zero => simp [cofactor]
  | succ j ih =>
    rw [cofactor, Nat.mul_add, ih]
    have hp : 2*(j+1)+1 = (2*j+1)+2 := by omega
    rw [hp, pow_add]
    obtain ⟨w,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : x ≠ 0)
    simp only [Nat.succ_sub_one, Nat.succ_eq_add_one]
    ring

theorem cofactor_odd {x : ℕ} (hx : Odd x) (j : ℕ) : Odd (cofactor x j) := by
  induction j with
  | zero => exact odd_one
  | succ j ih =>
    rw [cofactor]
    obtain ⟨w,hw⟩ := hx
    obtain ⟨v,hv⟩ := ih
    refine ⟨x^(2*j+1)*w+v, ?_⟩
    have hs : x-1 = 2*w := by omega
    rw [hs,hv]
    ring

theorem cofactor_large {x : ℕ} (hx : 3 ≤ x) (j : ℕ) :
    2^(2*(j+1))+1 < cofactor x (j+1) := by
  rw [cofactor]
  have cp : 0 < cofactor x j := by
    induction j with
    | zero => simp [cofactor]
    | succ j ih => simpa only [cofactor] using Nat.add_pos_right (x^(2*j+1)*(x-1)) ih
  have ep : 2^(2*j+1) < x^(2*j+1) := by
    exact Nat.pow_lt_pow_left (by omega) (by omega)
  have lower := Nat.mul_le_mul_left (x^(2*j+1)) (by omega : 2 ≤ x-1)
  rw [show 2*(j+1) = (2*j+1)+1 by omega, pow_succ]
  omega

/-- No odd prime power with exponent at least two can have the one-block
binary form forced by equality in the normalized prime walk. -/
theorem no_odd_power {x e t : ℕ} (hx : 3 ≤ x) (ho : Odd x) (he : 2 ≤ e) :
    x^e+1 ≠ (2^(e-1)+1)*2^t := by
  intro h
  rcases Nat.even_or_odd e with even | odd
  · obtain ⟨j,hj⟩ := even
    have xe : x^e % 4 = 1 := by
      have xs : x^2 % 4 = 1 := by
        obtain ⟨u,hu⟩ := ho
        obtain ⟨d,hd⟩ : ∃ d, x^2 = 4*d + 1 := by
          refine ⟨u*u+u, ?_⟩
          rw [hu]; ring
        omega
      rw [show e=2*j by omega, pow_mul, Nat.pow_mod, xs]; simp
    have tox : 2 ∣ x^e+1 := by omega
    have factorodd : Odd (2^(e-1)+1) := by
      have hv : 2 ∣ (2:ℕ)^(e-1) := dvd_pow_self _ (by omega)
      rcases hv with ⟨v,hv⟩
      exact ⟨v,by omega⟩
    have ht : t=1 := by
      by_cases ht0 : t=0
      · rw [ht0,pow_zero,mul_one] at h
        obtain ⟨v,hv⟩ := factorodd
        omega
      · by_contra hne
        have dvd4 : 4 ∣ 2^t := by
          exact pow_dvd_pow 2 (by omega : 2 ≤ t)
        have hd4 : 4 ∣ x^e+1 := h ▸ dvd_mul_of_dvd_right dvd4 _
        omega
    have eq : 2^(e-1)*2 = 2^e := by rw [← pow_succ,Nat.sub_add_cancel (by omega : 1≤e)]
    rw [ht,pow_one,Nat.add_mul,eq] at h
    have gap : 2^e+1 < x^e := by
      obtain ⟨s,hs⟩ : ∃ s, e=s+1 := ⟨e-1, by omega⟩
      have hp : 2^s < x^s := Nat.pow_lt_pow_left (by omega) (by omega)
      have hm := Nat.mul_le_mul_left (x^s) hx
      rw [hs,pow_succ,pow_succ]
      omega
    omega
  · obtain ⟨j,hj⟩ := odd
    have hjpos : 1 ≤ j := by omega
    obtain ⟨u,hu⟩ : ∃ u, j = u+1 := ⟨j-1,by omega⟩
    subst j
    let d := cofactor x (u+1)
    have hd : d ∣ x^e+1 := by
      rw [hj, ← cofactor_mul (by omega : 1 ≤ x)]
      exact dvd_mul_left _ _
    have hc : Nat.Coprime d 2 := (Nat.coprime_two_right).mpr (cofactor_odd ho _)
    rw [h] at hd
    have hh := (hc.pow_right t).dvd_of_dvd_mul_right hd
    have hup := Nat.le_of_dvd (by positivity : 0 < 2^(e-1)+1) hh
    have hl := cofactor_large hx u
    dsimp [d] at hup
    rw [show e-1=2*(u+1) by omega] at hup
    omega

end NormalizedWalk
