module

public import Conjectures.FibonacciContinuedDigits

/-! # The continued-fraction cylinder with all partial quotients equal to one -/

@[expose] public section
namespace Conjectures.FibonacciCF

def between {R : Type*} [LT R] (a b x : R) := (a<x ∧ x<b) ∨ (b<x ∧ x<a)
noncomputable def mob (x : ℝ) : ℝ := 1/(1+x)

theorem mob_interval {x : ℝ} (h : 0 ≤ x) : 0 ≤ mob x ∧ mob x ≤ 1 := by
  unfold mob
  exact ⟨by positivity,(div_le_one (by positivity)).mpr (by linarith)⟩

theorem endpoints (n : ℕ) {x : ℝ} (h : 0 ≤ x ∧ x ≤ 1) :
    0 ≤ mob^[n] x ∧ mob^[n] x ≤ 1 := by
  induction n with
  | zero => exact h
  | succ n ih => rw [Function.iterate_succ_apply'];exact mob_interval ih.1

theorem mob_anti {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) : mob a < mob b ↔ b < a := by
  unfold mob
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  constructor <;> intro h <;> linarith

theorem flip {a b x : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hx : 0 ≤ x) :
    between (mob a) (mob b) (mob x) ↔ between a b x := by
  unfold between
  rw [mob_anti ha hx,mob_anti hx hb,mob_anti hb hx,mob_anti hx ha]
  tauto

theorem cylinder (n : ℕ) (x : ℝ) (h : 0 < x ∧ x < 1) (irr : Irrational x) :
    ones n x ↔ between (mob^[n] 0) (mob^[n] 1) x := by
  induction n generalizing x with
  | zero => simp [ones,between,h.1,h.2]
  | succ n ih =>
    let u:=x⁻¹-1
    have hU : 0 ≤ u := sub_nonneg.mpr ((one_le_inv₀ h.1).mpr h.2.le)
    have back : mob u=x := by simp [mob,u,one_div]
    have a:=endpoints n (x:=0) (by constructor <;> norm_num)
    have b:=endpoints n (x:=1) (by constructor <;> norm_num)
    rw [ones_tail,Function.iterate_succ_apply',Function.iterate_succ_apply' (f:=mob) n 1]
    have eq : between (mob (mob^[n] 0)) (mob (mob^[n] 1)) x ↔
        between (mob^[n] 0) (mob^[n] 1) u := by
      conv_lhs => rw [← back]
      exact flip a.1 b.1 hU
    rw [eq]
    have tail_eq (hd : digit x=1) : shift x=u := by
      unfold shift Int.fract u
      change _-((digit x:ℤ):ℝ)=_
      rw [hd];norm_num
    constructor
    · rintro ⟨hd,ho⟩
      exact tail_eq hd ▸ (ih _ (shift_unit irr) (irrational_shift irr)).mp ho
    · intro hu
      have unit : 0 < u ∧ u < 1 := by
        rcases hu with ⟨l,r⟩|⟨l,r⟩ <;> constructor <;> linarith [a.1,a.2,b.1,b.2]
      have hd : digit x=1 := by
        apply Int.floor_eq_iff.mpr
        simp only [Int.cast_one]
        dsimp [u] at unit
        constructor <;> linarith [unit.1,unit.2]
      refine ⟨hd,(ih _ (shift_unit irr) (irrational_shift irr)).mpr ?_⟩
      rwa [tail_eq hd]

theorem mob_fib (n : ℕ) : mob^[n] 0=(Nat.fib n:ℝ)/Nat.fib (n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,Nat.fib_add_two (n:=n),Nat.cast_add]
    have pos : 0 < (Nat.fib (n+1):ℝ) := by exact_mod_cast Nat.fib_pos.mpr (by omega)
    unfold mob
    field_simp
    ring

theorem right_fib (n : ℕ) : mob^[n] 1=(Nat.fib (n+1):ℝ)/Nat.fib (n+2) := by
  have e:=mob_fib (n+1)
  rw [Function.iterate_succ_apply] at e
  simpa [mob] using e

end Conjectures.FibonacciCF
