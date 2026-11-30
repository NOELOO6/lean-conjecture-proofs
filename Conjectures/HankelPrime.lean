import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Algebra.Polynomial.Degree.Support
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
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
    (hz : ∀ i j : Fin n, n ≤ i.val+j.val → A i j=0)
    (hc : ∀ i j : Fin n, i.val+j.val+1=n → A i j=c) :
    A.det=(-1)^(n.choose 2)*c^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Matrix.det_succ_row A (Fin.last n),sum_eq_single (0 : Fin (n+1))]
    · simp only [Fin.val_last,Fin.val_zero,add_zero,Fin.succAbove_last,Fin.succAbove_zero]
      rw [hc _ _ (by simp)]
      let B := A.submatrix Fin.castSucc Fin.succ
      have z (i j : Fin n) (h : n ≤ i.val+j.val) : B i j=0 := by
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

open Polynomial
open scoped Polynomial

/-- A monic polynomial change of basis preserves an integer moment determinant. -/
theorem basis_det (n : ℕ) (L : ℤ[X] →ₗ[ℤ] ℤ) (b : Fin n → ℤ[X])
    (hd : ∀ i, (b i).natDegree=i.val) (hm : ∀ i, (b i).Monic) :
    (Matrix.of fun i j => L (b i*b j)).det =
      (hankel (fun k => L (X^k)) n).det := by
  let B : Matrix (Fin n) (Fin n) ℤ := Matrix.of fun i j => (b j).coeff i
  let H := hankel (fun k => L (X^k)) n
  have basis (j : Fin n) : b j=∑ k : Fin n, C ((b j).coeff k.val)*X^k.val := by
    rw [Fin.sum_univ_eq_sum_range (fun k => C ((b j).coeff k)*X^k)]
    exact (b j).as_sum_range_C_mul_X_pow' (by rw [hd]; exact j.isLt)
  have pair (i j : Fin n) : L (b i*b j) =
      ∑ v : Fin n, ∑ u : Fin n, (b i).coeff u.val * L (X^(u.val+v.val)) * (b j).coeff v.val := by
    conv_lhs => rw [basis j,mul_sum,map_sum]
    apply sum_congr rfl
    intro v _
    conv_lhs => rw [basis i,sum_mul,map_sum]
    apply sum_congr rfl
    intro u _
    rw [show C ((b i).coeff u.val)*X^u.val*(C ((b j).coeff v.val)*X^v.val)=
        ((b i).coeff u.val*(b j).coeff v.val) • (X^(u.val+v.val) : ℤ[X]) by
      rw [smul_eq_C_mul,map_mul,pow_add]; ring,map_smul]
    simp [mul_comm,mul_left_comm,mul_assoc]
  have fact : Matrix.of (fun i j => L (b i*b j)) = B.transpose*H*B := by
    ext i j
    simpa [B,H,hankel,Matrix.mul_apply,sum_mul] using pair i j
  have detB : B.det=1 := Matrix.det_matrixOfPolynomials b hd hm
  rw [fact, Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, detB, one_mul, mul_one]

theorem translate_det (n : ℕ) (L : ℤ[X] →ₗ[ℤ] ℤ) (c : ℤ) :
    (hankel (fun k => L ((X+C c)^k)) n).det = (hankel (fun k => L (X^k)) n).det := by
  let b (j : Fin n) : ℤ[X] := (X+C c)^j.val
  have hd (j : Fin n) : (b j).natDegree=j.val := by simp only [b,natDegree_pow,natDegree_X_add_C,mul_one]
  have hm (j : Fin n) : (b j).Monic := (monic_X_add_C _).pow _
  have he : hankel (fun k => L ((X+C c)^k)) n = Matrix.of (fun i j => L (b i*b j)) := by
    ext i j
    change L ((X+C c)^(i.val+j.val))=L ((X+C c)^i.val*(X+C c)^j.val)
    rw [pow_add]
  exact he ▸ basis_det n L b hd hm

/-- Pascal's rule expresses the complete row preceding a prime modulo that prime. -/
theorem choose_prime_pred {p : ℕ} (hp : p.Prime) (k : ℕ) (hk : k<p) :
    ((p-1).choose k : ZMod p) = (-1)^k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have dh := hp.dvd_choose_self (k:=k+1) (by omega) hk
    have hzero := (ZMod.natCast_eq_zero_iff _ _).mpr dh
    have hp1 : p-1+1=p := by have := hp.pos; omega
    have hpas := Nat.choose_succ_succ' (p-1) k
    rw [hp1] at hpas
    rw [hpas,Nat.cast_add,ih (by omega)] at hzero
    rw [pow_succ]
    linear_combination hzero

/-- Lifting an element congruent to 1 mod p to its p-th power gives 1 mod p². -/
theorem power_lift (p : ℕ) (z : ℤ) (hz : (p:ℤ) ∣ z-1) :
    (z : ZMod (p^2))^p=1 := by
  obtain ⟨k,h⟩ := hz
  let t : ZMod (p^2) := (p:ℕ)
  have t2 : t*t=0 := by
    change (p:ZMod (p^2))*(p:ZMod (p^2))=0
    rw [←pow_two,←Nat.cast_pow,ZMod.natCast_self]
  have zform : (z:ZMod (p^2))=1+t*(k:ℤ) := by
    have eq : z=1+(p:ℤ)*k := by omega
    rw [eq]; push_cast; rfl
  have expand (i : ℕ) : (1+t*(k:ℤ))^i=1+(i:ZMod (p^2))*t*(k:ℤ) := by
    induction i with
    | zero => simp
    | succ i ih =>
      rw [pow_succ (1+t*(k:ℤ)) i,ih,Nat.cast_succ]
      linear_combination (norm := ring) (i:ZMod (p^2))*(k:ℤ)^2*t2
  rw [zform,expand]
  change 1+(t*t)*(k:ℤ)=1
  rw [t2,zero_mul,add_zero]

def centeredCLF (n : ℕ) : ℤ := if n%2=0 then 2^n*(n.choose (n/2):ℤ)^2 else 0

theorem clf_high {p : ℕ} (hp : p.Prime) (n : ℕ) (h1 : p≤n) (h2 : n≤2*p-2) :
    (p:ℤ)^2 ∣ centeredCLF n := by
  unfold centeredCLF
  split_ifs with h
  · have pos := hp.pos
    have d := hp.dvd_choose (a:=n/2) (b:=n) (by omega) (by omega) h1
    have dz : (p:ℤ) ∣ (n.choose (n/2):ℤ) := by exact_mod_cast d
    exact dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd dz 2) _
  · exact dvd_zero _

theorem centered_clf {p : ℕ} (hp : p.Prime) (odd : p≠2) :
    (hankel centeredCLF p).det ≡ (-1)^((p-1)/2) [ZMOD (p:ℤ)^2] := by
  letI : Fact p.Prime := ⟨hp⟩
  have po : p%2=1 := by have := hp.eq_two_or_odd; omega
  have diagonal : (centeredCLF (p-1) : ZMod p)=1 := by
    have nz : (2:ZMod p)≠0 := by
      have h : ¬p ∣ 2 := fun d => odd ((Nat.dvd_prime Nat.prime_two).mp d |>.resolve_left hp.ne_one)
      exact_mod_cast (ZMod.natCast_eq_zero_iff 2 p).not.mpr h
    simp only [centeredCLF,if_pos (show (p-1)%2=0 by omega), Int.cast_mul,Int.cast_pow,
      Int.cast_ofNat,Int.cast_natCast,ZMod.pow_card_sub_one_eq_one nz,one_mul]
    rw [choose_prime_pred hp _ (by omega),←pow_mul,Nat.mul_comm,pow_mul]
    norm_num
  have zd : (p:ℤ) ∣ centeredCLF (p-1)-1 := by
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp
    simpa [diagonal]
  let M := hankel centeredCLF p
  let f := Int.castRingHom (ZMod (p^2))
  have hv (i j : Fin p) (h : p ≤ i.val+j.val) : (M.map f) i j=0 := by
    change ((centeredCLF (i.val+j.val):ℤ):ZMod (p^2))=0
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
    norm_cast
    exact clf_high hp _ h (by have := i.isLt; have := j.isLt; omega)
  have hd (i j : Fin p) (h : i.val+j.val+1=p) :
      (M.map f) i j = (centeredCLF (p-1):ZMod (p^2)) := by
    change ((centeredCLF (i.val+j.val):ℤ):ZMod (p^2))=_
    rw [show i.val+j.val=p-1 by omega]
  have hdet := anti_det p (M.map f) _ hv hd
  rw [power_lift p _ zd,mul_one] at hdet
  have hmap : f M.det=(M.map f).det := f.map_det M
  rw [←hmap] at hdet
  have idx : p.choose 2=p*((p-1)/2) := by
    rw [Nat.choose_two_right,show p-1=2*((p-1)/2) by omega]
    rw [←Nat.mul_assoc,Nat.mul_comm p 2,Nat.mul_assoc,Nat.mul_div_cancel_left _ (by decide : 0<2)]
    simp
  rw [idx,pow_mul,show (-1:ZMod (p^2))^p= -1 by
    exact (Odd.neg_one_pow ((Nat.odd_iff.mpr po)))] at hdet
  have res := (ZMod.intCast_eq_intCast_iff M.det ((-1)^((p-1)/2)) (p^2)).mp (by simpa [f] using hdet)
  simpa [M] using res

#print axioms centered_clf
#print axioms translate_det
#print axioms centered_inert
#print axioms anti_det
end HankelPrime
