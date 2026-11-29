import Mathlib

/-!
# Intervals in a Hochschild triword poset
Source: https://oeis.org/A081278 (Frédéric Chapoton, February 2026).
The entry asks for a related poset of size A001792(n), without specifying
its order or defining it uniquely. We exhibit one concretely. In the ordinary
Hochschild lattice of length n+1, take the interval from 100...0 to 122...2.
Deleting its initial 1 leaves the ternary words with no zero before a one,
ordered componentwise. Intervals are comparable pairs, encoded without
duplication by zipping their two words. The sequence on the other side is
the binomial transform of the independent formula for A001793, shifted
from its offset one. The poset size and its identification with the stated
interval of the Hochschild lattice are both included in the theorem.
-/

namespace OMA.S_oeis_a081278

open Finset

abbrev Digit := Fin 3

abbrev Col := Digit × Digit

abbrev Phase := Fin 3

def Valid (blocked : Bool) (s : List Digit) : Prop :=
  s.Pairwise (fun a b => a=0 → b≠1) ∧ (blocked=true → (1:Digit)∉s)

def blockedL (q : Phase) : Bool := q != 0

def blockedR (q : Phase) : Bool := q == 2

def letters (q : Phase) : List Col :=
  if q=0 then [(0,0),(0,1),(0,2),(1,1),(1,2),(2,2)]
  else if q=1 then [(0,0),(0,1),(0,2),(2,2)]
  else [(0,0),(0,2),(2,2)]

def next (q : Phase) (c : Col) : Phase :=
  if blockedR q || c.2==0 then 2 else if blockedL q || c.1==0 then 1 else 0

def intervals (n : ℕ) (q : Phase) : List (List Col) :=
  match n with
  | 0 => [[]]
  | n+1 => (letters q).flatMap fun c => (intervals n (next q c)).map (c::·)

def Comparable (q : Phase) (w : List Col) : Prop :=
  (∀ c∈w,c.1 ≤ c.2) ∧ Valid (blockedL q) (w.map Prod.fst) ∧ Valid (blockedR q) (w.map Prod.snd)

def count (n : ℕ) (q : Phase) : ℤ := (intervals n q).length

def cheb : ℕ → ℤ
  | 0 => 1
  | 1 => 5
  | k+2 => ((k:ℤ)+3)*(k+6)*2^k

def bin (n : ℕ) (f : ℕ → ℤ) := ∑ i∈range (n+1),(n.choose i:ℤ)*f i

def digits (b : Bool) : List Digit := if b then [0,2] else [0,1,2]

def words : ℕ → Bool → List (List Digit)
  | 0,_ => [[]]
  | n+1,b => (digits b).flatMap fun x => (words n (b || x==0)).map (x::·)

def Hochschild (n : ℕ) (w : List Digit) :=
  w.length=n ∧ w.head?≠some 2 ∧ Valid false w

def Below := List.Forall₂ (fun a b : Digit => a ≤ b)

theorem main :
    (∀ n,bin n cheb=count n 0) ∧
    (∀ n w,w∈intervals n 0 ↔ w.length=n ∧ Comparable 0 w) ∧
    (∀ n,(intervals n 0).Nodup ∧ (words n false).Nodup) ∧
    (∀ n w,w∈words n false ↔ w.length=n ∧ Valid false w) ∧
    (∀ n,2*((words n false).length:ℤ)=((n:ℤ)+2)*2^n) ∧
    (∀ n w,(Hochschild (n+1) w ∧ Below (1::List.replicate n 0) w ∧ Below w (1::List.replicate n 2)) ↔
      ∃ t,w=1::t ∧ t.length=n ∧ Valid false t) ∧
    ∀ w : List Col,Below (1::w.map Prod.fst) (1::w.map Prod.snd) ↔ ∀ c∈w,c.1 ≤ c.2 := by
  sorry

end OMA.S_oeis_a081278
