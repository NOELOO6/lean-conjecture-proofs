import HighPairs
namespace FiroozCount
open Finset

/-- The signed squarefree weight. Its recursion peels the smallest prime. -/
def factorSign (n : ℕ) : ℤ :=
  if _small : n≤1 then 1 else
  if n.minFac ∣ n/n.minFac then 0 else -factorSign (n/n.minFac)
termination_by n
decreasing_by exact Nat.div_lt_self (by omega) (Nat.minFac_prime (by omega)).one_lt

theorem minFac_rough_mul {a m : ℕ} (p : (a+1).Prime) (pos : 0<m) (clean : m.Coprime a.factorial) :
    ((a+1)*m).minFac=a+1 := by
  apply Nat.le_antisymm (Nat.minFac_le_of_dvd p.two_le (dvd_mul_right _ _))
  have small := Nat.minFac_prime (by nlinarith [p.two_le] : (a+1)*m≠1)
  rcases small.dvd_mul.mp (Nat.minFac_dvd ((a+1)*m)) with d | d
  · exact ((Nat.prime_dvd_prime_iff_eq small p).mp d).ge
  · by_contra! h
    exact (small.coprime_iff_not_dvd.mp (Nat.Coprime.coprime_dvd_left d clean))
      (small.dvd_factorial.mpr (by omega))

theorem sign_mul_next {a m : ℕ} (p : (a+1).Prime) (pos : 0<m) (clean : m.Coprime a.factorial) :
    factorSign ((a+1)*m)=if a+1 ∣ m then 0 else -factorSign m := by
  conv_lhs => rw [factorSign]
  rw [dif_neg (by nlinarith [p.two_le]),minFac_rough_mul p pos clean,Nat.mul_div_cancel_left _ (Nat.succ_pos a)]

def weighted (limit w : ℕ) (f : ℕ→ℤ) := ∑ m ∈ rough limit w, factorSign m*f m

theorem filter_prime_rough (limit a : ℕ) (p : (a+1).Prime) :
    (rough limit a.factorial).filter (fun m => ¬a+1∣m)=rough limit (a+1).factorial := by
  ext m
  rw [mem_filter,mem_rough,mem_rough,Nat.factorial_succ,Nat.coprime_mul_iff_right,
    Nat.coprime_comm (n:=m) (m:=a+1),p.coprime_iff_not_dvd]
  tauto

theorem weighted_drop (limit a : ℕ) (p : (a+1).Prime) (f : ℕ→ℤ) :
    weighted limit a.factorial f =
      weighted limit (a+1).factorial f -
        weighted (limit/(a+1)) (a+1).factorial (fun m => f ((a+1)*m)) := by
  classical
  have cop : (a+1).Coprime a.factorial := p.coprime_iff_not_dvd.mpr (fun d => by have := p.dvd_factorial.mp d;omega)
  unfold weighted
  conv_lhs => rw [←rough_split limit a.factorial (a+1) p cop]
  rw [sum_union (rough_disjoint _ _ _ p),sum_image (by
    intro k _ l _ eq; exact Nat.eq_of_mul_eq_mul_left p.pos eq),←Nat.factorial_succ,
    ←filter_prime_rough (limit/(a+1)) a p,sum_filter,sub_eq_add_neg,←sum_neg_distrib]
  apply congrArg (_+·)
  apply sum_congr rfl
  intro m hm
  obtain ⟨hl,_,hc⟩:=mem_rough.mp hm
  rw [sign_mul_next p hl hc]
  by_cases d : a+1∣m <;> simp [d]

theorem weighted_sub (limit w : ℕ) (f g : ℕ→ℤ) :
    weighted limit w (fun m => f m-g m)=weighted limit w f-weighted limit w g := by
  simp only [weighted,mul_sub,sum_sub_distrib]

/-- At each prime the part below the cutoff is absorbed by the ordinary
sum. Only right branches crossing the cutoff contribute a special leaf. -/
theorem special_layer (x cut a : ℕ) (p : (a+1).Prime) :
    weighted cut (a+1).factorial (fun m => (phi (x/m) (a+1).factorial:ℤ)) =
    weighted cut a.factorial (fun m => (phi (x/m) a.factorial:ℤ)) -
      (weighted cut (a+1).factorial (fun m => (phi (x/((a+1)*m)) a.factorial:ℤ)) -
       weighted (cut/(a+1)) (a+1).factorial (fun m => (phi (x/((a+1)*m)) a.factorial:ℤ))) := by
  have step (m : ℕ) := phi_diff p (x/m)
  simp only [Nat.div_div_eq_div_mul] at step
  have swap (m : ℕ) : m*(a+1)=(a+1)*m:=Nat.mul_comm _ _
  simp only [swap] at step
  simp only [step,weighted_sub]
  rw [weighted_drop cut a p]
  ring

end FiroozCount
#print axioms FiroozCount.special_layer
