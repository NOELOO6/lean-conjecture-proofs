import StrongWindow
import DecadeTable
namespace FiroozCert
open Firoozbakht

def emptyState : ResidueState := ⟨0,0,0,0⟩

theorem chain_step {origin n span : ℕ} {a b : ResidueState} {row : List ℕ}
    (prev : walkMask emptyState (psFrom origin n)=a)
    (actual : psFrom (origin+n) span=row)
    (next : walkMask a row=b) :
    walkMask emptyState (psFrom origin (n+span))=b := by
  rw [psFrom_add,mask_append,prev,actual,next]

theorem member_range {lo n p : ℕ} (h : p∈psFrom lo n) : lo≤p ∧ p<lo+n := by
  induction n generalizing lo with
  | zero => simp [psFrom] at h
  | succ n ih =>
    rw [psFrom] at h
    split at h
    · obtain a|a:=List.mem_cons.mp h
      · omega
      · have := ih a;omega
    · have := ih h;omega

theorem certified_window {span : ℕ} {v : ResidueState}
    (upper : 10^16+1+span≤10^17)
    (walk : walkMask emptyState (psFrom (10^16+1) span)=v)
    (univ : majorityMask v.mask=2^2662-1)
    (gap : (initial From 2).gap=0 ∨ (initial From 2).gap= -1) :
    ∃ k : ℕ, 1≤k ∧ k≠3 ∧ k%3≠1 ∧ ∀ m, ¬(primeConcat k m).Prime := by
  have lower : 4≤From :=
    (show 4≤below 1 by rw [below_one]).trans
      (Nat.count_monotone _ (by decide : 10^1≤10^16+1))
  apply cover_from_window lower _ (actual_block (10^16+1) span) _ _ gap
  · intro p h
    obtain ⟨lo,hi⟩ := member_range h
    rw [width_in_decade (e:=16) (by omega) (by omega)]
    decide
  · change majorityMask (walkMask emptyState _).mask=_
    rw [walk,univ]

end FiroozCert
#print axioms FiroozCert.certified_window
