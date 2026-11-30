import Conjectures.LightsGrid
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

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
