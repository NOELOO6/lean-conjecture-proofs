import DetProducts
namespace Ramsey
open OMA.S_oeis_a022344
noncomputable section

theorem ramsey_classification {F : ℤ → ℤ} (hF : IsFibSeq F) (he : EventuallyPos F) :
    ∃! r, AppearsInRow F r ∧ fibChar F = a022344 r := by
  obtain ⟨r,hr⟩ := find_row hF he
  exact ⟨r,⟨hr,char_row hF hr⟩,fun s hs => row_unique hF hs.1 hr⟩

theorem ramsey_product {F G : ℤ → ℤ} (hF : IsFibSeq F) (hG : IsFibSeq G) {n m : ℕ}
    (hn : AppearsInRow F n) (hm : AppearsInRow G m) :
    ∃! p, a022344 p = a022344 n * a022344 m ∧
      (∃ j : ℤ, IsFibSeq (detSeq F G j) ∧ EventuallyPos (detSeq F G j) ∧
        AppearsInRow (detSeq F G j) p ∧ fibChar (detSeq F G j) = a022344 p) ∧
      (∀ j : ℤ, IsFibSeq (detSeq F G j) ∧ fibChar (detSeq F G j) = a022344 p ∧
        (AppearsInRow (detSeq F G j) p ∨ AppearsInRow (fun i => -detSeq F G j i) p)) := by
  let K := detSeq F G
  have hK (j : ℤ) : IsFibSeq (K j) := det_rec hF G j
  have hprod (j : ℤ) : fibChar (K j) = a022344 n * a022344 m := by
    rw [show fibChar (K j) = _ from det_char hF hG j,char_row hF hn,char_row hG hm]
  have a_pos (r : ℕ) : 0 < a022344 r := by
    rw [← base_norm,Int.natAbs_pos]; exact ne_of_gt (base_norm_pos r)
  have hc : 0 < fibChar (K 0) := (hprod 0).symm ▸ Nat.mul_pos (a_pos n) (a_pos m)
  have nz : K 0 0 ≠ 0 ∨ K 0 (0+1) ≠ 0 := by
    by_contra! hz
    change K 0 0 = 0 ∧ K 0 1 = 0 at hz
    simp [fibChar,hz.1,hz.2] at hc
  have pos : ∃ j, EventuallyPos (K j) := by
    rcases orientation_aux (hK 0) 0 nz with h|⟨t,ht⟩
    · exact ⟨0,h⟩
    · refine ⟨1,t+1,fun i hi => ?_⟩
      have he := det_step hF hG 0 (i-1)
      change K 1 (i-1+1) = -K 0 (i-1) at he
      rw [show i-1+1=i by omega] at he
      rw [he]; exact ht _ (by omega)
  obtain ⟨j,hj⟩ := pos
  obtain ⟨p,hp⟩ := find_row (hK j) hj
  have hcₚ := char_row (hK j) hp
  have hmₚ : a022344 p = a022344 n * a022344 m := hcₚ.symm.trans (hprod j)
  have hs := all_signed hF hG j p hp
  refine ⟨p,⟨hmₚ,⟨j,hK j,hj,hp,hcₚ⟩,fun l => ⟨hK l,(hprod l).trans hmₚ.symm,hs l⟩⟩,?_⟩
  rintro q ⟨_,⟨l,_,hl,hq,_⟩,_⟩
  rcases hs l with h|h
  · exact row_unique (hK l) hq h
  · exact (sign_exclusive hl (positive_of_row h)).elim

end
end Ramsey
