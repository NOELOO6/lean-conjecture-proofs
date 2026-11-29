module

public import Conjectures.CyclicSquare
public import Mathlib.GroupTheory.OrderOfElement

/-! # Functions on the cycles of a permutation -/

@[expose] public section
namespace Conjectures.PerfectShuffle
noncomputable section

variable {V : Type*} [Fintype V]

def orbit (d : Equiv.Perm V) (i : V) : Set V := Set.range (fun t : ℕ => (d^t) i)
def orbitSet (d : Equiv.Perm V) : Finset (Set V) := by
  classical
  exact Finset.univ.image (orbit d)

theorem orbitSet_mem (d : Equiv.Perm V) (i : V) : orbit d i ∈ orbitSet d := by
  classical
  exact Finset.mem_image.mpr ⟨i,Finset.mem_univ i,rfl⟩

theorem self_mem_orbit (d : Equiv.Perm V) (i : V) : i ∈ orbit d i := ⟨0,by simp⟩

theorem orbit_sub {d : Equiv.Perm V} {i j : V} (h : j∈orbit d i) : orbit d j ⊆ orbit d i := by
  obtain ⟨a,rfl⟩:=h
  rintro _ ⟨b,rfl⟩
  exact ⟨b+a,by dsimp only; rw [pow_add];rfl⟩

theorem orbit_step (d : Equiv.Perm V) (i : V) : orbit d (d i)=orbit d i := by
  apply Set.Subset.antisymm
  · exact orbit_sub ⟨1,by simp⟩
  · apply orbit_sub
    refine ⟨orderOf d-1,?_⟩
    change (d^(orderOf d-1)*d) i=i
    rw [← pow_succ,show orderOf d-1+1=orderOf d by have := orderOf_pos d;omega,pow_orderOf_eq_one]
    rfl

def key (d : Equiv.Perm V) (i : V) : ↥(orbitSet d) := ⟨orbit d i,orbitSet_mem d i⟩

theorem key_surj (d : Equiv.Perm V) : Function.Surjective (key d) := by
  intro q
  obtain ⟨i,hi,h⟩:=Finset.mem_image.mp q.2
  exact ⟨i,Subtype.ext h⟩

theorem fixed_on_orbit (d : Equiv.Perm V) (f : FixedBits d) {i j : V} (h : j∈orbit d i) :
    f.1 j = f.1 i := by
  obtain ⟨t,rfl⟩:=h
  induction t with
  | zero => simp
  | succ t ih =>
    dsimp only at ih ⊢
    rw [pow_succ']
    exact (f.2 _).trans ih

def orbitBits (d : Equiv.Perm V) : FixedBits d ≃ (↥(orbitSet d) → BitField) := by
  classical
  let rep (q : ↥(orbitSet d)) := Classical.choose (key_surj d q)
  have kr (q) : key d (rep q)=q := Classical.choose_spec (key_surj d q)
  refine {
    toFun := fun f q => f.1 (rep q)
    invFun := fun g => ⟨fun i => g (key d i),fun i => congrArg g (Subtype.ext (orbit_step d i))⟩
    left_inv := ?_
    right_inv := ?_ }
  · intro f;apply Subtype.ext;funext i
    have eq:=congrArg Subtype.val (kr (key d i))
    apply fixed_on_orbit d f
    change orbit d (rep (key d i))=orbit d i at eq
    rw [← eq];exact self_mem_orbit .. 
  · intro g;funext q;exact congrArg g (kr q)

theorem count_fixedBits (d : Equiv.Perm V) :
    Nat.card (FixedBits d) = 2^(orbitSet d).card := by
  rw [Nat.card_congr (orbitBits d),Nat.card_eq_fintype_card,Fintype.card_fun,Fintype.card_coe]
  simp [BitField]

theorem factor_orbits (k : ℕ) :
    (UniqueFactorizationMonoid.normalizedFactors (modulus k)).toFinset.card = (orbitSet (doublePerm k)).card := by
  have eq := (count_factors (modulus k) (mod_monic k) (mod_squarefree k)).symm.trans
    ((Nat.card_congr (fixedEquiv k)).symm.trans (count_fixedBits (doublePerm k)))
  exact Nat.pow_right_injective (by decide : 2≤2) eq

end
end Conjectures.PerfectShuffle
