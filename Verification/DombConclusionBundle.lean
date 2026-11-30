import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.MonoidAlgebra.Module
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Polynomial.Basis
import Mathlib.Algebra.Polynomial.Degree.Support
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Dvd
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.LinearAlgebra.Matrix.Block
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

namespace HankelMoments
open Finset Polynomial
open scoped Polynomial
abbrev E := ℤ × ℤ
abbrev A := AddMonoidAlgebra ℤ E
noncomputable section

def mon (v : E) : A := AddMonoidAlgebra.single v 1

@[simp] theorem mon_mul (u v : E) : mon u*mon v=mon (u+v) := by simp [mon]
@[simp] theorem mon_pow (u : E) (k : ℕ) : mon u^k=mon (k • u) := by simp [mon]
@[simp] theorem mon_zero : mon 0=1 := rfl

def ct : A →ₗ[ℤ] ℤ := (Finsupp.lapply 0).comp (AddMonoidAlgebra.coeffLinearEquiv ℤ).toLinearMap

theorem ct_mon (v : E) : ct (mon v) = if v=0 then 1 else 0 := by
  change (AddMonoidAlgebra.single v (1:ℤ)).coeff (0:E)=_
  exact Finsupp.single_apply

theorem binomial (u : E) (m : ℕ) :
    (mon u+1)^m = ∑ i ∈ range (m+1), (m.choose i : ℤ) • mon (i • u) := by
  rw [add_pow]
  apply sum_congr rfl
  intro i _
  simp [Algebra.smul_def,mul_comm]

theorem ct_two (v u w : E) (m n : ℕ) :
    ct (mon v*(mon u+1)^m*(mon w+1)^n) =
    ∑ i ∈ range (m+1), ∑ j ∈ range (n+1),
      if v+i • u+j • w=0 then (m.choose i : ℤ)*(n.choose j : ℤ) else 0 := by
  rw [binomial,binomial]
  rw [mul_sum (range (m+1)) _ (mon v),sum_mul,map_sum]
  apply sum_congr rfl
  intro i _
  rw [mul_sum,map_sum]
  apply sum_congr rfl
  intro j _
  simp only [mul_smul_comm,smul_mul_assoc,mon_mul,map_smul,ct_mon,smul_eq_mul]
  split <;> simp [mul_comm]

def posX : E := (1,0)
def posY : E := (0,1)
def block (v : E) : A := mon (-v)*(mon v+1)^2

theorem block_pow (v : E) (k : ℕ) : block v^k=mon (k • (-v))*(mon v+1)^(2*k) := by
  rw [block,mul_pow,mon_pow,pow_mul]

theorem ct_blocks (k l : ℕ) :
    ct (block posX^k * block posY^l) = ((2*k).choose k : ℤ)*((2*l).choose l : ℤ) := by
  rw [block_pow,block_pow,show mon (k • (-posX))*(mon posX+1)^(2*k)*
      (mon (l • (-posY))*(mon posY+1)^(2*l)) =
      (mon (k • (-posX))*mon (l • (-posY)))*(mon posX+1)^(2*k)*(mon posY+1)^(2*l) by ring,
      mon_mul,ct_two]
  rw [sum_eq_single k]
  · rw [sum_eq_single l]
    · simp [posX,posY,Prod.ext_iff]
    · intro j _ hj
      rw [if_neg]; intro eq; apply hj
      have h := congrArg Prod.snd eq
      simp [posX,posY] at h; omega
    · simp [show l<2*l+1 by omega]
  · intro i _ hi
    apply sum_eq_zero
    intro j _
    rw [if_neg]; intro eq; apply hi
    have h := congrArg Prod.fst eq
    simp [posX,posY] at h; omega
  · simp [show k<2*k+1 by omega]

def cardinal (n : ℕ) : ℤ :=
  2^n * ∑ k ∈ range (n+1), (n.choose k : ℤ)*((2*k).choose k : ℤ)*((2*(n-k)).choose (n-k) : ℤ)

def raw : A := 2*(block posX+block posY)

theorem ct_raw (n : ℕ) : ct (raw^n) = cardinal n := by
  rw [raw,mul_pow,show (2:A)^n*(block posX+block posY)^n =
        ((2:ℤ)^n) • ((block posX+block posY)^n) by simp [Algebra.smul_def],
    map_smul,smul_eq_mul,cardinal]
  apply congrArg ((2:ℤ)^n*·)
  rw [add_pow,map_sum]
  apply sum_congr rfl
  intro k _
  rw [show block posX^k * block posY^(n-k) * (n.choose k:A) =
    (n.choose k : ℤ) • (block posX^k * block posY^(n-k)) by simp [Algebra.smul_def,mul_comm],
    map_smul,smul_eq_mul,ct_blocks]
  ring

def walker : A := mon posY*(mon (posX-posY)+1)*(mon (-(posX+posY))+1)

theorem block_expand (v : E) : block v=mon v+mon (-v)+2 := by
  rw [block,show (mon v+1)^2=mon v*mon v+1+(mon v+mon v) by ring]
  simp only [mul_add,mul_one,←mul_assoc,mon_mul,neg_add_cancel,mon_zero,one_mul]
  ring

theorem factor : raw=8+2*walker := by
  rw [raw,walker,block_expand,block_expand]
  simp only [mul_add,mul_one,add_mul,mon_mul]
  have a : posY+(posX-posY)=posX := by abel
  have b : posX+ -(posX+posY) = -posY := by abel
  have c : posY+ -(posX+posY) = -posX := by abel
  rw [a,b,c]
  ring

theorem ct_walker (n : ℕ) :
    ct (walker^n) = if n%2=0 then (n.choose (n/2):ℤ)^2 else 0 := by
  rw [walker,mul_pow,mul_pow,mon_pow,ct_two]
  have eqzero (i j : ℕ) : n • posY+i • (posX-posY)+j • (-(posX+posY))=0 ↔
      n%2=0 ∧ i=n/2 ∧ j=n/2 := by
    simp [posX,posY,Prod.ext_iff]
    omega
  simp_rw [eqzero]
  by_cases h : n%2=0
  · rw [if_pos h]
    simp only [h,true_and]
    rw [sum_eq_single (n/2)]
    · simp [sq,show n/2<n+1 by omega]
    · intro i _ hi
      simp [hi]
    · simp [show n/2<n+1 by omega]
  · simp [h]

def moment : ℤ[X] →ₗ[ℤ] ℤ := ct.comp (aeval (2*walker)).toLinearMap

theorem moment_shift (n : ℕ) : moment ((X+C 8)^n)=cardinal n := by
  change ct (aeval (2*walker) ((X+C 8)^n))=_
  rw [map_pow,map_add,aeval_X,aeval_C,←ct_raw,factor]
  congr 2
  simp [add_comm]

theorem moment_center (n : ℕ) :
    moment (X^n) = if n%2=0 then 2^n*(n.choose (n/2):ℤ)^2 else 0 := by
  change ct (aeval (2*walker) (X^n))=_
  rw [map_pow,aeval_X,mul_pow,
    show (2:A)^n*walker^n=((2:ℤ)^n) • walker^n by simp [Algebra.smul_def],map_smul,
    ct_walker,smul_eq_mul]
  split <;> simp

#print axioms moment_shift
#print axioms moment_center
end
end HankelMoments

namespace HankelPrime
open Polynomial Finset
open scoped Polynomial

/-- The original binomial sum for the Catalan–Larcombe–French sequence. -/
theorem clf_congruence (p : ℕ) (hp : p.Prime) (odd : p≠2) :
    (hankel HankelMoments.cardinal p).det ≡ (-1)^((p-1)/2) [ZMOD (p:ℤ)^2] := by
  have raw : (fun k => HankelMoments.moment ((X+C 8)^k))=HankelMoments.cardinal :=
    funext HankelMoments.moment_shift
  have center : (fun k => HankelMoments.moment (X^k))=centeredCLF := funext HankelMoments.moment_center
  have det := translate_det p HankelMoments.moment 8
  rw [raw,center] at det
  rw [det]
  exact centered_clf hp odd

noncomputable def rogersFunctional : ℤ[X] →ₗ[ℤ] ℤ :=
  (basisMonomials ℤ).constr ℤ (fun k => (centeredDomb k:ℤ))

theorem rogers_X (k : ℕ) : rogersFunctional (X^k)=(centeredDomb k:ℤ) := by
  have h := (basisMonomials ℤ).constr_basis (S:=ℤ) (fun j => (centeredDomb j:ℤ)) k
  simpa only [rogersFunctional,coe_basisMonomials,monomial_one_right_eq_X_pow] using h

theorem rogers_shift (n : ℕ) :
    rogersFunctional ((X+C 4)^n)=
    ∑ k ∈ range (n+1), (n.choose k:ℤ)*4^(n-k)*(centeredDomb k:ℤ) := by
  rw [add_pow,map_sum]
  apply sum_congr rfl
  intro k _
  have poly : (X:ℤ[X])^k*C 4^(n-k)*(n.choose k:ℤ[X]) =
      ((n.choose k:ℤ)*4^(n-k)) • X^k := by
    simp [smul_eq_C_mul,mul_comm,mul_left_comm,mul_assoc]
  rw [poly,map_smul,smul_eq_mul,rogers_X]

theorem inert_from_rogers (D : ℕ → ℤ)
    (identity : ∀ n, D n=∑ k ∈ range (n+1), (n.choose k:ℤ)*4^(n-k)*(centeredDomb k:ℤ))
    {p : ℕ} (hp : p.Prime) (hi : p%3=2) (large : 5≤p) :
    (p:ℤ)^2 ∣ (hankel D p).det := by
  have raw : (fun k => rogersFunctional ((X+C 4)^k))=D := funext fun k => (rogers_shift k).trans (identity k).symm
  have det := translate_det p rogersFunctional 4
  rw [raw,show (fun k => rogersFunctional (X^k)) = (fun k => (centeredDomb k:ℤ)) from funext rogers_X] at det
  rw [det]
  exact centered_inert hp hi large

#print axioms clf_congruence
#print axioms inert_from_rogers
end HankelPrime

/-! A creative telescoping proof of Zhi-Hong Sun's finite Domb identity,
with explicit certificates for both summands of its third-order recurrence. -/
namespace DombTelescoping
open Finset

def fac (n : ℕ) : ℚ := n.factorial
theorem fac_ne (n : ℕ) : fac n≠0 := by unfold fac; positivity
theorem fac_step (n : ℕ) : fac (n+1)=((n:ℚ)+1)*fac n := by simp [fac,Nat.factorial_succ]

def leftTerm (i j : ℕ) : ℚ :=
  fac (i+j)^2*fac (2*i)*fac (2*j)/(fac i^4*fac j^4)

def rightTerm (i j : ℕ) : ℚ :=
  4^j*fac (2*i)*fac (3*i+j)/(fac i^5*fac j)

def L (n k : ℕ) : ℚ := if k≤n then leftTerm k (n-k) else 0
def R (n k : ℕ) : ℚ := if 2*k≤n then rightTerm k (n-2*k) else 0

theorem left_j (i j : ℕ) :
    ((j:ℚ)+1)^3*leftTerm i (j+1) =
      2*(2*(j:ℚ)+1)*((i:ℚ)+j+1)^2*leftTerm i j := by
  simp only [leftTerm, show 2*(j+1)=(2*j+1)+1 by omega,
    show i+(j+1)=(i+j)+1 by omega,fac_step,Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  field_simp [fac_ne,show (j:ℚ)+1≠0 by positivity] <;> ring

theorem left_diag (i j : ℕ) :
    ((i:ℚ)+1)^3*(2*(j:ℚ)+1)*leftTerm (i+1) j =
      ((j:ℚ)+1)^3*(2*(i:ℚ)+1)*leftTerm i (j+1) := by
  simp only [leftTerm,show 2*(i+1)=(2*i+1)+1 by omega,
    show 2*(j+1)=(2*j+1)+1 by omega,show i+1+j=(i+j)+1 by omega,
    show i+(j+1)=(i+j)+1 by omega,fac_step,Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  field_simp [fac_ne,show (i:ℚ)+1≠0 by positivity,show (j:ℚ)+1≠0 by positivity] <;> ring

theorem right_j (i j : ℕ) :
    ((j:ℚ)+1)*rightTerm i (j+1) = 4*(3*(i:ℚ)+j+1)*rightTerm i j := by
  simp only [rightTerm,show 3*i+(j+1)=(3*i+j)+1 by omega,
    fac_step,pow_succ (4:ℚ),Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  field_simp [fac_ne,show (j:ℚ)+1≠0 by positivity] <;> ring

theorem right_diag (i j : ℕ) :
    8*((i:ℚ)+1)^4*rightTerm (i+1) j =
    (2*(i:ℚ)+1)*(3*(i:ℚ)+j+3)*((j:ℚ)+2)*((j:ℚ)+1)*rightTerm i (j+2) := by
  simp only [rightTerm,show 2*(i+1)=(2*i+1)+1 by omega,
    show 3*(i+1)+j=((3*i+j+1)+1)+1 by omega,
    show 3*i+(j+2)=(3*i+j+1)+1 by omega,show j+2=(j+1)+1 by omega,
    fac_step,pow_succ (4:ℚ),Nat.cast_add,Nat.cast_mul,Nat.cast_one,Nat.cast_ofNat]
  field_simp [fac_ne,show (i:ℚ)+1≠0 by positivity,show (j:ℚ)+1≠0 by positivity,
    show (j:ℚ)+1+1≠0 by positivity] <;> ring

theorem L_back (n k : ℕ) :
    2*((n:ℚ)+1)^2*(2*((n:ℚ)+1-k)-1)*L n k=((n:ℚ)+1-k)^3*L (n+1) k := by
  by_cases h : k≤n
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [L,if_pos (show k≤k+j by omega),if_pos (show k≤k+j+1 by omega),
      show k+j-k=j by omega,show k+j+1-k=j+1 by omega,Nat.cast_add]
    linear_combination (norm := ring) -(left_j k j)
  · by_cases e : k=n+1
    · subst k; simp [L]
    · simp [L,h,show ¬k≤n+1 by omega]

theorem L_side (n k : ℕ) :
    ((k:ℚ)+1)^3*(2*((n:ℚ)-k)-1)*L n (k+1) =
      ((n:ℚ)-k)^3*(2*(k:ℚ)+1)*L n k := by
  by_cases h : k+1≤n
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [L,if_pos (show k+1≤k+1+j by omega),if_pos (show k≤k+1+j by omega),
      show k+1+j-(k+1)=j by omega,show k+1+j-k=j+1 by omega,Nat.cast_add,Nat.cast_one]
    linear_combination (norm := ring) left_diag k j
  · by_cases e : k=n
    · subst k; simp [L]
    · simp [L,h,show ¬k≤n by omega]

theorem R_back (n k : ℕ) :
    4*((n:ℚ)+1+k)*R n k=((n:ℚ)+1-2*k)*R (n+1) k := by
  by_cases h : 2*k≤n
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [R,if_pos (show 2*k≤2*k+j by omega),if_pos (show 2*k≤2*k+j+1 by omega),
      show 2*k+j-2*k=j by omega,show 2*k+j+1-2*k=j+1 by omega,Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
    linear_combination (norm := ring) -(right_j k j)
  · by_cases e : 2*k=n+1
    · have rat : 2*(k:ℚ)=(n:ℚ)+1 := by exact_mod_cast e
      simp [R,h,e,rat]
    · simp [R,h,show ¬2*k≤n+1 by omega]

theorem R_side (n k : ℕ) :
    8*((k:ℚ)+1)^4*R n (k+1) =
      (2*(k:ℚ)+1)*((n:ℚ)+k+1)*((n:ℚ)-2*k)*((n:ℚ)-2*k-1)*R n k := by
  by_cases h : 2*k+2≤n
  · obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [R,if_pos (show 2*(k+1)≤2*k+2+j by omega),if_pos (show 2*k≤2*k+2+j by omega),
      show 2*k+2+j-2*(k+1)=j by omega,show 2*k+2+j-2*k=j+2 by omega,
      Nat.cast_add,Nat.cast_mul,Nat.cast_ofNat]
    linear_combination (norm := ring) right_diag k j
  · rw [R,if_neg (by omega)]
    by_cases high : n<2*k
    · simp [R,show ¬2*k≤n by omega]
    · rcases (show n=2*k ∨ n=2*k+1 by omega) with rfl | rfl <;> push_cast <;> ring

#print axioms L_side
#print axioms R_side
end DombTelescoping

/-! A rational certificate telescopes each Domb summand to the same recurrence. -/
namespace DombTelescoping
open Finset

def mid (x : ℚ) := 2*(2*x-1)*(5*x*(x-1)+2)
def low (x : ℚ) := 64*(x-1)^3
def leftCert (x y : ℚ) :=
  y^3*(4*y^3-18*y^2*x+6*y^2+26*y*x^2-15*y*x-12*x^3+10*x^2)/(x^2*(2*(x-y)-1))
def rightCert (x y : ℚ) := -12*y^4*(3*x-2)/((y+x)*(y+x-1))
def lb (x y : ℚ) := (x-y)^3/(2*x^2*(2*(x-y)-1))
def ls (x y : ℚ) := (x-y)^3*(2*y+1)/((y+1)^3*(2*(x-y)-1))
def rb (x y : ℚ) := (x-2*y)/(4*(x+y))
def rs (x y : ℚ) := (2*y+1)*(x+y+1)*(x-2*y)*(x-2*y-1)/(8*(y+1)^4)

private theorem odd_den (n k : ℕ) : 2*((n:ℚ)-k)-1≠0 := by
  exact_mod_cast (show 2*((n:ℤ)-k)-1≠0 by omega)

private theorem lb_eq (n k : ℕ) : L n k=lb ((n:ℚ)+1) k*L (n+1) k := by
  have od := odd_den (n+1) k
  push_cast at od
  unfold lb
  have den : 2*((n:ℚ)+1)^2*(2*((n:ℚ)+1-k)-1)≠0 := mul_ne_zero (by positivity) od
  rw [div_mul_eq_mul_div,eq_div_iff den]
  linear_combination (norm := ring) L_back n k

private theorem ls_eq (n k : ℕ) : L n (k+1)=ls n k*L n k := by
  unfold ls
  rw [div_mul_eq_mul_div,eq_div_iff (mul_ne_zero (pow_ne_zero _ (by positivity)) (odd_den n k))]
  linear_combination (norm := ring) L_side n k

private theorem rb_eq (n k : ℕ) : R n k=rb ((n:ℚ)+1) k*R (n+1) k := by
  unfold rb
  rw [div_mul_eq_mul_div,eq_div_iff (by positivity)]
  linear_combination (norm := ring) R_back n k

private theorem rs_eq (n k : ℕ) : R n (k+1)=rs n k*R n k := by
  unfold rs
  rw [div_mul_eq_mul_div,eq_div_iff (by positivity)]
  linear_combination (norm := ring) R_side n k

set_option maxHeartbeats 1600000 in
private theorem left_identity (x y : ℚ) (hx : x≠0) (hx1 : x-1≠0) (hy : y+1≠0)
    (o : 2*(x-y)-1≠0) (p : 2*(x-y)-3≠0) :
    ls x y*leftCert x (y+1)-leftCert x y =
      x^3-mid x*lb x y+low x*lb (x-1) y*lb x y := by
  simp only [ls,leftCert,lb,mid,low]
  rw [show 2*(x-(y+1))-1=2*(x-y)-3 by ring,show 2*(x-1-y)-1=2*(x-y)-3 by ring]
  let a:=2*(x-y)-1
  let b:=2*(x-y)-3
  change _ / (_*a) * (_ / (_*b)) - _ / (_*a) =
    _ - _ * (_ / (_*a)) + _ * (_ / (_*b)) * (_ / (_*a))
  have ab : a*b≠0 := mul_ne_zero o p
  have ba : b*a≠0 := mul_ne_zero p o
  field_simp [hx,hx1,hy,show a≠0 from o,show b≠0 from p,ab,ba]
  dsimp [a,b]
  ring


set_option maxHeartbeats 1000000 in
private theorem right_identity (x y : ℚ) (p : x+y≠0) (q : x+y-1≠0)
    (r : x+y+1≠0) (hy : y+1≠0) :
    rs x y*rightCert x (y+1)-rightCert x y =
      x^3-mid x*rb x y+low x*rb (x-1) y*rb x y := by
  simp only [rs,rightCert,rb,mid,low]
  rw [show y+1+x=x+y+1 by ring,show x+y+1-1=x+y by ring,
      show y+x=x+y by ring,show x-1+y=x+y-1 by ring]
  field_simp [p,q,r,hy] <;> ring

def Step (T : ℕ → ℕ → ℚ) (C : ℚ → ℚ → ℚ) := ∀ n k : ℕ,
    ((n:ℚ)+2)^3*T (n+2) k-mid ((n:ℚ)+2)*T (n+1) k+low ((n:ℚ)+2)*T n k =
    C ((n:ℚ)+2) ((k:ℚ)+1)*T (n+2) (k+1)-C ((n:ℚ)+2) k*T (n+2) k

theorem stepL : Step L leftCert := by
  intro n k
  let x:ℚ:=(n:ℚ)+2
  have o : 2*(x-k)-1≠0 := by simpa [x] using odd_den (n+2) k
  have p : 2*(x-k)-3≠0 := by
    convert odd_den (n+1) k using 1 <;> push_cast <;> dsimp [x] <;> ring
  have h := left_identity x k (by dsimp [x]; positivity)
    (by dsimp [x]; linarith [show (0:ℚ)≤n by positivity]) (by positivity) o p
  have h1 : L (n+1) k=lb x k*L (n+2) k := by
    simpa [x,add_assoc,show (1:ℚ)+1=2 by norm_num] using lb_eq (n+1) k
  have h0 : L n k=lb (x-1) k*L (n+1) k := by
    rw [show x-1=(n:ℚ)+1 by dsimp [x];ring]; exact lb_eq n k
  have hS : L (n+2) (k+1)=ls x k*L (n+2) k := by simpa [x] using ls_eq (n+2) k
  change x^3*_ -mid x*_+low x*_=leftCert x _*_-leftCert x _*_
  rw [h0,h1,hS]
  linear_combination (norm := ring) -(L (n+2) k)*h

theorem stepR : Step R rightCert := by
  intro n k
  let x:ℚ:=(n:ℚ)+2
  have h := right_identity x k (by dsimp [x]; positivity)
    (by dsimp [x]; linarith [show (0:ℚ)≤n by positivity, show (0:ℚ)≤k by positivity])
    (by dsimp [x]; positivity) (by positivity)
  have h1 : R (n+1) k=rb x k*R (n+2) k := by
    simpa [x,add_assoc,show (1:ℚ)+1=2 by norm_num] using rb_eq (n+1) k
  have h0 : R n k=rb (x-1) k*R (n+1) k := by
    rw [show x-1=(n:ℚ)+1 by dsimp [x];ring]; exact rb_eq n k
  have hS : R (n+2) (k+1)=rs x k*R (n+2) k := by simpa [x] using rs_eq (n+2) k
  change x^3*_ -mid x*_+low x*_=rightCert x _*_-rightCert x _*_
  rw [h0,h1,hS]
  linear_combination (norm := ring) -(R (n+2) k)*h

def total (T : ℕ → ℕ → ℚ) (n : ℕ) := ∑ k ∈ range (n+1), T n k

theorem recurrence {T : ℕ → ℕ → ℚ} {C : ℚ → ℚ → ℚ} (step : Step T C)
    (support : ∀ n k, n<k → T n k=0) (edge : ∀ x, C x 0=0) (n : ℕ) :
    ((n:ℚ)+2)^3*total T (n+2)-mid ((n:ℚ)+2)*total T (n+1)+low ((n:ℚ)+2)*total T n=0 := by
  let x:ℚ:=(n:ℚ)+2
  let g (k:ℕ):=C x k*T (n+2) k
  have telescope (m:ℕ) : ∑ k ∈ range m, (g (k+1)-g k)=g m-g 0 := by
    induction m with
    | zero => simp
    | succ m ih => rw [sum_range_succ,ih];ring
  have s := Finset.sum_congr (s₁:=range (n+3)) rfl (fun k _ => step n k)
  have rhs : ∑ k ∈ range (n+3), (C x ((k:ℚ)+1)*T (n+2) (k+1)-C x k*T (n+2) k)=0 := by
    simpa [g,support (n+2) (n+3) (by omega),edge] using telescope (n+3)
  rw [rhs] at s
  simp only [sum_add_distrib,sum_sub_distrib,← mul_sum] at s
  have e1 : ∑ k ∈ range (n+3), T (n+1) k=total T (n+1) := by
    rw [sum_range_succ,support (n+1) (n+2) (by omega),add_zero];rfl
  have e0 : ∑ k ∈ range (n+3), T n k=total T n := by
    rw [sum_range_succ,sum_range_succ,support n (n+2) (by omega),support n (n+1) (by omega)]
    simp [total]
  rw [e1,e0] at s
  exact s

theorem totals_eq : ∀ n, total L n=total R n :=
  Nat.twoStepInduction (by norm_num [total,L,R,leftTerm,rightTerm,fac,Finset.sum_range_succ])
    (by norm_num [total,L,R,leftTerm,rightTerm,fac,Finset.sum_range_succ])
    (fun n a b => by
      have u:=recurrence stepL (fun n k h => by simp [L,show ¬k≤n by omega])
        (fun x => by simp [leftCert]) n
      have v:=recurrence stepR (fun n k h => by simp [R,show ¬2*k≤n by omega])
        (fun x => by simp [rightCert]) n
      rw [a,b] at u
      exact (mul_left_cancel₀ (show ((n:ℚ)+2)^3≠0 by positivity))
        (show ((n:ℚ)+2)^3*total L (n+2)=((n:ℚ)+2)^3*total R (n+2) by linarith))

#print axioms totals_eq
end DombTelescoping

/-! Zhi-Hong Sun's finite binomial identity for the Domb numbers, including both endpoints. -/
namespace DombTelescoping
open Finset

def domb (n : ℕ) : ℤ :=
  ∑ j ∈ range (n+1), (n.choose j : ℤ)^2*((2*n-2*j).choose (n-j))*((2*j).choose j)

private theorem rat_choose (n k : ℕ) (h : k≤n) :
    (n.choose k:ℚ)=fac n/(fac k*fac (n-k)) := by
  apply (eq_div_iff (mul_ne_zero (fac_ne _) (fac_ne _))).mpr
  rw [← mul_assoc]
  unfold fac
  exact_mod_cast Nat.choose_mul_factorial_mul_factorial h

private theorem left_value (n k : ℕ) (h : k≤n) :
    L n k=(n.choose k:ℚ)^2*((2*n-2*k).choose (n-k))*((2*k).choose k) := by
  obtain ⟨j,rfl⟩:=Nat.exists_eq_add_of_le h
  rw [L,if_pos (by omega),show k+j-k=j by omega,show 2*(k+j)-2*k=2*j by omega]
  rw [rat_choose _ _ (by omega),rat_choose (2*j) j (by omega),rat_choose (2*k) k (by omega)]
  simp only [show k+j-k=j by omega,show 2*j-j=j by omega,show 2*k-k=k by omega,leftTerm]
  field_simp [fac_ne] <;> ring

private theorem right_value (n k : ℕ) (h : 2*k≤n) :
    R n k=(4:ℚ)^(n-2*k)*((2*k).choose k:ℚ)^2*((3*k).choose k)*((n+k).choose (3*k)) := by
  obtain ⟨j,rfl⟩:=Nat.exists_eq_add_of_le h
  rw [R,if_pos (by omega),show 2*k+j-2*k=j by omega,show 2*k+j+k=3*k+j by omega]
  rw [rat_choose (2*k) k (by omega),rat_choose (3*k) k (by omega),rat_choose (3*k+j) (3*k) (by omega)]
  simp only [show 2*k-k=k by omega,show 3*k-k=2*k by omega,show 3*k+j-3*k=j by omega,rightTerm]
  field_simp [fac_ne] <;> ring

theorem sun_identity (n : ℕ) : domb n = ∑ k ∈ range (n/2+1),
    (4:ℤ)^(n-2*k)*(((2*k).choose k^2*(3*k).choose k : ℕ):ℤ)*((n+k).choose (3*k):ℤ) := by
  have a : total L n=(domb n:ℚ) := by
    simp only [domb,total,Int.cast_sum,Int.cast_mul,Int.cast_pow,Int.cast_natCast]
    exact sum_congr rfl fun k hk => left_value n k (by have:=mem_range.mp hk;omega)
  have shorten : ∑ k ∈ range (n/2+1),R n k=total R n := by
    apply sum_subset (range_mono (by omega))
    intro k _ h
    simp only [mem_range] at h
    simp [R,show ¬2*k≤n by omega]
  have b : (domb n:ℚ) = ∑ k ∈ range (n/2+1),
      (4:ℚ)^(n-2*k)*((2*k).choose k:ℚ)^2*((3*k).choose k)*((n+k).choose (3*k)) := by
    rw [← a,totals_eq,← shorten]
    exact sum_congr rfl fun k hk => right_value n k (by have:=mem_range.mp hk;omega)
  exact_mod_cast (by simpa only [mul_assoc] using b :
    (domb n:ℚ)=∑ k ∈ range (n/2+1),(4:ℚ)^(n-2*k)*
      (((2*k).choose k:ℚ)^2*((3*k).choose k))*((n+k).choose (3*k)))

#print axioms sun_identity
end DombTelescoping

namespace HankelPrime
open Finset

private def atom (n k i : ℕ) :=
  if i ≤ 3*k then n.choose i*k.choose (3*k-i) else 0

private theorem sum_atom (n k : ℕ) : ∑ i ∈ range (n+1), atom n k i=(n+k).choose (3*k) := by
  have vand : ∑ i ∈ range (3*k+1),atom n k i=(n+k).choose (3*k) := by
    rw [Nat.add_choose_eq,Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    apply sum_congr rfl
    intro i hi
    simp [atom,mem_range_succ_iff.mp hi]
  rw [← vand]
  by_cases small : n≤3*k
  · apply sum_subset (range_mono (by omega))
    intro i _ hi
    have lt : n < i := by simpa [mem_range] using hi
    simp [atom,Nat.choose_eq_zero_of_lt lt]
  · symm
    apply sum_subset (range_mono (by omega))
    intro i _ hi
    have lt : 3*k < i := by simpa [mem_range] using hi
    simp [atom,show ¬i ≤ 3*k by omega]

private theorem factor_term (n k i : ℕ) (hi : i ≤ n) (hk : 2*k≤n) :
    n.choose i*4^(n-i)*rogersTerm i k=
      (4^(n-2*k)*((2*k).choose k^2*(3*k).choose k))*atom n k i := by
  by_cases a : 2*k ≤ i
  · by_cases b : i ≤ 3*k
    · simp only [rogersTerm,if_pos (And.intro a b),atom,if_pos b]
      have sym : k.choose (3*k-i)=k.choose (i-2*k) := by
        rw [show 3*k-i=k-(i-2*k) by omega,Nat.choose_symm (by omega)]
      rw [sym,show n-2*k=(n-i)+(i-2*k) by omega,pow_add]
      ring
    · simp [rogersTerm,atom,b]
  · have b : i ≤ 3*k := by omega
    simp [rogersTerm,atom,a,b,Nat.choose_eq_zero_of_lt (show k < 3*k-i by omega)]

theorem sum_centered (n : ℕ) : (∑ i ∈ range (n+1), n.choose i*4^(n-i)*centeredDomb i) =
    ∑ k ∈ range (n/2+1),4^(n-2*k)*((2*k).choose k^2*(3*k).choose k)*((n+k).choose (3*k)) := by
  have pad (i : ℕ) (hi : i ≤ n) : centeredDomb i=∑ k ∈ range (n/2+1),rogersTerm i k := by
    apply sum_subset (range_mono (by omega))
    intro k _ hk
    simp only [mem_range] at hk
    simp [rogersTerm,show ¬2*k ≤ i by omega]
  calc
    _ = ∑ i ∈ range (n+1), ∑ k ∈ range (n/2+1), n.choose i*4^(n-i)*rogersTerm i k := by
      apply sum_congr rfl
      intro i hi
      rw [pad i (mem_range_succ_iff.mp hi),mul_sum]
    _ = _ := by
      rw [sum_comm]
      apply sum_congr rfl
      intro k hk
      have fits : 2*k≤n := by have := mem_range.mp hk;omega
      rw [← sum_atom n k,mul_sum]
      exact sum_congr rfl fun i hi => factor_term n k i (mem_range_succ_iff.mp hi) fits

theorem original_translation (n : ℕ) : DombTelescoping.domb n=
    ∑ i ∈ range (n+1),(n.choose i:ℤ)*4^(n-i)*(centeredDomb i:ℤ) := by
  rw [DombTelescoping.sun_identity]
  exact_mod_cast (sum_centered n).symm

theorem domb_inert {p : ℕ} (hp : p.Prime) (hi : p%3=2) :
    (p:ℤ)^2 ∣ (hankel DombTelescoping.domb p).det := by
  by_cases h : 5≤p
  · exact inert_from_rogers _ original_translation hp hi h
  · have eq : p=2 := by have := hp.two_le;omega
    subst p
    rw [Matrix.det_fin_two]
    norm_num [hankel,DombTelescoping.domb,Finset.sum_range_succ,Nat.choose]

#print axioms domb_inert
end HankelPrime