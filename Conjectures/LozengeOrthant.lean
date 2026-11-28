module

public import Conjectures.LozengeLocality

/-! # Integer combinations of coordinate lower bounds

For a fixed finite relative configuration, requiring that all its
triangles lie in the board imposes three lower bounds on the root.
Intersection takes the larger bound in each coordinate. This gives
a finite arithmetic representation of every local deletion weight.
-/

@[expose] public section
namespace Conjectures.Lozenge
abbrev Bound := ℕ × ℕ × ℕ
abbrev Terms := List (Bound × ℤ)

def fits (p : Pos) (a : Bound) :=
  (a.1 : ℤ) ≤ p.1 ∧ (a.2.1 : ℤ) ≤ p.2.1 ∧ (a.2.2 : ℤ) ≤ p.2.2

instance (p : Pos) (a : Bound) : Decidable (fits p a) := by unfold fits; infer_instance

def joinBound (a b : Bound) : Bound := (max a.1 b.1,max a.2.1 b.2.1,max a.2.2 b.2.2)

theorem fits_join (p : Pos) (a b : Bound) : fits p (joinBound a b) ↔ fits p a ∧ fits p b := by
  dsimp [fits,joinBound]
  omega

def needed (v w : Vtx) : Bound :=
  ((max (-v.2.1) (-w.2.1)).toNat,(max (-v.2.2.1) (-w.2.2.1)).toNat,
    (max (-v.2.2.2) (-w.2.2.2)).toNat)

theorem fits_needed {p : Pos} (hp : nonneg p) (v w : Vtx) :
    fits p (needed v w) ↔ nonneg (p+v.2) ∧ nonneg (p+w.2) := by
  dsimp [fits,needed,nonneg] at *
  omega

def value (p : Pos) : Terms → ℤ
  | [] => 0
  | (a,c)::xs => (if fits p a then c else 0)+value p xs

theorem value_append (p : Pos) (xs ys : Terms) :
    value p (xs++ys)=value p xs+value p ys := by
  induction xs with
  | nil => simp [value]
  | cons x xs ih => rcases x with ⟨a,c⟩; simp [value,ih,add_assoc]

def gate (a : Bound) (xs : Terms) : Terms := xs.map fun t => (joinBound a t.1,t.2)
def negative (xs : Terms) : Terms := xs.map fun t => (t.1,-t.2)

theorem value_gate (p : Pos) (a : Bound) (xs : Terms) :
    value p (gate a xs)=if fits p a then value p xs else 0 := by
  induction xs with
  | nil => simp [gate,value]
  | cons x xs ih =>
    rcases x with ⟨b,c⟩
    change (if fits p (joinBound a b) then c else 0)+value p (gate a xs)=_
    rw [ih]
    by_cases ha : fits p a <;> by_cases hb : fits p b <;> simp [value,fits_join,ha,hb]

theorem value_neg (p : Pos) (xs : Terms) : value p (negative xs)= -value p xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨a,c⟩
    change (if fits p a then -c else 0)+value p (negative xs)=_
    by_cases h : fits p a <;> simp [value,ih,h,add_comm]

def before (a b : Bound) := a.1<b.1 ∨ (a.1=b.1 ∧
    (a.2.1<b.2.1 ∨ (a.2.1=b.2.1 ∧ a.2.2<b.2.2)))
instance (a b : Bound) : Decidable (before a b) := by unfold before; infer_instance

def addTerm (a : Bound) (c : ℤ) : Terms → Terms
  | [] => if c=0 then [] else [(a,c)]
  | (b,d)::xs => if a=b then (if c+d=0 then xs else (a,c+d)::xs)
    else if c=0 then (b,d)::xs else if before a b then (a,c)::(b,d)::xs else (b,d)::addTerm a c xs

theorem value_addTerm (p : Pos) (a : Bound) (c : ℤ) (xs : Terms) :
    value p (addTerm a c xs)=(if fits p a then c else 0)+value p xs := by
  induction xs with
  | nil => by_cases h : c=0 <;> simp [addTerm,value,h]
  | cons x xs ih =>
    rcases x with ⟨b,d⟩
    by_cases eq : a=b
    · subst b
      by_cases hz : c+d=0 <;> by_cases ha : fits p a <;> simp [addTerm,value,hz,ha] <;> omega
    · by_cases z : c=0
      · simp [addTerm,eq,z,value]
      · by_cases ord : before a b <;> simp [addTerm,eq,z,ord,value,ih,add_left_comm]

def collect : Terms → Terms
  | [] => []
  | (a,c)::xs => addTerm a c (collect xs)

theorem value_collect (p : Pos) (xs : Terms) : value p (collect xs)=value p xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rcases x with ⟨a,c⟩; simp [collect,value_addTerm,value,ih]

def mask (v : Vtx) (F : List Vtx) (i : Fin 3) (xs : Terms) :=
  if v∈F ∨ step v i∈F then [] else gate (needed v (step v i)) xs

theorem value_mask {p : Pos} (hp : nonneg p) (v : Vtx) (F : List Vtx) (i : Fin 3) (xs : Terms) :
    value p (mask v F i xs)=if allowedStep p F v i then value p xs else 0 := by
  by_cases a : v∈F <;> by_cases b : step v i∈F <;>
    simp [mask,a,b,allowedStep,value,value_gate,fits_needed hp]

def combine (base a b c : Terms) := collect (base++negative (a++b++c))

theorem value_combine (p : Pos) (base a b c : Terms) :
    value p (combine base a b c)=value p base-(value p a+value p b+value p c) := by
  simp [combine,value_collect,value_append,value_neg,sub_eq_add_neg,add_assoc]

def compileNext (prev : List Vtx → Terms) : List Vtx → Terms
  | [] => []
  | v::F => combine (compileNext prev F)
      (mask v F 0 (prev (step v 0::v::F))) (mask v F 1 (prev (step v 1::v::F)))
      (mask v F 2 (prev (step v 2::v::F)))

def compile : ℕ → List Vtx → Terms
  | 0 => fun _ => [((0,0,0),1)]
  | k+1 => compileNext (compile k)

theorem compile_cons (k : ℕ) (v : Vtx) (F : List Vtx) :
    compile (k+1) (v::F)=combine (compile (k+1) F)
      (mask v F 0 (compile k (step v 0::v::F))) (mask v F 1 (compile k (step v 1::v::F)))
      (mask v F 2 (compile k (step v 2::v::F))) := rfl

theorem value_compile {p : Pos} (hp : nonneg p) (k : ℕ) (F : List Vtx) :
    value p (compile k F)=localValue p (unitAt 0) k F := by
  induction k generalizing F with
  | zero => simp [compile,localValue,value,unitAt,fits,nonneg] at *; tauto
  | succ k ih =>
    induction F with
    | nil => simp [compile,compileNext,localValue,removeValues,value,unitAt]
    | cons v F tail =>
      rw [compile_cons,value_combine,tail]
      simp only [value_mask hp,ih]
      rfl

def rootTerms (k : ℕ) := collect (compile k (seeds 0)++compile k (seeds 1)++compile k (seeds 2))

theorem root_value {p : Pos} (hp : nonneg p) (k : ℕ) :
    value p (rootTerms k)=localWeight k 0 p := by
  simp [rootTerms,value_collect,value_append,value_compile hp,localWeight,three,add_assoc]

end Conjectures.Lozenge
