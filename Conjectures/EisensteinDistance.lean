module

public import Conjectures.EisensteinMetric

/-! # Shortest walks on the Eisenstein torus -/

@[expose] public section
namespace Conjectures.Eisenstein
private theorem smaller_sorted (a b : Fin (m+1)) (h : a.val≤b.val) (hp : 0<rad m (a,b)) :
    ∃ q : Vertex m, (forward (a,b) q ∨ forward q (a,b)) ∧ rad m q<rad m (a,b) := by
  have ha := a.isLt
  have hb := b.isLt
  rw [rad_sorted h] at hp ⊢
  by_cases x : max a.val (max (b.val-a.val) (m+1-b.val))=m+1-b.val
  · by_cases e : a=b
    · subst b
      refine ⟨(down a,down a),Or.inr (Or.inr (Or.inr (by simp))),?_⟩
      rw [rad_sorted le_rfl]
      simp only [sortedRad,down] at *
      split_ifs <;> omega
    · refine ⟨(a,down b),Or.inr (Or.inr (Or.inl (by simp))),?_⟩
      have lt : a.val<b.val := lt_of_le_of_ne h (fun t => e (Fin.ext t))
      rw [rad_sorted (show a.val≤(down b).val by simp only [down]; split <;> omega)]
      simp only [sortedRad,down] at *
      split_ifs <;> omega
  by_cases y : max a.val (max (b.val-a.val) (m+1-b.val))=a.val
  · by_cases e : a=b
    · subst b
      refine ⟨(up a,up a),Or.inl (Or.inr (Or.inr rfl)),?_⟩
      rw [rad_sorted le_rfl]
      simp only [up,sortedRad] at *
      split_ifs <;> omega
    · refine ⟨(up a,b),Or.inl (Or.inl rfl),?_⟩
      have lt : a.val<b.val := lt_of_le_of_ne h (fun t => e (Fin.ext t))
      rw [rad_sorted (show (up a).val≤b.val by simp only [up]; split <;> omega)]
      simp only [up,sortedRad] at *
      split_ifs <;> omega
  · by_cases z : a.val=0
    · refine ⟨(a,up b),Or.inl (Or.inr (Or.inl rfl)),?_⟩
      rw [rad_sorted (show a.val≤(up b).val by omega)]
      simp only [up,sortedRad] at *
      split_ifs <;> omega
    · refine ⟨(down a,b),Or.inr (Or.inl (by simp)),?_⟩
      rw [rad_sorted (show (down a).val≤b.val by simp only [down,if_neg z]; omega)]
      simp only [down,if_neg z,sortedRad] at *
      omega


private theorem forward_swap {p q : Vertex m} (h : forward p q) : forward p.swap q.swap := by
  rcases p with ⟨a,b⟩
  rcases h with rfl|rfl|rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inl rfl
  · exact Or.inr (Or.inr rfl)

private theorem smaller (p : Vertex m) (h : 0<rad m p) :
    ∃ q, (graph m).Adj p q ∧ rad m q<rad m p := by
  have step (p : Vertex m) (hp : p.1.val≤p.2.val) (hh : 0<rad m p) :
      ∃ q, (forward p q ∨ forward q p) ∧ rad m q<rad m p := smaller_sorted p.1 p.2 hp hh
  rcases le_total p.1.val p.2.val with hs|hs
  · obtain ⟨q,hq,lt⟩ := step p hs h
    exact ⟨q,⟨fun eq => by subst q; omega,hq⟩,lt⟩
  · obtain ⟨q,hq,lt⟩ := step p.swap hs (by simpa only [rad_swap] using h)
    rw [rad_swap] at lt
    refine ⟨q.swap,⟨?_,?_⟩,by simpa only [rad_swap] using lt⟩
    · intro e
      rw [e,rad_swap] at lt
      omega
    · simpa only [Prod.swap_swap] using hq.imp forward_swap forward_swap

def origin (m : ℕ) : Vertex m := (0,0)
theorem origin_rad (m : ℕ) : rad m (origin m)=0 := by simp [origin,rad,sortedRad]
theorem eq_origin {p : Vertex m} (h : rad m p=0) : p=origin m := by
  rcases p with ⟨a,b⟩
  have ha := a.isLt
  have hb := b.isLt
  simp only [rad,sortedRad] at h
  apply Prod.ext
  · apply Fin.ext; change a.val=0; omega
  · apply Fin.ext; change b.val=0; omega

theorem walking (p : Vertex m) : ∃ w : (graph m).Walk p (origin m), w.length=rad m p := by
  generalize he : rad m p=n
  induction n using Nat.strong_induction_on generalizing p with
  | h n ih =>
    by_cases z : rad m p=0
    · obtain rfl := eq_origin z
      exact ⟨.nil,by simpa only [origin_rad,SimpleGraph.Walk.length_nil] using he⟩
    obtain ⟨q,hq,lt⟩ := smaller p (by omega)
    obtain ⟨w,hw⟩ := ih _ (show rad m q<n by omega) q rfl
    have hl := lipschitz hq
    exact ⟨.cons hq w,by simp only [SimpleGraph.Walk.length_cons,hw]; omega⟩

private theorem walk_bound {p q : Vertex m} (w : (graph m).Walk p q) :
    rad m p≤w.length+rad m q := by
  induction w with
  | nil => simp
  | cons ha w ih =>
    have := lipschitz ha
    simp only [SimpleGraph.Walk.length_cons]
    omega

theorem distance (p : Vertex m) : (graph m).dist (origin m) p=rad m p := by
  rw [SimpleGraph.dist_comm]
  obtain ⟨w,hw⟩ := walking p
  apply le_antisymm (hw ▸ (graph m).dist_le w)
  obtain ⟨v,hv⟩ := SimpleGraph.Reachable.exists_walk_length_eq_dist
    (show (graph m).Reachable p (origin m) from ⟨w⟩)
  simpa only [hv,origin_rad,add_zero] using walk_bound v

end Conjectures.Eisenstein
