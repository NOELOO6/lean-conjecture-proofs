module

public import Mathlib.NumberTheory.SumFourSquares
public import Mathlib.Data.Nat.Sqrt
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Tactic

/-! # The least possible largest square in a four-square representation -/

@[expose] public section
namespace Conjectures.FourSquareBalance
open Classical
noncomputable section

def rep (n m : ℕ) := ∃ a b c d : ℕ,a^2+b^2+c^2+d^2=n ∧ a≤m ∧ b≤m ∧ c≤m ∧ d≤m

theorem exists_rep (n : ℕ) : ∃ m,rep n m := by
  obtain ⟨a,b,c,d,e⟩:=Nat.sum_four_squares n
  exact ⟨a+b+c+d,a,b,c,d,e,by omega,by omega,by omega,by omega⟩

def minimum (n : ℕ) := Nat.find (exists_rep n)
theorem min_rep (n : ℕ) : rep n (minimum n) := Nat.find_spec _
theorem min_le {n m : ℕ} (h : rep n m) : minimum n≤m := Nat.find_min' _ h
theorem rep_iff {n m : ℕ} : rep n m ↔ minimum n≤m := by
  refine ⟨min_le,?_⟩;intro h;obtain ⟨a,b,c,d,e,ha,hb,hc,hd⟩:=min_rep n
  exact ⟨a,b,c,d,e,by omega,by omega,by omega,by omega⟩

theorem size_bound (n : ℕ) : n≤4*(minimum n)^2 := by
  obtain ⟨a,b,c,d,e,ha,hb,hc,hd⟩:=min_rep n
  have a':=Nat.pow_le_pow_left ha 2;have b':=Nat.pow_le_pow_left hb 2
  have c':=Nat.pow_le_pow_left hc 2;have d':=Nat.pow_le_pow_left hd 2
  omega

theorem sq_res (x : ℕ) : (x%2=0 ∧ (x^2%8=0 ∨ x^2%8=4)) ∨ (x%2=1 ∧ x^2%8=1) := by
  have h:=Nat.mod_lt x (by decide : 0<8)
  rw [Nat.pow_mod x 2 8]
  interval_cases e : x%8 <;> norm_num <;> omega

theorem even_coords {a b c d n : ℕ} (h : a^2+b^2+c^2+d^2=4*n) (even : n%2=0) :
    a%2=0 ∧ b%2=0 ∧ c%2=0 ∧ d%2=0 := by
  have a':=sq_res a;have b':=sq_res b;have c':=sq_res c;have d':=sq_res d
  omega

theorem four_scale (n : ℕ) (hn : n%2=0) : minimum (4*n)=2*minimum n := by
  apply le_antisymm
  · obtain ⟨a,b,c,d,e,ha,hb,hc,hd⟩:=min_rep n
    apply min_le;refine ⟨2*a,2*b,2*c,2*d,?_,by omega,by omega,by omega,by omega⟩
    nlinarith
  · obtain ⟨a,b,c,d,e,ha,hb,hc,hd⟩:=min_rep (4*n)
    obtain ⟨a',b',c',d'⟩:=even_coords e hn
    have eq : (a/2)^2+(b/2)^2+(c/2)^2+(d/2)^2=n := by
      have h:=e
      rw [show a=2*(a/2) by omega,show b=2*(b/2) by omega,
        show c=2*(c/2) by omega,show d=2*(d/2) by omega] at h
      nlinarith
    have h:=min_le (m:=minimum (4*n)/2) (show rep n _ from
      ⟨a/2,b/2,c/2,d/2,eq,by omega,by omega,by omega,by omega⟩)
    omega

def ceiling (n : ℕ) := if n=0 then 0 else (n-1).sqrt/2+1
theorem ceiling_le (n m : ℕ) : ceiling n≤m ↔ n≤4*m^2 := by
  by_cases h : n=0
  · simp [ceiling,h]
  rw [ceiling,if_neg h,show ((n-1).sqrt/2+1≤m) ↔ (n-1).sqrt<2*m by omega,Nat.sqrt_lt']
  have a : (2*m)^2=4*m^2 := by ring
  omega

def gap (n : ℕ) := minimum n-ceiling n
def raw (n : ℕ) : ℝ := (minimum n:ℝ)-Real.sqrt n/2

theorem ceiling_spec (n : ℕ) : Real.sqrt n/2≤(ceiling n:ℝ) ∧
    (ceiling n:ℝ)<Real.sqrt n/2+1 := by
  have low:=(ceiling_le n (ceiling n)).mp le_rfl
  have lo : (n:ℝ)≤4*(ceiling n:ℝ)^2 := by exact_mod_cast low
  have root:=Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) n)
  have rt:=Real.sqrt_nonneg (n:ℝ)
  constructor
  · nlinarith [Nat.cast_nonneg (α:=ℝ) (ceiling n)]
  · by_cases z : ceiling n=0
    · rw [z];push_cast;linarith
    · have prev : ¬ceiling n≤ceiling n-1 := by omega
      rw [ceiling_le] at prev
      have hi : 4*((ceiling n:ℝ)-1)^2<(n:ℝ) := by
        have t : 4*(ceiling n-1)^2<n := by omega
        have q : (4:ℝ)*((ceiling n-1:ℕ):ℝ)^2<(n:ℝ) := by exact_mod_cast t
        rwa [Nat.cast_sub (by omega : 1≤ceiling n),Nat.cast_one] at q
      nlinarith

theorem raw_bounds (n : ℕ) : (gap n:ℝ)≤raw n ∧ raw n<(gap n:ℝ)+1 := by
  have h:=(ceiling_le n (minimum n)).mpr (size_bound n)
  obtain ⟨l,u⟩:=ceiling_spec n
  rw [gap,Nat.cast_sub h,raw];constructor <;> linarith

theorem gap_mono_raw {a b : ℕ} (e : raw a≤raw b) : gap a≤gap b := by
  obtain ⟨l,_⟩:=raw_bounds a;obtain ⟨_,u⟩:=raw_bounds b
  by_contra! h
  have : (gap b:ℝ)+1≤(gap a:ℝ) := by exact_mod_cast h
  linarith

theorem gap_strict_raw {a b : ℕ} (e : raw a+1≤raw b) : gap a<gap b := by
  have u:=(raw_bounds b).2;have l:=(raw_bounds a).1
  exact_mod_cast (show (gap a:ℝ)<(gap b:ℝ) by linarith)

theorem raw_scale (n : ℕ) (h : n%2=0) : raw (4*n)=2*raw n := by
  rw [raw,raw,four_scale n h,Nat.cast_mul,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_ofNat,
    Real.sqrt_mul (by norm_num : (0:ℝ)≤4)]
  norm_num;ring

end
end Conjectures.FourSquareBalance
