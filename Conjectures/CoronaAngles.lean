import Conjectures.CoronaCompositions

/-! # Divisibility of angle weights and half-turn symmetry -/

namespace Conjectures.Corona
open Finset
noncomputable section

def ways (n : ℕ) (a : ℤ) : ℕ := if a<0 then 0 else boundedCount n a.toNat

def residue (n : ℕ) (a : ℤ) : ℕ :=
  if a < (n : ℤ) then a.toNat else a.toNat-n

lemma angle_dvd {n : ℕ} (hn : 2≤n) {a : ℤ} (ha : 0≤a) (hb : a<2*(n:ℤ)) :
    2^(residue n a - 1) ∣ ways n a := by
  rw [ways,if_neg (by omega)]
  by_cases hh : a<(n:ℤ)
  · simp [residue,hh,small_count (show a.toNat<n by omega)]
  · rw [residue,if_neg hh]
    have hx : n+(a.toNat-n) = a.toNat := by omega
    simpa only [hx] using (high_dvd hn (r:=a.toNat-n) (by omega))

def weight (n k x y u v : ℕ) : ℕ :=
  ways n ((k:ℤ)+v-x) * ways n ((n:ℤ)-k+x-y) *
  ways n ((k:ℤ)+y-u) * ways n ((n:ℤ)-k+u-v)

lemma weight_turn (n k x y u v : ℕ) : weight n k x y u v = weight n k u v x y := by
  unfold weight; ring

lemma off_dvd {n k x y u v : ℕ} (hn : 4≤n) (hk : 1≤k) (hk' : k<n)
    (hx : x<n-1) (hy : y<n-1) (hu : u<n-1) (hv : v<n-1) (hne : x≠u ∨ y≠v) :
    2^(n-4) ∣ weight n k x y u v := by
  let a : ℤ := (k:ℤ)+v-x
  let b : ℤ := (n:ℤ)-k+x-y
  let c : ℤ := (k:ℤ)+y-u
  let d : ℤ := (n:ℤ)-k+u-v
  change 2^(n-4) ∣ ways n a * ways n b * ways n c * ways n d
  by_cases ha : a<0
  · simp [ways,ha]
  by_cases hb : b<0
  · simp [ways,hb]
  by_cases hc : c<0
  · simp [ways,hc]
  by_cases hd : d<0
  · simp [ways,hd]
  have hall : a+b+c+d=2*(n:ℤ) := by dsimp [a,b,c,d]; ring
  have hab : a+b=(n:ℤ)+v-y := by dsimp [a,b]; ring
  have hbc : b+c=(n:ℤ)+x-u := by dsimp [b,c]; ring
  have htop : a<2*(n:ℤ) ∧ b<2*(n:ℤ) ∧ c<2*(n:ℤ) ∧ d<2*(n:ℤ) := by
    dsimp [a,b,c,d]; omega
  have hl : n-4 ≤ (residue n a-1)+(residue n b-1)+(residue n c-1)+(residue n d-1) := by
    unfold residue
    split_ifs <;> omega
  apply dvd_trans (pow_dvd_pow 2 hl)
  simp only [pow_add]
  exact Nat.mul_dvd_mul (Nat.mul_dvd_mul (Nat.mul_dvd_mul
    (angle_dvd (by omega) (by omega) htop.1) (angle_dvd (by omega) (by omega) htop.2.1))
    (angle_dvd (by omega) (by omega) htop.2.2.1)) (angle_dvd (by omega) (by omega) htop.2.2.2)

abbrev Modulus (n : ℕ) := ZMod (2^(n-3))

lemma vanish_cast {n z : ℕ} (hd : 2^(n-3) ∣ z) : (z : Modulus n)=0 :=
  (ZMod.natCast_eq_zero_iff ..).mpr hd

lemma turn_cancel {n k x y u v : ℕ} (hn : 4≤n) (hk : 1≤k) (hk' : k<n)
    (hx : x<n-1) (hy : y<n-1) (hu : u<n-1) (hv : v<n-1) (hne : x≠u ∨ y≠v) :
    (weight n k x y u v : Modulus n) + weight n k u v x y = 0 := by
  rw [←weight_turn n k x y u v, ←Nat.cast_add]
  apply vanish_cast
  have hd := off_dvd hn hk hk' hx hy hu hv hne
  obtain ⟨z,hz⟩ := hd
  rw [hz,show n-3=(n-4)+1 by omega,pow_succ]
  exact ⟨z,by ring⟩

lemma fixed_cast {n k x y : ℕ} (hn : 4≤n) :
    (weight n k x y x y : Modulus n) =
      if (k:ℤ)+y-x=0 ∨ (k:ℤ)+y-x=n then 1 else 0 := by
  let a : ℤ := (k:ℤ)+y-x
  have he : (n:ℤ)-k+x-y=n-a := by dsimp [a]; ring
  change ((ways n a * ways n ((n:ℤ)-k+x-y) * ways n a * ways n ((n:ℤ)-k+x-y) : ℕ) : Modulus n) =
      if a=0 ∨ a=n then 1 else 0
  rw [he]
  have wz : ways n 0 = 1 := by simp [ways,small_count (show 0<n by omega)]
  have wn : (ways n (n:ℤ) : Modulus n) = -1 := by
    have cc := congrArg (fun z : ℕ => (z : Modulus n)) (count_at (by omega : 2≤n))
    have hp : ((2^(n-1) : ℕ) : Modulus n)=0 := vanish_cast (pow_dvd_pow 2 (by omega))
    rw [hp,Nat.cast_add,Nat.cast_one] at cc
    simp only [ways,Int.natCast_nonneg,not_lt.mpr (Int.natCast_nonneg n),if_false, Int.toNat_natCast]
    linear_combination cc
  by_cases h : a=0 ∨ a=n
  · rw [if_pos h]
    rcases h with h|h
    · rw [h,sub_zero,wz]; push_cast; rw [wn]; ring
    · rw [h,sub_self,wz]; push_cast; rw [wn]; ring
  rw [if_neg h]
  by_cases hh : a<0
  · simp [ways,hh]
  by_cases hh' : (n:ℤ)-a<0
  · simp [ways,hh']
  have ha : 0<a ∧ a<(n:ℤ) := by omega
  apply vanish_cast
  simp only [ways,if_neg hh,if_neg hh',
    small_count (show a.toNat<n by omega),small_count (show ((n:ℤ)-a).toNat<n by omega)]
  simp only [←pow_add]
  apply pow_dvd_pow
  omega

end
end Conjectures.Corona
