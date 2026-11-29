/-
Eventual period 48 for polycube symmetry orbits

How few inequivalent cells can a face-connected polycube have when reflections count as
symmetries?

Let a(n) be the least possible number of inequivalent cells in a face-connected n-cell
polycube, counting reflections as symmetries. Pontus von Brömssen proved in 2024 that
a(n)−n/48 is bounded and conjectured that it eventually has period 48. Lean proves that
a(n+48)=a(n)+1 for all sufficiently large n. It also proves that every eventual period of
the offset is divisible by 48.

A cell has at most 48 symmetry images. Given a cell with 48 images, follow its largest
absolute centred coordinate outwards until the first vacant cell. Clipping back to the
original coordinate bound recovers the starting cell and commutes with every signed
coordinate permutation. The new orbit therefore adds exactly 48 cells, each adjacent to
the old shape, at the cost of at most one new orbit.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A376798.md
-/

module

public import Conjectures.PolycubeResidues

/-! # Eventual periodicity of polycube orbit minima

Pontus von Brömssen conjectured that A376798(n)−n/48 has period 48
for all sufficiently large n. The sequence uses the full symmetry group
of each face-connected polycube, including reflections. A representative
set contains at least one cell of each orbit; minimizing its size is
exactly the number of inequivalent cells.

The integer increment is one every 48 cells. The rational offset
therefore has period 48, and its fractional part rules out every
smaller positive eventual period.
-/

@[expose] public section
namespace Conjectures.Polycube
open Finset
noncomputable section

def rigidImage (g : Equiv.Perm (Fin 3)) (s : Fin 3 → Bool) (v x : V) : V :=
  fun i => (if s i then -x (g i) else x (g i))+v i

def sameClass (S : Finset V) (x y : V) := ∃ g s v,
  S.image (rigidImage g s v)=S ∧ rigidImage g s v x=y

def adjacent (x y : V) := ∃ (i : Fin 3) (b : Bool),
  y=x+(fun j => if j=i then (if b then -1 else 1) else 0)
def connectedCells (S : Finset V) := ∃ x∈S,∀ y∈S,
  Relation.ReflTransGen (fun a b : V => b∈S ∧ adjacent a b) x y
def A (n : ℕ) := sInf {k : ℕ | ∃ S R : Finset V,connectedCells S ∧
  S.card=n ∧ R⊆S ∧ (∀ y∈S,∃ x∈R,sameClass S x y) ∧ R.card=k}
def offset (n : ℕ) : ℚ := (A n:ℚ)-(n:ℚ)/48

theorem class_iff (S : Finset V) (x y : V) : sameClass S x y ↔ equivalent S x y := by
  constructor
  · rintro ⟨g,s,v,h,e⟩;exact ⟨⟨(g,s),v⟩,h,e⟩
  · rintro ⟨⟨⟨g,s⟩,v⟩,h,e⟩;exact ⟨g,s,v,h,e⟩

theorem A_eq (n : ℕ) : A n=minimum n := by
  unfold A minimum counts
  apply congrArg sInf;ext k
  simp only [Set.mem_setOf_eq,class_iff]
  constructor
  · rintro ⟨S,R,c,ns,sub,rep,nr⟩;exact ⟨S,R,c,ns,⟨sub,rep⟩,nr⟩
  · rintro ⟨S,R,c,ns,⟨sub,rep⟩,nr⟩;exact ⟨S,R,c,ns,sub,rep,nr⟩

theorem period_divisor (n p : ℕ) (h : offset (n+p)=offset n) : 48∣p := by
  unfold offset at h
  push_cast at h
  have q : (p:ℚ)=48*((A (n+p):ℚ)-A n) := by linarith
  have z : (p:ℤ)=48*((A (n+p):ℤ)-A n) := by exact_mod_cast q
  exact_mod_cast (show (48:ℤ)∣(p:ℤ) from ⟨_,z⟩)

theorem von_bromssen : (∃ N : ℕ,∀ n,N≤n → A (n+48)=A n+1 ∧ offset (n+48)=offset n) ∧
    ∀ p : ℕ,(∃ N : ℕ,∀ n,N≤n → offset (n+p)=offset n) → 48∣p := by
  obtain ⟨N,h⟩:=all_residues seed_classes
  constructor
  · refine ⟨N,?_⟩
    intro n hn
    have e : A (n+48)=A n+1 := by simp only [A_eq,h n hn]
    refine ⟨e,?_⟩
    rw [offset,offset,e];push_cast;ring
  · rintro p ⟨n,hp⟩;exact period_divisor n p (hp n (le_refl _))

end
end Conjectures.Polycube
