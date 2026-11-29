module

public import Conjectures.GreedyCoprimeGrowth

/-! # A certified finite evaluator for the two greedy sequences -/
@[expose] public section
namespace Conjectures.CoprimeGaps

def seek (s p : ℕ) : ℕ → Option ℕ
  | 0 => none
  | k+1 => if (p+1).Coprime s then some (p+1) else seek s (p+1) k

theorem seek_spec {s p k x : ℕ} (e : seek s p k=some x) :
    p<x ∧ x.Coprime s ∧ ∀ i, p < i → i < x → ¬i.Coprime s := by
  induction k generalizing p with
  | zero => simp [seek] at e
  | succ k ih =>
    rw [seek] at e
    split at e
    · obtain rfl := Option.some.inj e
      exact ⟨by omega,by assumption,by intros;omega⟩
    · obtain ⟨hp,hc,hs⟩ := ih e
      refine ⟨by omega,hc,?_⟩
      intro i hi hi'
      by_cases h : i=p+1
      · subst i;assumption
      · exact hs i (by omega) hi'

def runStep (v : ℕ×ℕ) : Option (ℕ×ℕ) := do
  let x ← seek v.2 v.1 16
  let y ← seek v.2 x 16
  return (x+y,v.2+(x+y))

def run (seed : ℕ) : ℕ → Option (ℕ×ℕ)
  | 0 => some (seed,1+seed)
  | i+1 => (run seed i).bind runStep

theorem runStep_sound {p s : ℕ} (hs : 0<s) {v : ℕ×ℕ}
    (e : runStep (p,s)=some v) : step (p,s)=v := by
  unfold runStep at e
  cases hx : seek s p 16 with
  | none => simp [hx] at e
  | some x =>
    cases hy : seek s x 16 with
    | none => simp [hx,hy] at e
    | some y =>
      obtain ⟨lx,cx,bx⟩ := seek_spec hx
      obtain ⟨ly,cy,by'⟩ := seek_spec hy
      simpa [step,next_eq hs lx cx bx,next_eq hs ly cy by'] using
        (show (x+y,s+(x+y))=v by simpa [hx,hy] using e)

theorem run_sound {seed : ℕ} (hs : 1 ≤ seed) (i : ℕ) {v : ℕ×ℕ}
    (e : run seed i=some v) : state seed i=v := by
  induction i generalizing v with
  | zero => simpa [run,state] using e
  | succ i ih =>
    rw [run] at e
    cases h : run seed i with
    | none => simp [h] at e
    | some u =>
      have hu := ih h
      have pos := (state_bounds seed hs i).1
      rw [hu] at pos
      rcases u with ⟨p,s⟩
      rw [state,hu]
      exact runStep_sound pos (by simpa [h] using e)

end Conjectures.CoprimeGaps
