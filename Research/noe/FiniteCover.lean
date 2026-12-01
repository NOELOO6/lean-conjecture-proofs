import PrimeRow
import Threshold

open Nat OMA.S_oeis_a192820
namespace NoeDyadic.FiniteCheck
structure Span where
  l : Px
  h : Px
  hh : Px
  z : Px
  zh : Px
  top : ℕ

def validSpan (tab : Px → Bool) (start prior : ℕ) (s : Span) : Bool := decide (
  tab s.l = true ∧ tab s.h = true ∧ tab s.hh = true ∧ tab s.z = true ∧ tab s.zh = true ∧
  s.l.x = start ∧ s.l.x ≤ s.h.x ∧ s.hh.x = s.h.x/2 ∧ s.zh.x = s.z.x/2 ∧
  s.hh.x ≤ s.z.x ∧ prior ≤ s.top ∧
  s.z.p - s.zh.p + s.h.p/7 ≤ s.top ∧ s.top ≤ s.l.p-s.hh.p)

def validCover (tab : Px → Bool) (start prior : ℕ) : List Span → Bool
  | [] => decide (4194304 ≤ start ∧ prior ≤ 127466)
  | s::rs => validSpan tab start prior s && validCover tab (s.h.x+1) s.top rs

theorem cover_sound {tab : Px → Bool} (trusted : ∀ r, tab r → r.sound)
    (tail : ∀ y : ℕ, 4194304 ≤ y → 127466 ≤ halfCount y)
    {start prior : ℕ} {ss : List Span} (hc : validCover tab start prior ss) :
    (∀ y : ℕ, start ≤ y → prior ≤ halfCount y) ∧
    (∀ x : ℕ, start ≤ x → x < 4194304 → ∃ z : ℕ, x/2 ≤ z ∧ ∀ y : ℕ, x ≤ y →
       halfCount z + x.primeCounting/7 ≤ halfCount y) := by
  induction ss generalizing start prior with
  | nil =>
    obtain ⟨hl,hu⟩ := of_decide_eq_true hc
    exact ⟨fun y hy => hu.trans (tail y (hl.trans hy)),fun _ hx h => by omega⟩
  | cons s rs ih =>
    obtain ⟨v,rest⟩ := Bool.and_eq_true_iff.mp hc
    obtain ⟨ml,mh,mb,mz,mzh,sl,lh,hh,zh,hz,pr,need,supply⟩ := of_decide_eq_true v
    obtain ⟨later,future⟩ := ih rest
    have low (y : ℕ) (a : start ≤ y) (b : y ≤ s.h.x) : s.top ≤ halfCount y := by
      have l := Nat.monotone_primeCounting (show s.l.x ≤ y by omega)
      have u := Nat.monotone_primeCounting (Nat.div_le_div_right (c:=2) b)
      have l' := trusted _ ml; have b' := trusted _ mb
      change s.l.p = _ at l'; change s.hh.p = _ at b'
      unfold halfCount; rw [hh] at b'; omega
    have everywhere (y : ℕ) (a : start ≤ y) : s.top ≤ halfCount y := by
      by_cases b : y ≤ s.h.x
      · exact low y a b
      · exact later y (by omega)
    refine ⟨fun y hy => pr.trans (everywhere y hy),?_⟩
    intro x hx cap
    by_cases small : x ≤ s.h.x
    · have hxb := Nat.div_le_div_right (c:=2) small
      refine ⟨s.z.x,by omega,?_⟩
      intro y hy
      have h := everywhere y (hx.trans hy)
      have hpc := Nat.monotone_primeCounting small
      have a := trusted _ mz; have b := trusted _ mzh; have c := trusted _ mh
      change s.z.p = _ at a; change s.zh.p = _ at b; change s.h.p = _ at c
      rw [zh] at b; apply le_trans _ h; unfold halfCount
      rw [a,b,c] at need
      exact (Nat.add_le_add_left (Nat.div_le_div_right (c:=7) hpc) _).trans need
    · exact future x (by omega) cap

structure PiSpan where
  l : ℕ
  h : Px

def validPi (tab : Px → Bool) (start : ℕ) : List PiSpan → Bool
  | [] => decide (2097152 ≤ start)
  | s::rs => decide (tab s.h = true ∧ s.l=start ∧ s.h.p*(21*694) ≤ 1180*s.l) &&
      validPi tab (s.h.x+1) rs

theorem piBase_sound {tab : Px → Bool} (trusted : ∀ r, tab r → r.sound)
    {start : ℕ} {ss : List PiSpan} (hc : validPi tab start ss) {x : ℕ}
    (hl : start ≤ x) (hu : x < 2097152) : x.primeCounting*(21*694) ≤ 1180*x := by
  induction ss generalizing start with
  | nil => have := of_decide_eq_true hc; omega
  | cons s rs ih =>
    obtain ⟨step,rest⟩ := Bool.and_eq_true_iff.mp hc
    obtain ⟨mem,he,bound⟩ := of_decide_eq_true step
    by_cases small : x ≤ s.h.x
    · have hp := Nat.monotone_primeCounting small
      have a := trusted _ mem; change s.h.p = _ at a
      rw [a] at bound
      exact ((Nat.mul_le_mul_right (21*694) hp).trans bound).trans (Nat.mul_le_mul_left 1180 (he ▸ hl))
    · exact ih rest (by omega)
end NoeDyadic.FiniteCheck
