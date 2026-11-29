module

public import Conjectures.RascoeBijection

/-! # Preservation of the peak-height statistic

Each completed down-run contributes one to all subsequent Motzkin heights.
Each completed up-run subtracts one. Summing those contributions gives the
sum of the Dyck peak heights minus its semilength.
-/
@[expose] public section
namespace Conjectures.Rascoe
noncomputable section

def moment (z : ℤ) : List Bool → ℤ
  | [] => 0
  | b::w => z+moment (z+(if b then 1 else 0)) w

def profile (z : ℤ) : List Flag → ℤ
  | [] => 0
  | a::w => z+profile (z+delta a) w

theorem profile_lanes (u d : ℤ) (w : List Flag) :
    profile (d-u) w=moment d (w.map Prod.fst)-moment u (w.map Prod.snd) := by
  induction w generalizing u d with
  | nil => simp [profile,moment]
  | cons p w ih =>
    rcases p with ⟨l,r⟩
    change d-u+profile (d-u+delta (l,r)) w = d+moment _ _-(u+moment _ _)
    rw [show d-u+delta (l,r)=(d+(if l then 1 else 0))-(u+(if r then 1 else 0)) by unfold delta;ring,ih];ring

theorem profile_append (z : ℤ) (w t : List Flag) :
    profile z (w++t)=profile z w+profile (z+bal w) t := by
  induction w generalizing z with
  | nil => simp [profile]
  | cons p w ih => simp [profile,ih,add_assoc]

theorem moment_false_rep (z : ℤ) (n : ℕ) (t : List Bool) :
    moment z (rep false n++t)=n*z+moment z t := by
  induction n with
  | zero => simp [rep]
  | succ n ih => change z+moment (z+0) (rep false n++t)=_
                 rw [add_zero,ih];push_cast;ring

def runMoment (j : ℤ) : List ℕ → ℤ
  | [] => 0
  | a::l => (a+1:ℕ)*j + runMoment (j+1) l

theorem moment_lane (j : ℤ) (l : List ℕ) : moment j (lane l)=runMoment j l := by
  induction l generalizing j with
  | nil => rfl
  | cons a l ih => simp [lane,moment_false_rep,moment,runMoment,ih];ring

theorem peak_moments (r : Runs) (z j : ℤ) : peakRuns z r =
    total (r.map Prod.fst) + (runMoment j (r.map Prod.snd)-runMoment j (r.map Prod.fst)) +
    (r.length:ℤ)*z + (r.length+j-1)*endHt r := by
  induction r generalizing z j with
  | nil => simp [peakRuns,runMoment]
  | cons p r ih =>
    obtain ⟨u,d⟩:=p
    simp only [peakRuns,List.map_cons,Prod.fst,Prod.snd,total_cons,runMoment,List.length_cons,
      endHt_cons,ih (z+u-d) (j+1)]
    push_cast;ring

theorem Mot.cost_profile (m : Mot) (h : ℕ) :
    (m.cost h:ℤ) = (m.steps.length+1:ℕ)+2*(profile h m.steps+h) := by
  induction m generalizing h with
  | point => simp [Mot.cost,Mot.steps,profile];ring
  | flat c m ih => simp [Mot.cost,Mot.steps,profile,delta,ih];ring
  | arch u t hu ht =>
    simp [Mot.cost,Mot.steps,profile,profile_append,delta,u.exc.2,hu (h+1),ht h];ring

theorem Match.peak_cost {r : Runs} {m : Mot} (h : Match r m.steps) :
    (m.cost 0:ℤ) = 2*peaks 0 (bits r) - total (r.map Prod.fst) := by
  let all:=m.steps++[(true,true)]
  have a : all.map Prod.snd=lane (r.map Prod.fst) := by simpa [all] using h.2.symm
  have b : all.map Prod.fst=lane (r.map Prod.snd) := by simpa [all] using h.1.symm
  have area:=profile_lanes 0 0 all
  rw [a,b,moment_lane,moment_lane] at area
  have he : endHt r=0 := by simp [endHt,h.lengths.1,h.lengths.2]
  simp [all,profile_append,profile,h.balanced] at area
  have pp:=peak_moments r 0 0
  rw [bits_peaks,he] at *
  have cost:=m.cost_profile 0
  have len:=h.lengths.1
  push_cast at *
  linarith

end
end Conjectures.Rascoe
