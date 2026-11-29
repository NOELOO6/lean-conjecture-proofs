module

public import Conjectures.FourSquareScale

/-! # Comparing the three record candidates across each power-of-four interval -/

@[expose] public section
namespace Conjectures.FourSquareBalance

theorem sqrt_bracket (n a b : ℕ) (l : a^2≤10000*n) (u : 10000*n≤b^2) :
    (a:ℝ)/100≤Real.sqrt n ∧ Real.sqrt n≤(b:ℝ)/100 := by
  have lo : (a:ℝ)^2≤10000*(n:ℝ) := by exact_mod_cast l
  have hi : 10000*(n:ℝ)≤(b:ℝ)^2 := by exact_mod_cast u
  have rt:=Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) n)
  have nn:=Real.sqrt_nonneg (n:ℝ)
  have pa:=Nat.cast_nonneg (α:=ℝ) a;have pb:=Nat.cast_nonneg (α:=ℝ) b
  constructor <;> nlinarith

theorem raw_small {n : ℕ} (h : 324*(minimum n)^2≤169*n) :
    raw n≤(2/9:ℝ)*Real.sqrt n := by
  have h' : (324:ℝ)*(minimum n:ℝ)^2≤169*(n:ℝ) := by exact_mod_cast h
  have r:=Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) n)
  have nn:=Real.sqrt_nonneg (n:ℝ)
  have m:=Nat.cast_nonneg (α:=ℝ) (minimum n)
  unfold raw;nlinarith

theorem room_right : (2/9:ℝ)*Real.sqrt 176≤raw 96 := by
  simp only [raw,min96,Nat.cast_ofNat]
  have h:=sqrt_bracket 96 979 980 (by decide) (by decide)
  have g:=sqrt_bracket 176 1326 1327 (by decide) (by decide)
  push_cast at *;linarith [h.2,g.2]
theorem room_middle : (2/9:ℝ)*Real.sqrt 224≤raw 176 := by
  simp only [raw,min176,Nat.cast_ofNat]
  have h:=sqrt_bracket 176 1326 1327 (by decide) (by decide)
  have g:=sqrt_bracket 224 1496 1497 (by decide) (by decide)
  push_cast at *;linarith [h.2,g.2]
theorem room_last : (2/9:ℝ)*Real.sqrt 384≤raw 224 := by
  simp only [raw,min224,Nat.cast_ofNat]
  have h:=sqrt_bracket 224 1496 1497 (by decide) (by decide)
  have g:=sqrt_bracket 384 1959 1960 (by decide) (by decide)
  push_cast at *;linarith [h.2,g.2]

theorem jump_one : 1≤4*(raw 176-raw 96) := by
  simp only [raw,min96,min176,Nat.cast_ofNat]
  have h:=sqrt_bracket 96 979 980 (by decide) (by decide)
  have g:=sqrt_bracket 176 1326 1327 (by decide) (by decide)
  push_cast at *;linarith [h.1,g.2]
theorem jump_two : 1≤4*(raw 224-raw 176) := by
  simp only [raw,min176,min224,Nat.cast_ofNat]
  have h:=sqrt_bracket 176 1326 1327 (by decide) (by decide)
  have g:=sqrt_bracket 224 1496 1497 (by decide) (by decide)
  push_cast at *;linarith [h.1,g.2]
theorem jump_three : 1≤4*(raw 384-raw 224) := by
  simp only [raw,min224,min384,Nat.cast_ofNat]
  have h:=sqrt_bracket 224 1496 1497 (by decide) (by decide)
  have g:=sqrt_bracket 384 1959 1960 (by decide) (by decide)
  push_cast at *;linarith [h.1,g.2]

theorem exceptional30 : raw 30≤raw 24 := by
  simp only [raw,min30,min24,Nat.cast_ofNat]
  have h:=sqrt_bracket 30 547 548 (by decide) (by decide)
  have g:=sqrt_bracket 24 489 490 (by decide) (by decide)
  push_cast at *;linarith [h.1,g.2]
theorem exceptional46 : raw 46≤raw 44 := by
  simp only [raw,min46,min44,Nat.cast_ofNat]
  have h:=sqrt_bracket 46 678 679 (by decide) (by decide)
  have g:=sqrt_bracket 44 663 664 (by decide) (by decide)
  push_cast at *;linarith [h.1,g.2]
theorem exceptional62 : raw 62≤raw 56 := by
  simp only [raw,min62,min56,Nat.cast_ofNat]
  have h:=sqrt_bracket 62 787 788 (by decide) (by decide)
  have g:=sqrt_bracket 56 748 749 (by decide) (by decide)
  push_cast at *;linarith [h.1,g.2]

theorem band {n : ℕ} (hn : 96≤n) :
    ∃ m,96*4^m≤n ∧ n<384*4^m := by
  induction n using Nat.strong_induction_on with | _ n ih
  by_cases small : n<384
  · exact ⟨0,by simpa using hn,by simpa using small⟩
  obtain ⟨m,h,u⟩:=ih (n/4) (by omega) (by omega)
  use m+1;rw [pow_succ];omega

theorem scaled_room {n a b : ℕ} (ha : a%2=0) (k : ℕ)
    (sz : n≤b*4^k) (small : raw n≤(2/9:ℝ)*Real.sqrt n)
    (room : (2/9:ℝ)*Real.sqrt b≤raw a) : gap n≤gap (a*4^k) := by
  apply gap_mono_raw
  have h:=Real.sqrt_le_sqrt (show (n:ℝ)≤((b*4^k:ℕ):ℝ) by exact_mod_cast sz)
  rw [sqrt_pow_four] at h
  rw [raw_pow_four a ha k]
  have right:=mul_le_mul_of_nonneg_left room (by positivity : (0:ℝ)≤2^k)
  linarith

theorem scaled_jump {a b : ℕ} (ha : a%2=0) (hb : b%2=0) {k : ℕ} (hk : 2≤k)
    (h : 1≤4*(raw b-raw a)) : gap (a*4^k)<gap (b*4^k) := by
  apply gap_strict_raw
  rw [raw_pow_four a ha,raw_pow_four b hb]
  have m : (4:ℝ)≤2^k := by calc (4:ℝ)=2^2 := by norm_num
                                 _≤2^k := pow_le_pow_right₀ (by norm_num) hk
  nlinarith [mul_nonneg (sub_nonneg.mpr m) (show 0≤raw b-raw a by linarith)]

end Conjectures.FourSquareBalance
