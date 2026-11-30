module
public import Registered
@[expose] public section

namespace DominoCharts
open OMA.S_mo_425311
open Finset

/-- A finite injective chart makes each pair of positions one translate of the domino. -/
theorem tile_chart {ι : Type*} [Fintype ι] (a b : Lattice) (start : ι → Lattice)
    (B : Finset Lattice)
    (cover : ∀ z, z ∈ B ↔ ∃ i : ι, ∃ c : Bool, z = start i + (if c then b else a))
    (unique : ∀ i j : ι, ∀ c e : Bool,
      start i + (if c then b else a) = start j + (if e then b else a) → i = j) :
    TilesByTranslation {a,b} B := by
  classical
  refine ⟨univ.image start, ?_, ?_⟩
  · intro x hx y hy hxy
    obtain ⟨i, _, rfl⟩ := mem_image.mp hx
    obtain ⟨j, _, rfl⟩ := mem_image.mp hy
    apply Set.disjoint_left.mpr
    rintro z ⟨u, hu, rfl⟩ ⟨v, hv, hz⟩
    have hu' : u = a ∨ u = b := by simpa using hu
    have hv' : v = a ∨ v = b := by simpa using hv
    apply hxy
    apply congrArg start
    rcases hu' with rfl | rfl <;> rcases hv' with rfl | rfl
    · exact unique _ _ false false hz.symm
    · exact unique _ _ false true hz.symm
    · exact unique _ _ true false hz.symm
    · exact unique _ _ true true hz.symm
  · ext z
    change z ∈ B ↔ _
    rw [cover]
    simp only [Set.mem_iUnion, Set.mem_image, Finset.mem_coe, mem_image, mem_univ, true_and]
    constructor
    · rintro ⟨i, c, rfl⟩
      refine ⟨start i, ⟨i,rfl⟩, (if c then b else a), ?_, rfl⟩
      cases c <;> simp
    · rintro ⟨_, ⟨i,rfl⟩, u, hu, rfl⟩
      rcases (by simpa using hu : u = a ∨ u = b) with rfl | rfl
      · exact ⟨i,false,rfl⟩
      · exact ⟨i,true,rfl⟩

/-- Split a finite row of even length into pairs with a prescribed positive gap. -/
def index {q d : ℕ} (v : Fin q × Fin d) (c : Bool) : ℕ :=
  d * (2*v.1.val + c.toNat) + v.2.val

theorem index_bound {q d : ℕ} (v : Fin q × Fin d) (c : Bool) :
    index v c < 2*(q*d) := by
  have hc : c.toNat ≤ 1 := by cases c <;> decide
  have h : 2*v.1.val+c.toNat+1 ≤ 2*q := by have := v.1.isLt; omega
  have hm := Nat.mul_le_mul_left d h
  have hr := v.2.isLt
  unfold index
  rw [Nat.mul_add d _ 1, Nat.mul_one] at hm
  calc
    _ < d*(2*v.1.val+c.toNat)+d := by omega
    _ ≤ d*(2*q) := hm
    _ = _ := by ring

theorem index_injective {q d : ℕ} {v w : Fin q × Fin d} {c e : Bool}
    (h : index v c = index w e) : v = w ∧ c = e := by
  have hd : 0 < d := lt_of_le_of_lt (Nat.zero_le _) v.2.isLt
  have hq := congrArg (fun x : ℕ => x/d) h
  have hr := congrArg (fun x : ℕ => x%d) h
  simp only [index, Nat.mul_add_div hd, Nat.div_eq_of_lt v.2.isLt,
    Nat.div_eq_of_lt w.2.isLt, Nat.add_zero] at hq
  simp only [index, Nat.mul_add_mod, Nat.mod_eq_of_lt v.2.isLt,
    Nat.mod_eq_of_lt w.2.isLt] at hr
  have hp : v.1.val=w.1.val ∧ c=e := by
    cases c <;> cases e <;> simp_all [Bool.toNat] <;> omega
  exact ⟨Prod.ext (Fin.ext hp.1) (Fin.ext hr), hp.2⟩

theorem index_surjective {q d x : ℕ} (hd : 0 < d) (hx : x < 2*(q*d)) :
    ∃ v : Fin q × Fin d, ∃ c : Bool, index v c = x := by
  have hb : x/d < 2*q := (Nat.div_lt_iff_lt_mul hd).mpr (by simpa [mul_assoc] using hx)
  let v : Fin q × Fin d := (⟨x/d/2, by omega⟩,⟨x%d,Nat.mod_lt _ hd⟩)
  let c : Bool := decide (x/d%2=1)
  have hc : 2*(x/d/2)+c.toNat = x/d := by
    by_cases h : x/d%2=1 <;> simp [c,h,Bool.toNat] <;> omega
  refine ⟨v,c,?_⟩
  change d*(2*(x/d/2)+c.toNat)+x%d=x
  rw [hc, Nat.div_add_mod]

end DominoCharts
