module

public import Conjectures.ReversedPrimeTree

/-! # Coverage by repeated visits to every parent in the reversed Doudna tree -/
@[expose] public section
namespace Conjectures.ReverseDoudna
open Finset Filter

theorem lift_odd_prime {i p : ℕ} (hi : 0<i) (hp : p.Prime) (hp2 : p≠2) :
    ∃ t, value t=value i*p := by
  by_contra! absent
  obtain ⟨N,hN⟩ := eventually_atTop.mp
    (value_injective.nat_tendsto_atTop.eventually_gt_atTop (value i*p))
  let k := mirror i
  let d := N+k+1
  have hk : 0<k := mirror_pos hi
  have hd : d<2^d := Nat.lt_pow_self (by decide)
  have hdk : k<2^d := by dsimp [d] at *; omega
  let t := 2^d+k
  have hb : base t=2^d := base_eq (Nat.le_add_right _ _) (by dsimp [t]; omega)
  have ht : 0<t := by dsimp [t]; omega
  have he : t≠base t := by rw [hb]; dsimp [t]; omega
  have hparent : mirror (t-base t)=i := by rw [hb]; simp [t,k,mirror_involutive]
  have h := (step ht he).2
  rw [hparent] at h
  have bound := h _ ⟨fun H => by obtain ⟨j,_,ej⟩ := mem_seen.mp H;exact absent j ej,
    p,hp,hp2,rfl⟩
  have htN : N≤t := by dsimp [t]; dsimp [d] at *; omega
  exact (Nat.not_le_of_lt (hN t htN)) bound

private theorem multiples_of_power (m : ℕ) (hm : 0<m) : ∀ d, ∃ t, value t=2^d*m := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    intro d
    by_cases e : m=1
    · exact ⟨2^d,by rw [e,mul_one,value_power]⟩
    let p := m.minFac
    have hp : p.Prime := Nat.minFac_prime e
    obtain ⟨j,hj⟩ := Nat.minFac_dvd m
    change m=p*j at hj
    have hjpos : 0<j := by
      by_contra! h
      have e0 : j=0 := by omega
      simp [e0] at hj
      omega
    have hlt : j<m := by rw [hj]; exact lt_mul_of_one_lt_left hjpos hp.one_lt
    by_cases hp2 : p=2
    · obtain ⟨t,ht⟩ := ih j hlt hjpos (d+1)
      exact ⟨t,by rw [ht,hj,hp2,pow_succ,Nat.mul_assoc]⟩
    · obtain ⟨i,hi⟩ := ih j hlt hjpos d
      have hip : 0<i := by
        by_contra! h
        rw [show i=0 by omega,value_zero] at hi
        exact (Nat.ne_of_gt (Nat.mul_pos (Nat.pow_pos (by decide : 0<2)) hjpos)) hi.symm
      obtain ⟨t,ht⟩ := lift_odd_prime hip hp hp2
      exact ⟨t,by rw [ht,hi,hj]; ac_rfl⟩

theorem coverage (m : ℕ) (hm : 0<m) : ∃ n, 0<n ∧ sequence n=m := by
  obtain ⟨t,ht⟩ := multiples_of_power m hm 0
  simp only [pow_zero,one_mul] at ht
  have hp : 0<t := by
    by_contra! h
    rw [show t=0 by omega,value_zero] at ht
    omega
  exact ⟨mirror t,mirror_pos hp,by simpa [sequence,mirror_involutive] using ht⟩

theorem sequence_injective : Function.Injective sequence :=
  value_injective.comp (Function.LeftInverse.injective mirror_involutive)

end Conjectures.ReverseDoudna
