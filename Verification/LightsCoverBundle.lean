import Mathlib.Algebra.CharP.Two
import Mathlib.Data.Finset.Card
import Mathlib.Data.Nat.Dist
import Mathlib.Data.Set.Lattice
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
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

/-! Exact extremal criteria for the registered covering radius. -/
namespace LightsCover
open LightsGrid Finset

variable {I V X : Type*} [Fintype I] [Fintype V] [DecidableEq V]

def weight (a : I → F) := (univ.filter (fun i => a i≠0)).card

noncomputable def worst (n : ℕ) : ℕ :=
  sSup (Set.range (fun a : Board n =>
    sInf {w : ℕ | ∃ b : Board n, (toggleMatrix n).mulVec b=(toggleMatrix n).mulVec a ∧ weight b=w}))

theorem worst_eq {n r : ℕ}
    (up : ∀ a : Board n, ∃ b, (toggleMatrix n).mulVec b=(toggleMatrix n).mulVec a ∧ weight b≤r)
    (lo : ∃ a : Board n, ∀ b, (toggleMatrix n).mulVec b=(toggleMatrix n).mulVec a → r≤weight b) :
    worst n=r := by
  let S (a : Board n) : Set ℕ := {w | ∃ b : Board n,
    (toggleMatrix n).mulVec b=(toggleMatrix n).mulVec a ∧ weight b=w}
  have ub (a : Board n) : sInf (S a)≤r := by
    obtain ⟨b,e,bound⟩:=up a
    exact (Nat.sInf_le (show weight b ∈ S a from ⟨b,e,rfl⟩)).trans bound
  change sSup (Set.range (fun a => sInf (S a)))=r
  apply le_antisymm
  · exact csSup_le (Set.range_nonempty _) (by rintro _ ⟨a,rfl⟩;exact ub a)
  · obtain ⟨a,lb⟩:=lo
    apply le_trans _ (le_csSup (show BddAbove (Set.range (fun a => sInf (S a))) from
      ⟨r,by rintro _ ⟨v,rfl⟩;exact ub v⟩) (Set.mem_range_self a))
    obtain ⟨b,e,w⟩:=Nat.sInf_mem (show (S a).Nonempty from ⟨weight a,a,rfl,rfl⟩)
    rw [←w];exact lb b e

def sign (b : F) : ℤ := if b=0 then 1 else -1

theorem sign_add : ∀ a b : F, sign (a+b)=sign a*sign b := by decide

theorem signed_weight (a : I → F) :
    (∑ i, sign (a i))=(Fintype.card I:ℤ)-2*weight a := by
  classical
  have e (i:I) : sign (a i)=1-2*(if a i≠0 then 1 else 0) := by
    by_cases z : a i=0 <;> simp [sign,z]
  simp only [e,sum_sub_distrib,←mul_sum,sum_const,nsmul_eq_mul,mul_one,card_univ,weight]
  simp only [sum_boole]

def fiber (l : I → V) (v : V) := univ.filter (fun i => l i=v)
def ones (l : I → V) (a : I → F) (v : V) := ((fiber l v).filter (fun i => a i≠0)).card

theorem ones_le (l : I → V) (a : I → F) (v : V) : ones l a v≤(fiber l v).card :=
  card_le_card (filter_subset _ _)

theorem realize (l : I → V) (w : V → ℕ) (h : ∀ v, w v≤(fiber l v).card) :
    ∃ a : I → F, ∀ v, ones l a v=w v := by
  classical
  choose s sub size using (fun v => Finset.exists_subset_card_eq (h v))
  let a (i:I) : F := if i ∈ s (l i) then 1 else 0
  refine ⟨a,fun v => ?_⟩
  have eq : (fiber l v).filter (fun i => a i≠0)=s v := by
    ext i
    simp only [mem_filter, fiber, mem_univ, true_and]
    constructor
    · rintro ⟨same,nz⟩
      by_contra no
      exact nz (by simp [a,same,no])
    · intro hi
      have same : l i=v := (mem_filter.mp (sub v hi)).2
      exact ⟨same,by simp [a,same,hi]⟩
  rw [ones,eq,size]

theorem signed_fiber (l : I → V) (a : I → F) (v : V) :
    (∑ i ∈ fiber l v, sign (a i))=((fiber l v).card:ℤ)-2*ones l a v := by
  classical
  have e (i:I) : sign (a i)=1-2*(if a i≠0 then 1 else 0) := by
    by_cases z : a i=0 <;> simp [sign,z]
  simp only [e,sum_sub_distrib,←mul_sum,sum_const,nsmul_eq_mul,mul_one,ones]
  simp only [sum_boole]

theorem translate_weight (l : I → V) (vsign : X → V → F) (x : X) (a : I → F) :
    (Fintype.card I:ℤ)-2*weight (fun i => a i+vsign x (l i)) =
      ∑ v, (((fiber l v).card:ℤ)-2*ones l a v)*sign (vsign x v) := by
  classical
  rw [←signed_weight]
  have regroup := sum_fiberwise_of_maps_to (s:=univ) (t:=univ) (g:=l)
    (fun _ _ => mem_univ _) (fun i => sign (a i+vsign x (l i)))
  rw [←regroup]
  apply sum_congr rfl
  intro v _
  rw [←signed_fiber,Finset.sum_mul]
  apply sum_congr rfl
  intro i hi
  simp only [sign_add,(mem_filter.mp hi).2]

theorem equal_output_iff {n} (a b : Board n) :
    (toggleMatrix n).mulVec b=(toggleMatrix n).mulVec a ↔
    ∃ c : (toggleMatrix n).toLin'.ker, b=a+c.val := by
  constructor
  · intro eq
    let c : (toggleMatrix n).toLin'.ker := ⟨b-a,by
      change (toggleMatrix n).toLin' (b-a)=0
      rw [map_sub,Matrix.toLin'_apply,Matrix.toLin'_apply,eq,sub_self]⟩
    exact ⟨c,by dsimp [c];abel⟩
  · rintro ⟨c,rfl⟩
    have z : (toggleMatrix n).mulVec c.val=0 := c.property
    rw [Matrix.mulVec_add,z,add_zero]

/-- A finite sign table is sufficient to prove matching bounds on the actual
matrix radius. Its entries encode the cells pressed by each null pattern. -/
theorem radius_of_table {n r : ℕ} (l : Cell n → V) (entry : X → V → F)
    (enum : ∀ c : Board n, (toggleMatrix n).mulVec c=0 ↔ ∃ x, c=fun i => entry x (l i))
    (up : ∀ w : V → ℕ, (∀ v, w v≤(fiber l v).card) → ∃ x,
      (n:ℤ)^2-2*r ≤ ∑ v, (((fiber l v).card:ℤ)-2*w v)*sign (entry x v))
    (lo : ∃ w : V → ℕ, (∀ v, w v≤(fiber l v).card) ∧ ∀ x,
      ∑ v, (((fiber l v).card:ℤ)-2*w v)*sign (entry x v) ≤ (n:ℤ)^2-2*r) :
    worst n=r := by
  have card : (Fintype.card (Cell n):ℤ)=(n:ℤ)^2 := by simp [Cell,pow_two]
  apply worst_eq
  · intro a
    obtain ⟨x,h⟩:=up (ones l a) (ones_le l a)
    let c : (toggleMatrix n).toLin'.ker:=⟨_,(enum _).mpr ⟨x,rfl⟩⟩
    refine ⟨a+c.val,(equal_output_iff _ _).mpr ⟨c,rfl⟩,?_⟩
    rw [←translate_weight l entry x a,card] at h
    change weight (fun i => a i+entry x (l i))≤r
    omega
  · obtain ⟨w,hw,bound⟩:=lo
    obtain ⟨a,real⟩:=realize l w hw
    refine ⟨a,?_⟩
    intro b eq
    obtain ⟨c,bc⟩:=(equal_output_iff _ _).mp eq
    obtain ⟨x,hx⟩:=(enum _).mp c.property
    have h:=bound x
    simp only [←real,←translate_weight l entry x a,card] at h
    rw [bc,hx]
    change r≤weight (fun i => a i+entry x (l i))
    omega

#print axioms radius_of_table
end LightsCover