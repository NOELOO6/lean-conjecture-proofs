import Conjectures.StirlingBinaryBasis

namespace Conjectures.StirlingBinary
open Finset Function

def initial (q : ℤ) : Moments
  | 0 => 1
  | j+1 => (1+q*j)*initial q j

lemma leading_zero (q : ℤ) : transfer (-q) (initial q) = initial q := by
  funext j
  simp only [transfer,initial]
  ring

/-- Read a binary integer from its most significant digit. -/
def moments (q : ℤ) (k : ℕ) : Moments :=
  if h : k=0 then initial q else
    if k%2=0 then transfer (-q) (moments q (k/2)) else degree (moments q (k/2))
termination_by k
decreasing_by all_goals omega

lemma moments_zero (q : ℤ) : moments q 0=initial q := by rw [moments, dif_pos rfl]

lemma moments_even (q : ℤ) (k : ℕ) : moments q (2*k)=transfer (-q) (moments q k) := by
  by_cases h : k=0
  · subst k; simpa only [mul_zero,moments_zero] using (leading_zero q).symm
  · conv_lhs => rw [moments]
    simp [h,show (2*k)/2=k by omega]

lemma moments_odd (q : ℤ) (k : ℕ) : moments q (2*k+1)=degree (moments q k) := by
  conv_lhs => rw [moments]
  simp [show (2*k+1)%2=1 by omega,show (2*k+1)/2=k by omega]

def sequence (q : ℤ) (k : ℕ) := moments q k 1

lemma moments_pow (q : ℤ) (m k : ℕ) :
    moments q (2^m*k) = (transfer (-q))^[m] (moments q k) := by
  induction m with
  | zero => simp
  | succ m ih => rw [show 2^(m+1)*k=2*(2^m*k) by ring,moments_even,ih,iterate_succ_apply']

lemma moment_index (q : ℤ) (m k : ℕ) :
    ((transfer (-q))^[m] (transfer (-q) (moments q k))) 0 = sequence q (2^m*k) := by
  rw [←iterate_succ_apply,iterate_succ_apply',sequence,moments_pow]
  simp [transfer]

lemma suffix_ones (q : ℤ) (n k j : ℕ) : moments q (2^n*(2*k+1)-1) j =
    (j:ℤ)^n*transfer (-q) (moments q k) j := by
  induction n with
  | zero => simp [moments_even]
  | succ n ih =>
    have hp : 0<2^n*(2*k+1) := by positivity
    rw [show 2^(n+1)*(2*k+1)-1=2*(2^n*(2*k+1)-1)+1 by
      rw [show 2^(n+1)*(2*k+1)=2*(2^n*(2*k+1)) by ring]; omega,
      moments_odd,degree,ih,pow_succ]
    ring

lemma read_word (q : ℤ) (m n k : ℕ) :
    sequence q (2^m*(2^n*(2*k+1)-1)) =
    ∑ j ∈ range (m+2), secondRow (-q) (m+1) j * ((j:ℤ)^n *
      ∑ i ∈ range (j+1), firstRow (-q) j i * sequence q (2^i*k)) := by
  let x := 2^n*(2*k+1)-1
  have h : sequence q (2^m*x) = ((transfer (-q))^[m+1] (moments q x)) 0 := by
    rw [iterate_succ_apply',sequence,moments_pow]
    simp [transfer]
  rw [h,forward_transform]
  apply sum_congr rfl
  intro j _
  dsimp only [x]
  rw [suffix_ones,backward_transform (-q) j (transfer (-q) (moments q k))]
  simp only [moment_index]

lemma sum_double (f : ℕ → ℤ) (N : ℕ) :
    (∑ i ∈ range (2*N), f i) = ∑ i ∈ range N, (f (2*i)+f (2*i+1)) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [show 2*(N+1)=2*N+1+1 by omega,sum_range_succ,sum_range_succ,ih,sum_range_succ]
    ring

theorem sum_words (q : ℤ) (n j : ℕ) :
    (∑ k ∈ range (2^n), moments q k j) = ((transfer (1-q))^[n] (initial q)) j := by
  induction n generalizing j with
  | zero => simp [moments_zero]
  | succ n ih =>
    rw [show 2^(n+1)=2*2^n by ring,sum_double,iterate_succ_apply']
    simp only [moments_even,moments_odd,transfer,degree]
    simp_rw [show ∀ a b : ℤ, a+ -q*j*b+j*b=a+(1-q)*j*b by intros;ring]
    rw [sum_add_distrib,←mul_sum,ih,ih]

theorem partial_sum (q : ℤ) (n : ℕ) :
    (∑ k ∈ range (2^n), sequence q k) = ((transfer (1-q))^[n+1] (initial q)) 0 := by
  rw [iterate_succ_apply']
  simpa [sequence,transfer] using sum_words q n 1

end Conjectures.StirlingBinary
