import ModCounts
namespace Firoozbakht

def decadeSize (d : ℕ) := below d-below (d-1)
noncomputable def coefficient (d : ℕ) := (initial (below d) 2).gap
def reflect (h : ℕ) (s : R) := if Even h then s else -s-1

theorem reflect_add (h k : ℕ) (s : R) :
    reflect k (reflect h s)=reflect (h+k) s := by
  by_cases a : Even h <;> by_cases b : Even k <;> by_cases c : Even (h+k)
  all_goals simp only [reflect,a,b,c,if_true,if_false]
  all_goals first | (simp only [Nat.even_iff] at a b c; omega) | ring

theorem even_decade {e : ℕ} (le : 1≤e) (par : Even (e+1)) :
    coefficient (e+1)=coefficient e+(decadeSize (e+1):R) := by
  rw [coefficient,boundary_transition e 2 (below_pos le)]
  simp [gapRun,sign,par.neg_one_pow,coefficient,decadeSize]

theorem odd_decade {e : ℕ} (le : 1≤e) (par : Odd (e+1)) :
    coefficient (e+1)=reflect (decadeSize (e+1)) (coefficient e) := by
  rw [coefficient,boundary_transition e 2 (below_pos le)]
  simp [gapRun,sign,par.neg_one_pow,coefficient,decadeSize,reflect,show (-1:R)≠1 by decide,sub_eq_add_neg]

/-- Five congruences on the eight as-yet large decimal blocks suffice.
Counts refer to the number of primes with exactly the specified digit width. -/
def ResidueChecks :=
  (decadeSize 9+decadeSize 11)%2=1 ∧ decadeSize 10%11=0 ∧
  (decadeSize 13+decadeSize 15)%2=0 ∧ decadeSize 14%11=0 ∧
  (decadeSize 12+decadeSize 16)%11=9

theorem final_arithmetic (a9 a10 a11 a12 a13 a14 a15 a16 : ℕ)
    (a : (a9+a11)%2=1) (b : a10%11=0) (c : (a13+a15)%2=0) (d : a14%11=0)
    (e : (a12+a16)%11=9) :
    reflect a15 (reflect a13 (reflect a11 (reflect a9 8+a10)+a12)+a14)+a16=0 := by
  have ten : (a10:R)=0 := (ZMod.natCast_eq_natCast_iff' _ 0 11).mpr b
  have fourteen : (a14:R)=0 := (ZMod.natCast_eq_natCast_iff' _ 0 11).mpr d
  have sum : (a12:R)+(a16:R)=9 := by
    rw [←Nat.cast_add];exact (ZMod.natCast_eq_natCast_iff' _ 9 11).mpr e
  have first : ¬ Even (a9+a11) := by rw [Nat.even_iff];omega
  have second : Even (a13+a15) := Nat.even_iff.mpr c
  rw [ten,fourteen,add_zero,add_zero,reflect_add,reflect_add]
  simp only [reflect,second,if_true,first,if_false]
  rw [add_assoc,sum]
  decide

private theorem eight_steps (g : ℕ→R) (h : ℕ→ℕ)
    (ev : (i : ℕ) → (1 ≤ i) → Even (i+1) → g (i+1)=g i+(h (i+1):R))
    (od : (i : ℕ) → (1 ≤ i) → Odd (i+1) → g (i+1)=reflect (h (i+1)) (g i))
    (start : g 8=8) (a : (h 9+h 11)%2=1) (b : h 10%11=0) (c : (h 13+h 15)%2=0)
    (d : h 14%11=0) (e : (h 12+h 16)%11=9) : g 16=0 := by
  rw [ev 15 (by decide) (by decide),
    od 14 (by decide) (by decide),ev 13 (by decide) (by decide),
    od 12 (by decide) (by decide),ev 11 (by decide) (by decide),
    od 10 (by decide) (by decide),ev 9 (by decide) (by decide),
    od 8 (by decide) (by decide),start]
  exact final_arithmetic _ _ _ _ _ _ _ _ a b c d e

theorem last_coefficient (start : coefficient 8=8) (checks : ResidueChecks) : coefficient 16=0 :=
  eight_steps coefficient decadeSize (fun i => even_decade (e:=i)) (fun i => odd_decade (e:=i)) start checks.1 checks.2.1
    checks.2.2.1 checks.2.2.2.1 checks.2.2.2.2

end Firoozbakht
#print axioms Firoozbakht.last_coefficient
