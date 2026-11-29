import Conjectures.CloitreModel

namespace Conjectures.Cloitre
open Function
def Good (z : ℤ) := z%7=3 ∨ z%7=5 ∨ z%7=6
def energy (a b : ℤ) := 3*a*a-2*a*b+5*b*b
def Reaches (a b : ℤ) := ∃ n : ℕ, step^[n] (a,b) = (1,1)
def Primitive (a b : ℤ) := ∀ d : ℤ, d ∣ a → d ∣ b → d ∣ 1

theorem energy_nonneg (a b : ℤ) : 0 ≤ energy a b := by
  unfold energy
  nlinarith [sq_nonneg (a-b),sq_nonneg a,sq_nonneg b]

theorem shift {a b c d : ℤ} {k : ℕ} (s : step^[k] (a,b)=(c,d)) :
    Reaches a b ↔ Reaches c d := by
  have fixed : step (1,1)=(1,1) := by decide
  constructor
  · rintro ⟨n,h⟩
    refine ⟨n,?_⟩
    rw [←s,←iterate_add_apply,Nat.add_comm,iterate_add_apply,h,iterate_fixed fixed]
  · rintro ⟨n,h⟩
    exact ⟨n+k,by rw [iterate_add_apply,s,h]⟩

theorem double_good (z : ℤ) : Good (2*z) ↔ Good z := by
  unfold Good
  have h := Int.emod_nonneg z (by decide : (7:ℤ)≠0)
  have t := Int.emod_lt_of_pos z (by decide : (0:ℤ)<7)
  rw [Int.mul_emod]
  omega

theorem congr_good {a b d : ℤ} (eq : 2*a=b+7*d) : Good a ↔ Good b := by
  rw [←double_good a,eq]
  unfold Good
  simp [Int.add_emod,Int.mul_emod]

theorem not_reaches_cycle {a b : ℤ} (cy : step^[6] (a,b)=(a,b)) (ne : (a,b)≠(1,1)) :
    ¬ Reaches a b := by
  rintro ⟨n,h⟩
  have fix : step (1,1)=(1,1) := by decide
  have long : step^[6*n] (a,b)=(a,b) := by rw [iterate_mul]; exact iterate_fixed cy n
  have endpt : step^[6*n] (a,b)=(1,1) := by
    rw [show 6*n=5*n+n by omega,iterate_add_apply,h,iterate_fixed fix]
  exact ne (long.symm.trans endpt)

theorem unit_sign {a : ℤ} (h : a ∣ 1) : a=1 ∨ a= -1 := by
  obtain ⟨b,e⟩ := h
  rcases Int.mul_eq_one_iff_eq_one_or_neg_one.mp e.symm with t|t
  · exact Or.inl t.1
  · exact Or.inr t.1

theorem basin_odd (a b : ℤ) (ha : a%2=1) (hb : b%2=1) (hp : Primitive a b) :
    Reaches a b ↔ Good (a+2*b) := by
  by_cases eq : a=b
  · subst b
    have t := hp a dvd_rfl dvd_rfl
    have pm := unit_sign t
    rcases pm with rfl|rfl
    · exact ⟨fun _ => by norm_num [Good],fun _ => ⟨0,rfl⟩⟩
    · have fix : step (-1,-1)=(-1,-1) := by decide
      constructor
      · rintro ⟨n,h⟩; rw [iterate_fixed fix] at h; norm_num at h
      · intro bad; norm_num [Good] at bad
  by_cases cycle : b=3*a
  · subst b
    have t := hp a dvd_rfl (Int.dvd_mul_left 3 a)
    rcases unit_sign t with h|h <;> subst a
    all_goals
      constructor
      · exact fun reaches => False.elim (not_reaches_cycle (by decide) (by decide) reaches)
      · intro bad; norm_num [Good] at bad
  let t := (a+b)/2
  have ht : 2*t=a+b := by dsimp [t]; omega
  have firstStep : step (a,b)=(b,t) := by simp [step,t,show (a-b)%2=0 by omega]
  by_cases odd : t%2=1
  · have pr : Primitive b t := by
      intro d db dt
      exact hp d (by rw [show a=2*t-b by omega]; exact dvd_sub (dvd_mul_of_dvd_right dt 2) db) db
    have hE : (energy b t).toNat < (energy a b).toNat := by
      have hd : 4*(energy a b-energy b t)=7*(a-b)^2 := by rw [show a=2*t-b by omega]; unfold energy; ring
      have hpos : 0 < (a-b)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr eq)
      have := energy_nonneg b t
      omega
    rw [shift (k:=1) firstStep,basin_odd b t hb odd pr,show b+2*t=a+2*b by omega]
  · let u := t-b
    have e : t%2=0 := by omega
    have hu : u%2=1 := by dsimp [u]; omega
    have st : step^[3] (a,b)=(u,-b) := by
      change step (step (step (a,b)))=_
      rw [firstStep]
      simp [step,u,show (b-t)%2≠0 by omega,show (t-(t-b))%2≠0 by omega] <;> omega
    have au : a=2*u+b := by dsimp [u]; omega
    have pr : Primitive u (-b) := by
      intro d du dv
      have db : d ∣ b := dvd_neg.mp dv
      exact hp d (by rw [au];exact dvd_add (dvd_mul_of_dvd_right du 2) db) db
    have hE : (energy u (-b)).toNat < (energy a b).toNat := by
      have hd : 4*(energy a b-energy u (-b))=(3*a-b)^2 := by rw [au]; unfold energy; ring
      have hpos : 0 < (3*a-b)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr (Ne.symm cycle))
      have := energy_nonneg u (-b)
      omega
    rw [shift st,basin_odd u (-b) hu (by omega) pr]
    exact congr_good (d:= -b) (by omega)
termination_by (energy a b).toNat
decreasing_by all_goals assumption

end Conjectures.Cloitre
