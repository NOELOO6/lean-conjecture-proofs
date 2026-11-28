module

public import Conjectures.RookPathBoard

/-! # The two path components of the reduced ménage board

Left-component edges alternate from column to row, right-component edges
from row to column. The formulas also allow an odd-length path with
an extra isolated vertex in the square board.
-/

@[expose] public section
namespace Conjectures.Menage
open Finset Conjectures.Rook Conjectures.Rook.Path
noncomputable section

def rowNat (p : ℕ) : Idx → ℕ
  | .inl h => h/2
  | .inr h => p+(h+1)/2

def colNat (p : ℕ) : Idx → ℕ
  | .inl h => (h+1)/2
  | .inr h => p+h/2

def coordinate {N : ℕ} (hN : 0<N) (z : ℕ) : Fin N :=
  if hz : z<N then ⟨z,hz⟩ else ⟨0,hN⟩

theorem coord_val {N z : ℕ} (hN : 0<N) (hz : z<N) :
    (coordinate hN z).val=z := by simp [coordinate,hz]

def rowAt (p q : ℕ) (hN : 0<p+q) (e : Idx) := coordinate hN (rowNat p e)
def colAt (p q : ℕ) (hN : 0<p+q) (e : Idx) := coordinate hN (colNat p e)

theorem coord_bounds {a b p q : ℕ} (ha : a≤2*p) (hb : b≤2*q) (i : Idx) (hi : i∈edges a b) :
    rowNat p i<p+q ∧ colNat p i<p+q := by
  cases i with
  | inl i => simp [edges] at hi; simp only [rowNat,colNat]; omega
  | inr i => simp [edges] at hi; simp only [rowNat,colNat]; omega

theorem coordinates {a b p q : ℕ} (ha : a≤2*p) (hb : b≤2*q) (hN : 0<p+q)
    (i : Idx) (hi : i∈edges a b) :
    (rowAt p q hN i).val=rowNat p i ∧ (colAt p q hN i).val=colNat p i :=
  ⟨coord_val _ (coord_bounds ha hb i hi).1,coord_val _ (coord_bounds ha hb i hi).2⟩

theorem faithful {a b p q : ℕ} (ha : a≤2*p) (hb : b≤2*q) (hN : 0<p+q) :
    Set.InjOn (fun e => (rowAt p q hN e,colAt p q hN e)) (edges a b) := by
  intro i hi j hj h
  have hr := congrArg (fun z : Fin (p+q) × Fin (p+q) => z.1.val) h
  have hc := congrArg (fun z : Fin (p+q) × Fin (p+q) => z.2.val) h
  change (rowAt _ _ _ i).val=(rowAt _ _ _ j).val at hr
  change (colAt _ _ _ i).val=(colAt _ _ _ j).val at hc
  rw [(coordinates ha hb hN _ hi).1,(coordinates ha hb hN _ hj).1] at hr
  rw [(coordinates ha hb hN _ hi).2,(coordinates ha hb hN _ hj).2] at hc
  cases i <;> cases j <;> simp_all [edges,rowNat,colNat] <;> omega

theorem neighbors {a b p q : ℕ} (ha : a≤2*p) (hb : b≤2*q) (hN : 0<p+q) :
    Neighbors (edges a b) (rowAt p q hN) (colAt p q hN) := by
  intro i hi j hj hij
  rw [Fin.ext_iff,Fin.ext_iff,(coordinates ha hb hN _ hi).1,(coordinates ha hb hN _ hj).1,
    (coordinates ha hb hN _ hi).2,(coordinates ha hb hN _ hj).2]
  cases i <;> cases j <;> simp_all [successor,edges,rowNat,colNat] <;> omega

def originalCol (p N j : ℕ) := if j<p then j+1 else if j+1=N then 0 else j+2

def forbidden (p N i j : ℕ) : Prop :=
  originalCol p N j=i+1 ∨ originalCol p N j=(if i+1=N then 0 else i+2)

theorem forbidden_iff {p q i j : ℕ} (_hp : 0<p) (hq : 0<q) (hi : i<p+q) (hj : j<p+q) :
    forbidden p (p+q) i j ↔
      (i<p ∧ j<p ∧ (i=j ∨ j=i+1)) ∨
      (p ≤ i ∧ p ≤ j ∧ (i=j ∨ i=j+1)) := by
  unfold forbidden originalCol
  split_ifs <;> constructor <;> intro hx <;> try omega
  all_goals simp_all <;> omega

theorem occurs {p q i j : ℕ} (hp : 0<p) (hq : 0<q) (hi : i<p+q) (hj : j<p+q) :
    forbidden p (p+q) i j ↔ ∃ e∈edges (2*p) (2*q), rowNat p e=i ∧ colNat p e=j := by
  rw [forbidden_iff hp hq hi hj]
  constructor
  · rintro (⟨h₁,h₂,h|h⟩|⟨h₁,h₂,h|h⟩)
    · exact ⟨.inl (2*i),by simp [edges]; omega,by simp [rowNat,colNat]; omega⟩
    · exact ⟨.inl (2*i+1),by simp [edges]; omega,by simp [rowNat,colNat]; omega⟩
    · exact ⟨.inr (2*(i-p)),by simp [edges]; omega,by simp [rowNat,colNat]; omega⟩
    · exact ⟨.inr (2*(j-p)+1),by simp [edges]; omega,by simp [rowNat,colNat]; omega⟩
  · rintro ⟨e,he,rfl,rfl⟩
    cases e <;> simp_all [edges,rowNat,colNat] <;> omega

end
end Conjectures.Menage
