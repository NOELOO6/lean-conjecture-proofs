module

public import Conjectures.ReversedPrimeOrder

/-! # Scaling even indices commutes with the reversed greedy construction -/
@[expose] public section
namespace Conjectures.ReverseDoudna
open Finset

private theorem odd_value {t : ℕ} (ht : t%2=1) : value t%2=1 := by
  induction t using Nat.strong_induction_on with
  | h t ih =>
    by_cases he : t=base t
    · rwa [fixed he]
    have ht1 : 2 ≤ t := by
      by_contra! h
      have e : t=1 := by omega
      exact he (e ▸ (show 1=base 1 by decide))
    have hbe := base_even ht1
    have hl := base_le (show 0<t by omega)
    have hparent : (t-base t)%2=1 := by omega
    have hx := ih _ (parent_lt (by omega) he) (mirror_odd hparent)
    obtain ⟨p,hp,h2,eq⟩ := (step (by omega) he).1.2
    have hodd := hp.odd_of_ne_two h2
    obtain ⟨k,hk⟩ := hodd
    rw [eq,Nat.mul_mod,hx,hk]
    omega

private theorem seen_scaled {t : ℕ} (ih : ∀ j<t, value (2*j)=2*value j) (m : ℕ) :
    2*m ∈ seen (2*t) ↔ m ∈ seen t := by
  rw [mem_seen,mem_seen]
  constructor
  · rintro ⟨i,hi,ei⟩
    have he : i=2*(i/2) := by
      by_contra! h
      have odd := odd_value (t:=i) (by omega)
      omega
    have ej := ih (i/2) (by omega)
    rw [← he] at ej
    exact ⟨i/2,by omega,by omega⟩
  · rintro ⟨j,hj,e⟩
    exact ⟨2*j,by omega,by rw [ih j hj,e]⟩

theorem value_double (t : ℕ) : value (2*t)=2*value t := by
  induction t using Nat.strong_induction_on with
  | h t ih =>
    rcases Nat.eq_zero_or_pos t with rfl|hp
    · simp [value_zero]
    have hb := base_double hp
    by_cases e : t=base t
    · rw [fixed e, fixed (t:=2*t) (by omega)]
    have e2 : 2*t≠base (2*t) := by omega
    have ha := step hp e
    have hc := step (t:=2*t) (by omega) e2
    have par : mirror (2*t-base (2*t))=2*mirror (t-base t) := by
      rw [hb,← Nat.mul_sub_left_distrib,mirror_double]
    have x := ih _ (parent_lt hp e)
    rw [par,x] at hc
    obtain ⟨p,hp',hp2,ep⟩ := ha.1.2
    obtain ⟨q,hq,hq2,eq⟩ := hc.1.2
    apply le_antisymm
    · apply hc.2
      refine ⟨fun hm => ha.1.1 ((seen_scaled ih _).mp hm),p,hp',hp2,?_⟩
      rw [ep,Nat.mul_assoc]
    · have et : value (2*t)=2*(value (mirror (t-base t))*q) := by simpa [Nat.mul_assoc] using eq
      have hv := ha.2 _ ⟨fun hm => hc.1.1 (et ▸ (seen_scaled ih _).mpr hm),q,hq,hq2,rfl⟩
      rw [et]
      exact Nat.mul_le_mul_left _ hv

theorem even_bisection (n : ℕ) : sequence (2*n)=2*sequence n := by
  simp [sequence,mirror_double,value_double]

end Conjectures.ReverseDoudna
