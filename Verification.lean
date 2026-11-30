import Mathlib

namespace TetrationSpeed

def tower (m : ℕ) : ℕ → ℕ
  | 0 => 1
  | b + 1 => m ^ tower m b

def gap (m b : ℕ) := tower m (b+1) - tower m b

theorem tower_growth {m : ℕ} (hm : 1 < m) (b : ℕ) : tower m b < tower m (b+1) := by
  induction b with
  | zero => simpa [tower] using hm
  | succ b ih => exact Nat.pow_lt_pow_right hm ih

theorem gap_pos {m : ℕ} (hm : 1 < m) (b : ℕ) : 0 < gap m b :=
  Nat.sub_pos_of_lt (tower_growth hm b)

theorem gap_next {m : ℕ} (hm : 1 < m) (b : ℕ) :
    gap m (b+1) = m ^ tower m b * (m ^ gap m b - 1) := by
  have ha : tower m b + gap m b = tower m (b+1) := by
    have h := tower_growth hm b
    unfold gap
    omega
  change m ^ tower m (b+1) - m ^ tower m b = _
  rw [← ha, pow_add, Nat.mul_sub_left_distrib, Nat.mul_one]

theorem quartic_mod {k : ℕ} (hk : ¬ 5 ∣ k) : 5 ∣ k ^ 4 - 1 := by
  have hk' : k % 5 ≠ 0 := fun e => hk (Nat.dvd_of_mod_eq_zero e)
  have hmod : k ^ 4 % 5 = 1 := by
    rw [Nat.pow_mod]
    have hlt := Nat.mod_lt k (by decide : 0 < 5)
    generalize hr : k % 5 = r at *
    interval_cases r <;> norm_num at *
  omega

theorem slope_five {m : ℕ} (hm : 1 < m) (h5 : ¬ 5 ∣ m) (b : ℕ) :
    padicValNat 5 (gap m (b+1)) ≤ padicValNat 5 (gap m b) + padicValNat 5 (m^4-1) := by
  letI : Fact (Nat.Prime 5) := ⟨by decide⟩
  have hg : 0 < gap m b := gap_pos hm b
  have hp : 1 < m ^ gap m b := Nat.one_lt_pow hg.ne' hm
  have h4 : 1 < m^4 := Nat.one_lt_pow (by decide) hm
  have h4pow : 1 < (m^4) ^ gap m b := Nat.one_lt_pow hg.ne' h4
  have hunit : ¬ 5 ∣ m ^ tower m b := fun h => h5 ((by decide : Nat.Prime 5).dvd_of_dvd_pow h)
  have hunit4 : ¬ 5 ∣ m ^ 4 := fun h => h5 ((by decide : Nat.Prime 5).dvd_of_dvd_pow h)
  have hlte := padicValNat.pow_sub_pow (p := 5) (by decide : Odd 5) h4 (quartic_mod h5) hunit4 hg.ne'
  simp only [one_pow] at hlte
  have hdiv : m ^ gap m b - 1 ∣ (m^4) ^ gap m b - 1 := by
    have swap : (m ^ 4) ^ gap m b = (m ^ gap m b) ^ 4 := by
      rw [← pow_mul, ← pow_mul, Nat.mul_comm 4 (gap m b)]
    rw [swap]
    generalize he : m ^ gap m b = x at hp ⊢
    obtain ⟨a, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show x ≠ 0 by omega)
    refine ⟨(a+1)^3+(a+1)^2+(a+1)+1, ?_⟩
    have e : (a+1)^4 = a*((a+1)^3+(a+1)^2+(a+1)+1)+1 := by ring
    simp only [Nat.succ_eq_add_one, Nat.add_sub_cancel, e]
  have hle : padicValNat 5 (m^gap m b - 1) ≤ padicValNat 5 ((m^4)^gap m b - 1) :=
    (padicValNat_dvd_iff_le (by omega)).mp (pow_padicValNat_dvd.trans hdiv)
  rw [gap_next hm b, padicValNat.mul (pow_ne_zero _ (by omega)) (by omega),
    padicValNat.eq_zero_of_not_dvd hunit, zero_add]
  omega

theorem slope_le {f g : ℕ → ℕ} {n C B : ℕ} (hfg : ∀ i, f i ≤ g i)
    (hf : ∀ i ≥ B, f (i+1) = f i+n) (hg : ∀ i, g (i+1) ≤ g i+C) : n ≤ C := by
  have F (t : ℕ) : f (B+t) = f B+t*n := by
    induction t with
    | zero => simp
    | succ t ih =>
      rw [← Nat.add_assoc, hf (B+t) (by omega), ih, Nat.succ_mul]
      omega
  have G (t : ℕ) : g (B+t) ≤ g B+t*C := by
    induction t with
    | zero => simp
    | succ t ih =>
      rw [← Nat.add_assoc, Nat.succ_mul]
      have h := hg (B+t)
      omega
  by_contra! h
  let t := g B+1
  have hgap := Nat.mul_le_mul_left t (show C+1 ≤ n by omega)
  rw [Nat.mul_add, Nat.mul_one] at hgap
  have hval := hfg (B+t)
  rw [F] at hval
  have hub := G t
  dsimp [t] at *
  omega

theorem prime_power_bound {k : ℕ} (hk : 1 < k) :
    5 ^ padicValNat 5 (k^4-1) ≤ k^2+1 := by
  letI : Fact (Nat.Prime 5) := ⟨by decide⟩
  have hs : 1 < k^2 := Nat.one_lt_pow (by decide) hk
  have hf : k^4-1 = (k^2-1)*(k^2+1) := by
    have : k^2-1+1 = k^2 := by omega
    have e : (k^2-1)*(k^2+1)+1 = (k^2)^2 := by
      nlinarith [congrArg (fun v : ℕ => v * (k^2+1)) this]
    have h4 : k^4 = (k^2)^2 := by ring
    omega
  rw [hf, padicValNat.mul (by omega) (by omega)]
  by_cases h : 5 ∣ k^2-1
  · have h' : ¬ 5 ∣ k^2+1 := by omega
    rw [padicValNat.eq_zero_of_not_dvd h', add_zero]
    have := Nat.le_of_dvd (show 0 < k^2-1 by omega) (pow_padicValNat_dvd (p:=5) (n:=k^2-1))
    omega
  · rw [padicValNat.eq_zero_of_not_dvd h, zero_add]
    exact Nat.le_of_dvd (by omega) pow_padicValNat_dvd

theorem lower_bound_unit {k n : ℕ} (hk : 1 < k) (hn : 0 < n) (hfive : ¬ 5 ∣ k)
    (hsp : ∃ B, ∀ b ≥ B,
      min (padicValNat 2 (gap (k^n) (b+1))) (padicValNat 5 (gap (k^n) (b+1))) =
      min (padicValNat 2 (gap (k^n) b)) (padicValNat 5 (gap (k^n) b)) + n) :
    5 ^ (n - padicValNat 5 n) ≤ k^2+1 := by
  letI : Fact (Nat.Prime 5) := ⟨by decide⟩
  obtain ⟨B,hB⟩ := hsp
  have hkn : 1 < k^n := Nat.one_lt_pow hn.ne' hk
  have hk5 : ¬ 5 ∣ k^n := fun h => hfive ((by decide : Nat.Prime 5).dvd_of_dvd_pow h)
  have hb := slope_le (B := B) (fun i => min_le_right
    (padicValNat 2 (gap (k^n) i)) (padicValNat 5 (gap (k^n) i))) hB (slope_five hkn hk5)
  have h4 : 1 < k^4 := Nat.one_lt_pow (by decide) hk
  have hunit4 : ¬ 5 ∣ k^4 := fun h => hfive ((by decide : Nat.Prime 5).dvd_of_dvd_pow h)
  have h := padicValNat.pow_sub_pow (p := 5) (by decide : Odd 5) h4 (quartic_mod hfive) hunit4 hn.ne'
  have comm : (k^n)^4 = (k^4)^n := by rw [← pow_mul, ← pow_mul, Nat.mul_comm n 4]
  simp only [one_pow] at h
  rw [comm, h] at hb
  exact (Nat.pow_le_pow_right (by decide : 0 < 5) (show n-padicValNat 5 n ≤ _ by omega)).trans
    (prime_power_bound hk)

theorem tower_odd {m : ℕ} (hm : Odd m) (b : ℕ) : Odd (tower m b) := by
  cases b with
  | zero => simp [tower]
  | succ b => exact hm.pow

theorem two_gap_exact {m n : ℕ} (hm : 1 < m) (ho : Odd m)
    (hval : padicValNat 2 (m+1)+padicValNat 2 (m-1)=n+1) (b : ℕ) :
    padicValNat 2 (gap m (b+1)) = padicValNat 2 (gap m b)+n := by
  letI : Fact (Nat.Prime 2) := ⟨by decide⟩
  have hg := gap_pos hm b
  have hodd1 := Nat.odd_iff.mp (tower_odd ho (b+1))
  have hodd0 := Nat.odd_iff.mp (tower_odd ho b)
  have he : Even (gap m b) := by
    rw [Nat.even_iff]; unfold gap; omega
  have hmo := Nat.odd_iff.mp ho
  have hunit : ¬ 2 ∣ m ^ tower m b := fun h =>
    (show ¬ 2 ∣ m by omega) (Nat.prime_two.dvd_of_dvd_pow h)
  have hlte := padicValNat.pow_two_sub_pow (y:=1) hm (by omega) (by omega) hg.ne' he
  simp only [one_pow] at hlte
  have hbig := Nat.one_lt_pow hg.ne' hm
  rw [gap_next hm b, padicValNat.mul (pow_ne_zero _ (by omega)) (by omega),
    padicValNat.eq_zero_of_not_dvd hunit, zero_add]
  omega

theorem tower_linear_lower {m : ℕ} (hm : 1 < m) (b : ℕ) : b*m ≤ tower m b := by
  have grow (x : ℕ) (hx : 2 ≤ x) : x+m ≤ m^x := by
    induction x, hx using Nat.le_induction with
    | base => rw [pow_two]; nlinarith [Nat.sub_add_cancel (show 2 ≤ m by omega)]
    | succ x hx ih =>
      rw [pow_succ]
      have he : 2*(x+m) ≤ m*m^x := Nat.mul_le_mul (by omega) ih
      nlinarith
  induction b with
  | zero => simp [tower]
  | succ b ih =>
    cases b with
    | zero => simp [tower]
    | succ b =>
      have h1 : m ≤ (b+1)*m := by rw [Nat.succ_mul]; omega
      have hg := grow (tower m (b+1)) (by omega)
      change (b+1+1)*m ≤ m ^ tower m (b+1)
      rw [Nat.succ_mul]
      omega

theorem speed_of_odd_multiple {m n : ℕ} (hm : 1 < m) (ho : Odd m) (h5 : 5 ∣ m)
    (hsize : 3*n ≤ m) (hval : padicValNat 2 (m+1)+padicValNat 2 (m-1)=n+1) :
    ∃ B, ∀ b ≥ B,
      min (padicValNat 2 (gap m (b+1))) (padicValNat 5 (gap m (b+1))) =
      min (padicValNat 2 (gap m b)) (padicValNat 5 (gap m b)) + n := by
  letI : Fact (Nat.Prime 5) := ⟨by decide⟩
  have hgrow := two_gap_exact hm ho hval
  have hsum (b : ℕ) : padicValNat 2 (gap m b) = padicValNat 2 (m-1)+b*n := by
    induction b with
    | zero => simp [gap,tower]
    | succ b ih => rw [hgrow, ih, Nat.succ_mul]; omega
  have hbase : padicValNat 2 (m-1) ≤ m := by
    have ht := Nat.lt_two_pow_self (n:=padicValNat 2 (m-1))
    have hd := Nat.le_of_dvd (show 0 < m-1 by omega) (pow_padicValNat_dvd (p:=2) (n:=m-1))
    omega
  have h5bound (b : ℕ) : tower m b ≤ padicValNat 5 (gap m (b+1)) := by
    apply (padicValNat_dvd_iff_le (gap_pos hm (b+1)).ne').mp
    rw [gap_next hm b]
    exact (pow_dvd_pow_of_dvd h5 _).trans (dvd_mul_right _ _)
  have hmin (b : ℕ) (hb : 3 ≤ b) : padicValNat 2 (gap m b) ≤ padicValNat 5 (gap m b) := by
    obtain ⟨t,rfl⟩ := Nat.exists_eq_add_of_le hb
    have A := h5bound (2+t)
    have L := tower_linear_lower hm (2+t)
    have hnle : n ≤ m := by omega
    have hmul := Nat.mul_le_mul_left t hnle
    rw [hsum]
    convert_to padicValNat 2 (m-1) + (3+t)*n ≤ padicValNat 5 (gap m ((2+t)+1)) using 2 <;> try omega
    nlinarith
  refine ⟨3, fun b hb => ?_⟩
  rw [min_eq_left (hmin _ (by omega)), min_eq_left (hmin _ hb), hgrow]

end TetrationSpeed
