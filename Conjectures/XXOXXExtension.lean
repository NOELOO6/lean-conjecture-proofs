module

public import Conjectures.XXOXXPotential

/-! # Translation of a whole edge neighbourhood

At index seven every neighbour already belongs to a chart permitting
the same ray. Each move changes both period coordinates by at most one.
Checking these boundary strips therefore covers all edges, including
those crossing between two sectors.
-/

@[expose] public section
namespace Conjectures.XXOXX

def shifted (p : Point) (a b : Fin 3) : Point := (p.1+offset a,p.2+offset b)

def chart (f : Face) (i j : ℕ) (a b : Fin 3) : Coord :=
  decode (shifted (point (.face f i j)) a b)

private def Strip (f : Face) : Prop :=
  ∀ (k : Fin 8) (a b : Fin 3),
    Allows (chart f 7 k.val a b) f.first ∧ Allows (chart f k.val 7 a b) f.second

private instance (f : Face) : Decidable (Strip f) := by unfold Strip; infer_instance

set_option maxHeartbeats 4000000 in
private theorem strips (f : Face) : Strip f := by cases f <;> decide +kernel

theorem extend_chart (o : Base) (t : Kind) (f : Face) (i j : ℕ) (a b : Fin 3) :
    potential o t (chart f i j a b) =
      potential o t (chart f (min i 7) (min j 7) a b) +
      (i-7)*f.first.cost+(j-7)*f.second.cost := by
  let q := chart f (min i 7) (min j 7) a b
  have h₁ : i-7=0 ∨ Allows q f.first := by
    by_cases h : i≤7
    · exact Or.inl (by omega)
    · right
      dsimp [q]
      rw [show min i 7=7 by omega]
      exact (strips f (⟨min j 7,by omega⟩ : Fin 8) a b).1
  have h₂ : j-7=0 ∨ Allows q f.second := by
    by_cases h : j≤7
    · exact Or.inl (by omega)
    · right
      dsimp [q]
      rw [show min j 7=7 by omega]
      exact (strips f (⟨min i 7,by omega⟩ : Fin 8) a b).2
  let q' := push q f.first (i-7)
  have h₂' : j-7=0 ∨ Allows q' f.second := h₂.imp_right (fun h => allows_push h _ _)
  have hp : point (push q' f.second (j-7))=shifted (point (.face f i j)) a b := by
    rw [point_push _ _ _ h₂',show point q'=advance (point q) f.first (i-7) from point_push _ _ _ h₁]
    dsimp only [q,chart]
    rw [point_decode]
    have hi : (i:ℤ)=(min i 7:ℕ)+(i-7:ℕ) := by omega
    have hj : (j:ℤ)=(min j 7:ℕ)+(j-7:ℕ) := by omega
    apply Prod.ext <;> dsimp only [advance,point,shifted] <;>
      first | linear_combination -f.first.vec.1*hi - f.second.vec.1*hj
            | linear_combination -f.first.vec.2*hi - f.second.vec.2*hj
  have hc : chart f i j a b=push q' f.second (j-7) := by
    unfold chart
    rw [← hp,decode_point]
  rw [hc,potential_push _ _ _ _ _ h₂']
  dsimp only [q']
  rw [potential_push _ _ _ _ _ h₁]

end Conjectures.XXOXX
