import Rotation
namespace Conjectures.FibonacciSections
open OMA.S_oeis_a339950
open scoped goldenRatio
noncomputable section

private theorem mono_flag (a b c : ℝ) (h : flag a=flag b ∧ flag b=flag c) :
    (a<cut ∧ b<cut ∧ c<cut) ∨ (cut≤a ∧ cut≤b ∧ cut≤c) := by
  unfold flag at h; split_ifs at h <;> simp_all

/-- For a qualifying rotation step no three equally spaced points have
one color. This checks the possible wrap counts 0,1,2 explicitly. -/
theorem no_triple {z u : ℝ} (hz : 0≤z ∧ z<1) (ht : 0≤u ∧ u<1) (hg : bands u) :
    ¬ (word z=word (z+u) ∧ word (z+u)=word (z+2*u)) := by
  intro h
  have h₀ := word_at z 0 (by norm_num; exact hz.1) (by norm_num; exact hz.2)
  let a := ⌊z+u⌋
  let b := ⌊z+2*u⌋
  have ha : (a:ℝ)≤z+u ∧ z+u<a+1 := ⟨Int.floor_le _,Int.lt_floor_add_one _⟩
  have hb : (b:ℝ)≤z+2*u ∧ z+2*u<b+1 := ⟨Int.floor_le _,Int.lt_floor_add_one _⟩
  have ha' : a=0 ∨ a=1 := by
    have hl : (0:ℤ)≤a := Int.le_floor.mpr (by push_cast; linarith [hz.1,ht.1])
    have hh : a<2 := Int.floor_lt.mpr (by push_cast; linarith [hz.2,ht.2])
    omega
  have hb' : b=0 ∨ b=1 ∨ b=2 := by
    have hl : (0:ℤ)≤b := Int.le_floor.mpr (by push_cast; linarith [hz.1,ht.1])
    have hh : b<3 := Int.floor_lt.mpr (by push_cast; linarith [hz.2,ht.2])
    omega
  rw [h₀,word_at _ a ha.1 ha.2,word_at _ b hb.1 hb.2] at h
  have hm := mono_flag _ _ _ h
  rcases hg with ⟨h₁,h₂⟩|⟨h₁,h₂⟩ <;>
    rcases hm with ⟨hl,hm,hn⟩|⟨hl,hm,hn⟩ <;>
    rcases ha' with ha'|ha' <;> rcases hb' with hb'|hb'|hb' <;>
    simp only [ha',hb',Int.cast_zero,Int.cast_one,Int.cast_ofNat,sub_zero,cut] at * <;>
    linarith [hz.1,hz.2,ht.1,ht.2,ha.1,ha.2,hb.1,hb.2,phi_bds.1,phi_bds.2]

private theorem long {z : ℝ} (m : ℤ) (hl : (m:ℝ)+cut<z) (hu : z<m+1) : word z=2 := by
  rw [word_at _ m (by unfold cut at hl; linarith [phi_bds.2]) hu,flag,if_neg (by linarith)]

theorem has_pair (k : ℕ) : ∃ n, W n=W (n+k) := by
  let u:=t k
  have hb := t_bounds k
  change 0≤u ∧ u<1 at hb
  have witness {n : ℕ} (h₀ : word (phase n)=2) (h₁ : word (phase n+u)=2) : W n=W (n+k) := by
    have he : W n=word (phase n) := by simpa using word_shift n k 0
    have hf : W (n+k)=word (phase n+u) := by simpa [u] using word_shift n k 1
    exact he.trans (h₀.trans (h₁.symm.trans hf.symm))
  by_cases hh : u≤1/2
  · obtain ⟨n,hl,hu⟩ := phase_hits cut (1-u) (by unfold cut; linarith [phi_bds.2])
      (by linarith [hb.1]) (by unfold cut; linarith [phi_bds.1])
    exact ⟨n,witness (long 0 (by simpa using hl) (by push_cast; linarith [hb.1]))
      (long 0 (by push_cast; linarith [hb.1]) (by push_cast; linarith))⟩
  · obtain ⟨n,hl,hu⟩ := phase_hits (1+cut-u) 1 (by unfold cut; linarith [phi_bds.2,hb.2])
      le_rfl (by unfold cut; linarith [phi_bds.1])
    exact ⟨n,witness (long 0 (by push_cast; linarith [hb.2]) (by simpa using hu))
      (long 1 (by push_cast; linarith) (by push_cast; linarith [hb.2]))⟩

theorem has_triple {k : ℕ} (h : ¬bands (t k)) :
    ∃ n, W n=W (n+k) ∧ W (n+k)=W (n+2*k) := by
  let u:=t k
  have hb := t_bounds k
  change 0≤u ∧ u<1 at hb
  have hcut : 0<cut ∧ cut<1/2 := by unfold cut; constructor <;> linarith [phi_bds.1,phi_bds.2]
  have witness {n : ℕ} (h₀ : word (phase n)=2) (h₁ : word (phase n+u)=2)
      (h₂ : word (phase n+2*u)=2) : W n=W (n+k) ∧ W (n+k)=W (n+2*k) :=
    (word_triple n k).mpr ⟨h₀.trans h₁.symm,h₁.trans h₂.symm⟩
  have hs : u<(φ-1)/2 ∨ 1-(φ-1)/2<u ∨ (cut<u ∧ u<φ-1) := by
    change ¬bands u at h
    unfold bands at h; by_contra! hn
    rcases le_total u cut with hc|hc
    · exact h (Or.inl ⟨by grind,hc⟩)
    · by_cases hq : φ-1≤u
      · exact h (Or.inr ⟨hq,by grind⟩)
      · have : u=cut := by grind
        exact h (Or.inl ⟨by grind,this.le⟩)
  rcases hs with hs|hs|⟨hs,hs'⟩
  · obtain ⟨n,hl,hu⟩ := phase_hits cut (1-2*u) hcut.1.le (by linarith [hb.1])
      (by unfold cut; linarith)
    refine ⟨n,witness (long 0 ?_ ?_) (long 0 ?_ ?_) (long 0 ?_ ?_)⟩ <;>
      push_cast <;> linarith [hb.1]
  · obtain ⟨n,hl,hu⟩ := phase_hits (cut+2*(1-u)) 1 (by linarith [hcut.1,hb.2]) le_rfl
      (by unfold cut; linarith)
    refine ⟨n,witness (long 0 ?_ ?_) (long 1 ?_ ?_) (long 2 ?_ ?_)⟩ <;>
      push_cast <;> linarith [hb.2]
  · let v:=min 1 (2-2*u)
    have hv : 1+cut-u<v := lt_min (by linarith) (by unfold cut; linarith)
    obtain ⟨n,hl,hu⟩ := phase_hits (1+cut-u) v (by linarith [hb.2,hcut.1]) (min_le_left ..) hv
    have h1 := hu.trans_le (min_le_left ..)
    have h2 := hu.trans_le (min_le_right ..)
    refine ⟨n,witness (long 0 ?_ ?_) (long 1 ?_ ?_) (long 1 ?_ ?_)⟩ <;>
      push_cast <;> linarith [hb.1,hb.2]

theorem good_iff (k : ℕ) : Good k ↔ 0<k ∧ bands (t k) := by
  constructor
  · rintro ⟨hk,h,_⟩
    refine ⟨hk,?_⟩
    by_contra! he
    obtain ⟨n,hn⟩ := has_triple he
    exact h n hn
  · rintro ⟨hk,h⟩
    exact ⟨hk,fun n hn => no_triple (t_bounds (n+1)) (t_bounds k) h ((word_triple n k).mp hn),has_pair k⟩
end
end Conjectures.FibonacciSections
