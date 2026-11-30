import Mathlib
/-!
# Martingale bounds for the first visit to zero in a birth–death chain

Joris Bierkens asks for an upper bound on the first hitting time of zero,
including the range c ≤ 1 - 1/n. The kernel below kills the process at zero.
Iterating it on the indicator of positive states gives P_k(τ₀ > t).
Its one-step contraction on a positive function gives the associated stopped
supermartingale, an exponential tail and a uniform truncated-mean estimate.

Source: https://mathoverflow.net/questions/259331
-/
namespace OMA.S_mo_259331
noncomputable def up (n : ℕ) (c : ℝ) (k : ℕ) := (1-(k:ℝ)/n)*(1-c)
noncomputable def down (n : ℕ) (c : ℝ) (k : ℕ) := c*k/n
noncomputable def kernel (n : ℕ) (c : ℝ) (g : ℕ→ℝ) (k : ℕ) : ℝ :=
  if k=0 then 0 else up n c k*g (min (k+1) n)+down n c k*g (k-1)+(1-up n c k-down n c k)*g k
noncomputable def survival (n : ℕ) (c : ℝ) : ℕ → ℕ → ℝ
  | 0 => fun k=>if k=0 then 0 else 1
  | t+1 => kernel n c (survival n c t)
noncomputable def r (n : ℕ) (c : ℝ) := c/(2*n)
noncomputable def delta (n : ℕ) (c : ℝ) := (1-r n c)*(r n c)^n
noncomputable def potential (n : ℕ) (c : ℝ) (k : ℕ) := 1-(r n c)^k

end OMA.S_mo_259331

namespace BirthDeathMean
open OMA.S_mo_259331 Finset

/-- The expected time to pass down one level, indexed by its distance from the top. -/
noncomputable def crossing (n : ℕ) (c : ℝ) : ℕ → ℝ
  | 0 => 1/down n c n
  | s+1 => (1+up n c (n-(s+1))*crossing n c s)/down n c (n-(s+1))
noncomputable def mean (n : ℕ) (c : ℝ) (k : ℕ) : ℝ :=
  ∑ i ∈ range k, crossing n c (n-(i+1))

theorem poisson (n : ℕ) (c : ℝ) (hn : 0<n) (hc : 0<c) (k : ℕ) (hk : 0<k) (hkn : k≤n) :
    kernel n c (mean n c) k=mean n c k-1 := by
  have dp : 0<down n c k := by unfold down;positivity
  have equation : down n c k*crossing n c (n-k)=1+up n c k*crossing n c (n-(k+1)) := by
    by_cases eq:k=n
    · subst k
      simp [crossing,up,ne_of_gt (show 0<(n:ℝ) by positivity),ne_of_gt dp]
    · have idx : n-k=(n-(k+1))+1 := by omega
      rw [idx,crossing]
      rw [show n-(n-(k+1)+1)=k by omega]
      field_simp
  have succ (j : ℕ) : mean n c (j+1)=mean n c j+crossing n c (n-(j+1)) := Finset.sum_range_succ _ _
  have prev:=succ (k-1)
  rw [show k-1+1=k by omega] at prev
  simp only [kernel,if_neg (Nat.ne_of_gt hk)]
  by_cases eq:k=n
  · subst k
    have u : up n c n=0 := by simp [up,ne_of_gt (show 0<(n:ℝ) by positivity)]
    rw [u] at equation ⊢
    simp only [zero_mul,add_zero,zero_add,sub_zero] at equation ⊢
    nlinarith only [equation,congrArg (fun (x:ℝ)=>down n c n*x) prev]
  · rw [min_eq_left (by omega),succ k]
    nlinarith only [equation,congrArg (fun (x:ℝ)=>down n c k*x) prev]

theorem crossing_pos (n : ℕ) (c : ℝ) (hn : 0<n) (hc : 0<c) (hc1:c<1) (s : ℕ) (hs:s<n) :
    0 < crossing n c s := by
  induction s with
  | zero => simp only [crossing,down];positivity
  | succ s ih =>
    have p : 0 < n-(s+1) := by omega
    have uf : 0≤up n c (n-(s+1)) := by
      unfold up;apply mul_nonneg _ (by linarith)
      apply sub_nonneg.mpr
      apply (div_le_one (by positivity)).2
      exact_mod_cast Nat.sub_le _ _
    have df : 0<down n c (n-(s+1)) := by unfold down;positivity
    rw [crossing];apply div_pos _ df
    have h0:=ih (by omega);positivity
end BirthDeathMean
