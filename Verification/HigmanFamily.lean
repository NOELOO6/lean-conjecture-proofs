import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-!
# An elementary class-two family of finite 2-groups

The independent parameters are the central commutators of pairs of
distinguished generators. This is the construction behind Higman's lower
bound for the number of isomorphism classes of groups of order a power of two.
-/

namespace GroupLabels.Higman

abbrev Bits (n : ℕ) := Fin n → ZMod 2
abbrev PairIndex (n : ℕ) := {p : Fin n × Fin n // p.1 < p.2}
abbrev Parameters (d w : ℕ) := PairIndex d → Bits w
abbrev Carrier (d w : ℕ) := Bits d × Bits w

variable {d w : ℕ}

def coeff (c : Parameters d w) (i j : Fin d) : Bits w :=
  if h : i < j then c ⟨(i,j),h⟩ else 0

def twist (c : Parameters d w) (x y : Bits d) : Bits w :=
  fun k => ∑ i, ∑ j, x i * y j * coeff c i j k

private theorem twist_add_left (c : Parameters d w) (x y z : Bits d) :
    twist c (x+y) z = twist c x z + twist c y z := by
  funext k
  simp [twist, add_mul, Finset.sum_add_distrib]

private theorem twist_add_right (c : Parameters d w) (x y z : Bits d) :
    twist c x (y+z) = twist c x y + twist c x z := by
  funext k
  simp [twist, mul_add, add_mul, Finset.sum_add_distrib]

@[simp] private theorem twist_zero_left (c : Parameters d w) (x : Bits d) :
    twist c 0 x = 0 := by funext k; simp [twist]

@[simp] private theorem twist_zero_right (c : Parameters d w) (x : Bits d) :
    twist c x 0 = 0 := by funext k; simp [twist]

private theorem twist_neg_left (c : Parameters d w) (x y : Bits d) :
    twist c (-x) y = -twist c x y := by
  funext k
  simp [twist, neg_mul, Finset.sum_neg_distrib]

def product (c : Parameters d w) (a b : Carrier d w) : Carrier d w :=
  (a.1 + b.1, a.2 + b.2 + twist c a.1 b.1)

def law (c : Parameters d w) : Group (Carrier d w) where
  mul := product c
  one := (0,0)
  inv a := (-a.1, -a.2 + twist c a.1 a.1)
  mul_assoc a b e := by
    apply Prod.ext
    · exact add_assoc .. 
    · change (a.2+b.2+twist c a.1 b.1)+e.2+twist c (a.1+b.1) e.1 =
        a.2+(b.2+e.2+twist c b.1 e.1)+twist c a.1 (b.1+e.1)
      rw [twist_add_left,twist_add_right]
      abel
  one_mul a := by simp [product]
  mul_one a := by simp [product]
  inv_mul_cancel a := by simp [product, twist_neg_left, add_assoc, add_left_comm, add_comm]

def unit (i : Fin d) : Bits d := Pi.single i 1

private theorem twist_units (c : Parameters d w) (i j : Fin d) :
    twist c (unit i) (unit j) = coeff c i j := by
  funext k
  classical
  simp [twist, unit, Pi.single_apply, mul_ite, ite_mul]

def gen (i : Fin d) : Carrier d w := (unit i,0)
def central (v : Bits w) : Carrier d w := (0,v)

private theorem central_mul (c : Parameters d w) (x y : Bits w) :
    product c (central x) (central y) = central (x+y) := by
  simp [product, central]

private theorem swap (c : Parameters d w) (p : PairIndex d) :
    product c (gen p.val.1) (gen p.val.2) =
      product c (product c (gen p.val.2) (gen p.val.1)) (central (c p)) := by
  rcases p with ⟨⟨i,j⟩,h⟩
  simp [product, gen, central, twist_units, coeff, h, h.asymm, add_comm]

/-- The images of the horizontal and central basis elements under an
isomorphism into a fixed group determine every commutator parameter. -/
theorem recover {T : Type*} [Group T] (a b : Parameters d w)
    (f g : Carrier d w → T)
    (hf : ∀ x y, f (product a x y) = f x * f y)
    (hg : ∀ x y, g (product b x y) = g x * g y)
    (ig : Function.Injective g)
    (horizontal : ∀ i, f (gen i) = g (gen i))
    (vertical : ∀ j, f (central (unit j)) = g (central (unit j))) : a = b := by
  have addF (x y : Bits w) : f (central (x+y)) = f (central x) * f (central y) := by
    rw [←central_mul a, hf]
  have addG (x y : Bits w) : g (central (x+y)) = g (central x) * g (central y) := by
    rw [←central_mul b, hg]
  have oneF : f (central 0) = 1 := by
    have hh := addF 0 0
    simpa using (mul_left_cancel (show f (central 0) * f (central 0) = f (central 0) * 1 by simpa using hh.symm))
  have oneG : g (central 0) = 1 := by
    have hh := addG 0 0
    simpa using (mul_left_cancel (show g (central 0) * g (central 0) = g (central 0) * 1 by simpa using hh.symm))
  have same (v : Bits w) : f (central v) = g (central v) := by
    apply Pi.single_induction (fun z : Bits w => f (central z) = g (central z)) v
    · exact oneF.trans oneG.symm
    · intro x y hx hy
      rw [addF,addG,hx,hy]
    · intro i x
      have two : ∀ z : ZMod 2, z = 0 ∨ z = 1 := by decide
      rcases two x with rfl | rfl
      · simpa using oneF.trans oneG.symm
      · exact vertical i
  funext p
  have fa := congrArg f (swap a p)
  have gb := congrArg g (swap b p)
  simp only [hf,horizontal,same] at fa
  simp only [hg] at gb
  exact congrArg Prod.snd (ig (mul_left_cancel (fa.symm.trans gb)))

end GroupLabels.Higman
