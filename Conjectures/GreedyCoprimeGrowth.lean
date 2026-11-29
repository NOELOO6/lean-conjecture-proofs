module

public import Conjectures.CoprimeGapBounds
public import Mathlib.Order.ConditionallyCompleteLattice.Indexed

/-! # Adding the first two reduced residues after the last term -/
@[expose] public section
namespace Conjectures.CoprimeGaps
noncomputable section

def next (p s : ℕ) := sInf {x : ℕ | p<x ∧ x.Coprime s}

def step (st : ℕ×ℕ) : ℕ×ℕ :=
  let x := next st.1 st.2
  let y := next x st.2
  (x+y,st.2+(x+y))

def state (seed : ℕ) : ℕ → ℕ×ℕ
  | 0 => (seed,1+seed)
  | i+1 => step (state seed i)

def term (seed n : ℕ) := if n=1 then 1 else if n=2 then seed else (state seed (n-2)).1

theorem next_spec (p s : ℕ) (hs : 0<s) :
    p<next p s ∧ (next p s).Coprime s ∧ next p s≤p+window s := by
  obtain ⟨x,hx,hb,hd⟩ := window_hit s p hs
  have h := Nat.sInf_mem (s:={x : ℕ | p<x ∧ x.Coprime s}) ⟨x,hx,hd⟩
  exact ⟨h.1,h.2,(Nat.sInf_le (s:={x : ℕ | p<x ∧ x.Coprime s}) ⟨hx,hd⟩).trans hb⟩

theorem next_eq {p s x : ℕ} (hs : 0<s) (hp : p<x) (hx : x.Coprime s)
    (hb : ∀ i, p < i → i < x → ¬i.Coprime s) : next p s=x := by
  apply le_antisymm (Nat.sInf_le (s:={x : ℕ | p<x ∧ x.Coprime s}) ⟨hp,hx⟩)
  by_contra! bad
  have h := next_spec p s hs
  exact hb _ h.1 bad h.2.1

theorem step_bounds (p s : ℕ) (hs : 0<s) :
    2*p≤(step (p,s)).1 ∧ (step (p,s)).1≤2*p+3*window s := by
  have h := next_spec p s hs
  have h' := next_spec (next p s) s hs
  change _≤next p s+next (next p s) s ∧ next p s+next (next p s) s≤_
  omega

theorem state_bounds (seed : ℕ) (hseed : 1 ≤ seed) (i : ℕ) :
    0<(state seed i).2 ∧ (state seed i).2 ≤ 2*(state seed i).1 := by
  induction i with
  | zero => simp [state];omega
  | succ i ih =>
    rcases h : state seed i with ⟨p,s⟩
    rw [h] at ih
    have b := (step_bounds p s ih.1).1
    rw [state,h]
    change 0<s+(step (p,s)).1 ∧ s+(step (p,s)).1≤2*(step (p,s)).1
    dsimp only at ih;omega

theorem increment (seed i : ℕ) (hseed : 1 ≤ seed) :
    let a := (state seed i).1
    let b := (state seed (i+1)).1
    2*a≤b ∧ (b-2*a)^2 ≤ (72*16^16)*a := by
  obtain ⟨ps,sp⟩ := state_bounds seed hseed i
  obtain ⟨lo,hi⟩ := step_bounds (state seed i).1 (state seed i).2 ps
  have w := window_sq (state seed i).2 ps
  rw [state]
  dsimp only
  rw [Prod.mk.eta] at lo hi
  refine ⟨lo,?_⟩
  calc
    _ ≤ (3*window (state seed i).2)^2 := Nat.pow_le_pow_left (by omega) _
    _ ≤ _ := by nlinarith

end
end Conjectures.CoprimeGaps
