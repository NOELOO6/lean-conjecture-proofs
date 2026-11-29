module

public import Conjectures.QueenSpiral

/-! # The two rows of black queens and the two columns of red queens -/

@[expose] public section
namespace Conjectures.QueenSpiral

def goodB (x : ℤ) := x≠-1 ∧ x≠2
def goodR (y : ℤ) := y≠0 ∧ y≠1
def bPoint (x : ℤ) : Point := (x,x%2)
def rCol (y : ℤ) : ℤ := if y%2=0 then -1 else 2
def rPoint (y : ℤ) : Point := (rCol y,y)
def attacks (p q : Point) := p.1=q.1 ∨ p.2=q.2 ∨ p.1-p.2=q.1-q.2 ∨ p.1+p.2=q.1+q.2

theorem attacks_symm {p q : Point} : attacks p q ↔ attacks q p := by unfold attacks;omega
theorem attacks_self (p : Point) : attacks p p := Or.inl rfl

theorem compatible {x y : ℤ} (hx : goodB x) (hy : goodR y) : ¬attacks (bPoint x) (rPoint y) := by
  unfold goodB at hx;unfold goodR at hy
  unfold attacks bPoint rPoint rCol
  split_ifs <;> dsimp <;> omega

theorem black_wrong {r x y : ℤ} (hr : 3≤r) (lx : -r≤x) (ux : x≤r)
    (row : y=0 ∨ y=1) (h : y≠x%2) :
    ∃ z,1-r≤z ∧ z≤r-1 ∧ goodR z ∧ attacks (x,y) (rPoint z) := by
  by_cases right : 2<x
  · use y+2-x
    unfold goodR attacks rPoint rCol
    split_ifs <;> dsimp <;> omega
  by_cases left : x< -2
  · use y+x+1
    unfold goodR attacks rPoint rCol
    split_ifs <;> dsimp <;> omega
  by_cases neg : x≤-1
  · use 2;norm_num [goodR,attacks,rPoint,rCol];omega
  · use -1;norm_num [goodR,attacks,rPoint,rCol];omega

theorem red_wrong {r x y : ℤ} (hr : 3≤r) (ly : -r≤y) (uy : y≤r)
    (hy : goodR y) (col : x=-1 ∨ x=2) (h : x≠rCol y) :
    ∃ z,1-r≤z ∧ z≤r ∧ goodB z ∧ attacks (x,y) (bPoint z) := by
  unfold rCol at h;unfold goodR at hy
  rcases col with h₁|h₂
  · subst x
    by_cases pos : 0<y
    · use y-2;unfold goodB attacks bPoint;dsimp;split_ifs at h <;> omega
    by_cases exc : y= -3
    · use 3;norm_num [goodB,attacks,bPoint];omega
    · use -1-y;unfold goodB attacks bPoint;dsimp;split_ifs at h <;> omega
  · subst x
    by_cases pos : 0<y
    · use 2-y;unfold goodB attacks bPoint;dsimp;split_ifs at h <;> omega
    by_cases zero : y=0
    · use 0;norm_num [goodB,attacks,bPoint];omega
    · use 2+y;unfold goodB attacks bPoint;dsimp;split_ifs at h <;> omega

def Inside (lo hi z : ℤ) := lo≤z ∧ z≤hi
def blackBlocked (bLo bHi rLo rHi : ℤ) (p : Point) :=
  (∃ x, Inside bLo bHi x ∧ goodB x ∧ p=bPoint x) ∨
  (∃ y, Inside rLo rHi y ∧ goodR y ∧ attacks p (rPoint y))
def redBlocked (bLo bHi rLo rHi : ℤ) (p : Point) :=
  (∃ y, Inside rLo rHi y ∧ goodR y ∧ p=rPoint y) ∨
  (∃ x, Inside bLo bHi x ∧ goodB x ∧ attacks p (bPoint x))

theorem black_coverage {r bLo bHi rLo rHi x y target : ℤ}
    (hr : 3≤r) (box : Inside (-r) r x) (rows : Inside rLo rHi y)
    (hist : rLo≤1-r ∧ r-1≤rHi) (cols : Inside bLo bHi x ∨ x=target)
    (earlier : (x,y)≠bPoint target) : blackBlocked bLo bHi rLo rHi (x,y) := by
  by_cases gy : goodR y
  · exact Or.inr ⟨y,rows,gy,Or.inr (Or.inl rfl)⟩
  by_cases gx : goodB x
  · by_cases same : y=x%2
    · left;refine ⟨x,?_,gx,by simp [bPoint,same]⟩
      rcases cols with a|a;exact a
      exfalso;apply earlier;simp [bPoint,←a,same]
    · obtain ⟨z,l,u,g,a⟩:=black_wrong hr box.1 box.2 (by unfold goodR at gy;omega) same
      exact Or.inr ⟨z,⟨by omega,by omega⟩,g,a⟩
  · unfold goodB at gx
    by_cases eq : x= -1
    · right;refine ⟨2,⟨by omega,by omega⟩,by norm_num [goodR,goodB],Or.inl ?_⟩;simpa [rPoint,rCol] using eq
    · right;refine ⟨-1,⟨by omega,by omega⟩,by norm_num [goodR,goodB],Or.inl ?_⟩;norm_num [rPoint,rCol];omega

theorem red_coverage {r bLo bHi rLo rHi x y target : ℤ}
    (hr : 3≤r) (box : Inside (-r) r y) (cols : Inside bLo bHi x)
    (hist : bLo≤1-r ∧ r≤bHi) (rows : Inside rLo rHi y ∨ y=target)
    (earlier : (x,y)≠rPoint target) : redBlocked bLo bHi rLo rHi (x,y) := by
  by_cases gx : goodB x
  · exact Or.inr ⟨x,cols,gx,Or.inl rfl⟩
  by_cases gy : goodR y
  · by_cases same : x=rCol y
    · left;refine ⟨y,?_,gy,by simp [rPoint,same]⟩
      rcases rows with a|a;exact a
      exfalso;apply earlier;simp [rPoint,←a,same]
    · obtain ⟨z,l,u,g,a⟩:=red_wrong hr box.1 box.2 gy (by unfold goodB at gx;omega) same
      exact Or.inr ⟨z,⟨by omega,by omega⟩,g,a⟩
  · unfold goodR at gy
    by_cases eq : y=0
    · right;refine ⟨0,⟨by omega,by omega⟩,by norm_num [goodR,goodB],Or.inr (Or.inl ?_)⟩;simpa [bPoint] using eq
    · right;refine ⟨1,⟨by omega,by omega⟩,by norm_num [goodR,goodB],Or.inr (Or.inl ?_)⟩;norm_num [bPoint];omega

end Conjectures.QueenSpiral
