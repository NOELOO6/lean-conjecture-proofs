import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.CharP.Two
import Mathlib.Data.Nat.Dist
import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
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

/-! Mirror extension of null press patterns between square boards. -/
namespace LightsReflection
open LightsGrid Finset

/-- Fold integer coordinates at the two zero boundary lines of a base tile. -/
def fold (L t : ℕ) := min (t%(2*L)) (2*L-t%(2*L))

theorem fold_le (L t : ℕ) : fold L t≤L := by unfold fold;omega

theorem fold_first {L t : ℕ} (h : t≤L) (pos : 0<L) : fold L t=t := by
  rw [fold,Nat.mod_eq_of_lt (by omega),min_eq_left (by omega)]

theorem fold_wall (L k : ℕ) (pos : 0<L) : fold L (L*k)=0 ∨ fold L (L*k)=L := by
  rcases Nat.even_or_odd k with ⟨s,hs⟩ | ⟨s,hs⟩
  · left;rw [show L*k=s*(2*L) by rw [hs];ring];simp [fold]
  · right
    rw [show L*k=L+s*(2*L) by rw [hs];ring]
    simp [fold,Nat.mod_eq_of_lt (show L<2*L by omega)] <;> omega

/-- At an interior point, the two images are the two neighboring indices.
At a wall they coincide, and the two contributions cancel in characteristic two. -/
theorem fold_neighbors (L t : ℕ) (pos : 0<L) :
    ((fold L (t+1)=0 ∨ fold L (t+1)=L) ∧ fold L t=fold L (t+2)) ∨
    (0<fold L (t+1) ∧ fold L (t+1)<L ∧
      ((fold L t=fold L (t+1)-1 ∧ fold L (t+2)=fold L (t+1)+1) ∨
       (fold L t=fold L (t+1)+1 ∧ fold L (t+2)=fold L (t+1)-1))) := by
  let r:=t%(2*L)
  have bound : r<2*L := Nat.mod_lt _ (by omega)
  have red (z:ℕ) : (t+z)%(2*L)=(r+z)%(2*L) := Nat.mod_add_mod _ _ _ |>.symm
  simp only [fold,red]
  change (_ ∧ min r (2*L-r)=_) ∨ _
  by_cases h : r+2<2*L
  · rw [Nat.mod_eq_of_lt h,Nat.mod_eq_of_lt (show r+1<2*L by omega)]
    omega
  · by_cases e : r+1=2*L
    · rw [e,show r+2=2*L+1 by omega,Nat.mod_self,Nat.add_mod_left,
        Nat.mod_eq_of_lt (show 1<2*L by omega)]
      omega
    · rw [show r+2=2*L by omega,Nat.mod_self,Nat.mod_eq_of_lt (show r+1<2*L by omega)]
      omega

def pad {n : ℕ} (a : Row n) (k : ℕ) : F :=
  if h : 0<k ∧ k≤n then a ⟨k-1,by omega⟩ else 0

@[simp] theorem pad_in {n} (a : Row n) (i : Fin n) : pad a (i.val+1)=a i := by
  simp [pad,i.isLt]

theorem pad_sample {n} (a : Row n) (k : ℕ) : pad a k=sample a k := by
  by_cases h : 0<k ∧ k≤n
  · let i : Fin n := ⟨k-1,by omega⟩
    have hi : i.val+1=k := by dsimp [i];omega
    rw [←hi,pad_in,sample_in]
  · rw [pad, dif_neg h,sample]
    symm
    apply sum_eq_zero
    intro i _
    simp [show i.val+1≠k by have:=i.isLt;omega]

def val {n : ℕ} (a : Board n) (x y : ℕ) := pad (fun i => pad (fun j => a (i,j)) y) x

@[simp] theorem val_in {n : ℕ} (a : Board n) (i j : Fin n) :
    val a (i.val+1) (j.val+1)=a (i,j) := by simp [val]

theorem val_wall_x {n x : ℕ} (a : Board n) (h : x=0 ∨ x=n+1) (y : ℕ) :
    val a x y=0 := by rcases h with rfl|rfl <;> simp [val,pad]

theorem val_wall_y {n y : ℕ} (a : Board n) (h : y=0 ∨ y=n+1) (x : ℕ) :
    val a x y=0 := by rcases h with rfl|rfl <;> simp [val,pad]

def star (u : ℕ → ℕ → F) (x y : ℕ) :=
  u (x+1) (y+1)+u x (y+1)+u (x+2) (y+1)+u (x+1) y+u (x+1) (y+2)

theorem toggle_star {n} (a : Board n) (i j : Fin n) :
    (toggleMatrix n).mulVec a (i,j)=star (val a) i.val j.val := by
  rw [toggle_eq]
  simp only [star,val,pad_in,show row a (j.val+1)=(fun x => a (x,j)) from funext (fun x => sample_in _ j)]
  simp only [path,LinearMap.coe_mk,AddHom.coe_mk,row,←pad_sample]
  abel

def reflect {m} (n : ℕ) (a : Board m) : Board n :=
  fun ij => val a (fold (m+1) (ij.1.val+1)) (fold (m+1) (ij.2.val+1))

theorem val_reflect {m n k : ℕ} (size : n+1=(m+1)*k) (a : Board m) {x y : ℕ}
    (hx : x≤n+1) (hy : y≤n+1) :
    val (reflect n a) x y=val a (fold (m+1) x) (fold (m+1) y) := by
  have boundary (u : ℕ) (p : u=0 ∨ u=n+1) : fold (m+1) u=0 ∨ fold (m+1) u=m+1 := by
    rcases p with rfl|rfl
    · simp [fold]
    · rw [size];exact fold_wall _ _ (by omega)
  by_cases bx : x=0 ∨ x=n+1
  · rw [val_wall_x _ bx,val_wall_x _ (boundary _ bx)]
  by_cases byy : y=0 ∨ y=n+1
  · rw [val_wall_y _ byy,val_wall_y _ (boundary _ byy)]
  let i : Fin n:=⟨x-1,by omega⟩
  let j : Fin n:=⟨y-1,by omega⟩
  rw [←show i.val+1=x by dsimp [i];omega,←show j.val+1=y by dsimp [j];omega,val_in];rfl

theorem reflected_silent {m n k : ℕ} (size : n+1=(m+1)*k) (a : Board m)
    (silent : (toggleMatrix m).mulVec a=0) : (toggleMatrix n).mulVec (reflect n a)=0 := by
  funext ij
  obtain ⟨i,j⟩:=ij
  rw [toggle_star,star]
  have bigI:=i.isLt
  have bigJ:=j.isLt
  simp (disch := omega) only [val_reflect size]
  change _=(0:F)
  rcases fold_neighbors (m+1) i.val (by omega) with ⟨wall,h⟩ | ⟨xp,xs,ex⟩
  · simp only [val_wall_x _ wall,h,zero_add,add_zero,two_zero]
  rcases fold_neighbors (m+1) j.val (by omega) with ⟨wall,h⟩ | ⟨yp,ys,ey⟩
  · simp only [val_wall_y _ wall,h,zero_add,add_zero,two_zero]
  let a1:Fin m:=⟨fold (m+1) (i.val+1)-1,by omega⟩
  let b1:Fin m:=⟨fold (m+1) (j.val+1)-1,by omega⟩
  have z:=congrFun silent (a1,b1)
  rw [toggle_star,star] at z
  change _=(0:F) at z
  have e1 : a1.val+1=fold (m+1) (i.val+1) := by dsimp [a1];omega
  have e2 : b1.val+1=fold (m+1) (j.val+1) := by dsimp [b1];omega
  have f1 : a1.val+2=fold (m+1) (i.val+1)+1 := by omega
  have f2 : b1.val+2=fold (m+1) (j.val+1)+1 := by omega
  rw [e1,e2,f1,f2] at z
  change _+val a (fold (m+1) (i.val+1)-1) _+_+val a _ (fold (m+1) (j.val+1)-1)+_=0 at z
  rcases ex with ⟨x1,x2⟩|⟨x1,x2⟩ <;> rcases ey with ⟨y1,y2⟩|⟨y1,y2⟩ <;>
    rw [x1,x2,y1,y2] <;> simpa only [add_comm,add_left_comm,add_assoc] using z

theorem reflect_injective {m n : ℕ} (h : m ≤ n) : Function.Injective (reflect (m:=m) n) := by
  intro a b eq
  funext uv
  obtain ⟨u,v⟩:=uv
  let i:Fin n:=⟨u.val,lt_of_lt_of_le u.isLt h⟩
  let j:Fin n:=⟨v.val,lt_of_lt_of_le v.isLt h⟩
  have e:=congrFun eq (i,j)
  change val a (fold (m+1) (u.val+1)) (fold (m+1) (v.val+1)) =
    val b (fold (m+1) (u.val+1)) (fold (m+1) (v.val+1)) at e
  simpa only [fold_first (Nat.succ_le_succ (Nat.le_of_lt u.isLt)) (by omega),
    fold_first (Nat.succ_le_succ (Nat.le_of_lt v.isLt)) (by omega),val_in] using e

abbrev Null (n : ℕ) := (toggleMatrix n).toLin'.ker

def reflectNull {m n k : ℕ} (size : n+1=(m+1)*k) (a : Null m) : Null n :=
  ⟨reflect n a.val,reflected_silent size a.val a.property⟩

theorem reflect_bijective {m n k : ℕ} (size : n+1=(m+1)*k)
    (dims : Module.finrank F (Null m)=Module.finrank F (Null n)) :
    Function.Bijective (reflectNull size) := by
  classical
  letI := Fintype.ofFinite (Null m)
  letI := Fintype.ofFinite (Null n)
  apply (Fintype.bijective_iff_injective_and_card _).mpr
  constructor
  · have hk : 1 ≤ k := by
      by_contra! hz
      have eq : k=0 := by omega
      rw [eq,Nat.mul_zero] at size
      omega
    have h := Nat.mul_le_mul_left (m+1) hk
    have bound : m+1 ≤ (m+1)*k := by simpa using h
    have small : m ≤ n := by omega
    intro a b eq
    exact Subtype.ext (reflect_injective small (congrArg Subtype.val eq))
  · rw [← Nat.card_eq_fintype_card,← Nat.card_eq_fintype_card,Module.natCard_eq_pow_finrank (K:=F) (V:=Null m),
      Module.natCard_eq_pow_finrank (K:=F) (V:=Null n),dims]

theorem fold_tile {L r : ℕ} (q : ℕ) (h : r ≤ L) (pos : 0 < L) :
    (Even q ∧ fold L (L*q+r)=r) ∨ (Odd q ∧ fold L (L*q+r)=L-r) := by
  rcases Nat.even_or_odd q with ⟨t,e⟩|⟨t,e⟩
  · left
    refine ⟨⟨t,e⟩,?_⟩
    rw [show L*q+r=r+t*(2*L) by rw [e];ring]
    simpa [fold] using fold_first h pos
  · right
    refine ⟨⟨t,e⟩,?_⟩
    rw [show L*q+r=L+r+t*(2*L) by rw [e];ring]
    by_cases last : r=L
    · subst r
      simp [fold,←two_mul]
    · simp [fold,Nat.mod_eq_of_lt (show L+r < 2*L by omega)] <;> omega

#print axioms reflect_bijective
#print axioms fold_tile
end LightsReflection

/-! Every interior base coordinate occurs once per reflected tile. -/
namespace LightsReflection
open LightsGrid Finset

theorem folded_sum {m n k : ℕ} (size : n+1=(m+1)*k) (g : ℕ → ℕ)
    (zero : g 0=0) (last : g (m+1)=0) :
    (∑ i : Fin n, g (fold (m+1) (i.val+1)))=k*∑ i : Fin m, g (i.val+1) := by
  let L:=m+1
  have pos : 0<L := by dsimp [L];omega
  have reflect_sum : (∑ r ∈ range L,g (L-r))=∑ r ∈ range L,g r := by
    have s:=sum_range_reflect g (L+1)
    simp only [Nat.add_sub_cancel] at s
    rw [sum_range_succ,sum_range_succ (f:=g)] at s
    simpa [zero,last,L] using s
  have tile (q : ℕ) : (∑ r ∈ range L,g (fold L (L*q+r)))=∑ r ∈ range L,g r := by
    rcases Nat.even_or_odd q with e|o
    · apply sum_congr rfl
      intro r hr
      rcases fold_tile q (Nat.le_of_lt (mem_range.mp hr)) pos with ⟨_,f⟩|⟨no,_⟩
      · rw [f]
      · obtain ⟨x,ex⟩:=e;obtain ⟨y,ey⟩:=no;omega
    · rw [←reflect_sum]
      apply sum_congr rfl
      intro r hr
      rcases fold_tile q (Nat.le_of_lt (mem_range.mp hr)) pos with ⟨no,_⟩|⟨_,f⟩
      · obtain ⟨x,ex⟩:=no;obtain ⟨y,ey⟩:=o;omega
      · rw [f]
  have tiles (q : ℕ) : (∑ r ∈ range (L*q),g (fold L r))=q*∑ r ∈ range L,g r := by
    induction q with
    | zero => simp
    | succ q ih => rw [Nat.mul_succ,sum_range_add,ih,tile,Nat.succ_mul]
  have small : (∑ r ∈ range L,g r)=∑ i : Fin m,g (i.val+1) := by
    rw [Fin.sum_univ_eq_sum_range (fun i => g (i+1))]
    simp [L,sum_range_succ',zero]
  rw [←small,←tiles,←size,Fin.sum_univ_eq_sum_range (fun i => g (fold (m+1) (i+1)))]
  simp [sum_range_succ',fold,zero,L]

theorem folded_board_sum {m n k : ℕ} (size : n+1=(m+1)*k) (g : ℕ → ℕ → ℕ)
    (wx : ∀ x y, (x=0 ∨ x=m+1) → g x y=0)
    (wy : ∀ x y, (y=0 ∨ y=m+1) → g x y=0) :
    (∑ ij : Cell n,g (fold (m+1) (ij.1.val+1)) (fold (m+1) (ij.2.val+1))) =
      k^2*∑ ij : Cell m,g (ij.1.val+1) (ij.2.val+1) := by
  rw [Fintype.sum_prod_type,Fintype.sum_prod_type]
  simp only [folded_sum size (g _) (wy _ _ (Or.inl rfl)) (wy _ _ (Or.inr rfl))]
  rw [←mul_sum]
  have h:=folded_sum size (fun x => ∑ j : Fin m,g x (j.val+1))
    (by simp [wx 0 _ (Or.inl rfl)]) (by simp [wx (m+1) _ (Or.inr rfl)])
  rw [h,pow_two,mul_assoc]

#print axioms folded_board_sum
end LightsReflection