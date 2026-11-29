module

public import Conjectures.XXOXXGraph

/-! # A distance candidate for the three tile orbits

The first two layers along either generator are exceptional. Beyond
them, translating along that generator increases the distance by its
cost. A five-bit digit records the value at a finite representative.
The metric proof checks these digits against every edge and supplies
a descending edge from every positive value.
-/

@[expose] public section
namespace Conjectures.XXOXX

abbrev Base := Fin 3

def baseKind : Base → Kind := ![3,5,1]

def Face.index : Face → ℕ
  | .east => 0
  | .rise2 => 1
  | .rise3 => 2
  | .rise4 => 3
  | .northEast => 4
  | .north => 5
  | .west => 6
  | .fall4 => 7
  | .fall3 => 8
  | .fall2 => 9
  | .southWest => 10
  | .south => 11

def central : Base → Kind → ℕ := ![
  ![2,2,2,0,1,1],
  ![1,1,1,1,1,0],
  ![2,0,1,2,1,1]]

/-- Nine five-bit digits, ordered by the two capped coordinates. -/
def digits : Base → Array ℕ := ![
  #[
    12340856759459,12339782984866,12339782984867,12338709210273,12339782984866,13473688955074,
    15816561203330,15816561203330,16951540948131,16951540948131,15816561203330,16951540948131,
    16951540948131,16951540948131,16951540948131,18086520692932,16951540948131,16952614722724,
    16952614722724,18086520692932,18086520692932,18086520692932,18086520692932,18087594467525,
    10141731755105,11276711499906,11277785274499,11276711499906,11276711499906,10142805529698,
    7908280601665,9043260346466,9043260346466,9043260346466,9043260346466,7908280601665,
    12338743847106,12338709211330,12338709210273,12338709210273,13473688955074,12338709210273,
    19221500437733,19221500437733,19221500437733,18086520692932,19221500437733,19221500437733,
    19221500437733,18086520692932,18086520692932,18086520692932,18086520692932,18086520692932,
    18086520692932,18086520692932,16951540948131,16951540948131,18086520692932,16951540948131,
    13546670989508,13546670989508,12411691244707,11276711499906,12411691244707,12411691244707,
    11313219836068,10179313865860,10213674652836,9043260346466,10178240091267,10178240091267],
  #[
    12339782984866,12338709210273,12338709210274,12338709210273,12338709243042,13473688955074,
    15816561203330,16951540948131,16951540949188,16951540948131,16951540948131,16951540948131,
    16951540948131,16951540948131,18086520692932,18086520692932,16951540948131,18086520692932,
    18086520692932,18086520692932,18086520692932,19221500437733,18086520692932,18087594467525,
    11276711499906,12411691244707,12411691244707,12411691244707,12411691244707,11276711499906,
    9043260346466,10178240091267,10178240091267,10178240091267,10178240091267,9043260346466,
    13473688955074,13473688955074,13473688955074,13473688955074,14608668699875,13473688955074,
    19221500437733,19221500437733,18087594467525,18087594467525,19222574212326,18087594467525,
    18086520692932,18086520692932,18086520692932,16952614722724,18087594467525,18086520692932,
    18086520692932,16951540948131,16951540948131,16951540948131,16952614722724,16951540948131,
    12411691244707,12411691244707,11276711499906,10142805529698,11277785274499,11276711499906,
    10178240091267,9044334121059,9078694908035,7908280601665,9043260346466,9043260346466],
  #[
    12339782984867,12338709210273,12338709210273,12338709211330,12338709210274,13473688955074,
    16951540948131,16951540949188,16951540949188,18086520692932,16951540949188,16951540948131,
    16951540948131,18086520692932,18086520693989,18086520692932,18086520692932,18086520692932,
    18086520692932,18086520692932,19221500437733,19221500437733,18086520692932,19221500437733,
    11277785274499,12411691244707,13546670989508,13546670989508,12411691244707,12411691244707,
    9043260346466,10179313865860,10179313865860,10179313865860,10178240091267,9044334121059,
    12338709210273,12338709210273,12339782984866,12339782984866,13473688955074,12338709210273,
    19221500437733,18086520692932,18086520692932,18086520692932,18087594467525,18086520692932,
    18086520692932,18086520692932,16951540948131,16951540948131,18086520692932,16951540948131,
    16951540948131,16951540949188,16951540948131,15816561203330,16951540948131,16951540948131,
    12411691244707,12411691244707,12411691244707,11276711499906,11276711499906,12411691244707,
    10213674652836,10179313865860,10213674652836,9043260346466,9078694908035,10178240091267]]

def seed (o : Base) (t : Kind) (f : Face) (i j : ℕ) : ℕ :=
  ((digits o).getD (6*f.index+t.val) 0 >>> (5*(3*i+j))) % 32

def potential (o : Base) (t : Kind) : Coord → ℕ
  | .center => central o t
  | .face f i j => seed o t f (min i 2) (min j 2) +
      (i-2)*f.first.cost + (j-2)*f.second.cost

def label (o : Base) (v : Vertex) : ℕ := potential o v.1 (decode v.2)

/-- A ray along which a chart is already in its affine region. -/
def Allows : Coord → Ray → Prop
  | .center,_ => False
  | .face f i j,r => (r=f.first ∧ 2 ≤ i) ∨ (r=f.second ∧ 2 ≤ j)

instance (q : Coord) (r : Ray) : Decidable (Allows q r) := by
  cases q <;> unfold Allows <;> infer_instance

def push (q : Coord) (r : Ray) (n : ℕ) : Coord :=
  match q with
  | .center => .center
  | .face f i j => if r=f.first then .face f (i+n) j else
      if r=f.second then .face f i (j+n) else q

theorem distinct_rays (f : Face) : f.first ≠ f.second := by cases f <;> decide

theorem push_zero (q : Coord) (r : Ray) : push q r 0=q := by
  cases q <;> simp [push]

theorem allows_push {q : Coord} {r : Ray} (h : Allows q r) (s : Ray) (n : ℕ) :
    Allows (push q s n) r := by
  cases q with
  | center => exact False.elim h
  | face f i j =>
    simp only [push]
    split_ifs <;> simp only [Allows] at * <;> rcases h with ⟨hr,hm⟩|⟨hr,hm⟩ <;> first | exact Or.inl ⟨hr,by omega⟩ | exact Or.inr ⟨hr,by omega⟩

theorem point_push (q : Coord) (r : Ray) (n : ℕ) (h : n=0 ∨ Allows q r) :
    point (push q r n)=advance (point q) r n := by
  rcases h with rfl|h
  · simp [push_zero,advance]
  cases q with
  | center => exact False.elim h
  | face f i j =>
    rcases h with ⟨rfl,_⟩|⟨rfl,_⟩
    · simp only [push,ite_true,point,advance,Nat.cast_add]
      apply Prod.ext <;> dsimp <;> ring
    · simp only [push,if_neg (distinct_rays f).symm,ite_true,point,advance,Nat.cast_add]
      apply Prod.ext <;> dsimp <;> ring

theorem potential_push (o : Base) (t : Kind) (q : Coord) (r : Ray) (n : ℕ)
    (h : n=0 ∨ Allows q r) :
    potential o t (push q r n)=potential o t q+n*r.cost := by
  rcases h with rfl|h
  · simp [push_zero]
  cases q with
  | center => exact False.elim h
  | face f i j =>
    rcases h with ⟨rfl,hi⟩|⟨rfl,hj⟩
    · simp only [push,ite_true,potential]
      rw [show min (i+n) 2=min i 2 by omega,show i+n-2=i-2+n by omega,add_mul]
      omega
    · simp only [push,if_neg (distinct_rays f).symm,ite_true,potential]
      rw [show min (j+n) 2=min j 2 by omega,show j+n-2=j-2+n by omega,add_mul]
      omega

end Conjectures.XXOXX
