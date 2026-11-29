module

public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.Tactic.Module

/-! # Stable kernel and invertible image of a binary matrix -/
@[expose] public section
namespace Conjectures.BinaryNullity
open Module LinearMap
noncomputable section

abbrev F := ZMod 2
abbrev V (n : ℕ) := Fin n → F
abbrev End (n : ℕ) := Module.End F (V n)
abbrev Auto (n : ℕ) := V n ≃ₗ[F] V n
abbrev Nil (n : ℕ) := {a : End n // IsNilpotent a}
abbrev Mat (n : ℕ) := Matrix (Fin n) (Fin n) F

def stableKer {n : ℕ} (f : End n) := LinearMap.ker (f^n)
def stableIm {n : ℕ} (f : End n) := LinearMap.range (f^n)

theorem dim_space (n : ℕ) : finrank F (V n)=n := by simp [Module.finrank_fintype_fun_eq_card]

theorem ker_bound {n : ℕ} (f : End n) (m : ℕ) : ker (f^m) ≤ stableKer f := by
  simpa only [stableKer,dim_space] using Module.End.ker_pow_le_ker_pow_finrank f m

theorem stable_dimensions {n : ℕ} (f : End n) :
    finrank F (stableIm f)+finrank F (stableKer f)=n := by
  exact ((f^n).finrank_range_add_finrank_ker).trans (dim_space n)

theorem stable_compl {n : ℕ} (f : End n) : IsCompl (stableKer f) (stableIm f) := by
  apply (Submodule.isCompl_iff_disjoint _ _ (by rw [dim_space,add_comm,stable_dimensions])).mpr
  rw [Submodule.disjoint_def]
  rintro x hx ⟨y,rfl⟩
  change (f^n) ((f^n) y)=0 at hx
  have hy : y∈ker (f^(n+n)) := by rw [mem_ker,pow_add,Module.End.mul_apply];exact hx
  exact ker_bound f _ hy

theorem ker_maps {n : ℕ} (f : End n) : ∀ x∈stableKer f, f x∈stableKer f := by
  intro x hx
  change (f^n) x=0 at hx
  change (f^n) (f x)=0
  rw [← Module.End.mul_apply,← pow_succ,pow_succ',Module.End.mul_apply,hx,map_zero]

theorem image_maps {n : ℕ} (f : End n) : ∀ x∈stableIm f, f x∈stableIm f := by
  rintro _ ⟨y,rfl⟩
  refine ⟨f y,?_⟩
  rw [← Module.End.mul_apply,← pow_succ,pow_succ',Module.End.mul_apply]

def onKer {n : ℕ} (f : End n) : Module.End F (stableKer f) := f.restrict (ker_maps f)

def onIm {n : ℕ} (f : End n) : Module.End F (stableIm f) := f.restrict (image_maps f)

theorem onKer_pow {n : ℕ} (f : End n) (m : ℕ) (x : stableKer f) :
    (((onKer f)^m) x : V n)=(f^m) x := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [pow_succ',pow_succ' f,Module.End.mul_apply,Module.End.mul_apply]
    exact congrArg f ih

theorem onKer_nil {n : ℕ} (f : End n) : IsNilpotent (onKer f) := by
  refine ⟨n,LinearMap.ext fun x => Subtype.ext ?_⟩
  exact (onKer_pow f n x).trans x.property

theorem onIm_bijective {n : ℕ} (f : End n) : Function.Bijective (onIm f) := by
  have inj : Function.Injective (onIm f) := by
    apply (LinearMap.ker_eq_bot).mp
    apply le_antisymm _ bot_le
    intro x hx
    have hfx : f (x:V n)=0 := congrArg Subtype.val (show onIm f x=0 from hx)
    have hk := ker_bound f 1 (x:=(x:V n)) (by simpa only [pow_one,mem_ker] using hfx)
    exact Subtype.ext ((Submodule.disjoint_def.mp (stable_compl f).disjoint) _ hk x.property)
  exact ⟨inj,(LinearMap.injective_iff_surjective_of_finrank_eq_finrank rfl).mp inj⟩

def imAuto {n : ℕ} (f : End n) : stableIm f ≃ₗ[F] stableIm f :=
  LinearEquiv.ofBijective (onIm f) (onIm_bijective f)

theorem nil_at_dimension {k : ℕ} (a : Nil k) {n : ℕ} (hk : k≤n) : a.val^n=0 := by
  obtain ⟨m,hm⟩ := a.property
  apply LinearMap.ext
  intro x
  have h : x∈ker (a.val^m) := by rw [hm];simp
  have h0 : (a.val^k) x=0 := ker_bound a.val m h
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hk
  rw [Nat.add_comm,pow_add,Module.End.mul_apply,h0,map_zero,LinearMap.zero_apply]

end
end Conjectures.BinaryNullity
