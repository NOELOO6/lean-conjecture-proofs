module

public import Conjectures.PrimeLCMEntries

/-! # Upper and lower bounds that respect the moving prime cutoff -/
@[expose] public section
namespace Conjectures.PrimeLCM
open Finset Matrix Filter
open scoped Topology
noncomputable section

def sqPrefix (x : ℝ) (k : ℕ) : ℝ := ∑ i∈range k,(u x i)^2
def totalU (x : ℝ) (k : ℕ) : ℝ := ∑ i∈range k,u x i

theorem partial_le {x : ℝ} (hx : 1/4<x) (h : HasSum (mass x) 1) (k : ℕ) :
    massSum x k≤1 := by
  rw [←h.tsum_eq]
  exact h.summable.sum_le_tsum _ (fun i _ => (mass_pos hx i).le)

theorem upper {x : ℝ} (hx : 1/4<x) (h : HasSum (mass x) 1) (N : ℕ)
    (hn : 0<N.primeCounting) : lamMax N≤(N:ℝ)*x := by
  letI : Nonempty (Fin N.primeCounting) := ⟨⟨0,hn⟩⟩
  apply (top_le_iff _ (W_hermitian N) _).2
  apply weighted_bound (W N) (fun i j => weight_symm N i j) (fun i j => weight_nonneg N i j)
    (fun i => u x i.val) (fun i => u_pos hx i.val)
  intro i
  change (∑ j : Fin N.primeCounting,weight N i j*u x j)≤_
  rw [Fin.sum_univ_eq_sum_range (fun j => weight N i j*u x j)]
  calc
    _ ≤ ∑ j∈range N.primeCounting,((N:ℝ)*kernel i j)*u x j :=
      sum_le_sum fun j _ => mul_le_mul_of_nonneg_right (weight_le N i j) (u_pos hx j).le
    _ = (N:ℝ)*(v i*massSum x N.primeCounting+d i*u x i) := by simp_rw [mul_assoc];rw [←mul_sum,kernel_row _ _ _ i.isLt]
    _ ≤ (N:ℝ)*(v i+d i*u x i) := by
      gcongr
      exact (mul_le_mul_of_nonneg_left (partial_le hx h _) (v_pos _).le).trans_eq (mul_one _)
    _ = _ := by rw [balance hx];ring

theorem pad_sum {n k : ℕ} (hk : k≤n) (f : ℕ → ℝ) :
    (∑ i : Fin n,if i.val<k then f i.val else 0)=∑ i∈range k,f i := by
  rw [Fin.sum_univ_eq_sum_range (fun i => if i<k then f i else 0),←sum_filter]
  congr 1;ext i;simp only [mem_filter,mem_range];omega

theorem pad_quad {n k : ℕ} (hk : k≤n) (F : ℕ → ℕ → ℝ) (f : ℕ → ℝ) :
    quad (Matrix.of (fun i j : Fin n => F i j)) (fun i => if i.val<k then f i else 0)=
      ∑ i∈range k,f i*∑ j∈range k,F i j*f j := by
  unfold quad;simp only [Matrix.of_apply,mul_ite,mul_zero,ite_mul,zero_mul]
  have e (i : Fin n) := pad_sum hk (fun j => F i j * f j)
  simp_rw [e];exact pad_sum hk (fun i => f i * ∑ j∈range k,F i j*f j)

theorem fixed_lower {x : ℝ} (hx : 1/4<x) (hs : HasSum (mass x) 1) (N k : ℕ)
    (hn : 0<N.primeCounting) (hk : k≤N.primeCounting) :
    (N:ℝ)*(x*massSum x k)*sqPrefix x k-(totalU x k)^2≤lamMax N*sqPrefix x k := by
  letI : Nonempty (Fin N.primeCounting) := ⟨⟨0,hn⟩⟩
  let z (i : Fin N.primeCounting) := if i.val<k then u x i.val else 0
  have hb := quad_le_top (W N) (W_hermitian N) z
  change quad (Matrix.of (fun i j : Fin N.primeCounting => weight N i j)) z≤lamMax N*squares z at hb
  have hz : squares z=sqPrefix x k := by
    unfold squares sqPrefix z;simp only [ite_pow,zero_pow (by decide : 2≠0)];exact pad_sum hk (fun i => (u x i)^2)
  rw [hz,pad_quad hk (weight N) (u x)] at hb
  apply le_trans _ hb
  have row (i : ℕ) (hi : i<k) :
      (N:ℝ)*(x*massSum x k)*u x i-totalU x k ≤ ∑ j∈range k,weight N i j*u x j := by
    have bound := sum_le_sum (s:=range k) fun j _ =>
      mul_le_mul_of_nonneg_right (weight_ge N i j) (u_pos hx j).le
    simp only [sub_mul,one_mul,mul_assoc,sum_sub_distrib,←mul_sum,kernel_row x k i hi] at bound
    have residual := mul_nonneg (mul_nonneg (d_nonneg i) (u_pos hx i).le) (sub_nonneg.mpr (partial_le hx hs k))
    have a : x*massSum x k*u x i≤v i*massSum x k+d i*u x i := by
      rw [mul_right_comm,←balance hx];nlinarith
    change _ ≤ _ at bound
    unfold totalU
    exact (sub_le_sub_right (by simpa [mul_assoc] using mul_le_mul_of_nonneg_left a (Nat.cast_nonneg N : (0:ℝ)≤N)) _).trans bound
  have zbound := sum_le_sum (s:=range k) fun i hi =>
    mul_le_mul_of_nonneg_left (row i (mem_range.mp hi)) (u_pos hx i).le
  apply le_trans (le_of_eq _) zbound
  simp only [mul_sub,sum_sub_distrib,←sum_mul,sqPrefix,pow_two]
  congr 1
  rw [mul_sum];apply sum_congr rfl;intro i _;ring

end
end Conjectures.PrimeLCM
