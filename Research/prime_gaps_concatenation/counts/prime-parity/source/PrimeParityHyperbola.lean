import PrimePowerParity
import SymmetricCount
namespace FiroozCount.PrimeParity
open Finset Nat ArithmeticFunction
open scoped ArithmeticFunction.Moebius ArithmeticFunction.zeta

def halfDivisor (x : ℕ) := linearSum (fun i=>x/(i+1)) 0 x.sqrt

private theorem lin_Ioc (f : ℕ→ℕ) (n : ℕ) :
    linearSum (fun i=>f (i+1)) 0 n=∑ i∈Ioc 0 n,f i := by
  rw [linear_fin];simp only [zero_add]
  apply sum_nbij' (·+1) (·-1)
  · intro j hj; have := mem_range.mp hj; exact mem_Ioc.mpr ⟨by omega,by omega⟩
  · intro j hj; have := mem_Ioc.mp hj; exact mem_range.mpr (by omega)
  · intro _ _;omega
  · intro j hj;have := mem_Ioc.mp hj;omega
  · intro _ _;rfl

theorem divisor_half (x : ℕ) : divisorCount x = 2*(halfDivisor x:ℤ)-(x.sqrt:ℤ)^2 := by
  have entry (i j : ℕ) : j < x/(i+1) ↔ (j+1)*(i+1)≤x := Nat.le_div_iff_mul_le (by omega)
  have both := symmetric_heights (fun i=>x/(i+1)) (Nat.sqrt_le_self x)
    (fun i _=>Nat.div_le_self _ _)
    (fun i _ j _=>by rw [entry,entry,Nat.mul_comm])
    (fun i hi j hj=>by rw [entry];exact (Nat.mul_le_mul (by omega : j+1≤x.sqrt) (by omega : i+1≤x.sqrt)).trans (Nat.sqrt_le _))
    (fun i hi _ j hj _=>by rw [entry];exact Nat.not_le.mpr ((Nat.lt_succ_sqrt _).trans_le (Nat.mul_le_mul (by omega) (by omega))))
  change _+_=2*halfDivisor x at both
  rw [lin_Ioc (fun d=>x/d)] at both
  have z:=congrArg (fun v : ℕ=>(v:ℤ)) both
  simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, Nat.cast_sum] at z
  unfold divisorCount
  rw [pow_two]
  linarith

theorem sqrt_div_square (x : ℕ) {d : ℕ} (hd : 0<d) :
    (x/d^2).sqrt=x.sqrt/d := by
  have same (k : ℕ) : k≤(x/d^2).sqrt ↔ k≤x.sqrt/d := by
    rw [le_sqrt,le_div_iff_mul_le (pow_pos hd _),le_div_iff_mul_le hd,le_sqrt]
    ring_nf
  exact le_antisymm ((same _).mp le_rfl) ((same _).mpr le_rfl)

theorem moebius_floor {x : ℕ} (pos : 0<x) :
    (∑ d∈Ioc 0 x, moebius d * ((x/d:ℕ):ℤ))=1 := by
  rw [←sum_Ioc_mul_zeta_eq_sum,moebius_mul_coe_zeta]
  simp [one_apply,show 1≤x by omega]

theorem moebius_floor_up_to {x cap : ℕ} (pos : 0<x) (fits : x≤cap) :
    (∑ d∈Ioc 0 cap, moebius d * ((x/d:ℕ):ℤ))=1 := by
  rw [←moebius_floor pos]
  symm
  apply sum_subset (fun d hd=>mem_Ioc.mpr ⟨(mem_Ioc.mp hd).1,(mem_Ioc.mp hd).2.trans fits⟩)
  intro d hd missing
  have a:=(mem_Ioc.mp hd).1
  have gt : x<d := by by_contra! h; exact missing (mem_Ioc.mpr ⟨a,h⟩)
  simp [Nat.div_eq_of_lt gt]

theorem moebius_floor_parity {s : ℕ} (hs : 2≤s) :
    (∑ d∈Ioc 0 s, moebius d * (((s/d)%2:ℕ):ℤ)) = -1 := by
  have full:=moebius_floor (x:=s) (by omega)
  have half:=moebius_floor_up_to (x:=s/2) (cap:=s) (by omega) (Nat.div_le_self _ _)
  have pair (d : ℕ) : (((s/d)%2:ℕ):ℤ)=((s/d:ℕ):ℤ)-2*((s/2/d:ℕ):ℤ) := by
    have same : s/2/d=s/d/2 := by rw [Nat.div_div_eq_div_mul,Nat.mul_comm,Nat.div_div_eq_div_mul]
    rw [same]
    omega
  simp_rw [pair,mul_sub]
  rw [sum_sub_distrib,full]
  simp_rw [show ∀ a b : ℤ,a*(2*b)=2*(a*b) from fun a b=>by ring]
  rw [←mul_sum,half]
  decide
end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.divisor_half
#print axioms FiroozCount.PrimeParity.moebius_floor_parity
