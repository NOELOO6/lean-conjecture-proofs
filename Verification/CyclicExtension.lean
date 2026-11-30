import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.GroupTheory.Coset.Card
import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Tactic

/-! Normal forms for building a solvable group by successive cyclic quotients. -/
namespace GroupLabels.CyclicExtension

variable {G H : Type*} [Group G] [Group H]

/-- Any nontrivial finite solvable group has a proper normal subgroup and an
element whose coset generates its quotient. -/
theorem quotient_generator (G : Type*) [Group G] [Finite G] [Nontrivial G] [Group.IsSolvable G] :
    ∃ (H : Subgroup G) (_ : H.Normal) (t : G), t ∉ H ∧
      ∀ x : G ⧸ H, x ∈ Subgroup.zpowers (QuotientGroup.mk' H t) := by
  obtain ⟨H,maximal,le⟩ := (eq_top_or_exists_le_coatom (commutator G)).resolve_left
    (Group.IsSolvable.commutator_lt_top_of_nontrivial G).ne
  letI := Subgroup.Normal.of_commutator_le le
  obtain ⟨t,ht⟩ : ∃ t : G, t ∉ H := by
    by_contra! all
    exact maximal.1 (top_unique (fun x _ => all x))
  refine ⟨H,inferInstance,t,ht,?_⟩
  let q := QuotientGroup.mk' H
  let Z := Subgroup.zpowers (q t)
  let J := Z.comap q
  have leJ : H ≤ J := by
    intro h hh
    change q h ∈ Z
    have eq : q h = 1 := (QuotientGroup.eq_one_iff _).2 hh
    rw [eq]; exact Z.one_mem
  have tJ : t ∈ J := Subgroup.mem_zpowers _
  have eqJ : J = ⊤ := maximal.2 J (lt_of_le_of_ne leJ (fun eq => ht (eq ▸ tJ)))
  intro x
  obtain ⟨g,rfl⟩ := QuotientGroup.mk'_surjective H x
  have hg : g ∈ J := by rw [eqJ]; exact Subgroup.mem_top _
  exact hg

/-- A word is a power of a lift of the quotient generator followed by a
member of the normal subgroup. The extension has only the action and the
wraparound element as free data once the subgroup and quotient are fixed. -/
def wordMul {p : ℕ} (f : H → H) (u : H) (x y : Fin p × H) : Fin p × H :=
  if h : (x.1:ℕ)+(y.1:ℕ)<p then
    (⟨_,h⟩, f^[y.1.val] x.2 * y.2)
  else
    (⟨x.1.val+y.1.val-p,by have := x.1.isLt; have := y.1.isLt; omega⟩,
      u * (f^[y.1.val] x.2 * y.2))

def evalWord {p : ℕ} (ι : H →* G) (t : G) (x : Fin p × H) := t^x.1.val * ι x.2

private theorem move (ι : H →* G) (t : G) (f : H → H)
    (hf : ∀ h, ι h * t = t * ι (f h)) (h : H) (n : ℕ) :
    ι h * t^n = t^n * ι (f^[n] h) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ←mul_assoc, ih, mul_assoc, hf, ←mul_assoc, Function.iterate_succ_apply']

theorem evalWord_mul {p : ℕ} (ι : H →* G) (t : G) (f : H → H) (u : H)
    (hf : ∀ h, ι h * t = t * ι (f h)) (hu : t^p = ι u) (x y : Fin p × H) :
    evalWord ι t (wordMul f u x y) = evalWord ι t x * evalWord ι t y := by
  have prod : evalWord ι t x * evalWord ι t y =
      t^(x.1.val+y.1.val) * ι (f^[y.1.val] x.2 * y.2) := by
    simp only [evalWord,map_mul,pow_add]
    rw [mul_assoc (t^x.1.val), ←mul_assoc (ι x.2),move ι t f hf]
    group
  rw [prod]
  unfold wordMul
  split_ifs with h
  · rfl
  · change t^(x.1.val+y.1.val-p) * ι (u*_) = _
    rw [map_mul,←hu,←mul_assoc,←pow_add,Nat.sub_add_cancel (by omega)]

theorem evalWord_bijective (H : Subgroup G) [H.Normal] [Finite G] (t : G)
    (gen : ∀ x : G ⧸ H, x ∈ Subgroup.zpowers (QuotientGroup.mk' H t)) :
    Function.Bijective (@evalWord G H _ _ (Nat.card (G ⧸ H)) H.subtype t) := by
  classical
  let q := QuotientGroup.mk' H
  let z := q t
  have order : orderOf z = Nat.card (G ⧸ H) := orderOf_eq_card_of_forall_mem_zpowers gen
  have surj : Function.Surjective (@evalWord G H _ _ (Nat.card (G ⧸ H)) H.subtype t) := by
    intro a
    let u := (finEquivZPowers (isOfFinOrder_of_finite z)).symm ⟨q a,gen _⟩
    have eq : z^u.val = q a := by exact pow_finEquivZPowers_symm_apply _ _
    have mem : (t^u.val)⁻¹*a ∈ H := by
      apply (QuotientGroup.eq_one_iff _).mp
      change q ((t^u.val)⁻¹*a) = 1
      simp only [map_mul,map_inv,map_pow]
      change (z^u.val)⁻¹*q a = 1
      simp [eq]
    refine ⟨(⟨u.val,order ▸ u.isLt⟩,⟨_,mem⟩),?_⟩
    change t^u.val*((t^u.val)⁻¹*a) = a
    simp
  refine (Nat.bijective_iff_surjective_and_card _).2 ⟨surj,?_⟩
  rw [Nat.card_prod,Nat.card_fin]
  exact (Subgroup.card_eq_card_quotient_mul_card_subgroup H).symm

end GroupLabels.CyclicExtension
