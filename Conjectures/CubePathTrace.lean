import Conjectures.CubePathSpecial

namespace Conjectures.CubePath
inductive Trace where
  | leaf
  | analytic
  | split (left right : Trace)
  deriving Inhabited

def inspect (c : Configuration) (i : Axis) (b : Box) : Trace → Bool
  | .leaf => succeeds c b
  | .analytic => decide (c=tight ∧ b.z.hi≤1/2 ∧ b.y.hi≤b.z.lo/2)
  | .split l r => inspect c i.next (splitBox b i).1 l && inspect c i.next (splitBox b i).2 r

lemma inspect_sound (c : Configuration) (tree : Trace) (i : Axis) (b : Box)
    (h : inspect c i b tree=true) : GoodBox c b := by
  induction tree generalizing i b with
  | leaf => exact succeeds_sound h
  | analytic =>
    obtain ⟨rfl,h₁,h₂⟩ : c=tight ∧ b.z.hi≤1/2 ∧ b.y.hi≤b.z.lo/2 := of_decide_eq_true h
    exact tight_region b h₁ h₂
  | split l r il ir =>
    have both : inspect c i.next (splitBox b i).1 l=true ∧ inspect c i.next (splitBox b i).2 r=true := by
      simpa only [inspect,Bool.and_eq_true] using h
    intro s t u S T U k K hb eq
    rcases subboxes hb i with l|r
    · exact il _ _ both.1 _ _ _ _ _ _ k K l eq
    · exact ir _ _ both.2 _ _ _ _ _ _ k K r eq

end Conjectures.CubePath
