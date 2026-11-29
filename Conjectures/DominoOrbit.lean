module

public import Conjectures.DominoTransfers

/-! # A finite certificate for the transfer orbit

Start with a single empty boundary. A pair of ordinary columns advances
the vector by one stage. The table records its first ten stages, grouping
masks only when all ten displayed values agree. Both the transitions and
the quadratic relation between these vectors are checked in Lean. -/
@[expose] public section
namespace Conjectures.Domino
open Matrix

def profileClass (p : Mask) : Fin 6 :=
  match p.val with
  | 0 => 0
  | 3 | 24 => 1
  | 6 | 12 => 2
  | 9 | 18 => 3
  | 15 | 27 | 30 => 4
  | _ => 5

def entries (t : Fin 10) : Fin 6 → ℤ :=
  ![![1, 0, 0, 0, 0, 0],
    ![8, 3, 2, 1, 1, 0],
    ![95, 41, 25, 16, 15, 0],
    ![1183, 520, 312, 208, 192, 0],
    ![14824, 6533, 3910, 2623, 2415, 0],
    ![185921, 81967, 49039, 32928, 30305, 0],
    ![2332097, 1028208, 615120, 413088, 380160, 0],
    ![29253160, 12897651, 7715890, 5181761, 4768673, 0],
    ![366944287, 161785081, 96786185, 64998896, 59817135, 0],
    ![4602858719, 2029392536, 1214062056, 815330480, 750331584, 0]] t

def sampleZ (t : Fin 10) (p : Mask) : ℤ := entries t (profileClass p)
def sample (t : Fin 10) (p : Mask) : ℚ := (sampleZ t p : ℚ)

theorem sample_eq (t : Fin 10) : sample t = fun p => (sampleZ t p : ℚ) := rfl

theorem cast_totals {α : Type*} (l : List α) (f : α → ℤ) :
    (((l.map f).sum : ℤ) : ℚ) = (l.map fun x => (f x : ℚ)).sum := by
  induction l with
  | nil => simp
  | cons x l ih => simp [ih]

theorem sample_zero : sample 0=Pi.single 0 1 := by
  funext p; fin_cases p <;> decide

theorem sample_step_check (j : Fin 9) : ∀ p : Mask,
    ((neighbors false p).map (fun q => ((neighbors false q).map (sampleZ j.castSucc)).sum)).sum =
      sampleZ j.succ p := by
  fin_cases j <;> decide

theorem sample_step (j : Fin 9) :
    (mat false)^2 *ᵥ sample j.castSucc = sample j.succ := by
  funext p
  rw [pow_two,← Matrix.mulVec_mulVec,sparse_mulVec]
  rw [show mat false *ᵥ sample j.castSucc =
    (fun q => ((neighbors false q).map (sample j.castSucc)).sum) from
      funext (sparse_mulVec false (sample j.castSucc))]
  have h:=congrArg (fun z : ℤ => (z : ℚ)) (sample_step_check j p)
  simpa only [cast_totals,sample_eq] using h

def orbit (k : ℕ) : Mask → ℚ := ((mat false)^2)^k *ᵥ Pi.single 0 1

theorem orbit_sample (t : Fin 10) : orbit t.val=sample t := by
  induction t using Fin.induction with
  | zero => rw [sample_zero]; change (mat false^2)^0 *ᵥ _=_; rw [pow_zero,one_mulVec]
  | succ i ih =>
    change ((mat false)^2)^(i.val+1) *ᵥ _ = _
    rw [pow_succ',← Matrix.mulVec_mulVec]
    change (mat false)^2 *ᵥ orbit i.val=_
    change (mat false)^2 *ᵥ orbit i.castSucc.val=_
    rw [ih,sample_step]

theorem quadratic_certificate (g : Fin 6) : ∀ h : Fin 6,
    (-1 : ℤ) * (entries 0 g * entries 0 h) + (192 : ℤ) * (entries 1 g * entries 1 h) + (-5760 : ℤ) * (entries 2 g * entries 2 h) + (49283 : ℤ) * (entries 3 g * entries 3 h) + (-147264 : ℤ) * (entries 4 g * entries 4 h) + (147264 : ℤ) * (entries 5 g * entries 5 h) + (-49283 : ℤ) * (entries 6 g * entries 6 h) + (5760 : ℤ) * (entries 7 g * entries 7 h) + (-192 : ℤ) * (entries 8 g * entries 8 h) + (1 : ℤ) * (entries 9 g * entries 9 h) = 0 := by
  fin_cases g <;> decide

def firstValues : Fin 9 → ℤ := ![1, 196, 31329, 4941729, 777852100, 122398521025, 19259046351169, 3030333168565444, 476810204277773601]

theorem initial_certificate (t : Fin 9) :
    (∑ p : Mask, sampleZ t.castSucc p * ((neighbors true p).map (sampleZ t.castSucc)).sum)
      =firstValues t := by fin_cases t <;> decide

theorem initial_rational (t : Fin 9) :
    (∑ p : Mask, sample t.castSucc p * ((neighbors true p).map (sample t.castSucc)).sum)
      =(firstValues t : ℚ) := by
  have h:=congrArg (fun z : ℤ => (z : ℚ)) (initial_certificate t)
  simpa only [Int.cast_sum,Int.cast_mul,cast_totals,sample_eq] using h

end Conjectures.Domino
