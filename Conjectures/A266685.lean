/-
Loops formed by arcs on regular polygons

How many loops does the modular polygon construction form, and how do these counts give
the even antidiagonals of A109004?

An arc centered at vertex v joins v−j to v+j. Traversing it advances the cyclic vertex
label by 2j, so an N-gon has gcd(N,2j) loops. Substitution gives the proposed even
antidiagonals of A109004, with their first column omitted.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A266685.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.GroupTheory.Index

/-! # Polygon arc loops and even gcd antidiagonals in OEIS A266685
-/

@[expose] public section
namespace Conjectures.PolygonLoops

/-- The arc centered at vertex v joins v-j to v+j.
Its oriented traversal adds 2j in the cyclic vertex group.
The cosets identify vertices on the same loop. -/
noncomputable def loops (N j : Nat) : Nat :=
  Nat.card (ZMod N ⧸ AddSubgroup.zmultiples ((2*j : Nat) : ZMod N))

def gcdAntidiagonal (r c : Nat) := Nat.gcd (r-c) c

theorem endpoints {N : Nat} (j : Nat) (x y : ZMod N) :
    (∃ v : ZMod N, x=v-j ∧ y=v+j) ↔ y=x+((2*j : Nat) : ZMod N) := by
  constructor
  · rintro ⟨v,rfl,rfl⟩
    push_cast
    ring
  · rintro rfl
    refine ⟨x+j,by abel,?_⟩
    push_cast
    ring

/-- Traversing any integer number of arcs, in either direction,
gives exactly the equivalence relation counted by the quotient. -/
theorem same_loop {N : Nat} (j : Nat) (x y : ZMod N) :
    (x : ZMod N ⧸ AddSubgroup.zmultiples ((2*j : Nat) : ZMod N))=y ↔
      ∃ k : Int, y+k • ((2*j : Nat) : ZMod N)=x := by
  rw [QuotientAddGroup.eq_iff_sub_mem,AddSubgroup.mem_zmultiples_iff]
  constructor <;> rintro ⟨k,h⟩ <;> exact ⟨k,by rw [eq_sub_iff_add_eq] at *; simpa [add_comm] using h⟩

theorem loops_gcd (N j : Nat) (hN : N≠0) : loops N j=N.gcd (2*j) := by
  let H := AddSubgroup.zmultiples ((2*j : Nat) : ZMod N)
  change Nat.card (ZMod N ⧸ H)=_
  rw [← H.index_eq_card]
  have eq := H.index_mul_card
  change H.index*Nat.card (AddSubgroup.zmultiples ((2*j : Nat) : ZMod N))=Nat.card (ZMod N) at eq
  rw [Nat.card_zmultiples,ZMod.addOrderOf_coe _ hN,Nat.card_zmod] at eq
  have d := Nat.gcd_dvd_left N (2*j)
  have pos := Nat.div_pos (Nat.le_of_dvd (Nat.pos_of_ne_zero hN) d)
    (Nat.gcd_pos_of_pos_left _ (Nat.pos_of_ne_zero hN))
  exact Nat.eq_of_mul_eq_mul_right pos (eq.trans (Nat.mul_div_cancel' d).symm)

theorem full_rows (n k : Nat) (hk : k ≤ 2*n+1) :
    loops (2*n+3+k) (n+1)=gcdAntidiagonal (2*n+2) (k+1) := by
  rw [loops_gcd _ _ (by omega),gcdAntidiagonal]
  let b := 2*n+2
  have le : k+1 ≤ b := by dsimp [b]; omega
  have s : 2*(n+1)=b := by dsimp [b]; omega
  rw [s,show 2*n+3+k=(k+1)+b by dsimp [b]; omega]
  calc
    ((k+1)+b).gcd b = (k+1).gcd b := Nat.gcd_add_self_left _ _
    _ = b.gcd (k+1) := Nat.gcd_comm _ _
    _ = (b-(k+1)).gcd (k+1) := by
      nth_rw 1 [← Nat.sub_add_cancel le]
      exact Nat.gcd_add_self_left _ _

end Conjectures.PolygonLoops
