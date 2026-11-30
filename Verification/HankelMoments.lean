import Mathlib.Algebra.MonoidAlgebra.Module
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Tactic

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
  rw [mul_smul_comm,smul_mul_assoc,mul_smul_comm,mon_mul,mon_mul,map_smul,map_smul,ct_mon]
  split <;> simp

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
