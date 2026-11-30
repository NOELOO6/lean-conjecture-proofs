import Mathlib

/-! Definitions from Aryan-Poonacha’s proposed translation, LeftToSolve PR #118468.
Source: https://mathoverflow.net/questions/437509 -/

namespace Conjectures.KurkovCypress

open scoped BigOperators

def lowBits : ℕ → ℕ → List Bool
  | 0, _ => []
  | d + 1, k => decide (k % 2 = 1) :: lowBits d (k / 2)

def clearFirst : List Bool → List Bool
  | [] => []
  | true :: w => false :: w
  | false :: w => false :: clearFirst w

def aBits : ℕ → List Bool → ℕ
  | 0, _ => 1
  | _ + 1, [] => 1
  | d + 1, true :: w => aBits d w
  | d + 1, false :: w =>
      aBits d w + (if true ∈ w then aBits d (clearFirst w) else 0)

def fillRun : List Bool → List Bool
  | [] => []
  | true :: w => true :: fillRun w
  | false :: w => true :: w

def fill : List Bool → List Bool
  | [] => []
  | false :: w => false :: fill w
  | true :: w => true :: fillRun w

noncomputable def row : ℕ → List Bool → Polynomial ℕ
  | 0, _ => 1 + Polynomial.X
  | _ + 1, [] => 1 + Polynomial.X
  | d + 1, false :: w => row d w
  | d + 1, true :: w =>
      let c := (w.count true + 2) * ((w.takeWhile (fun b => !b)).length + 1)
      Polynomial.C c * Polynomial.X * row d w + row d (fill w)

end Conjectures.KurkovCypress
