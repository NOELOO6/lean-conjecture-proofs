import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith

open Finset Nat
namespace DyadicAP

/-- The operand for all finite trial divisions is the same. -/
def wheel : ℕ := 857817775342842654119082271681232625157781520279485619859655650377269452553147589377440291360451408450375885342336584306157196834693696475322289288497426025679637332563368786442675207626794560187968867971521143307702077526646451464709187326100832876325702818980773671781454170250523018608495319068138257481070252817559459476987034665712738139286205234756808218860701203611083152093501947437109101726968262861606263662435022840944191408424615936000000000000000000000000000000000000000000000000000000000000000
private theorem wheel_eq : wheel = Nat.factorial 256 := by decide +kernel

def primeTest (n : ℕ) : Bool :=
  if n≤256 then decide n.Prime else decide (n.gcd wheel=1)

theorem primeTest_spec {n : ℕ} (h : n≤65536) : primeTest n ↔ n.Prime := by
  by_cases hn : n≤256
  · simp [primeTest,hn]
  simp only [primeTest,if_neg hn,decide_eq_true_eq,wheel_eq]
  change n.Coprime (Nat.factorial 256) ↔ n.Prime
  constructor
  · intro hc
    by_contra hp
    have hl := Nat.minFac_sq_le_self (show 0<n by omega) hp
    have hprime := Nat.minFac_prime (show n≠1 by omega)
    have hb : n.minFac≤256 := by by_contra! hh; nlinarith only [hl,h,sq_nonneg (n.minFac-257:ℤ),hh]
    have hd := Nat.dvd_gcd (Nat.minFac_dvd n) (hprime.dvd_factorial.mpr hb)
    rw [hc.gcd_eq_one] at hd
    exact hprime.ne_one (Nat.dvd_one.mp hd)
  · intro hp; exact hp.coprime_iff_not_dvd.mpr (fun hd => hn (hp.dvd_factorial.mp hd))

def qual (q a n : ℕ) : Bool := primeTest n && decide (n%q=a)
def rank (f : ℕ → Bool) (x : ℕ) : ℕ := ((Ioc 0 x).filter (fun n => f n)).card

theorem rank_mono (f : ℕ → Bool) {l h : ℕ} (hle : l≤h) : rank f l ≤ rank f h := by
  apply card_le_card; intro n hn
  simp only [mem_filter,mem_Ioc] at hn ⊢; exact ⟨⟨hn.1.1,hn.1.2.trans hle⟩,hn.2⟩

theorem rank_interval (f : ℕ → Bool) {l h : ℕ} (hle : l≤h) :
    ((Ioc l h).filter (fun n => f n)).card + rank f l = rank f h := by
  classical
  let A := (Ioc l h).filter (fun n => f n)
  let B := (Ioc 0 l).filter (fun n => f n)
  have dis : Disjoint A B := by rw [disjoint_left]; intro z za zb; simp [A,B] at za zb; omega
  change A.card + B.card = ((Ioc 0 h).filter (fun n => f n)).card
  rw [← card_union_of_disjoint dis]
  congr 1; ext n; by_cases hf : f n=true <;> simp [A,B,hf] <;> omega

theorem rank_succ (f : ℕ → Bool) (n : ℕ) : rank f (n+1) = rank f n + (f (n+1)).toNat := by
  have h := rank_interval f (show n≤n+1 by omega)
  have hs : Ioc n (n+1) = {n+1} := by ext x; simp
  rw [hs] at h
  cases e : f (n+1) <;> simpa [Finset.filter_singleton,e,Nat.add_comm] using h.symm

def segment (f : ℕ → Bool) (l : ℕ) : ℕ → ℕ
  | 0 => 0
  | k+1 => segment f l k + (f (l+k+1)).toNat

theorem segment_spec (f : ℕ → Bool) (l k : ℕ) : rank f l + segment f l k = rank f (l+k) := by
  induction k with
  | zero => simp [segment]
  | succ k ih => simp only [segment,← Nat.add_assoc,ih,rank_succ]

structure Row where
  x : ℕ
  allCount : ℕ
  classCount : ℕ
  deriving DecidableEq

def Row.sound (q a : ℕ) (r : Row) : Prop := r.allCount = rank primeTest r.x ∧ r.classCount = rank (qual q a) r.x

def rowStep (q a : ℕ) (l h : Row) : Bool := decide (l.x≤h.x ∧
  l.allCount + segment primeTest l.x (h.x-l.x) = h.allCount ∧
  l.classCount + segment (qual q a) l.x (h.x-l.x) = h.classCount)

def rowChain (q a : ℕ) (l : Row) : List Row → Bool
  | [] => true
  | h::rest => rowStep q a l h && rowChain q a h rest

theorem step_sound {q a : ℕ} {l h : Row} (hl : l.sound q a) (hs : rowStep q a l h) : h.sound q a := by
  obtain ⟨hle,ht,hr⟩ := of_decide_eq_true hs
  have e : l.x+(h.x-l.x)=h.x := by omega
  obtain ⟨ha,hb⟩ := hl
  constructor
  · rw [ha,segment_spec,e] at ht; exact ht.symm
  · rw [hb,segment_spec,e] at hr; exact hr.symm

theorem rows_sound {q a : ℕ} {l : Row} {rs : List Row} (hl : l.sound q a) (hc : rowChain q a l rs) :
    ∀ r ∈ rs, r.sound q a := by
  induction rs generalizing l with
  | nil => simp
  | cons h t ih =>
    obtain ⟨s,c⟩ := Bool.and_eq_true_iff.mp hc
    have hh := step_sound hl s
    intro r hr; rcases List.mem_cons.mp hr with e|ht
    · simpa [e] using hh
    · exact ih hh c r ht

structure Span where
  l : Row
  h : Row
  lh : Row
  hh : Row

def spanTest (rs : List Row) (start : ℕ) (s : Span) : Bool := decide (
  s.l ∈ rs ∧ s.h ∈ rs ∧ s.lh ∈ rs ∧ s.hh ∈ rs ∧ s.l.x=start ∧
  s.lh.x=s.l.x/2 ∧ s.hh.x=s.h.x/2 ∧ s.h.allCount-s.lh.allCount≤3*(s.l.classCount-s.hh.classCount)+2)

def coverTest (rs : List Row) (start : ℕ) : List Span → Bool
  | [] => decide (65536≤start)
  | s::rest => spanTest rs start s && coverTest rs (s.h.x+1) rest

theorem covered {q a : ℕ} {rs : List Row} (hs : ∀ r ∈ rs, r.sound q a) {start x : ℕ} {sp : List Span}
    (hc : coverTest rs start sp) (hl : start≤x) (hx : x<65536) :
    rank primeTest x - rank primeTest (x/2) ≤ 3*(rank (qual q a) x - rank (qual q a) (x/2))+2 := by
  induction sp generalizing start with
  | nil => have := of_decide_eq_true hc; omega
  | cons s t ih =>
    obtain ⟨hstep,hrest⟩ := Bool.and_eq_true_iff.mp hc
    by_cases h : x≤s.h.x
    · obtain ⟨m1,m2,m3,m4,e1,e2,e3,b⟩ := of_decide_eq_true hstep
      have l : s.l.x≤x := by omega
      have low := Nat.div_le_div_right (c:=2) l
      have high := Nat.div_le_div_right (c:=2) h
      rw [(hs _ m2).1,(hs _ m3).1,(hs _ m1).2,(hs _ m4).2,e2,e3] at b
      have t1 := rank_mono primeTest h; have t2 := rank_mono primeTest low
      have t3 := rank_mono (qual q a) l; have t4 := rank_mono (qual q a) high
      omega
    · exact ih hrest (by omega)

end DyadicAP
