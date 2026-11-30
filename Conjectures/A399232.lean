import Mathlib

/-!
Rui Ferreira's conjecture about pronic values of OEIS A399232.
The preceding radical identity has an earlier proof in the trureturing project.
-/

namespace A399232

open Finset UniqueFactorizationMonoid

/-- Least nonnegative remainders for the summands indexed from 1 to 4n+2. -/
def a (n : ℕ) : ℕ :=
  ∑ k ∈ range (4*n+2), (k+1)^(4*n+1) % (2*n+1)

private theorem pairSum {m e : ℕ} (hm : 0 < m) (he : Odd e) (hle : m ≤ e)
    (x : ℕ) (hx : x ≤ m) :
    (m-x)^e % m + x^e % m + (if radical m ∣ x then m else 0) = m := by
  let : NeZero m := ⟨hm.ne'⟩
  have hdiv : m ∣ x^e ↔ radical m ∣ x :=
    ⟨fun h => (exists_dvd_pow_iff_radical_dvd hm.ne').mp ⟨e,h⟩,
      fun h => (Nat.dvd_radical_pow_self hm.ne').trans (pow_dvd_pow_of_dvd_of_le h hle)⟩
  let z : ZMod m := (x : ZMod m)^e
  have hval : x^e % m = z.val := by rw [← ZMod.val_natCast m, Nat.cast_pow]
  have hneg : (m-x)^e % m = (-z).val := by
    rw [← ZMod.val_natCast, Nat.cast_pow, Nat.cast_sub hx]
    simp [z, he.neg_pow]
  rw [hval,hneg]
  by_cases h : radical m ∣ x
  · have hz : z = 0 := by
      simpa only [z, ← Nat.cast_pow] using (ZMod.natCast_eq_zero_iff (x^e) m).mpr (hdiv.mpr h)
    simp [hz,h]
  · have hz : z ≠ 0 := by
      intro hz
      apply h
      apply hdiv.mp
      apply (ZMod.natCast_eq_zero_iff (x^e) m).mp
      simpa only [Nat.cast_pow] using hz
    let : NeZero z := ⟨hz⟩
    rw [ZMod.val_neg_of_ne_zero]
    have := ZMod.val_lt z
    simp [h]; omega

private theorem residueSum (n : ℕ) :
    a n + (2*n+1) * ((2*n+1) / radical (2*n+1)) = (2*n+1)^2 := by
  let m := 2*n+1
  let e := 4*n+1
  let f := fun k : ℕ => k^e % m
  have hm : 0 < m := by dsimp [m]; omega
  have he : Odd e := ⟨2*n, by dsimp [e]; omega⟩
  have he0 : e ≠ 0 := by dsimp [e]; omega
  have hperiod (k : ℕ) : f (m+k) = f k := by
    exact (show m+k ≡ k [MOD m] by simp [Nat.ModEq]).pow e
  have hends : f m = f 0 := by simpa using hperiod 0
  have hshift : (∑ j ∈ range m, f (j+1)) = ∑ j ∈ range m, f j := by
    have h := Finset.sum_range_succ' f m
    rw [Finset.sum_range_succ,hends] at h
    omega
  let hit := fun k : ℕ => if radical m ∣ k then m else 0
  have hcount : (∑ j ∈ range m, hit (j+1)) = m*(m/radical m) := by
    have hset : Ioc 0 m = Ico 1 (m+1) := by ext; simp; omega
    have H := Nat.Ioc_filter_dvd_card_eq_div m (radical m)
    have h := Finset.sum_filter (s := Ioc 0 m) (fun k => radical m ∣ k) (fun _ => m)
    simp only [sum_const, nsmul_eq_mul, H] at h
    change _ = ∑ j ∈ Ioc 0 m, hit j at h
    rw [hset,Finset.sum_Ico_eq_sum_range] at h
    simpa [Nat.add_comm, Nat.mul_comm] using h.symm
  have hpair : ∀ j ∈ range m, f (m-1-j) + f (j+1) + hit (j+1) = m := by
    intro j hj
    have hj' := mem_range.mp hj
    simpa [f,hit,show m-1-j = m-(j+1) by omega] using
      pairSum hm he (by dsimp [m,e]; omega) (j+1) (by omega)
  have H := Finset.sum_congr rfl hpair
  simp only [sum_add_distrib, Finset.sum_range_reflect, hcount, hshift, sum_const,
    card_range, nsmul_eq_mul] at H
  have hdouble : a n = (∑ j ∈ range m, f (j+1)) + ∑ j ∈ range m, f (j+1) := by
    change (∑ j ∈ range (4*n+2), f (j+1)) = _
    rw [show 4*n+2=m+m by dsimp [m]; omega, sum_range_add]
    simp only [Nat.add_assoc,hperiod]
  change a n + m*(m/radical m) = m^2
  rw [hdouble,hshift,pow_two]; exact H

/-- An odd Pell coefficient all of whose prime factors divide s+1 must be one. -/
private theorem smoothPell {s q v : ℕ} (hs : 0 < s) (hq : Odd q)
    (hsupp : ∀ p : ℕ, p.Prime → p ∣ q → p ∣ s+1)
    (hv : v*v = 4*s*(s+1)*q*q + 1) : q = 1 := by
  let t := 2*s+1
  have ht : 1 < t := by dsimp [t]; omega
  let D := 4*s*(s+1)
  have hD : t*t-1 = D := by
    have h : t*t = D+1 := by dsimp [t,D]; ring
    omega
  obtain ⟨k, _, hy⟩ := Pell.eq_pell ht (x:=v) (y:=q) (by
    change v*v-(t*t-1)*q*q=1
    rw [hD]; dsimp [D]; omega)
  have hk := Pell.yn_modEq_two ht k
  rw [← hy] at hk
  obtain ⟨b,hb⟩ := hq
  have hk' : k % 2 = 1 := by change q%2=k%2 at hk; omega
  let j := k/2
  have hj : k = (j+j)+1 := by dsimp [j]; omega
  by_cases hz : j = 0
  · simpa [hj,hz] using hy
  let X := Pell.xn ht j
  let Y := Pell.yn ht j
  have hx : 0 < X := Pell.x_pos ht j
  have hypos : 0 < Y := lt_of_lt_of_le (Nat.pos_of_ne_zero hz) (Pell.yn_ge_n ht j)
  have hxy : X*X = D*Y*Y+1 := by
    have h := Pell.pell_eq ht j
    change X*X-(t*t-1)*Y*Y=1 at h
    rw [hD] at h; omega
  have hfac : q = (X+(t+1)*Y)*(X+(2*s)*Y) := by
    rw [hy,hj,Pell.yn_succ,Pell.xn_add,Pell.yn_add]
    change X*X+(t*t-1)*Y*Y+(X*Y+Y*X)*t = _
    rw [hD]; dsimp [D,t]; ring
  let F := X+(t+1)*Y
  have hF : 1 < F := by dsimp [F]; nlinarith
  obtain ⟨p,hp,hpF⟩ := Nat.exists_prime_and_dvd (Nat.ne_of_gt hF)
  have hpq : p ∣ q := by rw [hfac]; exact hpF.trans (dvd_mul_right _ _)
  have hpr := hsupp p hp hpq
  have hpt : p ∣ t+1 := by
    rw [show t+1=(s+1)*2 by dsimp [t]; ring]; exact hpr.trans (dvd_mul_right _ _)
  have hpX : p ∣ X := (Nat.dvd_add_iff_left (hpt.mul_right Y)).mpr hpF
  have hpD : p ∣ D := by dsimp [D]; exact hpr.trans (dvd_mul_left _ _)
  have hpOne : p ∣ 1 := (Nat.dvd_add_iff_right ((hpD.mul_right Y).mul_right Y)).mpr
    (hxy ▸ hpX.mul_right X)
  exact False.elim (hp.not_dvd_one hpOne)

/-- A term is pronic precisely when its odd modulus is squarefree.
In the squarefree case the two consecutive factors are m and m-1. -/
theorem pronic_iff_squarefree (n : ℕ) (hn : 0 < n) :
    (∃ x : ℕ, 0 < x ∧ a n = x*(x-1)) ↔ Squarefree (2*n+1) := by
  let m := 2*n+1
  let r := radical m
  let q := m/r
  have hm : 1 < m := by dsimp [m]; omega
  have hr : 1 < r := Nat.one_lt_radical_iff.mpr hm
  have hrq : r*q = m := Nat.mul_div_cancel' radical_dvd_self
  have hqm : q ∣ m := ⟨r, by rw [← hrq]; ring⟩
  have hsum : a n + m*q = m^2 := residueSum n
  constructor
  · rintro ⟨x, hx, h⟩
    obtain ⟨z,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hx.ne'
    obtain ⟨s,hs⟩ := Nat.exists_eq_succ_of_ne_zero (show r ≠ 0 by omega)
    have hq : Odd q := (show Odd m from ⟨n, by dsimp [m]⟩).of_dvd_nat hqm
    have hsupp (p : ℕ) (hp : p.Prime) (hpq : p ∣ q) : p ∣ s+1 := by
      change p ∣ s.succ
      rw [← hs]
      exact (dvd_radical_iff_of_irreducible hp.prime.irreducible (by omega : m ≠ 0)).mpr
        (hpq.trans hqm)
    have hprod : (s+1)*q = m := by simpa [hs] using hrq
    have hval : (2*z+1)*(2*z+1) = 4*s*(s+1)*q*q+1 := by
      rw [← hprod,h] at hsum
      simp only [Nat.succ_sub_one] at hsum
      nlinarith
    have h1 := smoothPell (by omega : 0<s) hq hsupp hval
    rw [h1,mul_one] at hrq
    change Squarefree m
    rw [← hrq]; exact squarefree_radical
  · intro h
    change Squarefree m at h
    have hm' : m ∣ r := h.isRadical.dvd_radical (by omega : m ≠ 0)
    have hr' : r = m := Nat.dvd_antisymm radical_dvd_self hm'
    have hq : q = 1 := by dsimp [q]; rw [hr', Nat.div_self (by omega)]
    refine ⟨m,by omega,?_⟩
    rw [hq,mul_one] at hsum
    have hpred : m-1+1=m := by omega
    nlinarith [congrArg (m * ·) hpred]

/-- In the squarefree case the larger factor is exactly the odd modulus. -/
theorem value_iff_squarefree (n : ℕ) (hn : 0 < n) :
    a n = (2*n+1)*(2*n) ↔ Squarefree (2*n+1) := by
  constructor
  · intro h
    apply (pronic_iff_squarefree n hn).mp
    exact ⟨2*n+1, by omega, by simpa using h⟩
  · intro h
    let m := 2*n+1
    have hm : 0 < m := by dsimp [m]; omega
    have hr : radical m = m :=
      Nat.dvd_antisymm radical_dvd_self (h.isRadical.dvd_radical hm.ne')
    have H := residueSum n
    change a n + m * (m / radical m) = m^2 at H
    rw [hr, Nat.div_self hm, mul_one] at H
    dsimp [m] at H
    nlinarith

#print axioms pronic_iff_squarefree
#print axioms value_iff_squarefree

end A399232
