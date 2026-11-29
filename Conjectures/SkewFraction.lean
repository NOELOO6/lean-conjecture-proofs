module

public import Conjectures.SkewMoments
public import Mathlib.RingTheory.PowerSeries.Inverse

/-! # Finite continued fractions for the moment series

Multiply the continued-fraction tails along the first h+1 levels. Their
products satisfy the same endpoint equations as the truncated walk
series, up to terms of degree greater than n as soon as n+h is no
larger than the available depth. This gives coefficient stabilization. -/
@[expose] public section
namespace Conjectures.Skew
open Finset PowerSeries
open scoped PowerSeries
noncomputable section

def Wd : ℕ → ℕ → PowerSeries ℚ
  | 0,_ => 1
  | d+1,k => 1-(∑ i∈Icc 1 k,X^i)*(Wd d (k+1))⁻¹

theorem strip_weight (k : ℕ) : (∑ i∈Icc 1 k,(X : Series)^i)=X*qnum X k := by
  have eq : Icc 1 k=(range k).image (fun i => i+1) := by
    ext i;simp only [mem_Icc,mem_image,mem_range]
    constructor
    · rintro ⟨ha,hb⟩;exact ⟨i-1,by omega,by omega⟩
    · rintro ⟨m,hm,rfl⟩;omega
  have geom (n : ℕ) : (∑ i∈range n,(X:Series)^i)=qnum X n := by
    induction n with
    | zero => simp [qnum]
    | succ n ih =>
      rw [sum_range_succ',qnum,← ih,mul_sum]
      simp only [pow_succ',pow_zero];ring
  rw [eq,sum_image (fun _ _ _ _ h => by omega),←geom,mul_sum]
  apply sum_congr rfl;intro i _;rw [pow_succ']

def tailF (d h : ℕ) : Series := (Wd (d-h) (h+1))⁻¹
def productF (d h : ℕ) : Series := ∏ i∈range (h+1),tailF d i

theorem tail_constant (d h : ℕ) : constantCoeff (tailF d h)=1 := by
  unfold tailF
  cases d-h with
  | zero => simp [Wd]
  | succ n => simp [Wd,strip_weight]

theorem product_constant (d h : ℕ) : constantCoeff (productF d h)=1 := by
  simp [productF,tail_constant]

theorem tail_step {d h : ℕ} (hh : h < d) :
    tailF d h=1+X*qnum X (h+1)*tailF d h*tailF d (h+1) := by
  have he : d-h=(d-(h+1))+1 := by omega
  have prod : (1-X*qnum X (h+1)*tailF d (h+1))*tailF d h=1 := by
    unfold tailF;rw [he,Wd,strip_weight]
    exact PowerSeries.mul_inv_cancel _ (by simp)
  linear_combination prod

theorem product_base {d : ℕ} (hd : 0 < d) :
    productF d 0=1+X*qnum X 1*productF d 1 := by
  simpa [productF,Finset.prod_range_succ,mul_assoc] using tail_step (h:=0) hd

theorem product_succ {d h : ℕ} (hh : h+1 < d) :
    productF d (h+1)=productF d h+X*qnum X (h+2)*productF d (h+2) := by
  have he : ∀ k,productF d (k+1)=productF d k*tailF d (k+1) :=
    fun k => Finset.prod_range_succ _ _
  rw [he (h+1),he h]
  linear_combination productF d h * tail_step hh

theorem shift_dvd {n : ℕ} {u v w : Series} (h : X^(n+1) ∣ u-v) :
    X^(n+2) ∣ X*w*(u-v) := by
  obtain ⟨t,ht⟩:=h
  refine ⟨w*t,?_⟩;rw [ht,pow_succ (X:Series) (n+1)];ring

theorem product_agrees (d n h : ℕ) (bound : n+h ≤ d) :
    (X : Series)^(n+1) ∣ productF d h-partialM n h := by
  induction n generalizing h with
  | zero =>
    rw [partial_zero];simp only [Nat.zero_add,pow_one,X_dvd_iff,map_sub,product_constant,map_one,sub_self]
  | succ n ih =>
    induction h with
    | zero =>
      rw [product_base (by omega),partial_base]
      convert shift_dvd (w:=qnum (X:Series) 1) (ih 1 (by omega)) using 1 <;> ring
    | succ h hh =>
      rw [product_succ (by omega),partial_succ]
      have a:=hh (by omega)
      have b:=shift_dvd (w:=qnum (X:Series) (h+2)) (ih (h+2) (by omega))
      convert dvd_add a b using 1 <;> ring

theorem fraction_coeff (n : ℕ) : coeff n (partialM n 0)=coeff n ((Wd (n+1) 1)⁻¹) := by
  have h:=(X_pow_dvd_iff.mp (product_agrees (n+1) n 0 (by omega))) n (by omega)
  rw [map_sub,sub_eq_zero] at h
  simpa [productF,tailF] using h.symm

end
end Conjectures.Skew
