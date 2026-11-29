module

public import Conjectures.FourSquareBalance

/-! # Finite four-square witnesses for the record proof

Each packed integer gives four nonnegative coordinates in base 64,
in increasing order. Lean checks the sum of their squares and the
upper bounds used in the proof. The table covers 0 through 4607.
-/

@[expose] public section
namespace Conjectures.FourSquareBalance

def exception (n : ℕ) := (n≤269 ∧ n%2=1) ∨ n=6 ∨ n=14 ∨ n=30 ∨ n=44 ∨ n=46 ∨ n=62
def earlyMax (n : ℕ) := if n<11 then 0 else if n<53 then 1 else if n<96 then 2
  else if n<224 then 3 else if n<384 then 4 else if n<896 then 6 else if n<1536 then 9 else 12

def certified (n v : ℕ) : Prop :=
  let a:=v%64
  let b:=v/64%64
  let c:=v/4096%64
  let d:=v/262144
  a^2+b^2+c^2+d^2=n ∧ a≤d ∧ b≤d ∧ c≤d ∧
    (n%8=0 ∨ exception n ∨ 324*d^2≤169*n) ∧ (2816≤n ∨ d-ceiling n≤earlyMax n)
instance (n v : ℕ) : Decidable (certified n v) := by unfold certified exception;infer_instance

def readCode (packed j : ℕ) := (packed >>> (24*j))%16777216
def validChunk (base packed : ℕ) : Bool :=
  (List.range 64).all (fun i => decide (certified (base+i) (readCode packed i)))

theorem chunk_spec {base packed : ℕ} (h : validChunk base packed=true)
    {j : ℕ} (hj : j<64) : certified (base+j) (readCode packed j) := by
  have e:=(List.all_eq_true.mp h) j (List.mem_range.mpr hj)
  exact of_decide_eq_true e

end Conjectures.FourSquareBalance
