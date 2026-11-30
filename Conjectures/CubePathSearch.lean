import Conjectures.CubePathBound

namespace Conjectures.CubePath

structure Configuration where
  left : Rows
  right : Rows
  change : Triple Aff
  deriving DecidableEq, Repr, Inhabited

def threshold : ℚ := 2221/200
def succeeds (c : Configuration) (b : Box) : Bool :=
  !(feasible b) || !(feasible (imageI c.change b)) ||
    decide (threshold ≤ halfLower c.left b+halfLower c.right (imageI c.change b))

inductive Axis where | x | y | z deriving DecidableEq,Repr
def Axis.next : Axis → Axis | .x => .y | .y => .z | .z => .x
def Interval.left (p : Interval) : Interval := ⟨p.lo,(p.lo+p.hi)/2⟩
def Interval.right (p : Interval) : Interval := ⟨(p.lo+p.hi)/2,p.hi⟩
def splitBox (b : Box) : Axis → Box × Box
  | .x => (⟨b.x.left,b.y,b.z⟩,⟨b.x.right,b.y,b.z⟩)
  | .y => (⟨b.x,b.y.left,b.z⟩,⟨b.x,b.y.right,b.z⟩)
  | .z => (⟨b.x,b.y,b.z.left⟩,⟨b.x,b.y,b.z.right⟩)

lemma subintervals {b : Interval} {x : ℝ} (h : b.Holds x) : b.left.Holds x ∨ b.right.Holds x := by
  rcases le_total x (((b.lo+b.hi)/2:ℚ):ℝ) with hl|hr
  · exact Or.inl ⟨h.1,hl⟩
  · exact Or.inr ⟨hr,h.2⟩

lemma subboxes {b : Box} {v : Triple ℝ} (h : BoxHolds b v) (i : Axis) :
    BoxHolds (splitBox b i).1 v ∨ BoxHolds (splitBox b i).2 v := by
  obtain ⟨hx,hy,hz⟩ := h
  cases i with
  | x => rcases subintervals hx with l|r; exact Or.inl ⟨l,hy,hz⟩; exact Or.inr ⟨r,hy,hz⟩
  | y => rcases subintervals hy with l|r; exact Or.inl ⟨hx,l,hz⟩; exact Or.inr ⟨hx,r,hz⟩
  | z => rcases subintervals hz with l|r; exact Or.inl ⟨hx,hy,l⟩; exact Or.inr ⟨hx,hy,r⟩

def checkBox (conf : Configuration) : ℕ → Axis → Box → Bool
  | 0,_,b => succeeds conf b
  | n+1,i,b => if succeeds conf b then true else
    checkBox conf n i.next (splitBox b i).1 && checkBox conf n i.next (splitBox b i).2

def GoodBox (c : Configuration) (b : Box) : Prop :=
  ∀ s t u S T U : ℝ, Small s t u → Small S T U → BoxHolds b (coords s t u) →
    imageR c.change (coords s t u) = coords S T U →
    (threshold:ℝ) ≤ halfCost c.left s t u + halfCost c.right S T U

lemma succeeds_sound {c : Configuration} {b : Box} (h : succeeds c b = true) : GoodBox c b := by
  intro s t u S T U k K hb eq
  have hi := holds_image hb c.change
  rw [eq] at hi
  have l := feasible_of hb k
  have r := feasible_of hi K
  have hl : threshold ≤ halfLower c.left b + halfLower c.right (imageI c.change b) := by
    simpa [succeeds,l,r] using h
  have lower : (threshold:ℝ)≤ (halfLower c.left b:ℝ)+(halfLower c.right (imageI c.change b):ℝ) := by
    exact_mod_cast hl
  exact lower.trans (add_le_add (halfLower_le hb k _) (halfLower_le hi K _))

lemma checkBox_sound {c : Configuration} (n : ℕ) (i : Axis) (b : Box)
    (h : checkBox c n i b = true) : GoodBox c b := by
  induction n generalizing i b with
  | zero => exact succeeds_sound h
  | succ n ih =>
    by_cases v : succeeds c b = true
    · exact succeeds_sound v
    have both : checkBox c n i.next (splitBox b i).1 = true ∧
        checkBox c n i.next (splitBox b i).2 = true := by simpa [checkBox,v] using h
    intro s t u S T U k K hb eq
    rcases subboxes hb i with l|r
    · exact ih _ _ both.1 _ _ _ _ _ _ k K l eq
    · exact ih _ _ both.2 _ _ _ _ _ _ k K r eq

def initial : Box := ⟨⟨0,32⟩,⟨0,32⟩,⟨0,32⟩⟩
def Certified (c : Configuration) : Prop := GoodBox c initial

end Conjectures.CubePath
