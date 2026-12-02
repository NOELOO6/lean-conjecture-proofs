module
public import CensusTrialWheel
public import Mathlib.Data.Nat.Count
@[expose] public section

namespace FiroozCount.PrimeBatch

/-- This product contains a multiple of every prime up to 215879. -/
def trialProduct := 210 * (CensusTrialWheel.small 10 0 * CensusTrialWheel.small 2 256)

theorem covered {p : ℕ} (pr : p.Prime) (small : p ≤ 215879) : p ∣ trialProduct := by
  by_cases h : p ∣ 210
  · exact h.trans (dvd_mul_right _ _)
  have t := CensusTrialWheel.dvd_term (pr.coprime_iff_not_dvd.mpr h)
  let k := p / 210
  have limit : k < 1028 := by dsimp [k]; omega
  by_cases first : k < 1024
  · have a := CensusTrialWheel.dvd_small k 10 0 (by simp) (by simpa using first)
    exact t.trans (a.trans ((dvd_mul_right _ _).trans (dvd_mul_left _ _)))
  · have a := CensusTrialWheel.dvd_small k 2 256 (by norm_num; omega) (by simpa using limit)
    exact t.trans (a.trans ((dvd_mul_left _ _).trans (dvd_mul_left _ _)))

theorem prime_of_inverse {n product divisor inv : ℕ} (dv : n ∣ product)
    (lo : 2 ≤ n) (hi : n < 215880^2) (trial : divisor = trialProduct)
    (unit : (divisor*inv)%product = 1) : n.Prime := by
  by_contra hn
  let p := n.minFac
  have pp : p.Prime := Nat.minFac_prime (by omega)
  have square := Nat.minFac_sq_le_self (by omega : 0<n) hn
  have small : p ≤ 215879 := by
    by_contra! h
    exact hi.not_ge ((Nat.pow_le_pow_left (by omega : 215880≤p) 2).trans square)
  have d : p ∣ divisor := trial ▸ covered pp small
  have pm : p ∣ product := (Nat.minFac_dvd n).trans dv
  have one := (Nat.dvd_mod_iff pm).mpr (dvd_mul_of_dvd_left d inv)
  rw [unit] at one
  exact pp.not_dvd_one one

structure Segment where
  lo : ℕ
  hi : ℕ
  amount : ℕ
  product : ℕ
  ordered : Bool

def empty (lo : ℕ) : Segment := ⟨lo,lo,0,1,true⟩
def single (lo gap : ℕ) : Segment := ⟨lo,lo+gap+1,1,lo+gap,true⟩
def combine (l r : Segment) : Segment :=
  ⟨l.lo,r.hi,l.amount+r.amount,l.product*r.product,
   l.ordered && r.ordered && decide (l.hi≤r.lo)⟩

def Sound (b : Segment) := b.ordered=true → b.lo≤b.hi ∧
  ∀ (_prime : ∀ n,b.lo≤n → n<b.hi → n ∣ b.product → n.Prime),
    Nat.count Nat.Prime b.lo+b.amount ≤ Nat.count Nat.Prime b.hi

theorem empty_ok (lo : ℕ) : Sound (empty lo) := by
  intro _; exact ⟨le_rfl,fun _=>by simp [empty]⟩

theorem single_ok (lo gap : ℕ) : Sound (single lo gap) := by
  intro _
  change lo≤lo+gap+1 ∧ _
  refine ⟨by omega,?_⟩
  intro primes
  have pr : (lo+gap).Prime := primes _ (by simp [single]) (by simp [single]) (dvd_refl _)
  change Nat.count Nat.Prime lo+1≤Nat.count Nat.Prime (lo+gap+1)
  have h := (Nat.count_monotone Nat.Prime) (show lo≤lo+gap by omega)
  simpa [Nat.count_succ,pr] using Nat.add_le_add_right h 1

theorem combine_ok {l r : Segment} (left : Sound l) (right : Sound r) : Sound (combine l r) := by
  intro ok
  have good : (l.ordered=true ∧ r.ordered=true) ∧ l.hi≤r.lo := by simpa [combine] using ok
  obtain ⟨lo,hl⟩ := left good.1.1
  obtain ⟨hi,hr⟩ := right good.1.2
  have ord:=good.2
  refine ⟨lo.trans (ord.trans hi),?_⟩
  intro hp
  have a:=hl (fun n low high d => hp n low (high.trans_le (ord.trans hi)) (dvd_mul_of_dvd_left d _))
  have b:=hr (fun n low high d => hp n (lo.trans (ord.trans low)) high (dvd_mul_of_dvd_right d _))
  have between := (Nat.count_monotone Nat.Prime) ord
  change Nat.count Nat.Prime l.lo+(l.amount+r.amount)≤Nat.count Nat.Prime r.hi
  omega

/-- Twelve bits encode the number of skipped integers before the next listed candidate. -/
def word (lo : ℕ) : ℕ → ℕ → Segment
  | 0,_ => empty lo
  | n+1,bits =>
    let gap := bits%4096
    combine (single lo gap) (word (lo+gap+1) n (bits>>>12))

theorem word_ok (lo n bits : ℕ) : Sound (word lo n bits) := by
  induction n generalizing lo bits with
  | zero => exact empty_ok lo
  | succ n ih => exact combine_ok (single_ok _ _) (ih _ _)

inductive Batch where
  | word (lo count bits : ℕ)
  | join (left right : Batch)

def Batch.eval : Batch → Segment
  | .word lo n w => PrimeBatch.word lo n w
  | .join l r => combine l.eval r.eval

theorem Batch.sound (b : Batch) : Sound b.eval := by
  induction b with
  | word lo n w => exact word_ok lo n w
  | join l r left right => exact combine_ok left right

/-- A single modular inverse proves primality of all listed divisors of the product. -/
theorem count_lower {b : Batch} {lo hi n divisor product inv : ℕ}
    (ordered : b.eval.ordered=true) (left : lo≤b.eval.lo) (right : b.eval.hi≤hi)
    (amount : b.eval.amount=n) (actual : b.eval.product=product)
    (two : 2≤lo) (limit : hi≤215880^2) (trial : divisor=trialProduct)
    (unit : (divisor*inv)%product=1) : Nat.count Nat.Prime lo+n≤Nat.count Nat.Prime hi := by
  obtain ⟨_,result⟩ := b.sound ordered
  have h:=result (fun p low high dvd => prime_of_inverse (actual ▸ dvd)
    (two.trans (left.trans low)) (high.trans_le (right.trans limit)) trial unit)
  rw [amount] at h
  exact (Nat.add_le_add_right ((Nat.count_monotone Nat.Prime) left) n).trans
    (h.trans ((Nat.count_monotone Nat.Prime) right))


theorem empty_lower {a b : ℕ} (h : a≤b) :
    Nat.count Nat.Prime a+0 ≤ Nat.count Nat.Prime b := by
  simpa only [Nat.add_zero] using (Nat.count_monotone Nat.Prime) h

/-- Add two lower bounds using the explicit combined integer difference. -/
theorem join_positive_delta {a b c u v w : ℕ}
    (l : Nat.count Nat.Prime a+u ≤ Nat.count Nat.Prime b)
    (r : Nat.count Nat.Prime b+v ≤ Nat.count Nat.Prime c) (total : u+v=w) :
    Nat.count Nat.Prime a+w ≤ Nat.count Nat.Prime c := by omega

theorem positive_midpoint {a b c lo mid hi u v : ℕ}
    (l : Nat.count Nat.Prime a+u ≤ Nat.count Nat.Prime b)
    (r : Nat.count Nat.Prime b+v ≤ Nat.count Nat.Prime c)
    (left : Nat.count Nat.Prime a=lo) (right : Nat.count Nat.Prime c=hi)
    (leftSum : lo+u=mid) (rightSum : mid+v=hi) :
    Nat.count Nat.Prime b=mid := by omega

end FiroozCount.PrimeBatch
#print axioms FiroozCount.PrimeBatch.count_lower
