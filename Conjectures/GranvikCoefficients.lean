module

public import Conjectures.GranvikWeights

/-! # The full coefficient formula for the normalized Granvik sum -/

@[expose] public section
namespace Conjectures.Granvik
open ArithmeticFunction Finset

def base (n : ℕ) : ℤ := n.divisors.card*moebius n
def oddBase (n : ℕ) : ℤ := n.divisors.card*oddMu n
def evenPairs (n : ℕ) := n.divisorsAntidiagonal.filter fun de => 2∣de.1 ∧ 2∣de.2

private theorem card_anti (n : ℕ) : n.divisorsAntidiagonal.card=n.divisors.card := by
  rw [←Nat.map_div_right_divisors,card_map]

private theorem halve {n a b : ℕ} (hab : a*b=n) (ha : 2∣a) (hb : 2∣b) :
    (a/2)*(b/2)=n/4 ∧ 4∣n := by
  obtain ⟨i,rfl⟩ := ha
  obtain ⟨j,rfl⟩ := hb
  have he : n=4*(i*j) := by rw [←hab]; ring
  simp [he]

private theorem even_card (n : ℕ) :
    (evenPairs n).card=if 4∣n then (n/4).divisors.card else 0 := by
  by_cases h : 4∣n
  · obtain ⟨u,rfl⟩ := h
    simp only [dvd_mul_right,if_true,Nat.mul_div_cancel_left _ (by decide : 0<4)]
    rw [←card_anti]
    apply card_nbij' (fun p => (p.1/2,p.2/2)) (fun p => (2*p.1,2*p.2))
    · rintro ⟨a,b⟩ hp
      obtain ⟨hab,ha,hb⟩ := mem_filter.mp hp
      obtain ⟨e,nz⟩ := Nat.mem_divisorsAntidiagonal.mp hab
      have v := (halve e ha hb).1
      apply Nat.mem_divisorsAntidiagonal.mpr
      exact ⟨by simpa using v,by aesop⟩
    · rintro ⟨a,b⟩ hp
      obtain ⟨e,nz⟩ := Nat.mem_divisorsAntidiagonal.mp hp
      refine mem_filter.mpr ⟨Nat.mem_divisorsAntidiagonal.mpr ⟨?_,by positivity⟩,by simp⟩
      change 2*a*(2*b)=4*u
      rw [←e]
      dsimp
      ring
    · rintro ⟨a,b⟩ hp
      obtain ⟨_,ha,hb⟩ := mem_filter.mp hp
      exact Prod.ext (Nat.mul_div_cancel' ha) (Nat.mul_div_cancel' hb)
    · rintro ⟨a,b⟩ _; simp
  · rw [if_neg h,card_eq_zero,evenPairs,filter_eq_empty_iff]
    rintro ⟨a,b⟩ hab ⟨ha,hb⟩
    exact h (halve (Nat.mem_divisorsAntidiagonal.mp hab).1 ha hb).2

theorem coefficient {p : ℕ} (hp : 0<p) (n : ℕ) :
    total p n=base n+if 4∣n then 2*oddBase (n/4) else 0 := by
  unfold total
  simp_rw [weight_eq hp]
  rw [sum_add_distrib]
  have first : (∑ de∈n.divisorsAntidiagonal,moebius (de.1*de.2))=base n := by
    rw [sum_congr rfl (fun de hd => congrArg (fun s : ℕ => moebius s) (Nat.mem_divisorsAntidiagonal.mp hd).1)]
    simp [base,card_anti]
  rw [first]
  congr 1
  unfold extra
  rw [←sum_filter]
  change (∑ de∈evenPairs n,2*oddMu (de.1/2*(de.2/2)))=_
  have eq (de) (hd : de∈evenPairs n) : de.1/2*(de.2/2)=n/4 := by
    obtain ⟨hm,ha,hb⟩ := mem_filter.mp hd
    exact (halve (Nat.mem_divisorsAntidiagonal.mp hm).1 ha hb).1
  rw [sum_congr rfl (fun de hd => congrArg (fun t => 2*oddMu t) (eq de hd)),sum_const,nsmul_eq_mul,even_card]
  split_ifs <;> simp [oddBase] <;> ring

theorem published_coefficient {p : ℕ} (hp : 0<p) (n : ℕ) :
    3*total p n=(n.divisors.card:ℤ)*(3*moebius n+
      if 4∣n ∧ ¬2∣n/4 ∧ Squarefree (n/4) then 2*liouville n else 0) := by
  rw [coefficient hp]
  unfold base oddBase oddMu
  by_cases d : 4∣n
  · obtain ⟨u,rfl⟩ := d
    simp only [dvd_mul_right,ite_true,true_and,Nat.mul_div_cancel_left _ (by decide : 0<4)]
    by_cases e : 2∣u
    · simp [e]; ring
    by_cases sf : Squarefree u
    · have hc : Nat.Coprime 4 u := by
        simpa only [show 2^2=4 by decide] using (Nat.prime_two.coprime_iff_not_dvd.mpr e).pow_left 2
      have li : liouville (4*u)=moebius u := by
        rw [liouville_apply_mul,liouville_apply sf.ne_zero,moebius_apply_of_squarefree sf]
        have v : liouville 4=1 := by
          change liouville (2*2)=1
          rw [liouville_apply_mul,liouville_apply (by decide : 2≠0),cardFactors_apply_prime Nat.prime_two]
          norm_num
        rw [v,one_mul]
      rw [hc.card_divisors_mul,li]
      simp only [e,sf,not_false_eq_true,and_self,if_true,if_false,
        show (4:ℕ).divisors.card=3 by decide,Nat.cast_mul,Nat.cast_ofNat,ite_true,ite_false]
      ring
    · simp [e,sf,moebius_eq_zero_of_not_squarefree sf]; ring
  · simp [d]; ring

end Conjectures.Granvik
