import Conjectures.DeltaGeneral

namespace Conjectures.ExcedanceDelta
open Finset
noncomputable section

def lowPower (n : ℕ) := 2^padicValNat 2 n

/-- The original parameterized sequence, defined by well-founded recursion on its index. -/
def sequence (n : ℕ) (p q : ℝ) : ℝ :=
  if n=0 then 1 else if n%2=1 then sequence (n/2) p q
  else p*sequence (n/2) p q + q*sequence (n/2-lowPower (n/2)) p q +
    sequence (n-lowPower (n/2)) p q
termination_by n
decreasing_by
  all_goals have hh : 0 < lowPower (n/2) := Nat.two_pow_pos _
  all_goals omega

@[simp] lemma sequence_zero (p q : ℝ) : sequence 0 p q = 1 := by rw [sequence];simp

lemma sequence_odd (n : ℕ) (p q : ℝ) : sequence (2*n+1) p q = sequence n p q := by
  rw [sequence]
  simp [show 2*n+1≠0 by omega,show (2*n+1)%2=1 by omega,show (2*n+1)/2=n by omega]

lemma sequence_even (i b : ℕ) (p q : ℝ) : sequence (2^(i+1)*(2*b+1)) p q =
    p*sequence (2^i*(2*b+1)) p q + q*sequence (2^(i+1)*b) p q + sequence (2^i*(4*b+1)) p q := by
  let t := 2^i*(2*b+1)
  have ht : 0<t := by dsimp [t]; positivity
  have hi : 2^(i+1)*(2*b+1) = 2*t := by dsimp [t];ring
  have hl : lowPower t = 2^i := by
    unfold lowPower t
    rw [padicValNat.mul (by positivity) (by positivity),padicValNat.prime_pow,
      padicValNat.eq_zero_of_not_dvd (by omega : ¬2 ∣ 2*b+1),Nat.add_zero]
  have ha : t-2^i=2^(i+1)*b := by
    dsimp [t]; rw [show 2^i*(2*b+1) = 2^(i+1)*b+2^i by ring, Nat.add_sub_cancel]
  have hb : 2*t-2^i=2^i*(4*b+1) := by
    dsimp [t]; rw [show 2*(2^i*(2*b+1)) = 2^i*(4*b+1)+2^i by ring, Nat.add_sub_cancel]
  rw [hi,sequence, if_neg (by omega),if_neg (by omega)]
  simp only [show 2*t/2=t by omega,hl,ha,hb]
  rfl

/-- The formula for the actual sequence, constructed above for every pair of real parameters. -/
theorem sequence_triangle (n : ℕ) (p q : ℝ) : sequence ((4^n-1)/3) p q =
    ∑ k ∈ range (n+1), (q-1)^(n-k)*(generalRow p n 0).coeff (n-k) :=
  general_triangle (a:=fun j => sequence j p q) (sequence_zero p q)
    (fun j => sequence_odd j p q) (fun i b => sequence_even i b p q) n

end
end Conjectures.ExcedanceDelta
