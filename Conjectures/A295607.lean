module

public import Conjectures.PseudoprimePeriod
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Data.Nat.Log
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Order.Interval.Finset.Nat

/-! # Missing odd offsets of base-two Fermat pseudoprimes

The offsets in one explicit arithmetic progression are all odd. For
each exponent class modulo 72, a small divisor of the putative
pseudoprime also witnesses failure of the base-two Fermat congruence.
The finite certificate covers all 72 classes, and modular periodicity
extends each check to all exponents in that class.
-/

@[expose] public section
namespace Conjectures.PseudoprimeGap

/-- A composite integer passing the base-two Fermat congruence. -/
def BaseTwoPseudoprime (n : ℕ) := 1 < n ∧ ¬n.Prime ∧ 2^(n-1) ≡ 1 [MOD n]

def offset (n : ℕ) := n-2^(Nat.log 2 n)
def start : ℕ := 137803200435570871
def stride : ℕ := 325089121192977960

def divisors : List (ℕ×ℕ) :=
  [(5,4),(7,3),(9,6),(13,12),(17,8),(19,18),(37,36),(73,9),(109,36),(241,24),(433,72)]

def Valid (r : ℕ) (p : ℕ×ℕ) : Prop :=
  p.1∣stride ∧ p.2∣stride ∧
  2^(3+72) ≡ 2^3 [MOD p.1] ∧ 2^(3+72) ≡ 2^3 [MOD p.2] ∧
  2^p.2 ≡ 1 [MOD p.1] ∧ 2^(3+r)+start ≡ 0 [MOD p.1] ∧
  ¬2^((2^(3+r)+(start-1))%p.2) ≡ 1 [MOD p.1]

instance (r : ℕ) (p : ℕ×ℕ) : Decidable (Valid r p) := by unfold Valid;infer_instance

set_option maxRecDepth 16384 in
/-- Every check is an exact integer calculation performed by the Lean kernel. -/
theorem cover : ∀ j : Fin 72,divisors.any (fun p => decide (Valid j.val p))=true := by
  decide +kernel

theorem fails (k i : ℕ) (hk : 3 ≤ k) : ¬2^(2^k+(start+stride*i)-1) ≡ 1 [MOD 2^k+(start+stride*i)] := by
  let j : Fin 72 := ⟨(k-3)%72,Nat.mod_lt _ (by decide)⟩
  obtain ⟨p,_,hc⟩:=List.any_eq_true.mp (cover j)
  have h : Valid j.val p := of_decide_eq_true hc
  obtain ⟨hqM,htM,hq,ht,ord,factor,bad⟩:=h
  have e:=fermat_obstruction (D:=start) (M:=stride) (s:=3) (k:=k-3) (L:=72) i
    (by decide) hqM htM hq ht ord factor bad
  rwa [show 3+(k-3)=k by omega] at e

theorem missing (i n : ℕ) (hn : BaseTwoPseudoprime n) : offset n≠start+stride*i := by
  intro e
  let k:=Nat.log 2 n
  have hn' : 1 < n := hn.1
  have low : 2^k ≤ n := Nat.pow_log_le_self 2 (by omega)
  have high : n < 2^k*2 := by simpa only [pow_succ] using Nat.lt_pow_succ_log_self (by decide : 1 < 2) n
  change n-2^k=start+stride*i at e
  have sa : 8 ≤ start := by decide
  have hk : 3 ≤ k := by
    by_contra! hk
    have r : 2^k ≤ 2^2 := Nat.pow_le_pow_right (by decide) (by omega)
    omega
  apply fails k i hk
  have en : 2^k+(start+stride*i)=n := by omega
  rw [en]
  exact hn.2.2

theorem odd_offset (i : ℕ) : Odd (start+stride*i) := by
  refine ⟨68901600217785435+162544560596488980*i,?_⟩
  unfold start stride
  omega

theorem missing_odd_distances :
    (∀ i : ℕ,Odd (start+stride*i) ∧
      ∀ n : ℕ,BaseTwoPseudoprime n → offset n≠start+stride*i) ∧
    Set.Infinite {d : ℕ | 0 < d ∧ Odd d ∧ ∀ n : ℕ,BaseTwoPseudoprime n → offset n≠d} := by
  refine ⟨fun i => ⟨odd_offset i,missing i⟩,?_⟩
  apply Set.infinite_of_forall_exists_gt
  intro N
  exact ⟨start+stride*N,⟨by unfold start stride;omega,odd_offset N,missing N⟩,
    by unfold start stride;omega⟩

#print axioms missing_odd_distances
end Conjectures.PseudoprimeGap
