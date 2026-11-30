import Mathlib.Algebra.CharP.Two
import Mathlib.Data.Nat.Dist
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Tactic


namespace LightsGrid
open Finset
abbrev F := ZMod 2
abbrev Row (n : ℕ) := Fin n → F
abbrev Cell (n : ℕ) := Fin n × Fin n
abbrev Board (n : ℕ) := Cell n → F

/-- One-based indexing with zero boundary values. -/
def sample {n : ℕ} (a : Row n) (k : ℕ) : F := ∑ i, if i.val+1=k then a i else 0

@[simp] theorem sample_in {n : ℕ} (a : Row n) (j : Fin n) : sample a (j.val+1)=a j := by
  classical
  simp [sample,Fin.val_inj]

@[simp] theorem sample_zero {n : ℕ} (a : Row n) : sample a 0=0 := by simp [sample]
@[simp] theorem sample_end {n : ℕ} (a : Row n) : sample a (n+1)=0 := by
  apply sum_eq_zero
  intro i _
  rw [if_neg (by have := i.isLt; omega)]

theorem sample_add {n : ℕ} (a b : Row n) (k : ℕ) :
    sample (a+b) k = sample a k + sample b k := by
  simp only [sample,←sum_add_distrib,Pi.add_apply]
  apply sum_congr rfl
  intro i _
  split <;> simp

theorem sample_smul {n : ℕ} (c : F) (a : Row n) (k : ℕ) :
    sample (c • a) k=c*sample a k := by
  simp only [sample,mul_sum,Pi.smul_apply,smul_eq_mul]
  apply sum_congr rfl
  intro i _
  split <;> simp

/-- Horizontal adjacency with zero values outside the row. -/
def path (n : ℕ) : Row n →ₗ[F] Row n where
  toFun v i := sample v i.val+sample v (i.val+2)
  map_add' a b := by ext i; simp [sample_add]; abel
  map_smul' c a := by ext i; simp [sample_smul,mul_add]

def row {n : ℕ} (a : Board n) (k : ℕ) : Row n := fun i => sample (fun j => a (i,j)) k

def toggleMatrix (n : ℕ) : Matrix (Cell n) (Cell n) F :=
  fun x y => if Nat.dist x.1.val y.1.val + Nat.dist x.2.val y.2.val ≤ 1 then 1 else 0

private theorem local_weight {n : ℕ} (i j x y : Fin n) (a : F) :
    (if Nat.dist i.val x.val+Nat.dist j.val y.val ≤ 1 then (1:F) else 0)*a =
      (if x=i ∧ y=j then a else 0) +
      (if x.val+1=i.val ∧ y=j then a else 0) +
      (if x.val+1=i.val+2 ∧ y=j then a else 0) +
      (if x=i ∧ y.val+1=j.val then a else 0) +
      (if x=i ∧ y.val+1=j.val+2 then a else 0) := by
  split_ifs <;> simp only [one_mul,zero_mul,add_zero,zero_add]
    <;> (exfalso; simp only [←Fin.val_inj,Nat.dist] at *; omega)

private theorem sum_xy {n : ℕ} (a : Board n) (p q : Fin n → Prop)
    [DecidablePred p] [DecidablePred q] :
    (∑ xy : Cell n, if p xy.1 ∧ q xy.2 then a xy else 0) =
    ∑ x, if p x then ∑ y, if q y then a (x,y) else 0 else 0 := by
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro x _
  by_cases hx : p x <;> simp [hx]

/-- Multiplying by the registered toggle matrix reads the five adjacent cells. -/
theorem toggle_eq {n : ℕ} (a : Board n) (i j : Fin n) :
    (toggleMatrix n).mulVec a (i,j) =
      row a (j.val+1) i + path n (row a (j.val+1)) i + row a j.val i + row a (j.val+2) i := by
  classical
  change (∑ xy : Cell n, (if Nat.dist i.val xy.1.val+Nat.dist j.val xy.2.val ≤ 1
    then (1:F) else 0)*a xy) = _
  simp_rw [local_weight]
  simp only [sum_add_distrib]
  rw [sum_xy a (·=i) (·=j), sum_xy a (fun x => x.val+1=i.val) (·=j),
    sum_xy a (fun x => x.val+1=i.val+2) (·=j),sum_xy a (·=i) (fun y => y.val+1=j.val),
    sum_xy a (·=i) (fun y => y.val+1=j.val+2)]
  simp only [sum_ite_eq',mem_univ,if_true,row,sample_in]
  have erow : row a (j.val+1) = fun x => a (x,j) := by funext x; exact sample_in _ j
  rw [erow]
  change _ = a (i,j) + (sample (fun x => a (x,j)) i.val +
    sample (fun x => a (x,j)) (i.val+2)) + sample (fun y => a (i,y)) j.val +
    sample (fun y => a (i,y)) (j.val+2)
  unfold sample
  abel

/-- A row determines the remaining rows of a null pattern. -/
def chase {n : ℕ} (first : Row n) : ℕ → Row n
  | 0 => 0
  | 1 => first
  | k+2 => (1+path n) (chase first (k+1))+chase first k

theorem two_zero (x : F) : x+x=0 := by exact CharTwo.add_self_eq_zero x

theorem row_recurrence {n : ℕ} (a : Board n) (silent : (toggleMatrix n).mulVec a=0)
    (j : Fin n) : row a (j.val+2) = (1+path n) (row a (j.val+1)) + row a j.val := by
  ext i
  have eqn := congrFun silent (i,j)
  rw [toggle_eq] at eqn
  change _ = (0:F) at eqn
  change _ = (row a (j.val+1) i + path n (row a (j.val+1)) i)+row a j.val i
  generalize (row a (j.val+1) i + path n (row a (j.val+1)) i + row a j.val i) = t at *
  calc
    _ = 0 + row a (j.val+2) i := by simp
    _ = (t+t)+row a (j.val+2) i := by rw [two_zero]
    _ = t := by rw [add_assoc,eqn,add_zero]

theorem chase_silent {n : ℕ} (a : Board n) (h : (toggleMatrix n).mulVec a=0)
    (k : ℕ) (hk : k≤n+1) : row a k = chase (row a 1) k := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    match k with
    | 0 => ext i; simp [row,chase]
    | 1 => rfl
    | j+2 =>
      have hj : j<n := by omega
      rw [row_recurrence a h ⟨j,hj⟩,ih (j+1) (by omega) (by omega),ih j (by omega) (by omega)]
      rfl

def fromFirst {n : ℕ} (v : Row n) : Board n := fun xy => chase v (xy.2.val+1) xy.1

theorem row_fromFirst {n : ℕ} (v : Row n) (terminal : chase v (n+1)=0)
    (k : ℕ) (hk : k≤n+1) : row (fromFirst v) k=chase v k := by
  by_cases hz : k=0
  · subst k; ext i; simp [row,chase]
  by_cases he : k=n+1
  · subst k; rw [terminal]; ext i; simp [row]
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hz
  have hj : j<n := by omega
  ext i
  exact sample_in _ (⟨j,hj⟩ : Fin n)

theorem fromFirst_silent {n : ℕ} (v : Row n) (terminal : chase v (n+1)=0) :
    (toggleMatrix n).mulVec (fromFirst v)=0 := by
  funext xy
  obtain ⟨i,j⟩ := xy
  rw [toggle_eq,row_fromFirst v terminal _ (by have := j.isLt; omega),
    row_fromFirst v terminal _ (by have := j.isLt; omega),row_fromFirst v terminal _ (by have := j.isLt; omega)]
  change (chase v (j.val+1) i + path n (chase v (j.val+1)) i + chase v j.val i) +
    (chase v (j.val+1) i + path n (chase v (j.val+1)) i + chase v j.val i)=0
  exact two_zero _

/-- First-row chasing bijects silent toggle patterns with rows satisfying the far boundary. -/
def kernelEquiv (n : ℕ) :
    {a : Board n // (toggleMatrix n).mulVec a=0} ≃ {v : Row n // chase v (n+1)=0} where
  toFun a := ⟨row a.1 1, by rw [←chase_silent a.1 a.2 _ (by omega)]; ext i; simp [row]⟩
  invFun v := ⟨fromFirst v.1,fromFirst_silent v.1 v.2⟩
  left_inv a := by
    apply Subtype.ext
    funext xy
    obtain ⟨i,j⟩ := xy
    change chase (row a.1 1) (j.val+1) i = a.1 (i,j)
    rw [←chase_silent a.1 a.2 _ (by have := j.isLt; omega)]
    exact sample_in _ j
  right_inv v := by
    apply Subtype.ext
    exact row_fromFirst v.1 v.2 1 (by omega)

#print axioms kernelEquiv
#print axioms toggle_eq
#print axioms row_recurrence
end LightsGrid

namespace LightsCyclic
open Polynomial Finset
open scoped Polynomial
abbrev F := ZMod 2

/-- The characteristic polynomials of the path, in characteristic two. -/
noncomputable def pathPoly : ℕ → F[X]
  | 0 => 1
  | 1 => X
  | k+2 => X*pathPoly (k+1)+pathPoly k

theorem path_monic_degree : ∀ n, (pathPoly n).Monic ∧ (pathPoly n).natDegree=n :=
  Nat.twoStepInduction (by simp [pathPoly]) (by simp [pathPoly]) (fun n a b => by
    rw [pathPoly]
    have dm : (X*pathPoly (n+1)).natDegree=n+2 := by
      rw [natDegree_X_mul b.1.ne_zero,b.2]
    have lt : (pathPoly n).natDegree < (X*pathPoly (n+1)).natDegree := by rw [a.2,dm]; omega
    exact ⟨(monic_X.mul b.1).add_of_left (degree_lt_degree lt),
      (natDegree_add_eq_left_of_natDegree_lt lt).trans dm⟩)

noncomputable def encode (n : ℕ) : (Fin n → F) →ₗ[F] AdjoinRoot (pathPoly n) where
  toFun x := ∑ i : Fin n, x i • AdjoinRoot.mk (pathPoly n) (pathPoly i.val)
  map_add' x y := by simp [add_smul,sum_add_distrib]
  map_smul' c x := by simp [smul_sum,smul_smul]

theorem encode_injective (n : ℕ) : Function.Injective (encode n) := by
  classical
  let B : Matrix (Fin n) (Fin n) F := Matrix.of fun i j => (pathPoly j.val).coeff i.val
  have hB : B.det=1 := Matrix.det_matrixOfPolynomials _ (fun i => (path_monic_degree i.val).2)
    (fun i => (path_monic_degree i.val).1)
  have invert : IsUnit B := (Matrix.isUnit_iff_isUnit_det _).mpr (hB ▸ isUnit_one)
  let red := AdjoinRoot.modByMonicHom (path_monic_degree n).1
  have red_basis (i : Fin n) :
      red (AdjoinRoot.mk (pathPoly n) (pathPoly i.val))=pathPoly i.val := by
    rw [AdjoinRoot.modByMonicHom_mk,modByMonic_eq_self_iff (path_monic_degree n).1]
    apply degree_lt_degree
    simpa only [(path_monic_degree _).2] using i.isLt
  have value (x : Fin n → F) (k : Fin n) : (red (encode n x)).coeff k.val = B.mulVec x k := by
    change (red (∑ i : Fin n, x i • AdjoinRoot.mk (pathPoly n) (pathPoly i.val))).coeff k.val=_
    simp only [map_sum,map_smul,red_basis,finsetSum_coeff,coeff_smul,smul_eq_mul]
    simp [B,Matrix.mulVec,dotProduct,mul_comm]
  intro x y eq
  apply Matrix.mulVec_injective_of_isUnit invert
  funext k
  rw [←value,←value,eq]

noncomputable def encodeEquiv (n : ℕ) : (Fin n → F) ≃ₗ[F] AdjoinRoot (pathPoly n) := by
  letI := (path_monic_degree n).1.finite_adjoinRoot
  have dim : Module.finrank F (Fin n → F) = Module.finrank F (AdjoinRoot (pathPoly n)) := by
    rw [show Module.finrank F (AdjoinRoot (pathPoly n))=(pathPoly n).natDegree from
      finrank_quotient_span_eq_natDegree,(path_monic_degree n).2]
    simp
  exact LinearEquiv.ofBijective (encode n) ⟨encode_injective n,
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank dim).mp (encode_injective n)⟩

/-- Images of the consecutive path polynomials. -/
noncomputable def q (n i : ℕ) := AdjoinRoot.mk (pathPoly n) (pathPoly i)

@[simp] theorem q_boundary (n : ℕ) : q n n=0 := AdjoinRoot.mk_self

theorem q_neighbor (n j : ℕ) : AdjoinRoot.root (pathPoly n)*q n j =
    q n (j+1) + (if j=0 then 0 else q n (j-1)) := by
  cases j with
  | zero => simp [q,pathPoly,AdjoinRoot.mk_X]
  | succ j =>
    simp only [Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
    change AdjoinRoot.root _ * AdjoinRoot.mk _ (pathPoly (j+1)) =
        AdjoinRoot.mk _ (pathPoly (j+2))+AdjoinRoot.mk _ (pathPoly j)
    rw [←AdjoinRoot.mk_X,←map_mul,←map_add]
    apply congrArg (AdjoinRoot.mk (pathPoly n))
    rw [pathPoly,add_assoc,CharTwo.add_self_eq_zero,add_zero]

/-- Horizontal adjacency written as two sums with zero boundary. -/
def horizontal {n : ℕ} (v : Fin n → F) (i : Fin n) : F :=
  (∑ j : Fin n, if j.val+1=i.val then v j else 0) +
  (∑ j : Fin n, if j.val+1=i.val+2 then v j else 0)

theorem next_sum {n : ℕ} (j : Fin n) :
    (∑ i : Fin n, if j.val+1=i.val then q n i.val else 0) = q n (j.val+1) := by
  classical
  by_cases h : j.val+1<n
  · let t : Fin n := ⟨j.val+1,h⟩
    rw [sum_eq_single t]
    · simp [t]
    · intro i _ hi
      rw [if_neg (fun eq => hi (Fin.ext eq.symm))]
    · simp
  · have e : j.val+1=n := by have := j.isLt; omega
    rw [e,q_boundary]
    apply sum_eq_zero
    intro i _
    rw [if_neg (by have := i.isLt; omega)]

theorem prev_sum {n : ℕ} (j : Fin n) :
    (∑ i : Fin n, if j.val+1=i.val+2 then q n i.val else 0) =
    if j.val=0 then 0 else q n (j.val-1) := by
  classical
  split_ifs with h
  · apply sum_eq_zero
    intro i _
    rw [if_neg (by omega)]
  · let t : Fin n := ⟨j.val-1,by have := j.isLt; omega⟩
    rw [sum_eq_single t]
    · simp [t,show j.val+1=j.val-1+2 by omega]
    · intro i _ hi
      rw [if_neg]; intro eq; apply hi; apply Fin.ext; dsimp [t]; omega
    · simp

theorem encode_horizontal {n : ℕ} (v : Fin n → F) :
    encode n (horizontal v)=AdjoinRoot.root (pathPoly n)*encode n v := by
  classical
  change (∑ i, horizontal v i • q n i.val) = _ * ∑ j, v j • q n j.val
  simp only [horizontal,add_smul,sum_smul,sum_add_distrib]
  rw [Finset.sum_comm (f:=fun i j : Fin n =>
       (if j.val+1=i.val then v j else 0) • q n i.val),
    Finset.sum_comm (f:=fun i j : Fin n =>
       (if j.val+1=i.val+2 then v j else 0) • q n i.val),
    ←sum_add_distrib,mul_sum]
  apply sum_congr rfl
  intro j _
  rw [mul_smul_comm,q_neighbor,smul_add]
  congr 1
  · rw [←next_sum j,smul_sum]
    apply sum_congr rfl
    intro i _
    split_ifs <;> simp
  · rw [←prev_sum j,smul_sum]
    apply sum_congr rfl
    intro i _
    split_ifs <;> simp

#print axioms encode_horizontal
#print axioms encodeEquiv
end LightsCyclic

/-! Linear algebra for the square Lights Out nullity formula. -/
namespace LightsOut
open Polynomial
open scoped Polynomial

/-- The nullity of multiplication by g in the polynomial algebra modulo f
is the degree of their greatest common divisor. -/
theorem mul_nullity {K : Type*} [Field K] [DecidableEq K] (f g : K[X]) (hf : f.Monic) :
    Module.finrank K (LinearMap.mulLeft K (AdjoinRoot.mk f g)).ker =
      (GCDMonoid.gcd f g).natDegree := by
  classical
  let I : Ideal K[X] := Ideal.span {f}
  let J : Ideal K[X] := Ideal.span {g}
  let A := AdjoinRoot f
  let h : A →ₗ[K] A := LinearMap.mulLeft K (AdjoinRoot.mk f g)
  let S : Ideal A := J.map (Ideal.Quotient.mk I)
  letI : Module.Finite K A := hf.finite_adjoinRoot
  have spanS : S = Ideal.span {AdjoinRoot.mk f g} := by
    change Ideal.map (Ideal.Quotient.mk I) (Ideal.span {g}) =
      Ideal.span {(Ideal.Quotient.mk I) g}
    rw [Ideal.map_span,Set.image_singleton]
  have ran : LinearMap.range h = S.restrictScalars K := by
    ext x
    change (∃ y, AdjoinRoot.mk f g * y = x) ↔ x ∈ S
    rw [spanS,Ideal.mem_span_singleton]
    exact exists_congr (fun y => eq_comm)
  have supid : I ⊔ J = Ideal.span {GCDMonoid.gcd f g} := by
    rw [_root_.span_gcd]
    exact (Ideal.span_union ({f} : Set K[X]) {g}).symm
  have quot_dim : Module.finrank K (A ⧸ S) = (GCDMonoid.gcd f g).natDegree := by
    let e := DoubleQuot.quotQuotEquivQuotSupₐ K I J
    let e' := Ideal.quotientEquivAlgOfEq K supid
    exact (e.trans e').toLinearEquiv.finrank_eq.trans finrank_quotient_span_eq_natDegree
  have ranks := h.finrank_range_add_finrank_ker
  have quot := (S.restrictScalars K).finrank_quotient_add_finrank
  rw [ran] at ranks
  change Module.finrank K (A ⧸ S) + _ = _ at quot
  change Module.finrank K h.ker = _
  omega

#print axioms mul_nullity
end LightsOut

namespace LightsNullity
open LightsGrid LightsCyclic Polynomial
open scoped Polynomial
abbrev K := ZMod 2

noncomputable def shifted (n : ℕ) : K[X] := (pathPoly n).comp (X+1)

theorem encode_step {n : ℕ} (u : Row n) :
    encode n ((1+path n) u)=(1+AdjoinRoot.root (pathPoly n))*encode n u := by
  change encode n (u+horizontal u)=_
  rw [map_add,encode_horizontal,add_mul,one_mul]

theorem encode_chase {n : ℕ} (v : Row n) : ∀ k,
    encode n (chase v (k+1))=AdjoinRoot.mk (pathPoly n) (shifted k)*encode n v := by
  apply Nat.twoStepInduction
  · simp [shifted,pathPoly,chase]
  · change encode n ((1+path n) v+0)=_
    rw [add_zero,encode_step]
    simp [shifted,pathPoly,AdjoinRoot.mk_X,add_comm]
  · intro k a b
    change encode n ((1+path n) (chase v (k+1+1))+chase v (k+1))=_
    rw [map_add,encode_step,b,a]
    simp only [shifted,pathPoly,add_comp,mul_comp,X_comp,map_add,map_mul,AdjoinRoot.mk_X,map_one]
    ring

noncomputable def multiplier (n : ℕ) := LinearMap.mulLeft K (AdjoinRoot.mk (pathPoly n) (shifted n))

/-- Transfer the original matrix kernel into the polynomial quotient. -/
noncomputable def kernelEquiv (n : ℕ) :
    (toggleMatrix n).toLin'.ker ≃ (multiplier n).ker := by
  let e := LightsGrid.kernelEquiv n
  let a := encodeEquiv n
  have mul (v : Row n) : (multiplier n) (a v)=a (chase v (n+1)) := (encode_chase v n).symm
  let b : {v : Row n // chase v (n+1)=0} ≃ (multiplier n).ker := {
    toFun v := ⟨a v.1, by change (multiplier n) (a v.1)=0; rw [mul,v.2,map_zero]⟩
    invFun x := ⟨a.symm x.1, by
      apply a.injective
      rw [map_zero,←mul,a.apply_symm_apply]
      exact x.2⟩
    left_inv v := Subtype.ext (a.symm_apply_apply _)
    right_inv v := Subtype.ext (a.apply_symm_apply _) }
  exact e.trans b

/-- The nullity of the five-neighbour square grid is a degree of a polynomial gcd. -/
theorem nullity_eq_gcd (n : ℕ) :
    Module.finrank K (toggleMatrix n).toLin'.ker =
    (GCDMonoid.gcd (pathPoly n) (shifted n)).natDegree := by
  letI := (path_monic_degree n).1.finite_adjoinRoot
  have cards := Nat.card_congr (kernelEquiv n)
  rw [Module.natCard_eq_pow_finrank (K:=K) (V:=(toggleMatrix n).toLin'.ker),
    Module.natCard_eq_pow_finrank (K:=K) (V:=(multiplier n).ker)] at cards
  have ranks := Nat.pow_right_injective (show 2≤Nat.card K by simp [K]) cards
  exact ranks.trans (LightsOut.mul_nullity _ _ (path_monic_degree n).1)

#print axioms nullity_eq_gcd
end LightsNullity