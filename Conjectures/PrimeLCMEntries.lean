module

public import Conjectures.PrimeMatrixBounds
public import Mathlib.NumberTheory.PrimeCounting
public import Mathlib.Analysis.PSeries

/-! # The diagonal and rank-one pieces of the prime lcm kernel -/
@[expose] public section
namespace Conjectures.PrimeLCM
open Finset Matrix Filter
open scoped Topology
noncomputable section

def p (i : ℕ) : ℕ := Nat.nth Nat.Prime i

def W (N : ℕ) : Matrix (Fin (Nat.primeCounting N)) (Fin (Nat.primeCounting N)) ℝ :=
  Matrix.of fun i j => ((N / Nat.lcm (p i) (p j) : ℕ) : ℝ)

def lamMax (N : ℕ) : ℝ := sSup (spectrum ℝ (W N))

def v (i : ℕ) : ℝ := 1/(p i:ℝ)
def d (i : ℕ) : ℝ := v i-(v i)^2
def u (x : ℝ) (i : ℕ) : ℝ := v i/(x-d i)
def mass (x : ℝ) (i : ℕ) : ℝ := v i*u x i
def kernel (i j : ℕ) : ℝ := 1/(Nat.lcm (p i) (p j):ℝ)
def weight (N i j : ℕ) : ℝ := (N / Nat.lcm (p i) (p j) : ℕ)
def massSum (x : ℝ) (k : ℕ) : ℝ := ∑ j∈range k,mass x j

theorem prime_p (i : ℕ) : (p i).Prime := Nat.nth_mem_of_infinite Nat.infinite_setOfPred_prime i

theorem p_pos (i : ℕ) : 0<(p i:ℝ) := by exact_mod_cast (prime_p i).pos

theorem v_pos (i : ℕ) : 0<v i := one_div_pos.mpr (p_pos i)

theorem d_nonneg (i : ℕ) : 0≤d i := by
  have le : v i≤1 := (div_le_one (p_pos i)).mpr (by exact_mod_cast (prime_p i).one_lt.le)
  unfold d;nlinarith [mul_nonneg (v_pos i).le (sub_nonneg.mpr le)]

theorem d_le (i : ℕ) : d i≤1/4 := by unfold d;nlinarith [sq_nonneg (v i-1/2)]

theorem u_pos {x : ℝ} (hx : 1/4<x) (i : ℕ) : 0<u x i := div_pos (v_pos _) (sub_pos.mpr ((d_le i).trans_lt hx))

theorem mass_pos {x : ℝ} (hx : 1/4<x) (i : ℕ) : 0 < mass x i := mul_pos (v_pos _) (u_pos hx _)

theorem mass_formula {x : ℝ} (hx : 1/4<x) (i : ℕ) :
    mass x i=1/(x*(p i:ℝ)^2-(p i:ℝ)+1) := by
  have den := (sub_pos.mpr ((d_le i).trans_lt hx)).ne'
  have pp := (p_pos i).ne'
  have eqn : (x-d i)*(p i:ℝ)^2=x*(p i:ℝ)^2-(p i:ℝ)+1 := by
    unfold d v;field_simp [pp];ring
  rw [←eqn,mass,u,v];field_simp [pp,den]

theorem lcm_pos (i j : ℕ) : 0<Nat.lcm (p i) (p j) := Nat.lcm_pos (prime_p _).pos (prime_p _).pos

theorem kernel_decomp (i j : ℕ) : kernel i j=v i*v j+if i=j then d i else 0 := by
  by_cases eqn : i=j
  · subst j;simp [kernel,v,d];ring
  · have ne : p i≠p j := fun e => eqn ((Nat.nth_strictMono Nat.infinite_setOfPred_prime).injective e)
    rw [kernel,((Nat.coprime_primes (prime_p _) (prime_p _)).mpr ne).lcm_eq_mul,if_neg eqn]
    simp [v,mul_div_mul_comm,one_div,mul_comm]

theorem weight_nonneg (N i j : ℕ) : 0≤weight N i j := by unfold weight;positivity

theorem weight_symm (N i j : ℕ) : weight N i j=weight N j i := by simp [weight,Nat.lcm_comm]

theorem weight_le (N i j : ℕ) : weight N i j≤(N:ℝ)*kernel i j := by
  have hp : 0<(Nat.lcm (p i) (p j):ℝ) := by exact_mod_cast lcm_pos i j
  rw [kernel,mul_one_div,le_div_iff₀ hp,weight]
  exact_mod_cast Nat.div_mul_le_self N (Nat.lcm (p i) (p j))

theorem weight_ge (N i j : ℕ) : (N:ℝ)*kernel i j-1≤weight N i j := by
  let l := Nat.lcm (p i) (p j)
  have hp : 0<(l:ℝ) := by exact_mod_cast lcm_pos i j
  have hm : N % l<l := Nat.mod_lt N (lcm_pos i j)
  have he := Nat.div_add_mod' N l
  have upper : N ≤ (N/l+1)*l := by rw [Nat.add_mul,one_mul];omega
  have cast : (N:ℝ) ≤ (((N/l:ℕ):ℝ)+1)*l := by exact_mod_cast upper
  change (N:ℝ)*(1/(l:ℝ))-1≤((N/l:ℕ):ℝ)
  rw [mul_one_div,sub_le_iff_le_add,div_le_iff₀ hp];linarith

theorem kernel_row (x : ℝ) (k i : ℕ) (hi : i<k) :
    (∑ j∈range k,kernel i j*u x j)=v i*massSum x k+d i*u x i := by
  simp only [kernel_decomp,add_mul,ite_mul,zero_mul,mul_assoc,sum_add_distrib,←mul_sum]
  simp [massSum,mass,hi]

theorem balance {x : ℝ} (hx : 1/4<x) (i : ℕ) : v i+d i*u x i=x*u x i := by
  unfold u;field_simp [(sub_pos.mpr ((d_le i).trans_lt hx)).ne'];ring

theorem W_hermitian (N : ℕ) : (W N).IsHermitian := by
  ext i j;exact weight_symm N j i

end
end Conjectures.PrimeLCM
