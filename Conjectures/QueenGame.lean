module

public import Conjectures.QueenShellMoves

/-! # The greedy game, occupied cells, and coordinate descriptions of its positions -/

@[expose] public section
namespace Conjectures.QueenSpiral
open Finset
open Classical
noncomputable section

structure State where
  black : Finset ℕ
  red : Finset ℕ

def legal (occupied enemy : Finset ℕ) (c : ℕ) :=
  c∉occupied ∧ ∀ e∈enemy,¬attacks (spiral c) (spiral e)
def nextCell (occupied enemy : Finset ℕ) : ℕ :=
  if h : ∃ c,legal occupied enemy c then Nat.find h else 0
def blackMove (s : State) := nextCell (s.black ∪ s.red) s.red
def afterBlack (s : State) : State := ⟨insert (blackMove s) s.black,s.red⟩
def redMove (s : State) := nextCell (s.black ∪ s.red) s.black
def afterRed (s : State) : State := ⟨s.black,insert (redMove s) s.red⟩
def state : ℕ → State
  | 0 => ⟨∅,∅⟩
  | n+1 => afterRed (afterBlack (state n))
def redTerm (n : ℕ) := redMove (afterBlack (state n))
def blackTerm (n : ℕ) := blackMove (state n)

theorem next_eq {occupied enemy : Finset ℕ} {c : ℕ} (hc : legal occupied enemy c)
    (small : ∀ i<c,¬legal occupied enemy i) : nextCell occupied enemy=c := by
  have h : ∃ i, legal occupied enemy i := ⟨c,hc⟩
  rw [nextCell,dif_pos h]
  exact le_antisymm (Nat.find_min' h hc) (by by_contra! b;exact small _ b (Nat.find_spec h))

def contains (f : Finset ℕ) (p : Point) := ∃ i∈f,spiral i=p
def spans (f : Finset ℕ) (shape : ℤ → Point) (ok : ℤ → Prop) (l u : ℤ) :=
  ∀ p, contains f p ↔ ∃ z,Inside l u z ∧ ok z ∧ p=shape z

structure Board (s : State) (bl bh rl rh : ℤ) : Prop where
  black : spans s.black bPoint goodB bl bh
  red : spans s.red rPoint goodR rl rh

theorem contains_iff (f : Finset ℕ) (i : ℕ) : contains f (spiral i) ↔ i∈f := by
  constructor
  · rintro ⟨j,h,e⟩;rwa [←spiral_injective e]
  · exact fun h => ⟨i,h,rfl⟩

theorem contains_insert (f : Finset ℕ) (p : Point) (i : ℕ) :
    contains (insert i f) p ↔ spiral i=p ∨ contains f p := by
  simp [contains]

theorem span_extend {f : Finset ℕ} {shape : ℤ → Point} {ok : ℤ → Prop}
    {l u l' u' z : ℤ} {i : ℕ} (old : spans f shape ok l u) (p : spiral i=shape z)
    (gz : ok z) (inter : ∀ x,Inside l' u' x ↔ x=z ∨ Inside l u x) :
    spans (insert i f) shape ok l' u' := by
  intro q;rw [contains_insert,p,old]
  constructor
  · rintro (e|⟨x,h,g,e⟩)
    · exact ⟨z,(inter _).mpr (Or.inl rfl),gz,e.symm⟩
    · exact ⟨x,(inter _).mpr (Or.inr h),g,e⟩
  · rintro ⟨x,h,g,e⟩
    rcases (inter x).mp h with rfl|a
    · exact Or.inl e.symm
    · exact Or.inr ⟨x,a,g,e⟩

theorem black_legal {s : State} {bl bh rl rh x : ℤ} {i : ℕ} (h : Board s bl bh rl rh)
    (eq : spiral i=bPoint x) (gx : goodB x) (out : ¬Inside bl bh x) :
    legal (s.black ∪ s.red) s.red i := by
  have safe (j : ℕ) (hj : j∈s.red) : ¬attacks (spiral i) (spiral j) := by
    obtain ⟨y,_,gy,e⟩:=(h.red _).mp ((contains_iff _ _).mpr hj)
    rw [eq,e];exact compatible gx gy
  refine ⟨?_,safe⟩
  intro hi;rcases mem_union.mp hi with a|a
  · obtain ⟨z,hz,_,e⟩:=(h.black _).mp ((contains_iff _ _).mpr a)
    have same : x=z := congrArg Prod.fst (eq.symm.trans e)
    exact out (same ▸ hz)
  · exact safe _ a (attacks_self _)

theorem red_legal {s : State} {bl bh rl rh y : ℤ} {i : ℕ} (h : Board s bl bh rl rh)
    (eq : spiral i=rPoint y) (gy : goodR y) (out : ¬Inside rl rh y) :
    legal (s.black ∪ s.red) s.black i := by
  have safe (j : ℕ) (hj : j∈s.black) : ¬attacks (spiral i) (spiral j) := by
    obtain ⟨x,_,gx,e⟩:=(h.black _).mp ((contains_iff _ _).mpr hj)
    rw [eq,e,attacks_symm];exact compatible gx gy
  refine ⟨?_,safe⟩
  intro hi;rcases mem_union.mp hi with a|a
  · exact safe _ a (attacks_self _)
  · obtain ⟨z,hz,_,e⟩:=(h.red _).mp ((contains_iff _ _).mpr a)
    have same : y=z := congrArg Prod.snd (eq.symm.trans e)
    exact out (same ▸ hz)

theorem black_illegal {s : State} {bl bh rl rh : ℤ} {i : ℕ} (h : Board s bl bh rl rh)
    (b : blackBlocked bl bh rl rh (spiral i)) : ¬legal (s.black ∪ s.red) s.red i := by
  intro g;rcases b with own|⟨y,inr,gy,a⟩
  · exact g.1 (mem_union_left _ ((contains_iff _ _).mp ((h.black _).mpr own)))
  · obtain ⟨j,hj,e⟩:=(h.red _).mpr ⟨y,inr,gy,rfl⟩
    exact g.2 j hj (e ▸ a)

theorem red_illegal {s : State} {bl bh rl rh : ℤ} {i : ℕ} (h : Board s bl bh rl rh)
    (b : redBlocked bl bh rl rh (spiral i)) : ¬legal (s.black ∪ s.red) s.black i := by
  intro g;rcases b with own|⟨x,inb,gx,a⟩
  · exact g.1 (mem_union_right _ ((contains_iff _ _).mp ((h.red _).mpr own)))
  · obtain ⟨j,hj,e⟩:=(h.black _).mpr ⟨x,inb,gx,rfl⟩
    exact g.2 j hj (e ▸ a)

end
end Conjectures.QueenSpiral
