import Bits
import StirlingConv
namespace Conjectures.KurkovRooks
open Finset
variable (b : ℕ → ℕ)

def B (n d : ℕ) := ∑ u ∈ range (2^n), b (2^d*u)
def H (n d : ℕ) := ∑ u ∈ range (2^n), b (2^d*clear u)
def mix (f : ℕ → ℕ) (n d : ℕ) := ∑ j ∈ range (n+1), f j*(j+1)^d

private theorem sum_pair (f : ℕ→ℕ) (N : ℕ) :
    ∑ u ∈ range (2*N), f u = (∑ u ∈ range N, f (2*u))+(∑ u ∈ range N,f (2*u+1)) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [show 2*(N+1)=2*N+1+1 by omega,sum_range_succ,sum_range_succ,ih,sum_range_succ (f:=fun u=>f (2*u)),sum_range_succ (f:=fun u=>f (2*u+1))]
    omega

theorem BH_steps (R : Rules b) (n d : ℕ) :
    B b (n+1) d=B b n (d+1)+∑ i ∈ range (d+1), d.choose i*H b n i ∧
    H b (n+1) d=H b n (d+1)+B b n (d+1) := by
  have sh (u : ℕ) : 2^d*(2*u)=2^(d+1)*u := by rw [pow_succ,mul_assoc]
  constructor
  · unfold B H
    rw [pow_succ',sum_pair]
    simp_rw [sh,shift_rule b R,Finset.mul_sum]
    congr 1; rw [Finset.sum_comm]
  · unfold B H
    rw [pow_succ',sum_pair]
    simp_rw [clear_even,clear_odd,sh]

private theorem sum_binomial (d j : ℕ) :
    ∑ i ∈ range (d+1), d.choose i*(j+1)^i = (j+2)^d := by
  simpa [Nat.mul_comm] using (add_pow (j+1) (1:ℕ) d).symm

theorem Qmix (n d : ℕ) :
    mix (Q (n+1)) (n+1) d=mix (Q n) n (d+1)+mix (P n) n (d+1) := by
  unfold mix
  rw [Finset.sum_range_succ]
  have hz : Q (n+1) (n+1)=(n+1+1)*(Q n (n+1)+P n (n+1)) := Q_succ ..
  rw [hz,Q_far _ _ (by omega),P_far _ _ (by omega),add_zero,mul_zero,zero_mul,add_zero,←sum_add_distrib]
  apply sum_congr rfl
  intro j _
  rw [Q_succ,pow_succ]; ring

theorem Pmix (n d : ℕ) :
    mix (P (n+1)) (n+1) d=mix (P n) n (d+1)+∑ i ∈ range (d+1),d.choose i*mix (Q n) n i := by
  have ident : (∑ i ∈ range (d+1),d.choose i*mix (Q n) n i)=∑ j ∈ range (n+1), Q n j*(j+2)^d := by
    unfold mix
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    apply sum_congr rfl
    intro j _
    rw [←sum_binomial,Finset.mul_sum]
    apply sum_congr rfl
    intro i _; ring
  rw [ident]
  unfold mix
  conv_lhs => rw [sum_range_succ']
  simp only [P_zero,zero_add,one_pow,one_mul,P_succ]
  have he (j : ℕ) : ((j+2)*P n (j+1)+Q n j)*(j+1+1)^d=
      P n (j+1)*(j+1+1)^(d+1)+Q n j*(j+2)^d := by rw [pow_succ]; ring
  simp_rw [he,sum_add_distrib]
  have ht:=sum_range_succ' (fun j => P n j*(j+1)^(d+1)) (n+1)
  rw [sum_range_succ,P_far n (n+1) (by omega),zero_mul,add_zero] at ht
  simp only [P_zero,zero_add,one_pow,one_mul] at ht
  omega

theorem spectra (R : Rules b) (n d : ℕ) :
    B b n d=mix (P n) n d ∧ H b n d=mix (Q n) n d := by
  induction n generalizing d with
  | zero => simp [B,H,mix,P_zero,Q_initial,R.zero,clear]
  | succ n ih =>
    obtain ⟨hb,hh⟩ := BH_steps b R n d
    constructor
    · rw [Pmix,hb,(ih (d+1)).1]
      simp_rw [fun i => (ih i).2]
    · rw [Qmix,hh,(ih (d+1)).1,(ih (d+1)).2]

theorem prefix_stirling (R : Rules b) (n : ℕ) :
    (∑ k ∈ range (2^n), b k)=∑ j ∈ range (n+1), j.factorial*conv (n+2) j (j+1) := by
  simpa [B,mix,P] using (spectra b R n 0).1
end Conjectures.KurkovRooks
