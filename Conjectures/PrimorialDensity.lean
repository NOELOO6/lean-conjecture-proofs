module

public import Conjectures.PrimorialBlocks
public import Conjectures.FloorQuotientLimits

/-! # Uniform distribution of the primorial logarithmic derivative modulo three -/
@[expose] public section
namespace Conjectures.PrimorialDerivative
open Finset Filter Topology
noncomputable section

def partialSum (f : ℕ → ℝ) (n : ℕ) : ℝ := ∑ j∈range n,f j

def average (f : ℕ → ℝ) (n : ℕ) : ℝ := partialSum f n/n

theorem prefix_blocks (f : ℕ → ℝ) (N B : ℕ) (hB : 0 < B) :
    partialSum f N = (∑ c∈range (N/B),∑ r∈range B,f (c*B+r)) +
      ∑ r∈range (N%B),f (N/B*B+r) := by
  have h := sum_blocks f 0 B (N/B)
  simp only [zero_add] at h
  unfold partialSum
  conv_lhs => arg 1;rw [←Nat.div_add_mod' N B]
  rw [sum_range_add,h]

theorem average_error (i h N : ℕ) (hi : 2  ≤  i) (hN : 0 < N) (a : ZMod 3) :
    let p := primeAt (i+h)
    let w := width i h
    |average (fun j => centered (score i j) a) N|  ≤ 
      4/(p:ℝ)+(2*(p*w:ℕ):ℝ)/N := by
  dsimp only
  let p := primeAt (i+h)
  let w := width i h
  let f := fun j => centered (score i j) a
  have hp := (isPrime (i+h)).pos
  have hw := width_pos i h
  have hB : 0 < p*w := Nat.mul_pos hp hw
  have hn' : (0:ℝ) < N := by exact_mod_cast hN
  have hp' : (0:ℝ) < p := by exact_mod_cast hp
  have big := bounded_sum (m:=N/(p*w)) (fun c => ∑ r∈range (p*w),f (c*(p*w)+r))
    ((w:ℝ)*4) (fun c _ => full_error i h c hi a)
  have rem := bounded_sum (m:=N%(p*w)) (fun r => f (N/(p*w)*(p*w)+r)) 2
    (fun _ _ => centered_abs _ _)
  have q : ((N/(p*w):ℕ):ℝ)*(p*w)  ≤  N := by exact_mod_cast Nat.div_mul_le_self N (p*w)
  have r : ((N%(p*w):ℕ):ℝ)  ≤  p*w := by exact_mod_cast (Nat.mod_lt N hB).le
  have main : |partialSum f N|  ≤  (N:ℝ)*(4/p)+2*(p*w) := by
    rw [prefix_blocks f N (p*w) hB]
    apply (abs_add_le ..).trans
    have x : ((N/(p*w):ℕ):ℝ)*(w*4)  ≤  (N:ℝ)*(4/p) := by
      rw [←mul_div_assoc,le_div_iff₀ hp']
      nlinarith
    linarith
  change |partialSum f N/(N:ℝ)|  ≤  _
  rw [abs_div,abs_of_pos hn',div_le_iff₀ hn']
  push_cast
  field_simp at main ⊢
  <;> nlinarith

theorem score_density (i : ℕ) (hi : 2  ≤  i) (a : ZMod 3) :
    Tendsto (average (fun j => centered (score i j) a)) atTop (𝓝 0) := by
  apply Metric.tendsto_nhds.mpr
  intro ε he
  obtain ⟨h,hh⟩ := exists_nat_gt (8/ε)
  have hp : h  ≤  primeAt (i+h) := le_trans (by omega : h ≤ i+h)
    ((Nat.nth_strictMono Nat.infinite_setOfPred_prime).id_le (i+h))
  have hpr : (0:ℝ) < primeAt (i+h) := by exact_mod_cast (isPrime (i+h)).pos
  have hh' : 4/(primeAt (i+h):ℝ) < ε/2 := by
    have hh₂ : (h:ℝ)  ≤  primeAt (i+h) := by exact_mod_cast hp
    rw [div_lt_iff₀ hpr]
    have := (div_lt_iff₀ he).mp hh
    nlinarith [mul_le_mul_of_nonneg_right hh₂ he.le]
  have ht := tendsto_const_div_atTop_nhds_zero_nat (2*(primeAt (i+h)*width i h:ℕ):ℝ)
  filter_upwards [eventually_gt_atTop 0,(tendsto_order.mp ht).2 (ε/2) (by positivity)] with N hN htail
  rw [Real.dist_eq,sub_zero]
  exact (average_error i h N hi hN a).trans_lt (by linarith)

end
end Conjectures.PrimorialDerivative
