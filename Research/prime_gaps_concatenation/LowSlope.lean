import FiveChecks
import Mathlib.Tactic.FinCases
namespace Firoozbakht

private theorem low_blocks (f t : ℕ→ℕ)
    (c1 : f 1=t 1) (c2 : f 2=t 2) (c3 : f 3=t 3) (c4 : f 4=t 4) (c5 : f 5=t 5) (c6 : f 6=t 6) (c7 : f 7=t 7) (c8 : f 8=t 8) :
    ∀ d : Fin 7, f (d.val+2)-f (d.val+1)=t (d.val+2)-t (d.val+1) := by
  intro d
  fin_cases d
  · exact congrArg₂ Nat.sub c2 c1
  · exact congrArg₂ Nat.sub c3 c2
  · exact congrArg₂ Nat.sub c4 c3
  · exact congrArg₂ Nat.sub c5 c4
  · exact congrArg₂ Nat.sub c6 c5
  · exact congrArg₂ Nat.sub c7 c6
  · exact congrArg₂ Nat.sub c8 c7

theorem starting_slope (c2 : below 2=tabulated 2) (c3 : below 3=tabulated 3)
    (c4 : below 4=tabulated 4) (c5 : below 5=tabulated 5) (c6 : below 6=tabulated 6)
    (c7 : below 7=tabulated 7) (c8 : below 8=tabulated 8) : coefficient 8=8 := by
  have one : coefficient 1=10 := by
    change (initial (below 1) 2).gap=10
    rw [below_one]
    have h := initial_add 1 3 2 (by decide)
    rw [show 1+3=4 by decide] at h
    rw [h,scan_gap_run (e:=1) (block_width (e:=0) (by decide +kernel : below 0≤1)
      (by rw [show 0+1=1 by decide,below_one])),block_length]
    decide +kernel
  have blocks := low_blocks below tabulated below_one c2 c3 c4 c5 c6 c7 c8
  have step (e : ℕ) (lo : 1≤e) (hi : e≤7) :
      coefficient (e+1)=gapRun 2 (e+1) (coefficient e) (tabulated (e+1)-tabulated e) := by
    have bd := blocks ⟨e-1,by omega⟩
    change below (e-1+2)-below (e-1+1)=tabulated (e-1+2)-tabulated (e-1+1) at bd
    rw [show e-1+2=e+1 by omega,show e-1+1=e by omega] at bd
    exact (boundary_transition _ _ (below_pos lo)).trans (congrArg (gapRun _ _ _) bd)
  have recursion (f : ℕ→R) (eq1 : f 1=10)
      (next : (i : ℕ) → (1 ≤ i) → (i ≤ 7) → f (i+1)=gapRun 2 (i+1) (f i) (tabulated (i+1)-tabulated i)) :
      f 8=8 := by
    rw [next 7 (by decide) (by decide),next 6 (by decide) (by decide),next 5 (by decide) (by decide),
      next 4 (by decide) (by decide),next 3 (by decide) (by decide),next 2 (by decide) (by decide),
      next 1 (by decide) (by decide),eq1]
    decide +kernel
  exact recursion coefficient one step

end Firoozbakht
#print axioms Firoozbakht.starting_slope
