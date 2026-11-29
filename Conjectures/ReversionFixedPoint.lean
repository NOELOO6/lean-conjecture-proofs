module

public import Conjectures.ReversionContinuity

/-! # Integral fixed point for the coupled reversion equations

Integrating the inverse relation replaces a division by each coefficient
index with a polynomial identity. The two resulting equations contract
simultaneously over any commutative coefficient ring.
-/

@[expose] public section
namespace Conjectures.Reversion
open PowerSeries
open scoped PowerSeries
noncomputable section
variable {R S : Type*} [CommRing R] [CommRing S]
abbrev Pair (R : Type*) [CommRing R] := PS R × PS R
def Normal (p : Pair R) := Vanish p.1 ∧ Vanish p.2
def Near (n : ℕ) (p q : Pair R) := Close n p.1 q.1 ∧ Close n p.2 q.2

def step (k : ℕ) (p : Pair R) : Pair R :=
  let aa := subst p.1 p.1
  let ba := subst p.1 p.2
  (X+C ((k+1:ℕ):R)*(aa*ba^k), X^2-(p.1-X)^2+ba^(k+1))

theorem step_normal {p : Pair R} (h : Normal p) (k : ℕ) : Normal (step k p) := by
  obtain ⟨ha,hb⟩ := h
  simp [Normal,Vanish,step,comp_constant ha,ha,hb]

theorem step_near {p q : Pair R} (hp : Normal p) (hq : Normal q) {n : ℕ}
    (a : Near n p q) {k : ℕ} (hk : 0<k) : Near (n+1) (step k p) (step k q) := by
  obtain ⟨pa,pb⟩ := hp
  obtain ⟨qa,qb⟩ := hq
  obtain ⟨h₁,h₂⟩ := a
  have aa:=close_comp pa qa h₁ h₁
  have ba:=close_comp pa qa h₁ h₂
  have ca : Vanish (subst p.1 p.1) := (comp_constant pa _).trans pa
  have cb : Vanish (subst p.1 p.2) := (comp_constant pa _).trans pb
  have db : Vanish (subst q.1 q.2) := (comp_constant qa _).trans qb
  constructor
  · exact close_add (close_refl _ _) (close_const_mul _ (close_prod aa (close_pow ba k) ca (vanish_pow db hk)))
  · have sp : Vanish (p.1-X) := by simp [Vanish,pa]
    have sq : Vanish (q.1-X) := by simp [Vanish,qa]
    exact close_add (close_sub (close_refl _ _) (close_pow_succ (close_sub h₁ (close_refl _ _)) sp sq 1 (by decide)))
      (close_pow_succ ba cb db k hk)

def approximant (R : Type*) [CommRing R] (k : ℕ) : ℕ → Pair R
  | 0 => (0,0)
  | n+1 => step k (approximant R k n)

theorem approx_normal (k n : ℕ) : Normal (approximant R k n) := by
  induction n with
  | zero => simp [approximant,Normal,Vanish]
  | succ n ih => exact step_normal ih k

theorem consecutive {k : ℕ} (hk : 0<k) (n : ℕ) : Near n (approximant R k n) (approximant R k (n+1)) := by
  induction n with
  | zero => simp [Near,Close]
  | succ n ih => exact step_near (approx_normal ..) (approx_normal ..) ih hk

def canonical (R : Type*) [CommRing R] (k : ℕ) : Pair R :=
  (mk fun n => coeff n (approximant R k (n+1)).1,mk fun n => coeff n (approximant R k (n+1)).2)

theorem canonical_normal (k : ℕ) : Normal (canonical R k) := by
  have h:=approx_normal (R:=R) k 1
  simpa only [Normal,Vanish,canonical,← coeff_zero_eq_constantCoeff_apply,coeff_mk] using h

theorem approx_close {k : ℕ} (hk : 0<k) (n : ℕ) : Near n (approximant R k n) (canonical R k) := by
  constructor <;> apply (close_iff ..).mpr <;> intro i hi
  · simp only [canonical,coeff_mk]
    induction n,hi using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact (((close_iff ..).mp (consecutive hk n).1) i (by omega)).symm.trans ih
  · simp only [canonical,coeff_mk]
    induction n,hi using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact (((close_iff ..).mp (consecutive hk n).2) i (by omega)).symm.trans ih

theorem canonical_fixed {k : ℕ} (hk : 0<k) : canonical R k=step k (canonical R k) := by
  apply Prod.ext <;> ext n
  · simp only [canonical,coeff_mk]
    exact (close_iff ..).mp (step_near (approx_normal k n) (canonical_normal k) (approx_close hk n) hk).1 n (by omega)
  · simp only [canonical,coeff_mk]
    exact (close_iff ..).mp (step_near (approx_normal k n) (canonical_normal k) (approx_close hk n) hk).2 n (by omega)

theorem fixed_unique {k : ℕ} (hk : 0<k) {p q : Pair R} (hp : Normal p) (hq : Normal q)
    (fp : p=step k p) (fq : q=step k q) : p=q := by
  have h (n : ℕ) : Near n p q := by
    induction n with
    | zero => simp [Near,Close]
    | succ n ih => simpa only [← fp,← fq] using step_near hp hq ih hk
  apply Prod.ext <;> ext n
  · exact (close_iff ..).mp (h (n+1)).1 n (by omega)
  · exact (close_iff ..).mp (h (n+1)).2 n (by omega)

def transfer (φ : R →+* S) (p : Pair R) : Pair S := (map φ p.1,map φ p.2)

theorem transfer_normal (φ : R →+* S) {p : Pair R} (hp : Normal p) : Normal (transfer φ p) := by
  obtain ⟨h₁,h₂⟩ := hp
  simp only [transfer,Normal,Vanish,← coeff_zero_eq_constantCoeff_apply,coeff_map]
  simp only [coeff_zero_eq_constantCoeff_apply,h₁,h₂,map_zero,and_self]

theorem transfer_step (φ : R →+* S) {p : Pair R} (hp : Normal p) (k : ℕ) :
    transfer φ (step k p)=step k (transfer φ p) := by
  have h:=HasSubst.of_constantCoeff_zero' hp.1
  have comp (f : PS R) : map φ (subst p.1 f)=subst (map φ p.1) (map φ f) := map_subst (h:=φ) h f
  apply Prod.ext <;> simp [transfer,step,comp]

theorem transfer_canonical (φ : R →+* S) {k : ℕ} (hk : 0<k) :
    transfer φ (canonical R k)=canonical S k := by
  apply fixed_unique hk (transfer_normal _ (canonical_normal k)) (canonical_normal k) _ (canonical_fixed hk)
  exact (congrArg (transfer φ) (canonical_fixed hk)).trans (transfer_step φ (canonical_normal k) k)

end
end Conjectures.Reversion
