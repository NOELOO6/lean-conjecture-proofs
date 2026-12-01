import NoeStatement
import Mathlib.Order.Lattice.Nat
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Linarith

open Finset Nat OMA.S_oeis_a192820
namespace NoeDyadic
noncomputable section

def WindowCondition := ∀ x : ℕ, ∃ z : ℕ, x/2 ≤ z ∧ ∀ y : ℕ, x ≤ y →
  halfCount z + x.primeCounting/7 ≤ halfCount y

theorem eventual_half (windows : WindowCondition) (k : ℕ) :
    ∃ t : ℕ, ∀ y : ℕ, t ≤ y → k ≤ halfCount y := by
  obtain ⟨x,hx⟩ := Nat.surjective_primeCounting (7*k)
  obtain ⟨z,_,hz⟩ := windows x
  refine ⟨x,?_⟩; intro y hy
  have h := hz y hy; rw [hx] at h; omega

theorem at_threshold (hw : WindowCondition) (k : ℕ) : ∀ y, R k ≤ y → k ≤ halfCount y :=
  Nat.sInf_mem (eventual_half hw k)

theorem half_step (x : ℕ) : halfCount (x+1) ≤ halfCount x + 1 := by
  have hm := Nat.monotone_primeCounting (show x/2≤(x+1)/2 by omega)
  have hc : (x+1).primeCounting ≤ x.primeCounting+1 := by
    change Nat.count Nat.Prime (x+1+1) ≤ Nat.count Nat.Prime (x+1)+1
    rw [Nat.count_succ]; split <;> omega
  unfold halfCount; omega

theorem threshold_value (hw : WindowCondition) {k : ℕ} (hk : 0 < k) : halfCount (R k) = k := by
  have hgood := at_threshold hw k
  have h0 : R k ≠ 0 := by
    intro h; have hbad := hgood 0 (by omega)
    simp [halfCount] at hbad; omega
  have hprev : ¬ k ≤ halfCount (R k-1) := by
    intro h
    have H : ∀ y, R k-1 ≤ y → k ≤ halfCount y := by
      intro y hy
      by_cases z : y = R k-1
      · simpa only [z] using h
      · exact hgood y (by omega)
    have hle : R k ≤ R k-1 := Nat.sInf_le H
    omega
  have last := half_step (R k-1)
  rw [show R k-1+1=R k by omega] at last
  have h := hgood (R k) le_rfl; omega

theorem guaranteed (hw : WindowCondition) (x n : ℕ) (hn : 7*n ≤ x.primeCounting) : n ≤ ramCount x := by
  classical
  obtain ⟨z,hz,cover⟩ := hw x
  let ks := Ioc (halfCount z) (halfCount z+n)
  have loc {k : ℕ} (hk : k∈ks) : R k∈(Ioc (x/2) x).filter IsRamanujanPrime := by
    obtain ⟨hl,hu⟩ := mem_Ioc.mp hk
    have hpos : 0<k := by omega
    have hright : R k ≤ x := by
      apply Nat.sInf_le
      intro y hy; have hy' := cover y hy; omega
    have hleft : x/2 < R k := by
      by_contra! h
      have hh := at_threshold hw k z (h.trans hz); omega
    exact mem_filter.mpr ⟨mem_Ioc.mpr ⟨hleft,hright⟩,k,hpos,rfl⟩
  have sub : ks.image R ⊆ (Ioc (x/2) x).filter IsRamanujanPrime := by
    intro a ha; obtain ⟨k,hk,rfl⟩ := mem_image.mp ha; exact loc hk
  have inj : Set.InjOn R (ks:Set ℕ) := by
    intro k hk j hj he
    have hk0 := (mem_Ioc.mp hk).1; have hj0 := (mem_Ioc.mp hj).1
    have u := threshold_value hw (by omega : 0<k)
    have v := threshold_value hw (by omega : 0<j)
    rwa [he,v,eq_comm] at u
  have h := card_le_card sub
  rw [Finset.card_image_iff.mpr inj] at h
  simpa [ks,ramCount] using h

theorem from_windows (hw : WindowCondition) (n : ℕ) :
    ∃ m : ℕ, IsLeast (Thresholds n) m ∧ Nat.primeCounting m ≤ 7*n := by
  obtain ⟨t,ht⟩ := Nat.surjective_primeCounting (7*n)
  have hm : t∈Thresholds n := by
    intro x hx; exact guaranteed hw x n (ht ▸ Nat.monotone_primeCounting hx)
  have ne : (Thresholds n).Nonempty := ⟨t,hm⟩
  exact ⟨sInf (Thresholds n), ⟨Nat.sInf_mem ne,fun _ hy => Nat.sInf_le hy⟩,
    (Nat.monotone_primeCounting (Nat.sInf_le hm)).trans_eq ht⟩
end
end NoeDyadic
