import Mathlib

/-!
# OEIS A249223

Michel Pol’s column-period and partition questions. The width is the alternating sum of indicators for partitions into consecutive positive parts. A period starts at the first row that contains the column. Hartmut F. W. Höft gave prior results on the periods.

Source: https://oeis.org/A249223.
-/

namespace OMA.S_oeis_a249223
open Finset
noncomputable section

def tri (k : ℕ) := k*(k+1)/2
def base (k : ℕ) := k*(k-1)/2

/-- A partition of n into j consecutive positive integers has first part a
and total ja+j(j-1)/2. The first part determines the whole partition. -/
def occurs (n j : ℕ) := ∃ a : ℕ,0<a ∧ n=j*a+base j

def term (n j : ℕ) : ℤ := by classical exact if occurs n j then 1 else 0

def column (n : ℕ) : ℕ → ℤ
  | 0 => 0
  | k+1 => column n k + if (k+1)%2=1 then term n (k+1) else -term n (k+1)

def period (k p : ℕ) := ∀ n,tri k≤n → column (n+p) k=column n k

def cycle (k : ℕ) := (Icc 1 k).lcm id

def admissible (n s : ℕ) := 0<s ∧ s<n-s ∧ s∣n-s ∧ (n-s-s)∣n ∧ n/(n-s-s) ≤ s

instance (n s : ℕ) : Decidable (admissible n s) := inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _))

def twoParts (n : ℕ) := (range (n+1)).filter fun s => admissible n s

def threeToFive (n : ℕ) := ({3,4,5}:Finset ℕ).filter fun d => d∣n

theorem main :
    (∀ k p : ℕ,period k p ↔ cycle k∣p) ∧
    List.map cycle [1,2,3,4,5,6,7,8]=[1,2,6,12,60,60,420,840] ∧
    column 6 3=2 ∧ column 7 3=0 ∧
    (∀ n : ℕ,column (n+8) 3=([1,1,1,0,2,0]:List ℤ)[n%6]!) ∧
    (∀ n : ℕ,column (n+7) 3=([0,1,1,1,0,2]:List ℤ)[n%6]!) ∧
    (∀ n : ℕ,10≤n → column n 4=((twoParts n).card:ℤ)) ∧
    (∀ n : ℕ,15≤n → column n 5=((threeToFive n).card:ℤ)) := by
  sorry

end
end OMA.S_oeis_a249223
