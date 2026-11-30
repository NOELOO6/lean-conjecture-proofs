import Mathlib.NumberTheory.SumPrimeReciprocals
import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.GCD.BigOperators
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic

/-! A set missing one residue class at each prime has natural density zero. -/
namespace PrimeSieveDensity
open Finset

def period (s : Finset Nat.Primes) : ℕ := ∏ p ∈ s, p.val
def bound (s : Finset Nat.Primes) : ℕ := ∏ p ∈ s, (p.val-1)

theorem period_pos (s : Finset Nat.Primes) : 0 < period s :=
  Finset.prod_pos (fun p _ => p.property.pos)

def holes (s : Finset Nat.Primes) (r : Nat.Primes → ℕ) : Finset ℕ :=
  (Finset.range (period s)).filter fun i => ∀ p ∈ s, i % p.val ≠ r p

theorem holes_bound (s : Finset Nat.Primes) (r : Nat.Primes → ℕ)
    (hr : ∀ p, r p < p.val) : (holes s r).card ≤ bound s := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [holes,period,bound]
  | @insert p s hp ih =>
    have cop : p.val.Coprime (period s) := by
      apply Nat.coprime_prod_right_iff.mpr
      intro q hq
      exact (Nat.coprime_primes p.property q.property).mpr (fun eq => hp ((Subtype.ext eq : p=q) ▸ hq))
    let loc := (Finset.range p.val).erase (r p)
    let dst := loc ×ˢ holes s r
    let code := fun i : ℕ => (i%p.val,i%period s)
    have maps : ∀ i ∈ holes (insert p s) r, code i ∈ dst := by
      intro i hi
      have h := (Finset.mem_filter.mp hi).2
      refine Finset.mem_product.mpr ⟨Finset.mem_erase.mpr ⟨h p (by simp), Finset.mem_range.mpr (Nat.mod_lt _ p.property.pos)⟩,?_⟩
      apply Finset.mem_filter.mpr
      refine ⟨Finset.mem_range.mpr (Nat.mod_lt _ (period_pos s)),?_⟩
      intro q hq
      change i % period s % q.val ≠ r q
      have hd : q.val ∣ period s := Finset.dvd_prod_of_mem (fun u : Nat.Primes => u.val) hq
      rw [Nat.mod_mod_of_dvd i hd]
      exact h q (Finset.mem_insert_of_mem hq)
    have inj : Set.InjOn code (holes (insert p s) r : Set ℕ) := by
      intro a ha b hb h
      have h₁ : a ≡ b [MOD p.val] := congrArg Prod.fst h
      have h₂ : a ≡ b [MOD period s] := congrArg Prod.snd h
      have both := (Nat.modEq_and_modEq_iff_modEq_mul cop).mp ⟨h₁,h₂⟩
      apply both.eq_of_lt_of_lt
      · simpa [period,hp] using Finset.mem_range.mp (Finset.mem_filter.mp ha).1
      · simpa [period,hp] using Finset.mem_range.mp (Finset.mem_filter.mp hb).1
    calc
      _ ≤ dst.card := Finset.card_le_card_of_injOn code maps inj
      _ = (p.val-1) * (holes s r).card := by
        rw [Finset.card_product,Finset.card_erase_of_mem (Finset.mem_range.mpr (hr p)),Finset.card_range]
      _ ≤ bound (insert p s) := by simpa [bound,hp] using Nat.mul_le_mul_left (p.val-1) ih

theorem prefix_bound (E : Set ℕ) [DecidablePred (· ∈ E)] (r : Nat.Primes → ℕ)
    (hr : ∀ p, r p < p.val) (avoid : ∀ n ∈ E, ∀ p : Nat.Primes, n%p.val ≠ r p)
    (s : Finset Nat.Primes) (N : ℕ) :
    ((range N).filter (· ∈ E)).card ≤ (N / period s + 1) * bound s := by
  let M := period s
  let dst := (range (N/M+1)) ×ˢ holes s r
  let code := fun i : ℕ => (i/M,i%M)
  have maps : ∀ i ∈ (range N).filter (· ∈ E), code i ∈ dst := by
    intro i hi
    obtain ⟨hN,hE⟩ := Finset.mem_filter.mp hi
    have hlt := Finset.mem_range.mp hN
    refine Finset.mem_product.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_div_right hlt.le)),?_⟩
    refine Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ (period_pos s)),?_⟩
    intro p hp
    change i % period s % p.val ≠ r p
    have hd : p.val ∣ period s := Finset.dvd_prod_of_mem (fun u : Nat.Primes => u.val) hp
    rw [Nat.mod_mod_of_dvd i hd]
    exact avoid i hE p
  have inj : Set.InjOn code ((range N).filter (· ∈ E) : Set ℕ) := by
    intro a _ b _ h
    have h₁ : a/M = b/M := congrArg Prod.fst h
    have h₂ : a%M = b%M := congrArg Prod.snd h
    calc a = a%M + M*(a/M) := (Nat.mod_add_div _ _).symm
         _ = b%M + M*(b/M) := by rw [h₁,h₂]
         _ = b := Nat.mod_add_div _ _
  calc
    _ ≤ dst.card := Finset.card_le_card_of_injOn code maps inj
    _ = (N / period s + 1) * (holes s r).card := by rw [Finset.card_product,Finset.card_range]
    _ ≤ _ := Nat.mul_le_mul_left _ (holes_bound s r hr)

theorem product_sum_bound (s : Finset Nat.Primes) :
    (1 + ∑ p ∈ s, (1 : ℝ)/p.val) * (∏ p ∈ s, (1 - (1 : ℝ)/p.val)) ≤ 1 := by
  induction s using Finset.induction_on with
  | empty => simp
  | @insert p s hp ih =>
    simp only [Finset.sum_insert hp, Finset.prod_insert hp]
    let x := (1 : ℝ)/p.val
    let A := ∑ q ∈ s, (1 : ℝ)/q.val
    let P := ∏ q ∈ s, (1 - (1 : ℝ)/q.val)
    have hx : 0 ≤ x := by dsimp [x]; positivity
    have ha : 0 ≤ A := Finset.sum_nonneg (fun _ _ => by positivity)
    have hP : 0 ≤ P := by
      apply Finset.prod_nonneg
      intro q _
      have hq : (1:ℝ) ≤ q.val := by exact_mod_cast q.property.one_lt.le
      have hpos : (0:ℝ)<q.val := by linarith
      exact sub_nonneg.mpr ((div_le_one hpos).mpr hq)
    calc
      (1+(x+A))*((1-x)*P) = ((1+x+A)*(1-x))*P := by ring
      _ ≤ (1+A)*P := mul_le_mul_of_nonneg_right (by nlinarith [mul_nonneg hx ha, sq_nonneg x]) hP
      _ ≤ 1 := ih

theorem arbitrarily_thin (ε : ℝ) (he : 0 < ε) :
    ∃ s : Finset Nat.Primes, (bound s : ℝ) < ε * period s := by
  classical
  obtain ⟨s,hs⟩ : ∃ s : Finset Nat.Primes, 1/ε < ∑ p ∈ s, (1 : ℝ)/p.val := by
    by_contra! h
    exact Nat.Primes.not_summable_one_div (summable_of_sum_le (fun p => by positivity) h)
  refine ⟨s,?_⟩
  have hm : (0:ℝ) < period s := by exact_mod_cast period_pos s
  have ratio : (bound s : ℝ) / period s = ∏ p ∈ s, (1 - (1 : ℝ)/p.val) := by
    unfold bound period
    push_cast
    rw [← Finset.prod_div_distrib]
    apply Finset.prod_congr rfl
    intro p _
    have hpos : (0:ℝ) < p.val := by exact_mod_cast p.property.pos
    rw [Nat.cast_sub p.property.one_lt.le]; push_cast
    field_simp <;> ring
  apply (div_lt_iff₀ hm).mp
  rw [ratio]
  by_contra! h
  have posS : (0:ℝ) ≤ ∑ p ∈ s, (1:ℝ)/p.val := Finset.sum_nonneg (fun _ _ => by positivity)
  have hh := mul_le_mul_of_nonneg_left h (by linarith : 0 ≤ 1 + ∑ p ∈ s, (1:ℝ)/p.val)
  have hbig := (div_lt_iff₀ he).mp hs
  nlinarith [product_sum_bound s]

/-- Natural density zero, expressed as an epsilon bound on the counting function. -/
theorem density_zero (E : Set ℕ) [DecidablePred (· ∈ E)]
    (avoid : ∀ p : Nat.Primes, ∃ r < p.val, ∀ n ∈ E, n%p.val ≠ r) :
    ∀ ε : ℝ, 0 < ε → ∃ N₀ : ℕ, ∀ N ≥ N₀, (((range N).filter (· ∈ E)).card : ℝ) ≤ ε*N := by
  classical
  choose r hr ha using avoid
  intro ε he
  obtain ⟨s,hs⟩ := arbitrarily_thin (ε/2) (by positivity)
  refine ⟨period s,?_⟩
  intro N hN
  have hm : (0:ℝ)<period s := by exact_mod_cast period_pos s
  have hN' : (period s : ℝ) ≤ N := by exact_mod_cast hN
  have hdiv : ((N / period s : ℕ) : ℝ) * period s ≤ N := by exact_mod_cast Nat.div_mul_le_self N (period s)
  have hc := prefix_bound E r hr (fun n hn p => ha p n hn) s N
  have hc' : (((range N).filter (· ∈ E)).card : ℝ) ≤ (((N/period s:ℕ):ℝ)+1)*(bound s : ℝ) := by exact_mod_cast hc
  calc
    _ ≤ _ := hc'
    _ ≤ (((N/period s:ℕ):ℝ)+1)*((ε/2)*(period s:ℝ)) :=
      mul_le_mul_of_nonneg_left hs.le (by positivity)
    _ ≤ ε*N := by
      have h := mul_le_mul_of_nonneg_left (add_le_add hdiv hN') he.le
      nlinarith

end PrimeSieveDensity
