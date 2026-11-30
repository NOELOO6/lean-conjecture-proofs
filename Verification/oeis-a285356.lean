import Mathlib

/-!
# OEIS A285356

Hartmut F. W. Höft’s four conjectures on nonincreasing rows of A237591. The inequality n ≤ k(k+1) gives the lower endpoint of the range for the final small entries. The positive row indices are used throughout.

Source: https://oeis.org/A285356.
-/

namespace OMA.S_oeis_a285356
open Finset


def tri (k : ℕ) := k*(k+1)/2
def base (k : ℕ) := k*(k-1)/2

def levels (n k : ℕ) := (n-base k)/k
def run (n k : ℕ) := levels n k-levels n (k+1)
def rank (n : ℕ) := Nat.findGreatest (fun k => tri k≤n) n

def listed : List ℕ :=
  [1,2,3,4,5,6,7,8,9,10,11,12,13,15,16,17,18,19,21,22,23,24,26,28,29,30,
   31,32,36,37,38,40,41,45,46,47,48,51,55,57,58,59,66,67,70,71,78,79,80,
   84,92,93,94,108,109,120,136,137,155]

def rowSize (n : ℕ) := ((8*n+1).sqrt-1)/2
def noninc (n : ℕ) := ∀ j, 2≤j → j≤rank n → run n j≤run n (j-1)

def position (n : ℕ) := rowSize n-rowSize (tri (rowSize n+1)-1-n)

def validStep (n k : ℕ) := 2≤k ∧ k≤rowSize n ∧ run n (k-1)=1 ∧ run n k=2
def allowed (n k : ℕ) := n≤k*(k+1) ∨ (n=174 ∧ k=12) ∨ (n=231 ∧ k=14)

theorem main :
    listed.length=59 ∧ listed.Nodup ∧
    (∀ n : ℕ, (0<n ∧ noninc n) ↔ n∈listed) ∧
    (∀ n k : ℕ, 0<n → 1≤k → n≤k*(k+1) → k≤rank n → run n k=1 ∨ run n k=2) ∧
    (∀ n : ℕ, 155<n → ∃ k, validStep n k ∧ allowed n k) ∧
    (∀ n : ℕ, 231<n → validStep n (position n) ∧
      ∀ j : ℕ, position n<j → j≤rank n → run n j=1) := by
  sorry

end OMA.S_oeis_a285356
