import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic

/-! The rational half-integer evaluations of the Selberg product used in
Wybourne's coefficient-sum formula. The common factor π for each integrated
reciprocal eigenvalue pair cancels in the normalized averages. -/
namespace Wybourne
open Finset

/-- Gamma(k/2), divided by sqrt(π) at odd k. Only positive arguments occur. -/
def halfGamma : ℕ → ℚ
  | 0 => 1
  | 1 => 1
  | 2 => 1
  | k+3 => ((k+1:ℕ):ℚ)/2 * halfGamma (k+1)

theorem gamma_step (k : ℕ) (hk : 0 < k) :
    halfGamma (k+2)=(k:ℚ)/2*halfGamma k := by cases k <;> first | rfl | omega

theorem gamma_pos (n : ℕ) : 0 < halfGamma n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 | 1 | 2 => norm_num [halfGamma]
    | k+3 =>
      rw [halfGamma]
      have := ih (k+1) (by omega)
      positivity

/-- Duplication at integer and half-integer arguments, without real powers. -/
theorem gamma_dup (n : ℕ) :
    4^n * halfGamma (2*n+1)*halfGamma (2*n+2)=halfGamma (4*n+2) := by
  induction n with
  | zero => norm_num [halfGamma]
  | succ n ih =>
    rw [show 2*(n+1)+1=(2*n+1)+2 by omega, gamma_step (2*n+1) (by omega),
      show 2*(n+1)+2=(2*n+2)+2 by omega,gamma_step (2*n+2) (by omega),
      show 4*(n+1)+2=((4*n+2)+2)+2 by omega,gamma_step ((4*n+2)+2) (by omega),
      gamma_step (4*n+2) (by omega),pow_succ,←ih]
    push_cast
    ring

def chain (a g m : ℕ) : ℚ := ∏ j ∈ range m, halfGamma (a+g*j)

theorem chain_pos (a g m : ℕ) : 0 < chain a g m := prod_pos (fun _ _ => gamma_pos _)

theorem chain_last (a g m : ℕ) : chain a g (m+1) = chain a g m * halfGamma (a+g*m) :=
  prod_range_succ _ _

theorem chain_first (a g m : ℕ) : chain a g (m+1) = halfGamma a * chain (a+g) g m := by
  unfold chain
  rw [prod_range_succ',mul_comm]
  simp only [mul_zero,add_zero,Nat.mul_add,mul_one]
  apply congrArg (halfGamma a * ·)
  apply prod_congr rfl
  intro j _
  congr 1
  omega

/-- The Selberg gamma product after clearing the matching powers of π,
with all half-integer parameters doubled. -/
def sel (m a b g : ℕ) : ℚ :=
  chain a g m*chain b g m*chain (2+g) g m /
    (chain (a+b+g*(m-1)) g m * halfGamma (2+g)^m)

theorem sel_pos (m a b g : ℕ) : 0 < sel m a b g := by
  unfold sel
  exact div_pos (mul_pos (mul_pos (chain_pos ..) (chain_pos ..)) (chain_pos ..))
    (mul_pos (chain_pos ..) (pow_pos (gamma_pos _) _))

/-- Contiguous Selberg shift in a, in the form without denominators. -/
theorem shift_a (m a b g : ℕ) (hm : 0<m) :
    sel m (a+g) b g * halfGamma a * halfGamma (a+b+g*(2*m-1)) =
    sel m a b g * halfGamma (a+g*m) * halfGamma (a+b+g*(m-1)) := by
  let z := a+b+g*(m-1)
  have shift (x : ℕ) : chain (x+g) g m * halfGamma x = chain x g m*halfGamma (x+g*m) := by
    rw [←chain_last,chain_first,mul_comm]
  have off : a+g+b+g*(m-1)=z+g := by dsimp [z]; omega
  have off2 : a+b+g*(2*m-1)=z+g*m := by
    have eq : 2*m-1=(m-1)+m := by omega
    rw [eq,Nat.mul_add]; dsimp [z]; omega
  unfold sel
  rw [off,off2]
  change _ = _ / (chain z g m * _) * _ * halfGamma z
  have ca := shift a
  have cz := shift z
  field_simp [(chain_pos ..).ne',(gamma_pos _).ne']
  linear_combination (norm := ring_nf)
    chain z g m * halfGamma (z+g*m) * ca
      - chain a g m * halfGamma (a+g*m) * cz

/-- Changing the dimension by one and shifting a removes one endpoint
from each of the four gamma progressions. -/
theorem raise_dim (m a b g : ℕ) :
    sel (m+1) a b g * halfGamma (2+g) * halfGamma (a+b+2*(g*m)) =
    sel m (a+g) b g * halfGamma a * halfGamma (b+g*m) * halfGamma (2+g+g*m) := by
  cases m with
  | zero =>
    simp [sel,chain]
    field_simp [(gamma_pos _).ne']
  | succ k =>
    let m := k+1
    change sel (m+1) a b g * _ * _ = sel m (a+g) b g * _ * _ * _
    have h : a+g+b+g*(m-1)=a+b+g*m := by dsimp [m]; simp [Nat.mul_succ]; omega
    have hz : a+b+g*m+g*m=a+b+2*(g*m) := by omega
    unfold sel
    rw [h]
    simp only [Nat.add_sub_cancel,chain_first a g m,chain_last b g m,
      chain_last (2+g) g m, chain_last (a+b+g*m) g m, hz,pow_succ]
    field_simp [(gamma_pos _).ne',(chain_pos ..).ne']
    <;> ring

theorem dim_quot (m a b g : ℕ) :
    sel (m+1) a b g / sel m (a+g) b g =
    halfGamma a * halfGamma (b+g*m) * halfGamma (2+g+g*m) /
      (halfGamma (2+g)*halfGamma (a+b+2*(g*m))) := by
  rw [div_eq_div_iff (sel_pos ..).ne' (mul_pos (gamma_pos _) (gamma_pos _)).ne']
  linear_combination (norm := ring) raise_dim m a b g

theorem shift_quot (m a b g : ℕ) (hm : 0<m) :
    sel m (a+g) b g / sel m a b g =
    halfGamma (a+g*m)*halfGamma (a+b+g*(m-1)) /
      (halfGamma a*halfGamma (a+b+g*(2*m-1))) := by
  rw [div_eq_div_iff (sel_pos ..).ne' (mul_pos (gamma_pos _) (gamma_pos _)).ne']
  linear_combination (norm := ring) shift_a m a b g hm

theorem odd_pair (n : ℕ) :
    2*4^n*halfGamma (2*n+3)*halfGamma (2*n+2) =
    (2*(n:ℚ)+1)*halfGamma (4*n+2) := by
  rw [show 2*n+3=(2*n+1)+2 by omega,gamma_step (2*n+1) (by omega),←gamma_dup n]
  push_cast
  ring

theorem even_pair (n : ℕ) :
    4^(n+1)*halfGamma (2*n+3)*halfGamma (2*n+2) = 2*halfGamma (4*n+4) := by
  rw [show 4*n+4=(4*n+2)+2 by omega,gamma_step (4*n+2) (by omega),pow_succ]
  push_cast
  linear_combination (norm := ring) 2*odd_pair n

theorem dim_small (m : ℕ) :
    4^m * (sel (m+1) 1 1 2 / sel m 3 1 2) = (m:ℚ)+1 := by
  rw [dim_quot m 1 1 2]
  rw [show halfGamma 1=1 by rfl,show halfGamma (2+2)=1 by norm_num [halfGamma]]
  rw [show 1+2*m=2*m+1 by omega,show 2+2+2*m=(2*m+2)+2 by omega,
    gamma_step (2*m+2) (by omega),show 1+1+2*(2*m)=4*m+2 by omega]
  field_simp [(gamma_pos _).ne']
  push_cast
  linear_combination (norm := ring) (2*(m:ℚ)+2)*gamma_dup m

theorem dim_large (m : ℕ) :
    6*4^(3*m+2) * (sel (m+1) 3 5 6 / sel m 9 5 6) =
    (3*(m:ℚ)+3)*(3*(m:ℚ)+2) := by
  rw [dim_quot m 3 5 6]
  rw [show halfGamma 3=1/2 by norm_num [halfGamma],
    show halfGamma (2+6)=6 by norm_num [halfGamma]]
  let n:=3*m+2
  have hd := gamma_dup n
  have h1 : 2*n+1=5+6*m := by dsimp [n]; omega
  have h2 : 2*n+2=6*m+6 := by dsimp [n]; omega
  have h3 : 4*n+2=(3+5+2*(6*m))+2 := by dsimp [n]; omega
  rw [h1,h2,h3,gamma_step (3+5+2*(6*m)) (by omega)] at hd
  rw [show 2+6+6*m=(6*m+6)+2 by omega,gamma_step (6*m+6) (by omega)]
  field_simp [(gamma_pos _).ne']
  push_cast at *
  dsimp [n] at hd
  linear_combination (norm := ring) (6*(m:ℚ)+6)*hd

theorem shift_large (m : ℕ) (hm : 0<m) :
    4^(3*m) * (sel m 9 5 6 / sel m 3 5 6) = 6*(m:ℚ)+1 := by
  rw [shift_quot m 3 5 6 hm,show halfGamma 3=1/2 by norm_num [halfGamma]]
  have h1 : 3+6*m=2*(3*m)+3 := by omega
  have h2 : 3+5+6*(m-1)=2*(3*m)+2 := by omega
  have h3 : 3+5+6*(2*m-1)=4*(3*m)+2 := by omega
  rw [h1,h2,h3]
  field_simp [(gamma_pos _).ne']
  have h := odd_pair (3*m)
  push_cast at h
  linear_combination (norm := ring) h

theorem shift_small (k : ℕ) :
    4^(k+1) * (sel (k+1) 3 1 2 / sel (k+1) 1 1 2) = 2 := by
  rw [shift_quot (k+1) 1 1 2 (by omega),show halfGamma 1=1 by rfl]
  rw [show 1+2*(k+1)=2*k+3 by omega, show 1+1+2*(k+1-1)=2*k+2 by omega,
    show 1+1+2*(2*(k+1)-1)=4*k+4 by omega]
  field_simp [(gamma_pos _).ne']
  linear_combination (norm := ring) even_pair k

/-- Twice the positive even-dimensional average, with the Weyl factors of two. -/
def twiceEven (m : ℕ) : ℚ :=
  4^(2*m*m+m) * sel m 3 5 6 / sel m 1 1 2

/-- The positive odd-dimensional average. -/
def oddAvg (m : ℕ) : ℚ :=
  4^(2*m*m+m) * 4^(2*m) * sel m 9 5 6 / sel m 3 1 2

theorem odd_even (k : ℕ) :
    2*oddAvg (k+1) = (6*((k:ℚ)+1)+1)*twiceEven (k+1) := by
  let m := k+1
  rw [← Nat.cast_add_one k]
  change 2*oddAvg m=(6*(m:ℚ)+1)*twiceEven m
  have a := shift_large m (by dsimp [m]; omega)
  have b := shift_small k
  change 4^m * (sel m 3 1 2 / sel m 1 1 2) = 2 at b
  have ha : sel m 9 5 6=(6*(m:ℚ)+1)*sel m 3 5 6/4^(3*m) := by
    field_simp [(sel_pos ..).ne'] at a ⊢
    linear_combination (norm := ring) a
  have hb : sel m 3 1 2=2*sel m 1 1 2/4^m := by
    field_simp [(sel_pos ..).ne'] at b ⊢
    linear_combination (norm := ring) b
  have hq : (4:ℚ)^(3*m)=4^m*4^(2*m) := by rw [←pow_add]; congr 1; omega
  unfold twiceEven oddAvg
  rw [ha,hb,hq]
  field_simp [(sel_pos ..).ne'] <;> ring

theorem even_next (m : ℕ) :
    twiceEven (m+1) = 2*(3*(m:ℚ)+2)*oddAvg m := by
  have a := dim_large m
  have b := dim_small m
  have ex : 2*(m+1)*(m+1)+(m+1)=(2*m*m+m)+(2*m)+(2*m+3) := by ring
  have hq : (4:ℚ)^(3*m+2)=4^m*4^(2*m+2) := by rw [←pow_add]; congr 1; omega
  have ha : sel (m+1) 3 5 6 = (3*(m:ℚ)+3)*(3*(m:ℚ)+2)*sel m 9 5 6 /
      (6*4^(3*m+2)) := by
    field_simp [(sel_pos ..).ne'] at a ⊢
    linear_combination (norm := ring) a
  have hb : sel (m+1) 1 1 2 = (((m:ℚ)+1)*sel m 3 1 2) / 4^m := by
    field_simp [(sel_pos ..).ne'] at b ⊢
    linear_combination (norm := ring) b
  unfold twiceEven oddAvg
  rw [ha,hb,ex,pow_add,pow_add,hq,show (2*m+3)=(2*m+2)+1 by omega,pow_succ _ (2*m+2)]
  field_simp [(sel_pos ..).ne',show (m:ℚ)+1≠0 by positivity] <;> ring

def oddProduct (m : ℕ) : ℚ := ∏ j ∈ range m, (3*(j:ℚ)+2)*(6*((j:ℚ)+1)+1)

theorem odd_closed (m : ℕ) : oddAvg m = oddProduct m := by
  induction m with
  | zero => norm_num [oddAvg,oddProduct,sel,chain]
  | succ m ih =>
    have a := odd_even m
    rw [even_next,ih] at a
    rw [oddProduct,prod_range_succ]
    change oddAvg (m+1)=oddProduct m*((3*(m:ℚ)+2)*(6*((m:ℚ)+1)+1))
    linear_combination (norm := ring) (1/2:ℚ)*a

theorem even_closed (m : ℕ) : twiceEven (m+1)=2*(3*(m:ℚ)+2)*oddProduct m := by
  rw [even_next,odd_closed]

#print axioms even_closed
#print axioms odd_closed
#print axioms shift_large
#print axioms shift_small
#print axioms dim_small
#print axioms dim_large
#print axioms raise_dim
#print axioms gamma_dup
#print axioms shift_a
end Wybourne
