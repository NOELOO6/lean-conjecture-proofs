import Conjectures.NeighborReduction
import Conjectures.PathSineVectors
import Mathlib.NumberTheory.NumberField.Basic
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic

/-! # The complex path factors in one number field

A single primitive root of order twice the board parameter generates a
number field containing every path eigenvalue. Each interior sine mode
corresponds to a root whose square differs from one.
-/

namespace Conjectures.NeighborSum
open NumberField IntermediateField Conjectures.PathCosines Complex
open scoped IntermediateField
noncomputable section

def root (m : ℕ) : ℂ := exp (2*Real.pi*I/(2*m : ℕ))

theorem root_primitive {m : ℕ} (hm : 0 < m) : IsPrimitiveRoot (root m) (2*m) :=
  Complex.isPrimitiveRoot_exp _ (by omega)

theorem exp_factor {d : ℕ} (j : Fin d) :
    (1:ℂ)+root (d+1)^(j.val+1)+(root (d+1)^(j.val+1))⁻¹ =
      ((1+eigenval j : ℝ):ℂ) := by
  have hd : (d:ℂ)+1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero d
  have hw : root (d+1)^(j.val+1) = exp ((theta j : ℂ)*I) := by
    rw [root,←Complex.exp_nat_mul]
    congr 1
    simp only [theta, Nat.cast_mul,Nat.cast_ofNat,Nat.cast_add,Nat.cast_one,
      Complex.ofReal_div,Complex.ofReal_mul,Complex.ofReal_add,Complex.ofReal_natCast,Complex.ofReal_one]
    field_simp <;> ring
  rw [hw,←Complex.exp_neg,show -((theta j:ℂ)*I)=(-(theta j:ℂ))*I by ring,
    Complex.exp_mul_I,Complex.exp_mul_I,Complex.sin_neg,Complex.cos_neg]
  simp [eigenval,Complex.ofReal_cos]
  <;> ring

abbrev Rule (K : Type) [Field K] [NumberField K] (m : ℕ) :=
  ∀ x y z : (𝓞 K)ˣ,
    (x:𝓞 K)^(2*m)=1 → (y:𝓞 K)^(2*m)=1 → (z:𝓞 K)^(2*m)=1 →
    (x:𝓞 K)^2≠1 → (y:𝓞 K)^2≠1 → (z:𝓞 K)^2≠1 → factor x * factor y * factor z ≠ 2

theorem path_obstruction {d : ℕ} (rule : ∀ (K : Type) [Field K] [NumberField K], Rule K (d+1))
    (i j k : Fin d) :
    (1+eigenval i)*(1+eigenval j)*(1+eigenval k) ≠ 2 := by
  intro hit
  let m:=d+1
  have hm : 0 < m := by dsimp [m]; omega
  have hp:=root_primitive hm
  have hi : IsIntegral ℚ (root m) := IsIntegral.of_pow (n:=2*m) (by omega)
    (by rw [hp.pow_eq_one]; exact isIntegral_one)
  let K := ℚ⟮root m⟯
  letI : FiniteDimensional ℚ K := IntermediateField.adjoin.finiteDimensional hi
  letI : NumberField K := {}
  let ω : K := ⟨root m,IntermediateField.mem_adjoin_simple_self ℚ (root m)⟩
  have hw : ω^(2*m) = 1 := by apply Subtype.ext; exact hp.pow_eq_one
  let A : 𝓞 K := ⟨ω,IsIntegral.of_pow (n:=2*m) (by omega) (by rw [hw]; exact isIntegral_one)⟩
  have hA : A^(2*m)=1 := by apply Subtype.ext; exact hw
  let U := Units.mkOfMulEqOne A (A^(2*m-1)) (by
    rw [←pow_succ', Nat.sub_add_cancel (by omega : 1≤2*m), hA])
  let φ : 𝓞 K →+* ℂ := K.subtype.comp (algebraMap (𝓞 K) K)
  have hinj : Function.Injective φ := fun a b e => Subtype.ext (Subtype.ext e)
  have hφ : φ (U:𝓞 K) = root m := rfl
  let z (r : Fin d) := U^(r.val+1)
  have hpz (r : Fin d) : φ (z r:𝓞 K)=root m^(r.val+1) := by simp [z,hφ]
  have hord (r : Fin d) : (z r:𝓞 K)^(2*m)=1 := by
    apply hinj
    rw [map_pow,hpz,pow_right_comm,hp.pow_eq_one,one_pow,map_one]
  have hneq (r : Fin d) : (z r:𝓞 K)^2≠1 := by
    intro h
    have he:=congrArg φ h
    rw [map_pow,hpz,←pow_mul,map_one,hp.pow_eq_one_iff_dvd] at he
    have hv := Nat.le_of_dvd (by omega : 0<(r.val+1)*2) he
    have hr:=r.isLt
    dsimp [m] at hv
    omega
  have hf (r : Fin d) : φ (factor (z r)) = ((1+eigenval r : ℝ):ℂ) := by
    have e : φ (↑(z r)⁻¹:𝓞 K) = (φ (z r:𝓞 K))⁻¹ := by
      have hmul : φ (z r:𝓞 K) * φ (↑(z r)⁻¹:𝓞 K) = 1 := by rw [←map_mul,Units.mul_inv,map_one]
      have hn : φ (z r:𝓞 K) ≠ 0 := fun h => (z r).ne_zero (hinj (h.trans φ.map_zero.symm))
      apply mul_left_cancel₀ hn
      simpa [hn] using hmul
    rw [factor,map_add,map_add,map_one,e,hpz]
    exact exp_factor r
  apply rule K (z i) (z j) (z k) (hord i) (hord j) (hord k) (hneq i) (hneq j) (hneq k)
  apply hinj
  rw [map_mul,map_mul,hf,hf,hf,map_ofNat]
  exact_mod_cast hit

end
end Conjectures.NeighborSum
