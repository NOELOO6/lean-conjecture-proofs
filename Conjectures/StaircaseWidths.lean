module

public import Conjectures.StaircaseArea
public import Mathlib.Data.Nat.Factorization.Basic

/-! # Nonnegative changes in clipped staircase widths

Write a positive integer as v times its odd part u, with v a power of
two. Pair the odd divisor d with c = u/d. If one marks an even-length
partition, its partner marks a shorter odd-length partition with at
least the same smallest part. Cancellation works at every height t.
-/

@[expose] public section
namespace Conjectures.DivisorStaircase
open Finset

def partWidth (t : ℕ) (p : ℕ×ℕ) : ℤ := if t<p.2 then turnSign p.1 else 0
def factorWidth (t d b : ℕ) := partWidth t (decode (d,b))
def width (n t : ℕ) := ∑ p∈counted n, partWidth t p
def changeWidth (m t : ℕ) := ∑ d∈m.divisors.filter Odd, factorWidth t d (m/d)

theorem width_sum (n t : ℕ) : width n t=∑ m∈Icc 1 n, changeWidth m t := by
  unfold width changeWidth
  rw [sum_odd_factors n _ (fun q => partWidth t (decode q)),factors_by_total]
  · rfl
  · intro k a hk ha
    rw [(enc_props hk ha).2.2.2.1]

theorem width_term {t d b : ℕ} (o : Odd d) :
    factorWidth t d b =
      if d<2*b then (if t<(2*b-d+1)/2 then 1 else 0)
      else (if t<(d-2*b+1)/2 then -1 else 0) := by
  have he : Even (2*b) := ⟨b,by omega⟩
  by_cases h : d<2*b <;> simp [factorWidth,partWidth,decode,h,turnSign,o.neg_one_pow,he.neg_one_pow]

theorem width_pair {t v d c : ℕ} (hv : 0<v) (hd : Odd d) (hc : Odd c) :
    0≤factorWidth t d (v*c)+factorWidth t c (v*d) := by
  wlog hdc : d≤c generalizing d c
  · rw [add_comm]; exact this hc hd (by omega)
  have dp : 0<d := by have := Nat.odd_iff.mp hd; omega
  have cp : 0<c := by omega
  have d' := Nat.le_mul_of_pos_left d hv
  have c' := Nat.le_mul_of_pos_left c hv
  rw [width_term hd,width_term hc,if_pos (show d<2*(v*c) by omega)]
  by_cases h : c<2*(v*d)
  · rw [if_pos h]; split <;> split <;> omega
  · rw [if_neg h]; split <;> split <;> omega

theorem width_change_nonneg (m t : ℕ) : 0≤changeWidth m t := by
  by_cases hz : m=0
  · simp [changeWidth,hz]
  obtain ⟨s,u,uo,hm⟩ := Nat.exists_eq_two_pow_mul_odd hz
  let v := 2^s
  have hv : 0<v := by dsimp [v]; positivity
  change m=v*u at hm
  have up : 0<u := by have := Nat.odd_iff.mp uo; omega
  have divs : m.divisors.filter Odd=u.divisors := by
    ext d
    rw [mem_filter,Nat.mem_divisors,Nat.mem_divisors]
    constructor
    · rintro ⟨⟨h,_⟩,o⟩
      rw [hm] at h
      exact ⟨(o.coprime_two_right.pow_right s).dvd_of_dvd_mul_left h,up.ne'⟩
    · rintro ⟨h,_⟩
      exact ⟨⟨hm ▸ dvd_mul_of_dvd_right h v,hz⟩,uo.of_dvd_nat h⟩
  have mdiv {d : ℕ} (hd : d∈u.divisors) : m/d=v*(u/d) := by
    have h := (Nat.mem_divisors.mp hd).1
    obtain ⟨c,e⟩ := h
    have dp : 0<d := Nat.pos_of_dvd_of_pos ⟨c,e⟩ up
    rw [hm,e,Nat.mul_div_cancel_left _ dp,show v*(d*c)=d*(v*c) by ring,
      Nat.mul_div_cancel_left _ dp]
  let W := fun d => factorWidth t d (v*(u/d))
  have w : changeWidth m t=∑ d∈u.divisors,W d := by
    rw [changeWidth,divs]
    exact sum_congr rfl fun d hd => congrArg (factorWidth t d) (mdiv hd)
  rw [w]
  have hsum : 0≤∑ d∈u.divisors, (W d+W (u/d)) := by
    apply sum_nonneg
    intro d hd
    have dv := (Nat.mem_divisors.mp hd).1
    have ho := uo.of_dvd_nat dv
    have qo := uo.of_dvd_nat (Nat.div_dvd_of_dvd dv)
    have eq : u/(u/d)=d := Nat.div_div_self dv up.ne'
    unfold W
    rw [eq]
    exact width_pair hv ho qo
  rw [sum_add_distrib,Nat.sum_div_divisors] at hsum
  change 0≤(∑ d∈u.divisors,W d)+(∑ d∈u.divisors,W d) at hsum
  omega

theorem width_mono (n t : ℕ) : width n t≤width (n+1) t := by
  rw [width_sum,width_sum,sum_Icc_succ_top (by omega)]
  have := width_change_nonneg (n+1) t
  omega

end Conjectures.DivisorStaircase
