module

public import Conjectures.KurkovPartitionDigits

/-! # Identifying every matrix entry as a restricted binary partition number -/
@[expose] public section
namespace Conjectures.KurkovPartitions
open Finset

/-- Partitions of x into powers of two at most 2^j, split by the
multiplicity of the largest permitted part. -/
def ways : ℕ → ℕ → ℚ
  | 0,_ => 1
  | j+1,x => ∑ d∈range (x/2^(j+1)+1),ways j (x-2^(j+1)*d)

theorem part_ways (j t : ℕ) : part j t=ways j (2^j*t) := by
  induction j generalizing t with
  | zero => simp [part,ways]
  | succ j ih =>
    rw [part,ways,Nat.mul_div_cancel_left _ (by positivity),←sum_range_reflect]
    apply sum_congr rfl;intro d hd
    rw [ih,←Nat.mul_sub]
    congr 1
    have h := mem_range.mp hd
    rw [show t+1-1-d=t-d by omega,pow_succ,Nat.mul_assoc]

theorem layer_ways (i j q : ℕ) : layer i j q=ways (i+j) (2^j*q) := by
  induction i generalizing q with
  | zero => simpa [layer] using part_ways j q
  | succ i ih =>
    rw [layer,show i+1+j=i+j+1 by omega,ways]
    have ep : 2^(i+j+1)=2^j*2^(i+1) := by rw [←pow_add];congr 1;omega
    rw [ep,Nat.mul_div_mul_left _ _ (by positivity)]
    apply sum_congr rfl;intro d _
    rw [ih,Nat.mul_sub,Nat.mul_assoc]

/-- A000123(u), the number of partitions of 2u into powers of two. -/
def binary (u : ℕ) := ways (u.log2+1) (2*u)

/-- The version begun at the even columns of A125790. -/
def evenArray (n k : ℕ) := digits n (powers (2*k)) (n.log2-n.factorization 2) (n.factorization 2+1)

theorem scaled_walk (n t : ℕ) (hn : 0<n) :
    2^(n.factorization 2+1)*walk n t (n.log2-n.factorization 2)+2^(n.log2+1)=
    2^(n.log2+1)*t+2*n := by
  let a := n.factorization 2
  let b := n.log2-a
  let u := n/2^a
  have ha : a≤n.log2 := valuation_le n hn.ne'
  have hu : 2^a*u=n := Nat.ordProj_mul_ordCompl_eq_self n 2
  have odd : ¬2∣u := Nat.not_dvd_ordCompl Nat.prime_two hn.ne'
  have pre := walk_prefix n t b hn (by dsimp [b];omega)
  have ex : n.log2+1-b=a+1 := by dsimp [b];omega
  rw [ex,pow_succ,←Nat.div_div_eq_div_mul] at pre
  change walk n t b+2^b=2^b*t+2*(u/2)+1 at pre
  have uodd : 2*(u/2)+1=u := by omega
  rw [Nat.add_assoc,uodd] at pre
  have exp : a+1+b=n.log2+1 := by dsimp [b];omega
  have h := congrArg (2^(a+1)*·) pre
  simp only [Nat.mul_add,←Nat.mul_assoc,←pow_add,exp] at h
  change 2^(a+1)*walk n t b+2^(n.log2+1)=2^(n.log2+1)*t+2*n
  have eqn : 2^(a+1)*u=2*n := by rw [pow_succ,←hu];ring
  simpa only [hu,eqn] using h

theorem array_ways (n k : ℕ) (hn : 0<n) :
    array n k=ways (n.log2+1) (2*(2^(n.log2+1)*k+n)) := by
  rw [array,digit_layers _ _ _ _ hn (by omega),layer_ways]
  have ha := valuation_le n hn.ne'
  congr 1
  · omega
  · have h := scaled_walk n (2*k+1) hn
    rw [Nat.mul_add,Nat.mul_one,Nat.mul_left_comm _ 2 k] at h
    omega

theorem even_ways (n k : ℕ) (hn : 0<n) :
    evenArray n k=ways (n.log2+1) (2*(2^(n.log2+1)*k+(n-2^n.log2))) := by
  rw [evenArray,digit_layers _ _ _ _ hn (by omega),layer_ways]
  have ha := valuation_le n hn.ne'
  congr 1
  · omega
  · have h := scaled_walk n (2*k) hn
    rw [Nat.mul_left_comm _ 2 k] at h
    have lo := Nat.log2_self_le hn.ne'
    omega

end Conjectures.KurkovPartitions
