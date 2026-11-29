/-
Terms in the derivatives of the gamma function

How many distinct products remain in a derivative of Γ(1+x) at x = 0 after even zeta
values have been expressed in powers of π?

David Ulgenes counted four distinct products in the fourth derivative of Γ(1+x) at zero.
The coefficient of degree four in the defining Euler product is 4, the fifth displayed
term of this zero-based sequence. The proof treats every derivative order and uses this
indexing throughout.

Expanding the classical log-gamma Taylor series gives a term for each partition. Euler’s
even-zeta formula turns every even part into copies of π². Odd parts mark Euler’s
constant or an odd zeta value. Every contribution in a fixed degree has the same sign.
Lean proves the exact support after collecting these monomials and identifies its
generating function with the Euler product for parts 2 and all positive odd parts.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A038348.md
-/

module

public import Mathlib.Combinatorics.Enumerative.Partition.Glaisher
public import Mathlib.Analysis.PSeries
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Tactic

/-! # The number of collected terms in Γ⁽ⁿ⁾(1), OEIS A038348

David Ulgenes's fourth-derivative example counts the fifth displayed term
of a sequence with offset zero. Thus the index in the Euler product is n.
The ordinary expansion of log Γ(1+x) uses (-1)^j ζ(j)/j for j ≥ 2
and -γ for j = 1. Euler's even-zeta formula collects ζ(2j) into a rational
multiple of π^(2j). Expanding the exponential gives one summand per partition.
The symbolic generators are γ, π², ζ(3), ζ(5), …, as in the OEIS example.

Sources: https://oeis.org/A038348, https://dlmf.nist.gov/5.7.E3 and
https://dlmf.nist.gov/25.6.E2.
-/

@[expose] public section
namespace Conjectures.GammaDerivativeTerms

/-- In the collected monomial, label 1 is Euler's constant, label 2 is π²,
and each odd label k ≥ 3 is ζ(k). -/
def atoms (j : Nat) : Multiset Nat :=
  if j%2=0 then Multiset.replicate (j/2) 2 else {j}

def collect (m : Multiset Nat) := m.bind atoms

/-- The positive scalar multiplying the formal symbol for ζ(j). For even
j ≥ 2 this is ζ(j)/π^j, with its defining Dirichlet series split at 1. -/
noncomputable def scalar (j : Nat) : ℝ :=
  if j%2=0 then (1 + ∑' m : Nat, (((m:ℝ)+2)^j)⁻¹)/Real.pi^j else 1

/-- Magnitude of one partition contribution to the complete Bell polynomial
for the nth derivative. Its sign is always (-1)^n. -/
noncomputable def contribution {n : Nat} (p : Nat.Partition n) : ℝ :=
  (n.factorial : ℝ) * (p.parts.map (fun j => scalar j/(j:ℝ))).prod /
    ∏ j ∈ p.parts.toFinset, ((p.parts.count j).factorial : ℝ)

/-- Coefficient after expanding exp(log Γ(1+x)) and collecting like products. -/
noncomputable def coefficient (n : Nat) (m : Multiset Nat) : ℝ :=
  (-1:ℝ)^n * ∑ p : Nat.Partition n, if collect p.parts=m then contribution p else 0

/-- All candidate monomials obtained by expanding the exponential; zero
coefficients are removed after collecting. -/
noncomputable def terms (n : Nat) : Finset (Multiset Nat) := by
  classical
  exact ((Finset.univ : Finset (Nat.Partition n)).image (fun p => collect p.parts)).filter
    (fun m => coefficient n m ≠ 0)

def allowed (j : Nat) : Prop := j=2 ∨ j%2=1
instance : DecidablePred allowed := fun _ => inferInstanceAs (Decidable (_ ∨ _))

/-- Coefficient of the Euler product with permitted parts 2 and all odd
positive integers, the zero-based definition of A038348. -/
noncomputable def a (n : Nat) := (Nat.Partition.restricted n allowed).card

private theorem atom_sum (j : Nat) : (atoms j).sum=j := by
  unfold atoms
  split
  · simp; omega
  · simp

private theorem atom_allowed {j i : Nat} (h : i∈atoms j) : allowed i := by
  unfold atoms at h
  split at h
  · obtain ⟨_,rfl⟩ := Multiset.mem_replicate.mp h
    exact Or.inl rfl
  · obtain rfl := Multiset.mem_singleton.mp h
    exact Or.inr (by omega)

private theorem collect_sum (m : Multiset Nat) : (collect m).sum=m.sum := by
  induction m using Multiset.induction_on with
  | empty => simp [collect]
  | cons j m ih =>
    simp only [collect,Multiset.cons_bind,Multiset.sum_add,Multiset.sum_cons,atom_sum] at *
    rw [ih]

private theorem collect_fixed (m : Multiset Nat) (h : ∀ j∈m,allowed j) : collect m=m := by
  induction m using Multiset.induction_on with
  | empty => simp [collect]
  | cons j m ih =>
    have hj := h j (by simp)
    have fixed : atoms j={j} := by
      rcases hj with rfl|odd
      · rfl
      · simp [atoms,show j%2≠0 by omega]
    rw [show collect (j::ₘm)=atoms j+collect m from Multiset.cons_bind _ _ _,fixed,
      ih (fun x hx => h x (by simp [hx]))]
    simp

private theorem scalar_pos (j : Nat) : 0<scalar j := by
  unfold scalar
  split
  · have nn : 0 ≤ ∑' m : Nat, (((m:ℝ)+2)^j)⁻¹ := tsum_nonneg fun _ => by positivity
    positivity
  · norm_num

private theorem contribution_pos {n : Nat} (p : Nat.Partition n) : 0<contribution p := by
  have h : 0<(p.parts.map (fun j => scalar j/(j:ℝ))).prod := by
    apply Multiset.prod_pos
    intro v hv
    obtain ⟨j,hj,rfl⟩ := Multiset.mem_map.mp hv
    exact div_pos (scalar_pos _) (by exact_mod_cast p.parts_pos hj)
  have den : 0 < ∏ j ∈ p.parts.toFinset, ((p.parts.count j).factorial : ℝ) :=
    Finset.prod_pos fun _ _ => by positivity
  unfold contribution
  positivity

private theorem present_coeff {n : Nat} (q : Nat.Partition n) : coefficient n (collect q.parts)≠0 := by
  classical
  have mag : 0 < ∑ p : Nat.Partition n, if collect p.parts=collect q.parts then contribution p else 0 := by
    apply Finset.sum_pos'
    · intro p _; split <;> first | exact (contribution_pos p).le | exact le_rfl
    · exact ⟨q,Finset.mem_univ _,by simp [contribution_pos]⟩
  exact mul_ne_zero (pow_ne_zero _ (by norm_num)) mag.ne'

set_option maxHeartbeats 600000 in
theorem support (n : Nat) : terms n=(Nat.Partition.restricted n allowed).image Nat.Partition.parts := by
  classical
  ext m
  constructor
  · intro h
    obtain ⟨hi,_⟩ := Finset.mem_filter.mp h
    obtain ⟨p,_,rfl⟩ := Finset.mem_image.mp hi
    have ok : ∀ j∈collect p.parts, allowed j := by
      intro j hj
      obtain ⟨i,_,ha⟩ := Multiset.mem_bind.mp hj
      exact atom_allowed ha
    let q : Nat.Partition n :=
      ⟨collect p.parts,fun {j} hj => by rcases ok j hj with h|h <;> omega,
       (collect_sum _).trans p.parts_sum⟩
    exact Finset.mem_image.mpr ⟨q,Finset.mem_filter.mpr ⟨Finset.mem_univ _,ok⟩,rfl⟩
  · intro h
    obtain ⟨p,mem,rfl⟩ := Finset.mem_image.mp h
    have eq := collect_fixed p.parts (Finset.mem_filter.mp mem).2
    unfold terms
    rw [Finset.mem_filter]
    have nz := present_coeff p
    rw [eq] at nz
    exact ⟨Finset.mem_image.mpr ⟨p,Finset.mem_univ _,eq⟩,nz⟩

theorem term_count (n : Nat) : (terms n).card=a n := by
  rw [support,Finset.card_image_of_injective _ (fun _ _ h => Nat.Partition.ext h)]
  rfl

open scoped PowerSeries.WithPiTopology in
/-- The geometric factors give exactly 1/(1-x²) times the product of
1/(1-x^j) over the positive odd integers j. -/
theorem generating_product : HasProd
    (fun i : Nat => if allowed (i+1) then ∑' j : Nat, (PowerSeries.X : PowerSeries ℝ)^((i+1)*j) else 1)
    (PowerSeries.mk fun n => ((terms n).card : ℝ)) := by
  simp only [term_count]
  exact Nat.Partition.hasProd_powerSeriesMk_card_restricted ℝ allowed

end Conjectures.GammaDerivativeTerms
