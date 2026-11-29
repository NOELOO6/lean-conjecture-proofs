/-
Sloane’s perfect shuffle conjecture

How do cycles in a perfect out-shuffle correspond to doubling orbits and cosets modulo
the odd deck parameter?

For every deck of 2k+2 cards, the number of cycles of the perfect out-shuffle is two more
than the number of nonzero binary cyclotomic cosets modulo 2k+1, and one more than the
number of distinct monic irreducible factors of X^(2k+1)−1 over the two-element field.

The proof counts the idempotents of the binary polynomial quotient in two ways. The
Chinese remainder theorem gives two choices per irreducible factor. In the ordinary power
basis, squaring doubles the indices, so an idempotent is exactly a choice of one bit per
doubling orbit. The last card and the zero residue account for the offsets in the two
formulas.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A327551.md
-/

module

public import Conjectures.ShuffleOrbits

/-! # A327551. Perfect shuffle cycles and irreducible binary factors

The four definitions of the sequences follow Blake Stone's translation
in LeftToSolve #18091. The cycle and factor count proofs are given here.
-/

@[expose] public section
namespace Conjectures.PerfectShuffle
noncomputable section

/-- Destination of each card in the interleaved deck. -/
def shuffle (k : ℕ) : Option (Residue k) → Option (Residue k) :=
  Option.map fun i =>
    if i.val < k+1 then ((2*i.val : ℕ) : Residue k)
    else ((2*(i.val-(k+1))+1 : ℕ) : Residue k)

/-- Count distinct forward orbits of the shuffle, including fixed cards. -/
noncomputable def shuffleCycles (k : ℕ) : ℕ := by
  classical
  exact (Finset.univ.image (fun x : Option (Residue k) =>
    Set.range (fun t : ℕ => (shuffle k)^[t] x))).card

/-- A006694 excludes the singleton orbit of zero. -/
noncomputable def nonzeroCosets (k : ℕ) : ℕ := by
  classical
  exact ((Finset.univ.erase (0 : Residue k)).image (fun x =>
    Set.range (fun t : ℕ => (2 : Residue k)^t * x))).card

/-- A081844 counts distinct monic irreducible factors over the two-element field. -/
noncomputable def factorCount (k : ℕ) : ℕ :=
  (UniqueFactorizationMonoid.normalizedFactors
    ((Polynomial.X : Polynomial (ZMod 2))^(2*k+1) - 1)).toFinset.card

theorem shuffle_map (k : ℕ) (i : Residue k) : shuffle k (some i)=some (doublePerm k i) := by
  simp only [shuffle,Option.map_some,double_apply,Option.some.injEq]
  split
  · simp
  · rename_i h
    have e : 2*(i.val-(k+1))+1+(2*k+1)=2*i.val := by omega
    calc
      _ = ((2*(i.val-(k+1))+1+(2*k+1) : ℕ) : Residue k) := by
          rw [Nat.cast_add (2*(i.val-(k+1))+1) (2*k+1),ZMod.natCast_self,add_zero]
      _ = _ := by rw [e];simp

theorem iterate_some (k t : ℕ) (i : Residue k) :
    (shuffle k)^[t] (some i)=some ((doublePerm k^t) i) := by
  induction t generalizing i with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply,shuffle_map,ih,pow_succ];rfl

theorem iterate_none (k t : ℕ) : (shuffle k)^[t] none=none := by
  induction t with
  | zero => rfl
  | succ t ih => exact ih

def liftOrbit {V : Type*} (s : Set V) : Set (Option V) := some '' s

theorem option_orbit (k : ℕ) (i : Residue k) :
    Set.range (fun t : ℕ => (shuffle k)^[t] (some i)) = liftOrbit (orbit (doublePerm k) i) := by
  ext q
  constructor
  · rintro ⟨t,rfl⟩
    exact ⟨_,⟨t,rfl⟩,(iterate_some k t i).symm⟩
  · rintro ⟨_,⟨t,rfl⟩,rfl⟩
    exact ⟨t,iterate_some k t i⟩

theorem shuffle_count (k : ℕ) : shuffleCycles k=(orbitSet (doublePerm k)).card+1 := by
  classical
  let d:=doublePerm k
  let orb (x : Option (Residue k)) := Set.range (fun t : ℕ => (shuffle k)^[t] x)
  have noneEq : orb none={none} := by ext x;simp [orb,iterate_none]
  have eq : Finset.univ.image orb=insert {none} ((orbitSet d).image liftOrbit) := by
    ext q
    constructor
    · rintro h
      obtain ⟨x,_,rfl⟩:=Finset.mem_image.mp h
      cases x with
      | none => simp [noneEq]
      | some i =>
        apply Finset.mem_insert_of_mem
        exact Finset.mem_image.mpr ⟨_,orbitSet_mem d i,(option_orbit k i).symm⟩
    · intro h
      rcases Finset.mem_insert.mp h with rfl|h
      · exact Finset.mem_image.mpr ⟨none,Finset.mem_univ _,noneEq⟩
      · obtain ⟨_,hs,rfl⟩:=Finset.mem_image.mp h
        obtain ⟨i,_,rfl⟩:=Finset.mem_image.mp hs
        exact Finset.mem_image.mpr ⟨some i,Finset.mem_univ _,option_orbit k i⟩
  have notin : ({none} : Set (Option (Residue k))) ∉ (orbitSet d).image liftOrbit := by
    rintro h
    obtain ⟨s,_,eq⟩:=Finset.mem_image.mp h
    have mem : none ∈ liftOrbit s := eq.symm ▸ Set.mem_singleton _
    obtain ⟨_,_,bad⟩:=mem
    cases bad
  change (Finset.univ.image orb).card=_
  rw [eq,Finset.card_insert_of_notMem notin,Finset.card_image_of_injective]
  exact Set.image_injective.mpr (Option.some_injective _)

theorem all_nonzero (k : ℕ) : (orbitSet (doublePerm k)).card=nonzeroCosets k+1 := by
  classical
  let d:=doublePerm k
  have mulPower (t : ℕ) (i : Residue k) : (d^t) i=2^t*i := by
    induction t with
    | zero => simp
    | succ t ih =>
      rw [pow_succ',Equiv.Perm.mul_apply,double_apply,ih,pow_succ'];ring
  have orbeq (i : Residue k) : orbit d i=Set.range (fun t : ℕ => (2 : Residue k)^t*i) :=
    congrArg Set.range (funext (fun t => mulPower t i))
  let nz := (Finset.univ.erase (0 : Residue k)).image (orbit d)
  have fresh : orbit d 0 ∉ nz := by
    intro e
    obtain ⟨i,hi,eq⟩:=Finset.mem_image.mp e
    have h : i ∈ orbit d 0 := eq ▸ (show i∈orbit d i from ⟨0,rfl⟩)
    obtain ⟨t,ht⟩:=h
    change (d^t) 0=i at ht
    rw [mulPower,mul_zero] at ht
    exact (Finset.mem_erase.mp hi).1 ht.symm
  have eq : orbitSet d=insert (orbit d 0) nz := by
    unfold orbitSet nz
    rw [← Finset.image_insert,Finset.insert_erase (Finset.mem_univ _)]
  change (orbitSet d).card=_
  rw [eq,Finset.card_insert_of_notMem fresh]
  unfold nz nonzeroCosets
  rw [funext orbeq]

theorem shuffling (k : ℕ) : shuffleCycles k=nonzeroCosets k+2 ∧ shuffleCycles k=factorCount k+1 := by
  rw [shuffle_count]
  exact ⟨by rw [all_nonzero],congrArg (·+1) (factor_orbits k).symm⟩

end
end Conjectures.PerfectShuffle
