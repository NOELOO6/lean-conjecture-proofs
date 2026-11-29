module

public import Conjectures.WythoffStrip

/-! Simultaneous divisibility in the original Beatty strip is equivalent
to simultaneous divisibility in the short transformed box. -/

@[expose] public section
namespace Conjectures.Wythoff
open Finset Classical Conjectures.LatticeSlices
noncomputable section

def rowsWithDivisor (N d : ℕ) := (range N).filter (fun x => d ∣ x ∧ d ∣ beat (x+1))

private theorem common_point (d x : ℕ) : common (d:ℤ) (point x) ↔ d ∣ x ∧ d ∣ beat (x+1) := by
  change ((d:ℤ) ∣ (x:ℤ) ∧ (d:ℤ) ∣ ((beat (x+1)):ℤ)) ↔ _
  norm_cast

private theorem count_pairs (xs ys : Finset ℤ) (P : ℤ → ℤ → Prop) :
    gridCount xs ys P=((((xs ×ˢ ys).filter (fun p => P p.1 p.2)).card:ℕ):ℤ) := by
  rw [gridCount,natCast_card_filter,sum_product]

private theorem grid_as_rows (N k K d : ℕ)
    (inside : ∀ x<N, |(forward^[k] (point x)).1| ≤ (K:ℤ) ∧ |(forward^[k] (point x)).2| ≤ (K:ℤ)) :
    gridCount (multiples (d:ℤ) (box K)) (multiples (d:ℤ) (box K)) (region N k)=
      ((rowsWithDivisor N d).card:ℤ) := by
  rw [count_pairs]
  congr 1
  apply (card_bij' (fun p _ => (backward^[k] p).1.toNat) (fun t _ => forward^[k] (point t)))
  · rintro ⟨x,y⟩ h
    obtain ⟨hxy,hp⟩ := mem_filter.mp h
    have hc : common (d:ℤ) (x,y) := ⟨(mem_filter.mp (mem_product.mp hxy).1).2,(mem_filter.mp (mem_product.mp hxy).2).2⟩
    obtain ⟨t,ht,he⟩ := (fits_iff N _).mp hp
    rw [← he]
    have e : forward^[k] (point t)=(x,y) := he ▸ forward_backward k _
    have hcd := (common_point d t).mp ((common_forward (d:ℤ) k (point t)).mp (e ▸ hc))
    simpa [rowsWithDivisor,point] using And.intro ht hcd
  · intro t ht
    obtain ⟨lt,div⟩ := mem_filter.mp ht
    have hn:=mem_range.mp lt
    have hbox:=inside t hn
    have hcd := (common_forward (d:ℤ) k (point t)).mpr ((common_point d t).mpr div)
    apply mem_filter.mpr
    refine ⟨mem_product.mpr ⟨mem_filter.mpr ⟨mem_Icc.mpr (abs_le.mp hbox.1),hcd.1⟩,mem_filter.mpr ⟨mem_Icc.mpr (abs_le.mp hbox.2),hcd.2⟩⟩,?_⟩
    change fits N ((backward^[k] (forward^[k] (point t))).1:ℝ) ((backward^[k] (forward^[k] (point t))).2:ℝ)
    simpa only [backward_forward] using fits_point N t hn
  · intro p hp
    obtain ⟨t,_,he⟩ := (fits_iff N _).mp (mem_filter.mp hp).2
    have v := congrArg (fun q : ℤ × ℤ => q.1.toNat) he
    change t=(backward^[k] p).1.toNat at v
    rw [← v,he,forward_backward]
  · intro t _;rw [backward_forward];rfl

theorem count_error (N d : ℕ) (hd : 0<d) :
    |(d:ℤ)^2*((rowsWithDivisor N d).card:ℤ)-N| ≤ (d:ℤ)*(4*width N+2+d) := by
  obtain ⟨k,hk⟩:=exists_box N
  have e:=grid_error (width N) (region N k) d (by exact_mod_cast hd)
    (region_vertical N k (width N)) (region_horizontal N k (width N))
  have allrows := grid_as_rows N k (width N) 1 hk
  simp [multiples,rowsWithDivisor] at allrows
  simpa only [grid_as_rows N k (width N) d hk,allrows] using e

theorem too_large (N d : ℕ) (h : width N < d) : rowsWithDivisor N d=∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro t ht
  obtain ⟨lt,div⟩:=mem_filter.mp ht
  have hn:=mem_range.mp lt
  obtain ⟨k,hk⟩:=exists_box N
  have box:=hk t hn
  have dvd:=(common_forward (d:ℤ) k (point t)).mpr ((common_point d t).mpr div)
  have zero {z : ℤ} (hz : |z| ≤ (width N:ℤ)) (hv : (d:ℤ) ∣ z) : z=0 := by
    by_contra hne
    have := Nat.le_of_dvd (Int.natAbs_pos.mpr hne) (Int.natAbs_dvd_natAbs.mpr hv)
    have hn' : z.natAbs ≤ width N := by exact_mod_cast (show (z.natAbs:ℤ) ≤ width N by simpa using hz)
    simpa using (show False by simp at this;omega)
  have zz : forward^[k] (point t)=(0,0) := Prod.ext (zero box.1 dvd.1) (zero box.2 dvd.2)
  have bz (i : ℕ) : backward^[i] (0,0)=(0,0) := by
    induction i with
    | zero => rfl
    | succ i ih => rw [Function.iterate_succ_apply',ih];rfl
  have orig := congrArg (backward^[k]) zz
  rw [backward_forward,bz] at orig
  have tx : t=0 := by simpa [point] using congrArg Prod.fst orig
  subst t
  have y₀ := congrArg Prod.snd orig
  change ((beat 1:ℕ):ℤ)=0 at y₀
  have yy : beat 1=0 := by exact_mod_cast y₀
  have pos : 1 ≤ beat 1 := by
    unfold beat
    apply Nat.le_floor
    simpa using Real.one_lt_goldenRatio.le
  omega

end
end Conjectures.Wythoff
