import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

namespace HankelPrime
open Finset

/-- A matrix with an isolated row and column modulo p supplies two factors of p
when their common entry vanishes modulo p². -/
theorem square_dvd_det {I : Type*} [Fintype I] [DecidableEq I]
    (A : Matrix I I ℤ) (e : I) (p : ℤ)
    (hr : ∀ j, p ∣ A e j) (hc : ∀ i, p ∣ A i e) (he : p^2 ∣ A e e) :
    p^2 ∣ A.det := by
  classical
  rw [Matrix.det_apply]
  apply dvd_sum
  intro σ _
  simp only [Units.smul_def, zsmul_eq_mul]
  apply dvd_mul_of_dvd_right
  let f (i : I) := A (σ i) i
  change p^2 ∣ ∏ i, f i
  rw [←prod_erase_mul univ f (mem_univ e)]
  by_cases fix : σ e=e
  · apply dvd_mul_of_dvd_right
    simpa [f,fix] using he
  · have mem : σ.symm e ∈ univ.erase e := by
      apply mem_erase.mpr
      refine ⟨?_,mem_univ _⟩
      intro h
      exact fix ((congrArg σ h).symm.trans (σ.apply_symm_apply e))
    have hd : p ∣ f (σ.symm e) := by simpa [f] using hr (σ.symm e)
    rw [pow_two]
    exact mul_dvd_mul (hd.trans (dvd_prod_of_mem f mem)) (hc (σ e))

/-- Constant antidiagonal with zeros beyond it. This works over a commutative
ring, in particular over the integers modulo p². -/
theorem anti_det {R : Type*} [CommRing R] (n : ℕ) (A : Matrix (Fin n) (Fin n) R) (c : R)
    (hz : ∀ i j : Fin n, n≤i.val+j.val → A i j=0)
    (hc : ∀ i j : Fin n, i.val+j.val+1=n → A i j=c) :
    A.det=(-1)^(n.choose 2)*c^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Matrix.det_succ_row A (Fin.last n),sum_eq_single (0 : Fin (n+1))]
    · simp only [Fin.val_last,Fin.val_zero,add_zero,Fin.succAbove_last,Fin.succAbove_zero]
      rw [hc _ _ (by simp)]
      let B := A.submatrix Fin.castSucc Fin.succ
      have z (i j : Fin n) (h : n≤i.val+j.val) : B i j=0 := by
        apply hz; simp; omega
      have v (i j : Fin n) (h : i.val+j.val+1=n) : B i j=c := by
        apply hc; simp; omega
      rw [ih B z v, Nat.choose_succ_succ n 1, Nat.choose_one_right,pow_add,pow_succ c]
      ring
    · intro j _ hj
      have pos : 0<j.val := Nat.pos_of_ne_zero (fun h => hj (Fin.ext h))
      rw [hz _ j (by simp; omega)]; simp
    · simp

/-- Coefficients of the Rogers series after translation of the Domb moments by 4. -/
def rogersTerm (n k : ℕ) : ℕ :=
  if 2*k≤n ∧ n≤3*k then
    (2*k).choose k ^ 2 * (3*k).choose k * k.choose (n-2*k) * 4^(n-2*k)
  else 0

def centeredDomb (n : ℕ) : ℕ := ∑ k ∈ range (n/2+1), rogersTerm n k

theorem inert_row {p : ℕ} (hp : p.Prime) (hi : p%3=2) (n : ℕ)
    (low : p-1≤n) (high : n≤2*p-2) : p ∣ centeredDomb n := by
  apply dvd_sum
  intro k hk
  simp only [mem_range] at hk
  unfold rogersTerm
  split_ifs with h
  · have kp : k<p := by omega
    have triple : p≤3*k := by omega
    by_cases carry : p≤2*k
    · have d := hp.dvd_choose (a:=k) (b:=2*k) kp (by omega) carry
      exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_pow d (by decide)) _) _) _
    · have d := hp.dvd_choose (a:=k) (b:=3*k) kp (by omega) triple
      exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right d _) _) _
  · exact dvd_zero _

theorem inert_corner {p : ℕ} (hp : p.Prime) (large : 5≤p) :
    p^2 ∣ centeredDomb (2*p-2) := by
  apply dvd_sum
  intro k hk
  simp only [mem_range] at hk
  unfold rogersTerm
  split_ifs with h
  · have d := hp.dvd_choose (a:=k) (b:=2*k) (by omega) (by omega) (by omega)
    exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (pow_dvd_pow_of_dvd d 2) _) _) _
  · exact dvd_zero _

def hankel (v : ℕ → ℤ) (n : ℕ) : Matrix (Fin n) (Fin n) ℤ := fun i j => v (i.val+j.val)

theorem centered_inert {p : ℕ} (hp : p.Prime) (hi : p%3=2) (large : 5≤p) :
    (p:ℤ)^2 ∣ (hankel (fun n => (centeredDomb n : ℤ)) p).det := by
  let e : Fin p := ⟨p-1,by omega⟩
  apply square_dvd_det _ e
  · intro j
    change (p:ℤ) ∣ (centeredDomb (p-1+j.val) : ℤ)
    exact_mod_cast inert_row hp hi _ (by omega) (by have := j.isLt; omega)
  · intro i
    change (p:ℤ) ∣ (centeredDomb (i.val+(p-1)) : ℤ)
    exact_mod_cast inert_row hp hi _ (by omega) (by have := i.isLt; omega)
  · change (p:ℤ)^2 ∣ (centeredDomb (p-1+(p-1)) : ℤ)
    rw [show p-1+(p-1)=2*p-2 by omega]
    exact_mod_cast inert_corner hp large

#print axioms centered_inert
#print axioms anti_det
end HankelPrime
