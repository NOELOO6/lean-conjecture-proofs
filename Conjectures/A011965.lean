/-
Kurkov’s binary formula for Bell differences

Can two consecutive differences of Bell numbers be recovered by summing Kurkov’s sequence
over binary masks?

Mikhail Kurkov conjectured that summing his sequence b over all n-bit masks, including
zero, gives Bell(n+2)−2Bell(n+1)+Bell(n). He also identified a subsequence of b at the
alternating binary masks 0, 1, 5, 21, 85, … . Both statements hold for every n ≥ 0.

Writing a positive integer as 2ᵃ(2k+1) gives a recurrence that moves its lowest binary
one. Summing it over even and odd masks yields two coupled identities. Their solutions
are finite differences of the Bell polynomials defined by T(n+1,a) = a T(n,a) + T(n,a+1).
A binomial identity identifies T(n,0) with Mathlib’s Bell number.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A011965.md
-/

module

public import Conjectures.KurkovBell
public import Conjectures.KurkovSeries

@[expose] public section
/-!
# Kurkov's two binary recurrences for Bell differences and a factorial logarithm
Source: https://oeis.org/A011965 and https://oeis.org/A141154
Credit: @NOELOO6

The low part is 2 raised to the 2-adic valuation. For n>0, removing
its lowest binary one and everything to the right gives A025480(n−1).
The statement includes the original equations for that companion and
for b. The logarithmic coefficient uses the formal logarithm of the
factorial series in the definition of A141154.
-/
namespace Conjectures.KurkovStatement
open Finset PowerSeries
open scoped PowerSeries
def low (n : ℕ) := 2^(padicValNat 2 n)
def tail (n : ℕ) := n/(2*low n)
def ruler (n : ℕ) := tail (n+1)

def b (m : ℕ) : ℕ :=
  if m≤1 then 1 else
    let n := m/2
    if m%2=1 then b n+b (tail n)
    else b (n-low n)+b (m-low n)+b (tail n)
termination_by m
decreasing_by
  all_goals have hlo : 0<low (m/2) := by unfold low; positivity
  all_goals have ht : tail (m/2)≤m/2 := Nat.div_le_self _ _
  all_goals omega


noncomputable def F : ℚ⟦X⟧ := PowerSeries.mk fun n => match n with
  | 0 => 1
  | j+1 => (j.factorial:ℚ)
open Conjectures.Kurkov
private theorem same_low (n : ℕ) : Conjectures.KurkovStatement.low n=Conjectures.Kurkov.low n := rfl
private theorem same_tail (n : ℕ) : Conjectures.KurkovStatement.tail n=Conjectures.Kurkov.tail n := rfl
private theorem same_ruler (n : ℕ) : Conjectures.KurkovStatement.ruler n=Conjectures.Kurkov.ruler n := rfl
private theorem same_b (m : ℕ) : Conjectures.KurkovStatement.b m=Conjectures.Kurkov.b m := by
  induction m using Nat.strong_induction_on with
  | h m ih =>
    rw [Conjectures.KurkovStatement.b,Conjectures.Kurkov.b]
    by_cases z : m≤1
    · simp [z]
    · simp only [if_neg z,same_low,same_tail]
      have ht : Conjectures.Kurkov.tail (m/2)≤m/2 := Nat.div_le_self _ _
      have l : 0<Conjectures.Kurkov.low (m/2) := by unfold Conjectures.Kurkov.low; positivity
      simp only [ih (m/2) (by omega),ih (Conjectures.Kurkov.tail (m/2)) (by omega),
        ih (m/2-Conjectures.Kurkov.low (m/2)) (by omega),ih (m-Conjectures.Kurkov.low (m/2)) (by omega)]
private theorem same_F : Conjectures.KurkovStatement.F=Conjectures.Kurkov.F := rfl

theorem main : (∀ n, ruler (2*n)=n ∧ ruler (2*n+1)=ruler n) ∧
    b 0=1 ∧ b 1=1 ∧
    (∀ n, 0<n → b (2*n+1)=b n+b (ruler (n-1)) ∧
      b (2*n)=b (n-low n)+b (2*n-low n)+b (ruler (n-1))) ∧
    (∀ n, (∑ k∈range (2^n),(b k:ℤ))=((n+2).bell:ℤ)-2*(n+1).bell+n.bell) ∧
    (∀ n : ℕ, (n+1:ℚ)*coeff (n+1) (logOf F)=(b ((4^n-1)/3):ℚ)) := by
  simp only [same_low,same_b,same_ruler,same_F]
  refine ⟨fun n => ⟨ruler_even n,ruler_odd n⟩,b_zero,b_one,?_,bell_difference,?_⟩
  · intro n hn
    rw [Conjectures.Kurkov.ruler,show n-1+1=n by omega]
    exact ⟨b_odd hn,b_even hn⟩
  · intro n
    simpa only [Conjectures.Kurkov.val,Int.cast_natCast] using logarithmic_coefficient n

end Conjectures.KurkovStatement
