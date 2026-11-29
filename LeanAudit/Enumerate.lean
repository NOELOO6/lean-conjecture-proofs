import Rotation
namespace Conjectures.FibonacciSections
open OMA.S_oeis_a339950
open scoped goldenRatio
noncomputable section

def whole (m : ℕ) : ℤ := ⌊(m:ℝ)*φ⌋
def carryBit (m : ℕ) : ℤ := if t m<1/2 then 0 else 1
def num (m : ℕ) : ℤ := 2*m+3*whole m+1+carryBit m
def entry (m : ℕ) : ℕ := (num m).toNat

private theorem eps_pos : 0 < 5-3*φ := by
  by_contra! h
  have := mul_nonneg (show 0≤φ-5/3 by linarith) (show 0≤φ+2/3 by linarith [phi_bds.1])
  nlinarith [phi_sq]

private theorem form (m a e : ℤ) : ((2*m+3*a+1+e:ℤ):ℝ)*φ-((3*m+5*a+1+2*e:ℤ):ℝ)=
    (φ-1)+(φ-2)*e+(5-3*φ)*((m:ℝ)*φ-a) := by
  push_cast; nlinarith only [congrArg (· * (m:ℝ)) phi_sq]

private theorem whole_nonneg (m : ℕ) : 0≤whole m :=
  Int.floor_nonneg.mpr (mul_nonneg (Nat.cast_nonneg _) Real.goldenRatio_pos.le)

theorem entry_cast (m : ℕ) : (entry m:ℤ)=num m := by
  apply Int.toNat_of_nonneg
  unfold num carryBit
  split <;> have := whole_nonneg m <;> omega

theorem entry_pos (m : ℕ) : 0<entry m := by
  have he := entry_cast m
  unfold num carryBit at he
  split at he <;> have := whole_nonneg m <;> omega

theorem entry_formula (m : ℕ) : num m=b m+1 := by
  have hphi : (1+Real.sqrt 5)/2=φ := rfl
  have hs : (-1+Real.sqrt 5)/2=φ-1 := by rw [←hphi]; ring
  have hne : φ-1≠0 := by linarith [phi_bds.1]
  have q₁ : (m:ℝ)*2/(φ-1)=2*((m:ℝ)*φ) := by
    apply (div_eq_iff hne).mpr
    nlinarith only [congrArg (· * (m:ℝ)) phi_sq]
  have q₂ : (m:ℝ)*φ/(φ-1)=(m:ℝ)*φ+m := by
    apply (div_eq_iff hne).mpr
    nlinarith only [congrArg (· * (m:ℝ)) phi_sq]
  have hd : (m:ℝ)*φ=(whole m:ℝ)+t m := by simp [whole,t,Int.fract]
  have hf : ⌊2*((m:ℝ)*φ)⌋=2*whole m+carryBit m := by
    apply Int.floor_eq_iff.mpr
    have ht := t_bounds m
    unfold carryBit
    split <;> push_cast <;> constructor <;> linarith [ht.1,ht.2]
  unfold b
  rw [hs,hphi,q₁,q₂,hf]
  have h : ⌊(m:ℝ)*φ + m⌋=whole m+(m:ℤ) := by simpa [whole] using Int.floor_add_intCast ((m:ℝ)*φ) (m:ℤ)
  rw [h,num]; ring

theorem entry_in_bands (m : ℕ) : bands (t (entry m)) := by
  let a:=whole m
  let e:=carryBit m
  let h : ℤ:=3*m+5*a+1+2*e
  have he : ((entry m:ℕ):ℝ)*φ-h=(φ-1)+(φ-2)*e+(5-3*φ)*t m := by
    have hh := form (m:ℤ) a e
    have hh' : (((entry m:ℕ):ℤ):ℝ) = ((num m:ℤ):ℝ) := by exact_mod_cast entry_cast m
    rw [← show num m=2*(m:ℤ)+3*a+1+e from rfl,←hh'] at hh
    simpa [h,a,whole,t,Int.fract] using hh
  have ht := t_bounds m
  have low := mul_nonneg eps_pos.le ht.1
  have high := mul_lt_mul_of_pos_left ht.2 eps_pos
  have hhalf := le_or_gt (1/2:ℝ) (t m)
  have hi : ((φ-1)/2 ≤ ((entry m:ℝ)*φ-h) ∧ ((entry m:ℝ)*φ-h)<cut) ∨
      (φ-1≤((entry m:ℝ)*φ-h) ∧ ((entry m:ℝ)*φ-h)<1-(φ-1)/2) := by
    rcases hhalf with hhalf|hhalf
    · have hh := mul_le_mul_of_nonneg_left hhalf eps_pos.le
      have e1 : e=1 := if_neg (not_lt.mpr hhalf)
      rw [e1] at he
      norm_num at he
      left; unfold cut; constructor <;> linarith
    · have hh := mul_lt_mul_of_pos_left hhalf eps_pos
      have e0 : e=0 := if_pos hhalf
      rw [e0] at he
      norm_num at he
      right; constructor <;> linarith
  have hh : ⌊(entry m:ℝ)*φ⌋=h := by
    apply Int.floor_eq_iff.mpr
    rcases hi with ⟨hx,hy⟩|⟨hx,hy⟩ <;> unfold cut at * <;> constructor <;> linarith [phi_bds.1,phi_bds.2]
  unfold bands t Int.fract
  rw [hh]
  exact hi.imp (fun ⟨hl,hu⟩ => ⟨hl,hu.le⟩) (fun ⟨hl,hu⟩ => ⟨hl,hu.le⟩)

private theorem strict_ends (k : ℕ) :
    t k ≠ cut ∧ t k ≠ 1-(φ-1)/2 := by
  have hi (j : ℤ) (h : j≠0) := Real.goldenRatio_irrational.intCast_mul h
  constructor
  · intro h
    have hh := (hi ((k:ℤ)+1) (by omega)).ne_int (whole k+2)
    push_cast at hh
    unfold t Int.fract cut at h
    apply hh; dsimp [whole]; linarith
  · intro h
    have hh := (hi (2*k+1) (by omega)).ne_int (2*whole k+3)
    push_cast at hh
    unfold t Int.fract at h
    apply hh; dsimp [whole]; linarith

theorem bands_in_range (k : ℕ) (hk : 0<k) (hb : bands (t k)) : ∃ m, entry m=k := by
  let h:=whole k
  let e : ℤ:=if t k≤cut then 1 else 0
  let m : ℤ:=5*k-3*h-2+e
  let a : ℤ:= -3*k+2*h+1-e
  have hk' : 2*m+3*a+1+e=(k:ℤ) := by dsimp [m,a]; ring
  have hh' : 3*m+5*a+1+2*e=h := by dsimp [m,a]; ring
  have he := form m a e
  rw [hk',hh'] at he
  change t k=(φ-1)+(φ-2)*e+(5-3*φ)*((m:ℝ)*φ-a) at he
  let f := (m:ℝ)*φ-a
  have hlo : 0≤f ∧ f<1 ∧ e=(if f<1/2 then 0 else 1) := by
    have cmp (c : ℝ) : (5-3*φ)*f < (5-3*φ)*c ↔ f<c := mul_lt_mul_iff_right₀ eps_pos
    have cle (c : ℝ) : (5-3*φ)*c ≤ (5-3*φ)*f ↔ c≤f := mul_le_mul_iff_right₀ eps_pos
    change t k=(φ-1)+(φ-2)*e+(5-3*φ)*f at he
    rcases hb with ⟨hl,hu⟩|⟨hl,hu⟩
    · have he1 : e=1 := if_pos hu
      have ht := lt_of_le_of_ne hu (strict_ends k).1
      unfold cut at ht
      rw [he1] at he
      norm_num at he
      have low : 1/2≤f := (cle (1/2)).mp (by linarith)
      have high : f<1 := (cmp 1).mp (by linarith)
      exact ⟨by linarith,high,by rw [if_neg (not_lt.mpr low),he1]⟩
    · have hnc : ¬t k≤cut := by unfold cut; linarith [phi_bds.1]
      have he0 : e=0 := if_neg hnc
      have ht := lt_of_le_of_ne hu (strict_ends k).2
      rw [he0] at he
      norm_num at he
      have low : 0≤f := (cle 0).mp (by linarith)
      have high : f<1/2 := (cmp (1/2)).mp (by linarith)
      exact ⟨low,by linarith,by rw [if_pos high,he0]⟩
  have hm : 0≤m := by
    by_contra! hn
    have hh : (m:ℝ)<0 := by exact_mod_cast hn
    have hprod := mul_neg_of_neg_of_pos hh Real.goldenRatio_pos
    have ha : a<0 := by
      have hf := hlo.1; dsimp [f] at hf
      exact_mod_cast (by linarith : (a:ℝ)<0)
    have hem : e=0 ∨ e=1 := by dsimp [e]; split <;> simp
    omega
  let n:=m.toNat
  have hn : (n:ℤ)=m := Int.toNat_of_nonneg hm
  have hnr : (n:ℝ)=(m:ℝ) := by exact_mod_cast hn
  have hfloor : whole n=a := by
    apply Int.floor_eq_iff.mpr
    rw [hnr]
    have hf:=hlo.1;have hg:=hlo.2.1; dsimp [f] at hf hg; constructor <;> linarith
  have hf : t n=f := by change (n:ℝ)*φ-whole n=f; rw [hnr,hfloor]
  have hc : carryBit n=e := by unfold carryBit; rw [hf]; exact hlo.2.2.symm
  refine ⟨n,?_⟩
  have hc' := entry_cast n
  rw [num,hfloor,hn,hc,hk'] at hc'
  exact_mod_cast hc'

theorem entry_strict : StrictMono entry := by
  apply strictMono_nat_of_lt_succ
  intro m
  have h (m : ℕ) : whole m<whole (m+1) := by
    have he := Int.floor_le ((m:ℝ)*φ)
    have hg := Int.lt_floor_add_one (((m:ℝ)+1)*φ)
    have H : ((whole m:ℤ):ℝ)+1 < ((whole (m+1):ℤ):ℝ)+1 := by
      simp only [whole,Nat.cast_add,Nat.cast_one]; linarith [phi_bds.1]
    exact_mod_cast (by linarith : ((whole m:ℤ):ℝ)<((whole (m+1):ℤ):ℝ))
  have he := entry_cast m
  have he' := entry_cast (m+1)
  simp only [num,Nat.cast_add,Nat.cast_one] at he he'
  unfold carryBit at he he'
  split at he <;> split at he' <;> have := h m <;> omega
end
end Conjectures.FibonacciSections
