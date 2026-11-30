import Mathlib.Data.Finset.Sort
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic

/-! Directed difference sets of finite permutations (OEIS A343419). -/
namespace DifferenceProfiles

/-- Every comparison at spacing `d` is increasing. -/
def Rise (p : ℕ → ℕ) (n d : ℕ) : Prop := ∀ i, i + d < n → p i < p (i + d)

/-- Every comparison at spacing `d` is decreasing. -/
def Fall (p : ℕ → ℕ) (n d : ℕ) : Prop := ∀ i, i + d < n → p (i + d) < p i

theorem rise_add {p n a b} (ha : Rise p n a) (hb : Rise p n b) : Rise p n (a + b) := by
  intro i h
  simpa only [Nat.add_assoc] using lt_trans (ha i (by omega)) (hb (i+a) (by omega))

/-- A cyclic rotation of the interval `[0,a+b)` would increase the rank at every step. -/
theorem opposite_gaps {p n a b} (ha : Rise p n a) (hb : Fall p n b)
    (hpos : 0 < a + b) : n < a + b := by
  by_contra! h
  have hne : (Finset.range (a+b)).Nonempty := ⟨0, Finset.mem_range.mpr hpos⟩
  obtain ⟨i, hi, hmax⟩ := (Finset.range (a+b)).exists_max_image p hne
  have hi' := Finset.mem_range.mp hi
  by_cases e : i < b
  · exact (ha i (by omega)).not_ge (hmax (i+a) (Finset.mem_range.mpr (by omega)))
  · have hh := hb (i-b) (by omega)
    rw [show i - b + b = i by omega] at hh
    exact hh.not_ge (hmax (i-b) (Finset.mem_range.mpr (by omega)))

theorem rise_multiples {p n m} (hm : Rise p n m) : ∀ j : ℕ, Rise p n ((j+1)*m) := by
  intro j
  induction j with
  | zero => simpa using hm
  | succ j ih => simpa only [Nat.succ_mul] using rise_add ih hm

noncomputable section
open scoped Classical

/-- Exactly the directed differences used in the registered A343419 statement. -/
def diffSet (n : ℕ) (σ : Equiv.Perm (Fin n)) : Finset ℤ :=
  (((Finset.univ : Finset (Fin n × Fin n)).filter fun p => p.1 ≤ p.2)).image
    fun p => ((σ p.1 : ℕ) : ℤ) - ((σ p.2 : ℕ) : ℤ)

def family (n : ℕ) : Finset (Finset ℤ) :=
  (Finset.univ : Finset (Equiv.Perm (Fin n))).image (diffSet n)

/-- Ranking distinct keys yields a permutation with exactly their comparison order. -/
theorem rank_keys {n} (key : Fin n → ℕ) (inj : Function.Injective key) :
    ∃ rank : Equiv.Perm (Fin n), ∀ i j, rank i ≤ rank j ↔ key i ≤ key j := by
  classical
  let s := Finset.univ.image key
  have hc : s.card = n := by simp [s, Finset.card_image_of_injective _ inj]
  let toS : Fin n → s := fun x => ⟨key x, Finset.mem_image.mpr ⟨x, Finset.mem_univ _, rfl⟩⟩
  have hbij : Function.Bijective toS := by
    constructor
    · intro i j h; exact inj (congrArg Subtype.val h)
    · rintro ⟨x,hx⟩; obtain ⟨y,_,hy⟩ := Finset.mem_image.mp hx
      exact ⟨y, Subtype.ext hy⟩
  let ord := s.orderIsoOfFin hc
  refine ⟨(Equiv.ofBijective toS hbij).trans ord.symm.toEquiv, ?_⟩
  intro i j
  change ord.symm (toS i) ≤ ord.symm (toS j) ↔ key i ≤ key j
  exact ord.symm.le_iff_le

/-- An actual difference `d` corresponds to an inversion between values `d` apart. -/
theorem mem_iff_rank {n} (rank : Equiv.Perm (Fin n)) (d : ℕ) :
    (d : ℤ) ∈ diffSet n rank.symm ↔
      ∃ a b : Fin n, b.val = a.val + d ∧ rank b ≤ rank a := by
  classical
  constructor
  · intro h
    obtain ⟨⟨i,j⟩,hij,hv⟩ := Finset.mem_image.mp h
    refine ⟨rank.symm j,rank.symm i,?_,?_⟩
    · dsimp at hv; omega
    · simpa using (Finset.mem_filter.mp hij).2
  · rintro ⟨a,b,hab,hle⟩
    apply Finset.mem_image.mpr
    refine ⟨(rank b,rank a), Finset.mem_filter.mpr ⟨Finset.mem_univ _,hle⟩,?_⟩
    simp only [Equiv.symm_apply_apply]; omega

/-- The high gaps have independently prescribable positive membership. Here `k = n / 2`. -/
theorem realize_high {n k : ℕ} (hk : k = n / 2) (bits : Finset (Fin k)) :
    ∃ s ∈ family n, ∀ j : Fin k, ((n-k+j.val : ℕ) : ℤ) ∈ s ↔ j ∈ bits := by
  classical
  let selected : ℕ → Prop := fun v => ∃ j ∈ bits, n-k+j.val = v
  let key : Fin n → ℕ := fun i =>
    if i.val = 0 then 2*n else if i.val < n-k then i.val else if selected i.val then n+i.val else 3*n+i.val
  have inj : Function.Injective key := by
    intro i j he; apply Fin.ext
    have hi := i.isLt; have hj := j.isLt
    simp only [key] at he; split_ifs at he <;> omega
  obtain ⟨rank,order⟩ := rank_keys key inj
  refine ⟨diffSet n rank.symm, Finset.mem_image.mpr ⟨rank.symm,Finset.mem_univ _,rfl⟩,?_⟩
  intro j
  let d := n-k+j.val
  have hj := j.isLt
  have dp : 0 < d := by dsimp [d]; omega
  have dn : d < n := by dsimp [d]; omega
  have sel : selected d ↔ j ∈ bits := by
    constructor
    · rintro ⟨i,hi,eq⟩; have : i = j := by apply Fin.ext; dsimp [d] at eq; omega
      simpa [this] using hi
    · intro h; exact ⟨j,h,rfl⟩
  rw [mem_iff_rank]
  constructor
  · rintro ⟨a,b,hba,h⟩
    have ha := a.isLt; have hb := b.isLt
    have hkey := (order b a).mp h
    by_contra hjb
    have ns := mt sel.mp hjb
    by_cases az : a.val=0
    · have bd : b.val = d := by dsimp [d]; omega
      simp only [key,az,bd] at hkey; split_ifs at hkey <;> omega
    · have al : a.val < n-k := by omega
      have bn : b.val ≠ 0 := by omega
      have bh : ¬ b.val < n-k := by omega
      simp only [key, if_neg az, if_pos al, if_neg bn, if_neg bh] at hkey
      split_ifs at hkey <;> omega
  · intro h
    let a : Fin n := ⟨0,by omega⟩
    let b : Fin n := ⟨d,dn⟩
    refine ⟨a,b,by simp [a,b,d],(order b a).mpr ?_⟩
    have d0 : d ≠ 0 := by omega
    have dl : ¬ d < n-k := by dsimp [d]; omega
    simp [key,a,b,d0,dl,sel.mpr h]; omega

/-- Exponential lower bound on the count of distinct directed difference sets. -/
theorem lower_bound (n : ℕ) : 2 ^ (n/2) ≤ (family n).card := by
  classical
  choose chosen hmem hbits using realize_high (n:=n) (k:=n/2) rfl
  let f : Finset (Fin (n/2)) → family n := fun s => ⟨chosen s,hmem s⟩
  have inj : Function.Injective f := by
    intro a b eq; ext j
    have eqs : chosen a = chosen b := congrArg Subtype.val eq
    rw [← hbits a j, ← hbits b j, eqs]
  simpa using Fintype.card_le_of_injective f inj

end
end DifferenceProfiles
