module

public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Data.Fintype.Sigma
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

/-! # The three line families on the triangular honeycomb board -/

@[expose] public section
namespace Conjectures.Honeycomb
open BigOperators
noncomputable section

abbrev Vertex (n : ℕ) := (i : Fin n) × Fin (n-i.val)
def x {n : ℕ} (v : Vertex n) := v.1.val
def y {n : ℕ} (v : Vertex n) := v.2.val
def z {n : ℕ} (v : Vertex n) := n-1-x v-y v

def adjacent {n : ℕ} (u v : Vertex n) : Prop :=
  u≠v ∧ (x u=x v ∨ y u=y v ∨ z u=z v)

instance {n : ℕ} (u v : Vertex n) : Decidable (adjacent u v) := by
  unfold adjacent; infer_instance

def degree {n : ℕ} (u : Vertex n) : ℝ := ∑ v : Vertex n, if adjacent u v then 1 else 0

theorem surface {n : ℕ} (v : Vertex n) : x v+y v+z v+1=n := by
  have hx:=v.1.isLt; have hy:=v.2.isLt
  unfold x y z; unfold x y;omega

def point {n : ℕ} (a b : ℕ) (h : a+b<n) : Vertex n :=
  ⟨⟨a,by omega⟩,⟨b,by change b < n-a;omega⟩⟩

theorem vertex_ext {n : ℕ} {v w : Vertex n} (hx : x v=x w) (hy : y v=y w) : v=w := by
  obtain ⟨⟨i,hi⟩,⟨j,hj⟩⟩:=v
  obtain ⟨⟨k,hk⟩,⟨l,hl⟩⟩:=w
  change i=k at hx; change j=l at hy; subst k;subst l;rfl

def swapXY (n : ℕ) : Vertex n ≃ Vertex n where
  toFun v := point (y v) (x v) (by have := surface v;omega)
  invFun v := point (y v) (x v) (by have := surface v;omega)
  left_inv _ := vertex_ext rfl rfl
  right_inv _ := vertex_ext rfl rfl

def flipXZ {n : ℕ} (v : Vertex n) : Vertex n := point (z v) (y v) (by have := surface v;omega)

theorem flip_flip {n : ℕ} (v : Vertex n) : flipXZ (flipXZ v)=v := by
  refine vertex_ext ?_ (by rfl)
  change z (flipXZ v)=x v
  have a:=surface v;have b:=surface (flipXZ v)
  change z v+y v+z (flipXZ v)+1=n at b
  omega

def swapXZ (n : ℕ) : Vertex n ≃ Vertex n := ⟨flipXZ,flipXZ,flip_flip,flip_flip⟩

def same (a b : ℕ) : ℝ := if a=b then 1 else 0

theorem xsum (n : ℕ) (u : Vertex n) : (∑ v : Vertex n, same (x u) (x v)) = n-(x u:ℝ) := by
  obtain ⟨i,j⟩:=u
  rw [Fintype.sum_sigma]
  simp only [x,same]
  calc
    _ = ∑ k : Fin n, if i=k then ((n-i.val : ℕ):ℝ) else 0 := by
      apply Finset.sum_congr rfl
      intro k hk
      by_cases e : i=k
      · subst k;simp
      · simp [e,show i.val ≠ k.val from fun h => e (Fin.ext h)]
    _ = _ := by simp [Nat.cast_sub i.isLt.le]

theorem ysum (n : ℕ) (u : Vertex n) : (∑ v : Vertex n, same (y u) (y v)) = n-(y u:ℝ) :=
  ((swapXY n).sum_comp (fun v => same (y u) (x v))).trans (xsum n (swapXY n u))

theorem zsum (n : ℕ) (u : Vertex n) : (∑ v : Vertex n, same (z u) (z v)) = n-(z u:ℝ) :=
  ((swapXZ n).sum_comp (fun v => same (z u) (x v))).trans (xsum n (swapXZ n u))

theorem indicator {n : ℕ} (u v : Vertex n) :
    (if adjacent u v then (1:ℝ) else 0) =
    same (x u) (x v) + same (y u) (y v) + same (z u) (z v) -
      (if u=v then 3 else 0) := by
  have a:=surface u; have b:=surface v
  by_cases e : u=v
  · subst v;norm_num [adjacent,same]
  · have unique := fun (hx : x u=x v) (hy : y u=y v) => e (vertex_ext hx hy)
    by_cases h₁ : x u=x v <;> by_cases h₂ : y u=y v <;> by_cases h₃ : z u=z v <;>
      first | exact False.elim (unique (by omega) (by omega))
            | norm_num [adjacent,same,e,h₁,h₂,h₃]

theorem degree_eq (n : ℕ) (u : Vertex n) : degree u = 2*((n:ℝ)-1) := by
  unfold degree
  simp_rw [indicator]
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,Finset.sum_add_distrib,xsum,ysum,zsum]
  simp only [Finset.sum_ite_eq,Finset.mem_univ,if_true]
  have h : (x u:ℝ)+y u+z u+1=n := by exact_mod_cast surface u
  linarith

end
end Conjectures.Honeycomb
