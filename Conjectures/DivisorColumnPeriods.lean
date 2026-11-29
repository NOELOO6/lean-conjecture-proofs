module

public import Conjectures.AlternatingDivisorColumns

/-! # The least period of every width column -/
@[expose] public section
namespace Conjectures.DivisorColumns
open Finset
open Conjectures.DivisorStaircase (tri)
noncomputable section

def upper (k : ℕ) := range k \ range (k/2)

def period (k p : ℕ) := ∀ n,tri k≤n → column (n+p) k=column n k

def cycle (k : ℕ) := (Icc 1 k).lcm id

theorem width_count (n k : ℕ) (hn : tri k≤n) : column n k=
    (((upper k).filter fun i => i+1∣n).card:ℤ) := by
  rw [column_eq n k hn]
  have h := sum_sdiff (f:=fun i => ind n (i+1)) (range_mono (by omega : k/2≤k))
  change _+tally n (k/2)=tally n k at h
  rw [←h,add_sub_cancel_right]
  simp [upper,ind]

theorem large_multiple {d k : ℕ} (hd : 1≤d) (hk : d≤k) :
    ∃ m,k/2<m ∧ m≤k ∧ d∣m := by
  by_cases hh : k/2<d
  · exact ⟨d,hh,hk,dvd_rfl⟩
  · refine ⟨d*(k/d),?_,Nat.mul_div_le k d,dvd_mul_right ..⟩
    have es := Nat.mod_add_div k d
    have hm := Nat.mod_lt k hd
    omega

theorem cycle_pos (k : ℕ) : 0<cycle k := by
  unfold cycle
  rw [Nat.pos_iff_ne_zero,Finset.lcm_ne_zero_iff]
  intro d hd;have := (mem_Icc.mp hd).1;dsimp;omega

theorem period_iff (k p : ℕ) : period k p ↔ cycle k∣p := by
  have every {i : ℕ} (hi : i∈upper k) : i+1∣cycle k := by
    have h := mem_range.mp (mem_sdiff.mp hi).1
    exact dvd_lcm (f:=id) (mem_Icc.mpr ⟨by omega,by omega⟩)
  constructor
  · intro h
    let N := tri k*cycle k
    have hn : tri k≤N := Nat.le_mul_of_pos_right _ (cycle_pos k)
    have hp := h N hn
    rw [width_count _ _ (by omega),width_count _ _ hn] at hp
    have full : (upper k).filter (fun i => i+1∣N)=upper k := by
      apply filter_true_of_mem;intro i hi;exact dvd_mul_of_dvd_right (every hi) _
    rw [full] at hp
    have eqcard : ((upper k).filter fun i => i+1∣N+p).card=(upper k).card := by exact_mod_cast hp
    have eqset := eq_of_subset_of_card_le (filter_subset (fun i => i+1∣N+p) (upper k)) eqcard.ge
    apply Finset.lcm_dvd
    intro d hd
    obtain ⟨m,hm,hk,dv⟩ := large_multiple (mem_Icc.mp hd).1 (mem_Icc.mp hd).2
    have him : m-1∈upper k := mem_sdiff.mpr ⟨mem_range.mpr (by omega),by simp;omega⟩
    have hm' : m-1+1=m := by omega
    have hN : m∣N := by rw [←hm'];exact dvd_mul_of_dvd_right (every him) _
    have hp' : m-1∈(upper k).filter (fun i => i+1∣N+p) := by rw [eqset];exact him
    have mdiv := (mem_filter.mp hp').2;rw [hm'] at mdiv
    exact dv.trans ((Nat.dvd_add_right hN).mp mdiv)
  · intro h n hn
    rw [width_count _ _ (by omega),width_count _ _ hn]
    congr 2;ext i
    simp only [mem_filter]
    constructor
    · rintro ⟨hi,hd⟩;exact ⟨hi,(Nat.dvd_add_left ((every hi).trans h)).mp hd⟩
    · rintro ⟨hi,hd⟩;exact ⟨hi,dvd_add hd ((every hi).trans h)⟩

end
end Conjectures.DivisorColumns
