import FastPower
import Mathlib.NumberTheory.LucasPrimality
namespace FiroozCert
-- The binary power and Lucas verifier follow the published A078680 and
-- mse-4756846.R1 certificates in lefttosolve2/open-math-agents.
def longPower (a n m : ℕ) : ℕ :=
  Nat.binaryRec (motive := fun _ => ℕ) (1 % m)
    (fun b _ t => (if b then a * (t * t) else t * t) % m) n

theorem cast_longPower (a n m : ℕ) :
    (longPower a n m : ZMod m) = (a : ZMod m) ^ n := by
  induction n using Nat.binaryRec with
  | zero => simp [longPower, ZMod.natCast_mod]
  | bit b n ih =>
    unfold longPower
    rw [Nat.binaryRec_eq b n (Or.inl (by
      change ((1 % m) * (1 % m)) % m = 1 % m
      simpa only [one_mul] using (Nat.mul_mod 1 1 m).symm))]
    change (((if b then a * (longPower a n m * longPower a n m)
      else longPower a n m * longPower a n m) % m : ℕ) : ZMod m) =
      (a : ZMod m) ^ (n.bit b)
    rw [ZMod.natCast_mod]
    cases b
    · simp [Nat.bit, two_mul, pow_add, ih]
    · simp [Nat.bit, pow_add, ih, mul_comm, pow_mul, pow_two]

theorem longPower_lt (a n m : ℕ) (hm : 0 < m) : longPower a n m < m := by
  induction n using Nat.binaryRec with
  | zero => exact Nat.mod_lt _ hm
  | bit b n _ =>
    unfold longPower
    rw [Nat.binaryRec_eq b n (Or.inl (by
      change ((1 % m) * (1 % m)) % m = 1 % m
      simpa only [one_mul] using (Nat.mul_mod 1 1 m).symm))]
    exact Nat.mod_lt _ hm

def modPower (a n m : ℕ) := if n < 72057594037927936 then FiroozArithmetic.powerLoop 56 a n m 1 else longPower a n m

theorem cast_modPower (a n m : ℕ) : (modPower a n m : ZMod m) = (a:ZMod m)^n := by
  unfold modPower
  split
  · rename_i h
    simpa using FiroozArithmetic.powerLoop_cast (a:=a) (r:=1) (m:=m) (k:=56) (by exact h : n < 2^56)
  · exact cast_longPower _ _ _

theorem modPower_lt (a n m : ℕ) (hm : 0 < m) : modPower a n m < m := by
  unfold modPower
  split
  · exact FiroozArithmetic.powerLoop_lt hm
  · exact longPower_lt a n m hm

private theorem mem_prime_factors {q : ℕ} (hq : q.Prime) (factors : List ℕ)
    (hf : ∀ d ∈ factors, Nat.Prime d) (h : q ∣ factors.prod) : q ∈ factors := by
  induction factors with
  | nil => exact (hq.not_dvd_one h).elim
  | cons d ds ih =>
    rcases hq.dvd_mul.mp (show q ∣ d * ds.prod from h) with hd | hd
    · exact List.mem_cons.mpr (Or.inl
        ((Nat.prime_dvd_prime_iff_eq hq (hf d (by simp))).mp hd))
    · exact List.mem_cons.mpr (Or.inr (ih (fun x hx => hf x (by simp [hx])) hd))

private theorem prime_from_factors (N a : ℕ) (factors : List ℕ) (hN : 1 < N)
    (hprod : factors.prod = N - 1) (hf : ∀ d ∈ factors, Nat.Prime d)
    (hfirst : modPower a (N - 1) N = 1)
    (hrest : ∀ d ∈ factors, modPower a ((N - 1) / d) N ≠ 1) : N.Prime := by
  apply lucas_primality N (a : ZMod N)
  · simpa only [hfirst, Nat.cast_one] using (cast_modPower a (N - 1) N).symm
  · intro q hq hd hpow
    have hmem := mem_prime_factors hq factors hf (hprod.symm ▸ hd)
    have hcast : (modPower a ((N - 1) / q) N : ZMod N) = (1 : ℕ) := by
      rw [cast_modPower, Nat.cast_one, hpow]
    have hcong := (ZMod.natCast_eq_natCast_iff _ _ _).mp hcast
    have hlt : modPower a ((N - 1) / q) N < N := modPower_lt a _ N (by omega)
    exact hrest q hmem (by
      simpa only [Nat.ModEq, Nat.mod_eq_of_lt hlt,
        Nat.mod_eq_of_lt hN] using hcong)


private def AllPrime : List ℕ → Prop
  | [] => True
  | q :: qs => q.Prime ∧ AllPrime qs

private theorem allPrime_mem {qs : List ℕ} (h : AllPrime qs) {q : ℕ} (hq : q ∈ qs) : q.Prime := by
  induction qs with
  | nil => simp at hq
  | cons a xs ih =>
    rcases List.mem_cons.mp hq with rfl | hm
    · exact h.1
    · exact ih h.2 hm

private def checkLucas (p g : ℕ) (fs : List ℕ) : Bool :=
  decide (1 < p) && (fs.prod == p-1) && (modPower g (p-1) p == 1) &&
    fs.all (fun r => modPower g ((p-1)/r) p != 1)

private theorem certify (p g : ℕ) (fs : List ℕ) (hf : AllPrime fs)
    (hc : checkLucas p g fs = true) : p.Prime := by
  simp only [checkLucas, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq,
    List.all_eq_true, bne_iff_ne] at hc
  exact prime_from_factors p g fs hc.1.1.1 hc.1.1.2 (fun _ hd => allPrime_mem hf hd) hc.1.2 hc.2


/-- Low-bit-first Elias gamma code. An invalid stream cannot authorize a prime. -/
def gammaLoop : ℕ → ℕ → ℕ → ℕ × ℕ
  | 0, _, _ => (0,0)
  | fuel+1, c, k => if c%2=0 then gammaLoop fuel (c/2) (k+1)
    else (2^k + (c/2)%2^k, (c/2)/2^k)

def gamma (c : ℕ) := gammaLoop 60 c 0

def stripPower (q : ℕ) : ℕ → ℕ → List ℕ → ℕ × List ℕ
  | 0, x, acc => (x,acc)
  | t+1,x,acc => if x%q = 0 then stripPower q t (x/q) (q::acc) else (x,acc)

def stripList : List ℕ → ℕ → List ℕ → ℕ × List ℕ
  | [], x, acc => (x,acc)
  | q::qs,x,acc => let u := stripPower q 55 x acc; stripList qs u.1 u.2

def smallDivisors : List ℕ := [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97]

def largeDivisors : ℕ → ℕ → ℕ → List ℕ × ℕ
  | 0, x, c => ([x],c)
  | t+1,x,c => if x=1 then ([],c) else if c%2=0 then ([x],c/2) else
      let a := gamma (c/2)
      let q := 2*a.1-1
      let rest := largeDivisors t (x/q) a.2
      (q::rest.1,rest.2)

def consume (test : ℕ → ℕ → Option ℕ) : List ℕ → ℕ → Option ℕ
  | [], c => some c
  | q::qs,c => (test q c).bind (consume test qs)

theorem consume_sound {test : ℕ → ℕ → Option ℕ}
    (ok : ∀ q c d, test q c = some d → q.Prime) {fs : List ℕ} {c d : ℕ}
    (h : consume test fs c = some d) : AllPrime fs := by
  induction fs generalizing c with
  | nil => exact True.intro
  | cons q qs ih =>
    simp only [consume] at h
    cases e : test q c with
    | none => simp [e] at h
    | some c' =>
      exact ⟨ok _ _ _ e, ih (by simpa [e] using h)⟩

structure ProofNode where
  g : ℕ
  factors : List ℕ
  rest : ℕ

def parseNode (p c : ℕ) : ProofNode :=
  let a := gamma c
  let s := stripList smallDivisors (p-1) []
  let l := largeDivisors 11 s.1 a.2
  ⟨a.1+1,s.2 ++ l.1,l.2⟩

def checkNode (sub : ℕ → ℕ → Option ℕ) (p : ℕ) (node : ProofNode) : Option ℕ :=
  if checkLucas p node.g node.factors then consume sub node.factors node.rest else none

theorem checkNode_sound {sub : ℕ → ℕ → Option ℕ} (ok : ∀ q c d, sub q c = some d → q.Prime)
    {p d : ℕ} {node : ProofNode} (h : checkNode sub p node = some d) : p.Prime := by
  unfold checkNode at h
  split at h
  · rename_i hc
    exact certify p node.g node.factors (consume_sound ok h) hc
  · contradiction

/-- Recursive certificate checker. The untrusted data chooses witnesses and factorizations. -/
def check : ℕ → ℕ → ℕ → Option ℕ
  | 0,p,c => if p≤1021 && decide p.Prime then some c else none
  | t+1,p,c => if p≤1021 then (if p.Prime then some c else none) else
      checkNode (check t) p (parseNode p c)

theorem check_sound {t p c d : ℕ} (h : check t p c = some d) : p.Prime := by
  induction t generalizing p c d with
  | zero =>
    simp only [check] at h
    split at h
    · rename_i h'
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h'
      exact h'.2
    · contradiction
  | succ t ih =>
    simp only [check] at h
    split at h
    · split at h <;> first | assumption | contradiction
    · exact checkNode_sound (fun _ _ _ ht => ih ht) h
end FiroozCert
#print axioms FiroozCert.check_sound
