/-
Howroyd’s divisor count for binary operations

How many isomorphism classes of associative anti-commutative operations can a finite set
carry?

Andrew Howroyd conjectured that a set of size n > 1 admits exactly as many isomorphism
classes of associative anti-commutative operations as n has positive divisors. For n = 6,
the four possibilities are grids of dimensions 1 × 6, 2 × 3, 3 × 2 and 6 × 1.

The proof recovers those coordinates from the multiplication table. Associativity and
anti-commutativity imply xx = x and (xy)z = xz. For a chosen element o, the map x ↦ (xo,
ox) identifies the table with a rectangle whose product retains the first coordinate on
the left and the second coordinate on the right. The proof constructs a bijection from
the actual quotient of operation tables by relabeling to the positive divisors. At sizes
zero and one, the noncommutativity condition excludes every table.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A079243.md
-/

module

public import Conjectures.RectangularClassification

/-! # A079243. Howroyd's divisor count

The invariant of an isomorphism class is the number of first coordinates.
Every divisor is realized, including the two projection operations.
-/

@[expose] public section
namespace Conjectures.RectangularBands
noncomputable section

def base (n : ℕ) (hn : 1 < n) : Fin n := ⟨0,by omega⟩

def index {n : ℕ} (hn : 1 < n) (a : {f : Op (Fin n) // Good f}) : ↥n.divisors :=
  ⟨Nat.card (Row a.1 (base n hn)), Nat.mem_divisors.mpr ⟨
    ⟨Nat.card (Col a.1 (base n hn)), ((row_mul_col a.2 _).trans (Nat.card_fin n)).symm⟩, by omega⟩⟩

def classIndex {n : ℕ} (hn : 1 < n) : Classes n → ↥n.divisors :=
  Quotient.lift (index hn) (fun _ b h =>
    Subtype.ext (row_card_iso b.2 (base n hn) (base n hn) h))

theorem classIndex_bijective {n : ℕ} (hn : 1 < n) : Function.Bijective (classIndex hn) := by
  classical
  constructor
  · intro a b
    refine Quotient.inductionOn₂ a b ?_
    intro a b e
    apply Quotient.sound
    apply iso_of_equal_rows a b
    exact congrArg Subtype.val e
  · intro d
    let q := n / d.val
    have eq : d.val*q=n := Nat.mul_div_cancel' (Nat.mem_divisors.mp d.2).1
    let e : Fin n ≃ Fin d.val × Fin q := equivOfPositiveCards
      (by rw [Nat.card_fin];omega) (by simp only [Nat.card_prod,Nat.card_fin,eq])
    let o := base n hn
    have hne : ∃ x y : Fin n, x ≠ y := ⟨o, ⟨1,hn⟩, by intro h; exact Nat.zero_ne_one (congrArg Fin.val h)⟩
    let a : {f : Op (Fin n) // Good f} := ⟨transportGrid e,good_transport e hne⟩
    refine ⟨Quotient.mk (isoSetoid n) a,Subtype.ext ?_⟩
    exact (transport_row_card e o).trans (Nat.card_fin _)
where
  iso_of_equal_rows (a b : {f : Op (Fin n) // Good f})
      (h : Nat.card (Row a.1 (base n hn)) = Nat.card (Row b.1 (base n hn))) :
      Isomorphic a.1 b.1 :=
    iso_of_row_card a.2 b.2 (base n hn) (base n hn) (by rw [Nat.card_fin];omega) rfl h

theorem divisor_count (n : ℕ) (hn : 1 < n) :
    Nat.card (Classes n) = n.divisors.card :=
  (Nat.card_congr (Equiv.ofBijective _ (classIndex_bijective hn))).trans
    (Nat.card_eq_finsetCard _)

theorem small_count (n : ℕ) (hn : n ≤ 1) : Nat.card (Classes n) = 0 := by
  have he (x y : Fin n) : x = y := Fin.ext (by have := x.isLt; have := y.isLt; omega)
  haveI : IsEmpty (Classes n) := ⟨fun q => Quotient.inductionOn q (fun a =>
    a.2.noncomm (fun x y => by rw [he x y]))⟩
  exact Nat.card_of_isEmpty

end
end Conjectures.RectangularBands
