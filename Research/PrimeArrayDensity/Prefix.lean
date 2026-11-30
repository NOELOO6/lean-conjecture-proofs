module
public import Rows
@[expose] public section
namespace PrimeArray.Prefix
open OMA.S_oeis_a117351
def coords : Array (ℕ × ℕ) := #[(0,0),(0,1),(1,0),(2,0),(1,1),(0,2),(0,3),(1,2),(2,1),(3,0),(4,0),(3,1),(2,2),(1,3),(0,4),(0,5),(1,4),(2,3),(3,2),(4,1),(5,0)]
def vals : Array ℕ := #[1,2,3,4,8,10,6,12,15,7,5,24,18,14,22,20,16,30,28,26,13]
def coord (i : ℕ) := coords.getD i (0,0)
def raw (i : ℕ) := vals.getD i 0
def tab (r c : ℕ) := raw (position r c)
theorem rank (i : Fin 21) : position (coord i).1 (coord i).2 = i := by
  revert i; decide +kernel

abbrev cand (i : ℕ) (x : ℕ) : Prop :=
  0<x ∧ (∀ j : Fin i, raw j ≠ x) ∧
  (0<(coord i).2 → (row tab (coord i).1 (coord i).2+x).Prime) ∧
  (0<(coord i).1 → 2≤col tab (coord i).1 (coord i).2+x ∧ ¬(col tab (coord i).1 (coord i).2+x).Prime)

theorem eligible (i : Fin 21) (x : ℕ) :
    Eligible tab (coord i).1 (coord i).2 x ↔ cand i x := by
  constructor
  · rintro ⟨pos,fresh,hr,hc⟩
    refine ⟨pos,fun j => ?_,hr,hc⟩
    let k : Fin 21 := ⟨j,lt_trans j.isLt i.isLt⟩
    have pr := rank k
    have hi := rank i
    have e := fresh (coord k).1 (coord k).2 (by rw [pr,hi]; exact j.isLt)
    simpa only [tab,pr] using e
  · rintro ⟨pos,fresh,hr,hc⟩
    refine ⟨pos,fun r c h => ?_,hr,hc⟩
    rw [rank i] at h
    exact fresh ⟨position r c,h⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem verify : ∀ i : Fin 21, cand i (raw i) ∧ ∀ x : Fin (raw i), ¬cand i x := by
  decide +kernel

theorem agrees (r c : ℕ) (h : position r c<21) : arr r c=tab r c := by
  suffices H : ∀ n, ∀ r c, position r c=n → n<21 → arr r c=tab r c from H _ r c rfl h
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro r c he hl
    let i : Fin 21 := ⟨n,hl⟩
    have eqc := position_injective (he.trans (rank i).symm)
    have eqset : ∀ x, Eligible arr r c x ↔ Eligible tab r c x := eligible_congr (fun a b e =>
      ih (position a b) (e.trans_eq he) a b rfl (e.trans (he ▸ hl)))
    have ec (x : ℕ) : Eligible arr r c x ↔ cand i x := by
      rw [eqset,eqc.1,eqc.2];exact eligible i x
    have hx := (ec _).mpr (verify i).1
    have least := greedy_at ⟨_,hx⟩
    have ub := least.2 hx
    have lb : raw i≤arr r c := by
      by_contra! lt
      exact (verify i).2 ⟨_,lt⟩ ((ec _).mp least.1)
    change arr r c=raw (position r c)
    rw [he]
    exact le_antisymm ub lb

theorem small_separate : ∀ r : Fin 5, 0<r.val → tab r 0≠col tab r 1 := by
  decide +kernel

theorem small_col {r : ℕ} (pos : 0<r) (h : r<5) : arr r 0≠col arr r 1 := by
  have sz (i j : ℕ) (lt : i+j<6) : position i j<21 :=
    (position_bounds i j).2.trans_le ((base_mono lt).trans_eq (by decide : base 6=21))
  rw [agrees _ _ (sz _ _ (by omega))]
  have eq : col arr r 1=col tab r 1 := Finset.sum_congr rfl (fun i hi =>
    agrees _ _ (sz _ _ (by have := Finset.mem_range.mp hi;omega)))
  rw [eq]
  exact small_separate ⟨r,h⟩ pos
theorem first_five : col arr 5 1=75 := by
  have eq : col arr 5 1=col tab 5 1 := Finset.sum_congr rfl (fun i hi => agrees i 1
    ((position_bounds i 1).2.trans_le ((base_mono (by have := Finset.mem_range.mp hi;omega : i+1+1≤6)).trans_eq (by decide : base 6=21))))
  rw [eq];decide +kernel
end PrimeArray.Prefix
