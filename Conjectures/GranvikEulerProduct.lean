module

public import Conjectures.GranvikSeries

/-! # Both proposed forms of the Dirichlet generating function

All sums and products converge throughout Re(s)>1. Away from two the
Euler factor is 1−2p^(−s). The extra coefficient at 4 contributes
2·2^(−2s) to the factor at two.
-/

@[expose] public section
namespace Conjectures.Granvik
open ArithmeticFunction Finset Complex

noncomputable def primeFactor (s : ℂ) (q : Nat.Primes) := 1-2*(q.val:ℂ)^(-s)
noncomputable def xTwo (s : ℂ) := (2:ℂ)^(-s)
noncomputable def correction (s : ℂ) := 1+2*(xTwo s)^2/(1-2*xTwo s)

private theorem sum_three (f : ℕ → ℂ) (hf : ∀ j,3≤j → f j=0) :
    ∑' j,f j=f 0+f 1+f 2 := by
  rw [tsum_eq_sum (s:=range 3) (fun j hj => hf j (by simpa using hj))]
  simp [sum_range_succ]

private theorem power_term {s : ℂ} (hs : 1<s.re) (f : ℕ → ℤ) (q j : ℕ) :
    term f s (q^j)=(f (q^j):ℂ)*((q:ℂ)^(-s))^j := by
  exact congrArg (fun x : ℂ => (f (q^j):ℂ)*x) ((riemannZetaSummandHom (ne_zero_of_one_lt_re hs)).map_pow q j)

theorem base_factor_for_series {s : ℂ} (hs : 1<s.re) (q : Nat.Primes) :
    (∑' j,term base s (q.val^j))=primeFactor s q := by
  rw [sum_three]
  · rw [power_term hs,power_term hs,power_term hs,pow_zero,pow_one,base_prime _ q.property]
    have v := base_high q.val 0 q.property
    norm_num [base,primeFactor] at v ⊢
    simp_all [base,moebius_apply_prime_pow q.property]
    ring
  · intro j h
    obtain ⟨k,rfl⟩ : ∃ k,j=k+2 := ⟨j-2,by omega⟩
    simp [term,base_high _ _ q.property]

private theorem weighted_factor {s : ℂ} (hs : 1<s.re) {p : ℕ} (hp : 0<p) (q : Nat.Primes) :
    (∑' j,term (total p) s (q.val^j))=primeFactor s q+
      if q.val=2 then 2*(xTwo s)^2 else 0 := by
  rw [sum_three]
  · rw [power_term hs,power_term hs,power_term hs,pow_zero,pow_one,local_one hp,local_prime hp q.property]
    have v := local_high hp q.property 0
    simp only [Nat.zero_add,and_true] at v
    rw [v]
    by_cases q₂ : q.val=2 <;> simp [primeFactor,xTwo,q₂] <;> ring
  · intro j h
    obtain ⟨k,rfl⟩ : ∃ k,j=k+2 := ⟨j-2,by omega⟩
    simp [term,local_high hp q.property,show k≠0 by omega]

theorem small_two {s : ℂ} (hs : 1<s.re) : ‖2*xTwo s‖<1 := by
  have eq : ‖xTwo s‖=(2:ℝ)^(-s.re) := by
    simpa [xTwo] using Complex.norm_cpow_eq_rpow_re_of_pos (by norm_num : 0<(2:ℝ)) (-s)
  have h := Real.rpow_lt_rpow_of_exponent_lt (by norm_num : 1<(2:ℝ)) (show -s.re< -1 by linarith)
  rw [norm_mul,eq]
  norm_num at h ⊢
  linarith

private theorem denom_ne {s : ℂ} (hs : 1<s.re) : 1-2*xTwo s≠0 := by
  intro e
  have one : 2*xTwo s=1 := by linear_combination -e
  have h := small_two hs
  rw [one,norm_one] at h
  exact lt_irrefl _ h

theorem product_formula {s : ℂ} (hs : 1<s.re) {p : ℕ} (hp : 0<p) :
    (∑' n : ℕ,term (total p) s n)=(∏' q : Nat.Primes,primeFactor s q)*correction s := by
  have b := prime_product base (by norm_num [base]) (fun h => base_mul h) base_bound hs
  have a := prime_product (total p) (local_one hp) (fun h => total_mul hp h) (total_bound hp) hs
  simp_rw [base_factor_for_series hs] at b
  simp_rw [weighted_factor hs hp] at a
  rw [b.tprod_eq]
  apply a.unique
  let two : Nat.Primes := ⟨2,Nat.prime_two⟩
  apply (b.mul (hasProd_ite_eq two (correction s))).congr_fun
  intro q
  by_cases e : q.val=2
  · have qe : q=two := Subtype.ext e
    subst q
    change primeFactor s two+(if two.val=2 then 2*(xTwo s)^2 else 0)=primeFactor s two*(if two=two then correction s else 1)
    rw [if_pos (show two.val=2 from rfl),if_pos (show two=two from rfl)]
    change (1-2*xTwo s)+2*(xTwo s)^2=(1-2*xTwo s)*(1+2*(xTwo s)^2/(1-2*xTwo s))
    have den := denom_ne hs
    field_simp [den]
  · have qe : q≠two := fun eq => e (congrArg Subtype.val eq)
    simp [e,qe]

theorem correction_closed {s : ℂ} (hs : 1<s.re) :
    correction s=1+(2:ℂ)^(1-s)/((2:ℂ)^s-2) := by
  have hn : (2:ℂ)^s≠0 := (cpow_ne_zero_iff).2 (Or.inl (by norm_num))
  have den := denom_ne hs
  simp only [correction,xTwo,cpow_neg] at den ⊢
  rw [cpow_sub 1 s (by norm_num : (2:ℂ)≠0),cpow_one]
  have v : (2:ℂ)^s-2≠0 := by
    intro h
    have h' : (2:ℂ)^s=2 := sub_eq_zero.mp h
    rw [h'] at den
    norm_num at den
  field_simp [hn,den,v]

theorem correction_geometric {s : ℂ} (hs : 1<s.re) :
    HasSum (fun j : ℕ => ((2*xTwo s)^(j+2))/2) (correction s-1) := by
  have h := (hasSum_geometric_of_norm_lt_one (small_two hs)).mul_right ((2*xTwo s)^2/2)
  have eq : correction s-1=(1-2*xTwo s)⁻¹*((2*xTwo s)^2/2) := by unfold correction; ring
  rw [eq]
  apply h.congr_fun
  intro j
  rw [pow_add]
  ring


theorem original_geometric {s : ℂ} (hs : 1<s.re) :
    HasSum (fun j : ℕ => 1/(2*((2:ℂ)^(s-1))^(j+2)))
      ((2:ℂ)^(1-s)/((2:ℂ)^s-2)) := by
  have eq : ((2:ℂ)^(s-1))⁻¹=2*xTwo s := by
    rw [cpow_sub s 1 (by norm_num : (2:ℂ)≠0),cpow_one,inv_div,xTwo,cpow_neg,div_eq_mul_inv]
  have v := correction_geometric hs
  rw [correction_closed hs] at v
  have addsub : (1+(2:ℂ)^(1-s)/(2^s-2))-1=(2:ℂ)^(1-s)/(2^s-2) := by ring
  rw [addsub] at v
  apply v.congr_fun
  intro j
  rw [one_div,mul_inv_rev,←inv_pow,eq,div_eq_mul_inv]

end Conjectures.Granvik
