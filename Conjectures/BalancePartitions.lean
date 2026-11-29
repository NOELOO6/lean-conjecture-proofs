module

public import Conjectures.BalanceChains

/-! # Minimum-piece partitions at the midpoint of a ternary size interval

The objects being counted are nondecreasing lists of positive weights
on an actual two-pan balance. Minimality compares their length against
every other feasible partition of the same mass.
-/

@[expose] public section
namespace Conjectures.Balance

def Feasible (N : ℕ) (L : List ℕ) : Prop :=
  L.sum=N ∧ (∀ w∈L,0<w) ∧ L.Pairwise (· ≤ ·) ∧ Balanced L

def Partition (N : ℕ) := {L : List ℕ // Feasible N L ∧
  ∀ K,Feasible N K → L.length ≤ K.length}

theorem super_ordered {s : ℕ} {L : List ℕ} (h : Super s L) :
    (∀ w∈L,s<w) ∧ L.Pairwise (· ≤ ·) := by
  induction L generalizing s with
  | nil => simp
  | cons w L ih =>
    obtain ⟨hw,ht⟩ := h
    obtain ⟨hb,ho⟩ := ih ht
    constructor
    · intro a ha
      rcases List.mem_cons.mp ha with rfl|ha
      · exact hw
      · have := hb a ha; omega
    · exact List.pairwise_cons.mpr ⟨fun a ha => by have := hb a ha; omega,ho⟩

theorem feasible_length {r : ℕ} {L : List ℕ} (h : Feasible (3^(r+1)) L) : r+2 ≤ L.length := by
  obtain ⟨hs,_,ord,hb⟩ := h
  have hg := growth ((filled_iff L 0 ord).mp ((balanced_filled L).mp hb))
  simp only [zero_add,hs,Nat.mul_zero,Nat.zero_add,Nat.mul_one] at hg
  by_contra! hn
  have hl := Nat.pow_le_pow_right (by decide : 0<3) (show L.length ≤ r+1 by omega)
  omega

theorem feasible_trail (r : ℕ) (z : Trail r 1 0) : Feasible (3^(r+1)) (1::z.val) := by
  have sup : Super 0 (1::z.val) := ⟨by decide,trail_super r 1 0 (by decide) z⟩
  obtain ⟨hp,ho⟩ := super_ordered sup
  refine ⟨by simpa using z.2.2.2,hp,ho,(balanced_filled _).mpr ((filled_iff _ _ ho).mpr ?_)⟩
  exact ⟨by decide,z.2.2.1⟩

def makePartition (r : ℕ) (z : Trail r 1 0) : Partition (3^(r+1)) :=
  ⟨1::z.val,feasible_trail r z,fun K h => by
    simpa only [List.length_cons,z.2.1] using feasible_length h⟩

def chainZero : ∀ r u, Chain r u
  | 0,_ => ()
  | r+1,u => ⟨0,chainZero r 0⟩

theorem exact_length (r : ℕ) (p : Partition (3^(r+1))) : p.val.length=r+2 := by
  apply le_antisymm _ (feasible_length p.2.1)
  let z := (chainEquiv r 1 0 (by decide)).symm (chainZero r 0)
  have h := p.2.2 _ (feasible_trail r z)
  simpa only [List.length_cons,z.2.1] using h

theorem make_bijective (r : ℕ) : Function.Bijective (makePartition r) := by
  constructor
  · intro a b h
    exact Subtype.ext (List.cons.inj (congrArg Subtype.val h)).2
  · intro z
    have len := exact_length r z
    obtain ⟨L,hL,minimal⟩ := z
    change L.length=r+2 at len
    cases L with
    | nil => simp at len
    | cons w L =>
      obtain ⟨hs,hp,ho,hb⟩ := hL
      obtain ⟨hw,hd⟩ := (filled_iff _ _ ho).mp ((balanced_filled _).mp hb)
      have hw' := hp w (by simp)
      have ew : w=1 := by omega
      subst w
      let u : Trail r 1 0 := ⟨L,by simpa using len,hd,by simpa using hs⟩
      exact ⟨u,rfl⟩

theorem partition_count (r : ℕ) : Nat.card (Partition (3^(r+1)))=nested r 1 := by
  rw [← Nat.card_congr (Equiv.ofBijective _ (make_bijective r)),
    Nat.card_congr (chainEquiv r 1 0 (by decide))]
  exact chain_card r 0

end Conjectures.Balance
