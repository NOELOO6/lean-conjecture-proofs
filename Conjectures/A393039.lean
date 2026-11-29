/-
Maximum Mahler measure

How large can the Mahler measure of a polynomial with coefficients in the ternary
alphabet be for its degree?

For ternary polynomials of positive degree d, the maximum Mahler measure is at most
√(d+1−1/(d+1)). This proves Charles R. Greathouse IV’s second conjecture. The proof
multiplies the polynomial by a binomial that cancels part of its middle coefficient, then
applies Landau’s inequality. Multiplication by x also proves that the maximum is
nondecreasing. Strict increase in every degree remains open here.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A393039.md
-/

module

public import Mathlib.Analysis.Polynomial.MahlerMeasure
public import Mathlib.Tactic

/-! # Greathouse's upper bound for ternary polynomials (OEIS A393039)

Multiplying by a binomial with a sign chosen from the endpoint coefficients
reduces the squared coefficient norm at the overlap. Landau's inequality
then gives a quantitative gap below the square root of the number of terms.
-/

@[expose] public section
namespace Conjectures.TernaryMahler

open Polynomial Finset
open scoped Polynomial

private lemma landau_range (p : ℂ[X]) (n : ℕ) (h : ∀ i, n ≤ i → p.coeff i=0) :
    p.mahlerMeasure^2 ≤ ∑ i ∈ range n, ‖p.coeff i‖^2 := by
  have hs : p.support ⊆ range n := by
    intro i hi
    by_contra hh
    exact (mem_support_iff.mp hi) (h i (by simpa using hh))
  have hb := p.mahlerMeasure_le_sqrt_sum_sq_norm_coeff
  have hsum : 0 ≤ ∑ i ∈ p.support, ‖p.coeff i‖^2 := by positivity
  have hsq := Real.sq_sqrt hsum
  have hh := pow_le_pow_left₀ p.mahlerMeasure_nonneg hb 2
  exact (hh.trans_eq hsq).trans (sum_le_sum_of_subset_of_nonneg hs (by intros; positivity))

private lemma uniform_sum (n : ℕ) (f : ℕ → ℝ) (C : ℝ) (h : ∀ i < n, f i ≤ C) :
    ∑ i ∈ range n, f i ≤ n*C := by
  simpa using (Finset.sum_le_sum (g:=fun _ => C) (s:=range n) fun i hi => h i (mem_range.mp hi))

/-- Quantitative version of Conjecture 2, at every positive degree. -/
theorem quantitative (p : ℂ[X]) (d : ℕ) (hd : 0 < d) (hp : p.natDegree=d)
    (hc : ∀ i, p.coeff i = -1 ∨ p.coeff i=0 ∨ p.coeff i=1) :
    p.mahlerMeasure^2 ≤ (d:ℝ)+1-1/((d:ℝ)+1) := by
  let T : ℝ := (d:ℝ)+1
  have hT : 1 ≤ T := by dsimp [T];linarith [Nat.cast_nonneg (α:=ℝ) d]
  have hTp : 0 < T := by linarith
  have hb (i : ℕ) : ‖p.coeff i‖ ≤ 1 := by rcases hc i with h|h|h <;> simp [h]
  have htop (i : ℕ) (h : d < i) := coeff_eq_zero_of_natDegree_lt (p:=p) (by omega : p.natDegree < i)
  by_cases hz : p.coeff 0=0
  · have he := landau_range p (d+1) (fun i hi => htop i (by omega))
    rw [sum_range_succ'] at he
    simp only [hz,norm_zero,zero_pow,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,add_zero] at he
    have hu := uniform_sum d (fun i => ‖p.coeff (i+1)‖^2) 1
      (fun i _ => by nlinarith [hb (i+1),norm_nonneg (p.coeff (i+1))])
    change p.mahlerMeasure^2 ≤ T-1/T
    have hrec : 1/T ≤ 1 := (div_le_iff₀ hTp).2 (by linarith)
    dsimp [T] at *
    linarith
  have hpd : p.coeff d ≠ 0 := by
    rw [←hp];exact leadingCoeff_ne_zero.mpr (fun h => by simp [h] at hp;omega)
  let u : ℂ := -(p.coeff d*p.coeff 0)
  have hu : ‖u‖=1 := by
    rcases hc d with a|a|a <;> rcases hc 0 with b|b|b <;> simp_all [u]
  have hcenter : ‖p.coeff d*(T:ℂ)+p.coeff 0*u‖=T-1 := by
    have hm : ‖((T-1:ℝ):ℂ)‖=T-1 := by rw [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg];linarith
    have ha : ‖p.coeff d‖=1 := by rcases hc d with a|a|a <;> simp_all
    have he : p.coeff d*(T:ℂ)+p.coeff 0*u=p.coeff d*((T-1:ℝ):ℂ) := by
      rcases hc 0 with a|a|a <;> simp_all [u] <;> ring
    rw [he,norm_mul,ha,one_mul,hm]
  let f : ℂ[X] := C (T:ℂ)+C u*X^d
  let Q := p*f
  have hcoeff (i : ℕ) : Q.coeff i=p.coeff i*(T:ℂ)+(if d ≤ i then p.coeff (i-d)*u else 0) := by
    simp [Q,f,mul_add,←mul_assoc,coeff_mul_X_pow']
  have hreal : ‖(T:ℂ)‖=T := by simp [Complex.norm_real,Real.norm_eq_abs,abs_of_pos hTp]
  have hconst : T ≤ f.mahlerMeasure := by
    have h := norm_coeff_le_choose_mul_mahlerMeasure 0 f
    simpa [f,coeff_mul_X_pow',Nat.not_le.mpr hd,hd.ne',hd.ne,hreal,abs_of_pos hTp] using h
  have he := landau_range Q ((d+1)+d) (fun i hi => by
    rw [hcoeff,htop i (by omega),if_pos (by omega),htop (i-d) (by omega)];simp)
  rw [sum_range_add,sum_range_succ] at he
  have hlow := uniform_sum d (fun i => ‖Q.coeff i‖^2) (T^2) (fun i hi => by
    rw [hcoeff,if_neg (by omega),add_zero,norm_mul,hreal]
    exact pow_le_pow_left₀ (by positivity) (by nlinarith [hb i,mul_nonneg (sub_nonneg.mpr (hb i)) hTp.le]) 2)
  have hhigh := uniform_sum d (fun i => ‖Q.coeff (d+1+i)‖^2) 1 (fun i hi => by
    rw [hcoeff,htop _ (by omega),zero_mul,zero_add,if_pos (by omega),norm_mul,hu,mul_one]
    nlinarith [hb (d+1+i-d),norm_nonneg (p.coeff (d+1+i-d))])
  have hmid : ‖Q.coeff d‖=T-1 := by simpa [hcoeff] using hcenter
  rw [hmid] at he
  have hmul : (p.mahlerMeasure*T)^2 ≤ Q.mahlerMeasure^2 := by
    rw [show Q=p*f from rfl,mahlerMeasure_mul]
    exact pow_le_pow_left₀ (mul_nonneg p.mahlerMeasure_nonneg hTp.le)
      (mul_le_mul_of_nonneg_left hconst p.mahlerMeasure_nonneg) 2
  change p.mahlerMeasure^2 ≤ T-1/T
  have hden : T*(1/T)=1 := by field_simp
  have hdT : (d:ℝ)=T-1 := by dsimp [T];ring
  rw [hdT] at hlow hhigh
  by_contra! hh
  have hstrict := mul_lt_mul_of_pos_right hh (sq_pos_of_pos hTp)
  nlinarith [congrArg (fun x : ℝ => x*T) hden]

/-- The root-product definition used by the OEIS formal statement. -/
noncomputable def mahler (p : ℤ[X]) : ℝ :=
  |(p.leadingCoeff : ℝ)| *
    (((p.map (Int.castRingHom ℂ)).roots.map (fun z => max 1 ‖z‖)).prod)

private theorem root_measure (p : ℤ[X]) : mahler p=(p.map (Int.castRingHom ℂ)).mahlerMeasure := by
  rw [mahlerMeasure_eq_leadingCoeff_mul_prod_roots,leadingCoeff_map_of_injective (Int.cast_injective (α:=ℂ))]
  simp [mahler,Complex.norm_intCast]

def measures (d : ℕ) : Set ℝ :=
  {x | ∃ p : ℤ[X], p.natDegree=d ∧ p ≠ 0 ∧
    (∀ i, p.coeff i = -1 ∨ p.coeff i = 0 ∨ p.coeff i = 1) ∧ mahler p=x}

noncomputable def M (d : ℕ) := sSup (measures d)

private lemma inhabited_measures (d : ℕ) : (measures d).Nonempty := by
  refine ⟨_,X^d,by simp,by simp,?_,rfl⟩
  intro i
  by_cases h : i=d <;> simp [coeff_X_pow,h]

private lemma member_bound {d : ℕ} (hd : 0 < d) {x : ℝ} (hx : x ∈ measures d) :
    x ≤ Real.sqrt ((d:ℝ)+1-1/((d:ℝ)+1)) := by
  obtain ⟨p,hdeg,_,hc,rfl⟩ := hx
  rw [root_measure]
  apply Real.le_sqrt_of_sq_le
  apply quantitative _ d hd
  · rwa [natDegree_map_eq_of_injective (Int.cast_injective (α:=ℂ))]
  · intro i
    rcases hc i with h|h|h <;> simp [coeff_map,h]

/-- The supremum obeys the same uniform quantitative estimate. -/
theorem maximum_bound (d : ℕ) (hd : 0 < d) :
    M d ≤ Real.sqrt ((d:ℝ)+1-1/((d:ℝ)+1)) :=
  csSup_le (inhabited_measures d) (fun _ hx => member_bound hd hx)

/-- Charles R. Greathouse IV's second conjecture in A393039. -/
theorem greathouse_second (d : ℕ) (hd : 0 < d) : M d < Real.sqrt ((d:ℝ)+1) := by
  apply (maximum_bound d hd).trans_lt
  apply Real.sqrt_lt_sqrt
  · have ht : 1 ≤ (d:ℝ)+1 := by linarith [Nat.cast_nonneg (α:=ℝ) d]
    have hh : 1/((d:ℝ)+1) ≤ 1 := (div_le_iff₀ (by positivity)).2 (by linarith)
    linarith
  · have : 0 < 1/((d:ℝ)+1) := by positivity
    linarith

/-- Multiplying a polynomial by X embeds its measure into the next degree. -/
theorem measures_subset_succ (d : ℕ) : measures d ⊆ measures (d+1) := by
  rintro x ⟨p,hdeg,hp,hc,rfl⟩
  refine ⟨p*X,by simp [hp,hdeg],mul_ne_zero hp X_ne_zero,?_,?_⟩
  · intro i
    cases i with
    | zero => simp
    | succ i => simpa using hc i
  · rw [root_measure,root_measure,Polynomial.map_mul,map_X,mahlerMeasure_mul]
    have hx := mahlerMeasure_X_add_C 0
    simpa using congrArg (fun a : ℝ => (p.map (Int.castRingHom ℂ)).mahlerMeasure*a) (show (X : ℂ[X]).mahlerMeasure=1 by simpa using hx)

/-- The non-strict version of Conjecture 1 holds for all degrees. -/
theorem maximum_nondecreasing (d : ℕ) : M d ≤ M (d+1) := by
  apply csSup_le_csSup _ (inhabited_measures d) (measures_subset_succ d)
  exact ⟨_,fun x hx => member_bound (Nat.zero_lt_succ d) hx⟩

end Conjectures.TernaryMahler
