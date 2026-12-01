import PrimeWeightSum

namespace FiroozCount.PrimeWeights
open Finset
open scoped BigOperators

/-- A block stores the total weights, the number of primes, and the dot product
using prime counts relative to the beginning of that block. -/
structure Chunk (R : Type*) where
  mass : R
  primes : R
  dot : R
  deriving DecidableEq

variable {R : Type*} [CommSemiring R]

def join (a b : Chunk R) : Chunk R :=
  ⟨a.mass+b.mass, a.primes+b.primes, a.dot+b.dot+a.primes*b.mass⟩

theorem join_assoc (a b c : Chunk R) : join (join a b) c = join a (join b c) := by
  cases a; cases b; cases c
  simp only [join, Chunk.mk.injEq, add_mul, mul_add]
  constructor
  · ac_rfl
  constructor <;> ac_rfl

def checkBlock (weight : ℕ → R) (prime : ℕ → Bool) (start : ℕ) : ℕ → Chunk R
  | 0 => ⟨0,0,0⟩
  | n+1 =>
    let t := start+n
    let p : R := if prime t then 1 else 0
    join (checkBlock weight prime start n) ⟨weight t, p, p*weight t⟩

theorem checkBlock_append (weight : ℕ → R) (prime : ℕ → Bool) (s a b : ℕ) :
    checkBlock weight prime s (a+b) =
      join (checkBlock weight prime s a) (checkBlock weight prime (s+a) b) := by
  induction b with
  | zero => simp [checkBlock, join]
  | succ b ih =>
    rw [Nat.add_succ, checkBlock, ih, join_assoc]
    simp only [checkBlock, Nat.add_assoc]

/-- Every checked block can be joined using just its three numbers. The absolute
prime count before the block supplies the cross term for its weighted sum. -/
theorem checkBlock_sound (weight : ℕ → R) (prime : ℕ → Bool) (s n : ℕ)
    (correct : ∀ i < n, prime (s+i) = decide (s+i).Prime) :
    let a := checkBlock weight prime s n
    (s.primeCounting' : R) + a.primes = ((s+n).primeCounting' : R) ∧
    (s.primeCounting' : R)*a.mass + a.dot =
      ∑ i ∈ range n, weight (s+i) * ((s+i).primeCounting : R) := by
  induction n with
  | zero => simp [checkBlock]
  | succ n ih =>
    obtain ⟨hc, hd⟩ := ih (fun i hi => correct i (Nat.lt_succ_of_lt hi))
    let a := checkBlock weight prime s n
    let p : R := if prime (s+n) then 1 else 0
    have advance : ((s+n).primeCounting' : R) + p = ((s+n+1).primeCounting' : R) := by
      change ((Nat.count Nat.Prime (s+n) : ℕ) : R) + p = ((Nat.count Nat.Prime (s+n+1) : ℕ) : R)
      rw [Nat.count_succ]
      simp only [Nat.cast_add, p, correct n (Nat.lt_succ_self n)]
      split <;> simp_all
    have hc' : (s.primeCounting' : R) + a.primes = ((s+n).primeCounting' : R) := hc
    have last : (s.primeCounting' : R) + a.primes + p = ((s+n).primeCounting : R) :=
      (congrArg (· + p) hc').trans advance
    change (s.primeCounting' : R) + (a.primes+p) = _ ∧
      (s.primeCounting' : R)*(a.mass+weight (s+n)) +
      (a.dot+p*weight (s+n)+a.primes*weight (s+n)) = _
    constructor
    · rw [←add_assoc, ←Nat.add_assoc]
      exact (congrArg (· + p) hc').trans advance
    · rw [sum_range_succ, ←hd, ←last]
      change _ = (s.primeCounting' : R)*a.mass+a.dot +
        weight (s+n)*((s.primeCounting' : R)+a.primes+p)
      simp only [mul_add]
      rw [mul_comm (weight (s+n)) (s.primeCounting' : R),
        mul_comm (weight (s+n)) a.primes, mul_comm (weight (s+n)) p]
      ac_rfl

end FiroozCount.PrimeWeights
#print axioms FiroozCount.PrimeWeights.checkBlock_sound
