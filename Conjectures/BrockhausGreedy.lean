module

public import Conjectures.BrockhausBands
public import Mathlib.Data.List.GetD

/-! # Alternating two logarithmic intervals

After position F, the values through F have been used. The next values
alternate between the first unused entry of the next interval and the
first unused entry of the current one. The two occupied segments record
all previous choices, which makes each minimum in the greedy rule exact. -/
@[expose] public section
namespace Conjectures.Brockhaus
noncomputable section

def Used (n m : ℕ) : Prop := m∈tab (n-1)
def candidates (n : ℕ) : Set ℕ := {m | 0 < m ∧ ¬Used n m ∧ band m≠band (b n)}

@[simp] theorem tab_length (n : ℕ) : (tab n).length=n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [tab,ih]

theorem tab_step {n : ℕ} (hn : 0 < n) : tab n=tab (n-1)++[sInf (candidates n)] := by
  obtain ⟨i,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
  rfl

theorem b_step {n : ℕ} (hn : 0 < n) : b (n+1)=sInf (candidates n) := by
  change (tab n).getD n 0=_
  rw [tab_step hn,List.getD_append_right]
  · simp [show n-(n-1+1)=0 by omega,List.getD]
  · simp; omega

theorem used_step {n : ℕ} (hn : 0 < n) (m : ℕ) : Used (n+1) m ↔ Used n m ∨ m=b (n+1) := by
  change m∈tab n ↔ _
  rw [tab_step hn,b_step hn]
  simp [Used]

theorem choose_min {n v : ℕ} (hn : 0 < n) (hv : v∈candidates n)
    (hl : ∀ m∈candidates n,v ≤ m) : b (n+1)=v := by
  rw [b_step hn]
  exact IsLeast.csInf_eq ⟨hv,hl⟩

def Closed (f : ℕ) := b f=f ∧ ∀ m, Used f m ↔ 0 < m ∧ m ≤ f

def Stage (j t : ℕ) : Prop :=
  b (point j+2*t)=point j+t ∧ ∀ m, Used (point j+2*t) m ↔
    (0 < m ∧ m ≤ point j+t) ∨ (boundary (j+1) ≤ m ∧ m < boundary (j+1)+t)

theorem stage_zero {j : ℕ} (hc : Closed (point j)) : Stage j 0 := by
  refine ⟨by simpa using hc.1,fun m => ?_⟩
  simpa only [Nat.mul_zero,Nat.add_zero] using ((hc.2 m).trans (by omega))

theorem low_band {j t : ℕ} (ht : t ≤ gap j) : band (point j+t)=j := by
  apply band_of_bounds
  · have:=(point_bounds j).1;omega
  · have:=gap_eq j; omega

theorem high_band {j t : ℕ} (ht : t ≤ gap j) : band (boundary (j+1)+t)=(j+1:ℕ) := by
  apply band_of_bounds
  · omega
  · have hg:=gap_eq j
    have hq:=end_eq j
    have hb:=(point_bounds (j+1)).2
    omega

theorem next_high {j t : ℕ} (ht : t ≤ gap j) (hs : Stage j t) :
    b (point j+2*t+1)=boundary (j+1)+t := by
  have hg:=gap_eq j
  have hp:=point_pos j
  have hb:=boundary_pos (j+1)
  have hdiff : band (boundary (j+1)+t)≠band (b (point j+2*t)) := by
    rw [hs.1,high_band ht,low_band ht]; push_cast; omega
  apply choose_min (by omega)
  · exact ⟨by omega,fun h => by have:=(hs.2 _).mp h; omega,hdiff⟩
  · rintro m ⟨hm,hu,hd⟩
    by_contra! hlt
    have hfree:=mt (hs.2 m).mpr hu
    have hlo : point j+t < m := by omega
    have hhi : m < boundary (j+1) := by omega
    have hmBand:=band_of_bounds (j:=j) (n:=m) (by have:=(point_bounds j).1;omega) hhi
    exact hd (by rw [hs.1,low_band ht,hmBand])

theorem high_used {j t : ℕ} (ht : t ≤ gap j) (hs : Stage j t) (m : ℕ) :
    Used (point j+2*t+1) m ↔ (0 < m ∧ m ≤ point j+t) ∨
      (boundary (j+1) ≤ m ∧ m < boundary (j+1)+t+1) := by
  rw [used_step (by have:=point_pos j;omega),hs.2,next_high ht hs]
  omega

theorem stage_succ {j t : ℕ} (ht : t < gap j) (hs : Stage j t) : Stage j (t+1) := by
  have hp:=point_pos j
  have hg:=gap_eq j
  have hh:=next_high ht.le hs
  have he : point j+2*(t+1)=point j+2*t+1+1 := by omega
  have low : b (point j+2*t+1+1)=point j+(t+1) := by
    apply choose_min (by omega)
    · refine ⟨by omega,fun h => ?_,?_⟩
      · have:=(high_used ht.le hs _).mp h;omega
      · rw [hh,high_band ht.le,low_band (show t+1 ≤ gap j by omega)];push_cast;omega
    · rintro m ⟨hm,hu,_⟩
      have hz:=mt (high_used ht.le hs m).mpr hu
      omega
  refine ⟨he ▸ low,?_⟩
  intro m
  rw [he,used_step (by omega),high_used ht.le hs,low]
  omega

theorem all_stages {j : ℕ} (hc : Closed (point j)) (t : ℕ) (ht : t ≤ gap j) : Stage j t := by
  induction t with
  | zero => exact stage_zero hc
  | succ t ih => exact stage_succ (by omega) (ih (by omega))

theorem closed_succ {j : ℕ} (hc : Closed (point j)) : Closed (point (j+1)) := by
  have hs:=all_stages hc (gap j) le_rfl
  have hg:=gap_eq j
  have he:=end_eq j
  have hh:=next_high le_rfl hs
  refine ⟨by rw [← he];omega,?_⟩
  intro m
  rw [← he,high_used le_rfl hs]
  omega

theorem closed_point (j : ℕ) : Closed (point j) := by
  induction j with
  | zero => change b 1=1 ∧ ∀ m, m∈[1] ↔ 0 < m ∧ m ≤ 1
            exact ⟨rfl,fun m => by simp;omega⟩
  | succ j ih => exact closed_succ ih

end
end Conjectures.Brockhaus
