/-
Four consecutive degrees ending at a power of two

Which coefficients of Hanna’s implicitly defined power series are odd beyond degree two?

Paul Hanna’s A397902 defines a rational power series A by the vanishing of the
coefficient of degree n−1 in (1−A)^(n²)/(1−n²x) for every n > 1. He conjectured that,
after degree two, its odd coefficients occur in blocks of four ending at powers of two.

The proof constructs the unique rational solution and proves it has integer coefficients.
Modulo two, the series 1−A is (1+x)²C³, where C is the Catalan generating function. The
coefficient reduces to the sum of four consecutive Catalan coefficients. For n > 2 at
most one of n, n+1, n+2 and n+3 is a power of two, giving the claimed blocks.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A397902.md
-/

module

public import Conjectures.SquareDiagonalBlocks

/-! # Hanna's four-block parity conjecture for the square-exponent diagonal

The defining rational generating function exists uniquely and has
integer coefficients. For n > 2 its nth coefficient is odd exactly
when one of n, n+1, n+2 and n+3 is a power of two.
-/

@[expose] public section
namespace Conjectures.SquareDiagonal
open PowerSeries
open scoped PowerSeries
noncomputable section

def Defines (a : ℚ⟦X⟧) : Prop := constantCoeff a=0 ∧ ∀ n : ℕ,1<n →
  coeff (n-1) ((1-a)^(n^2)*geom ((n^2:ℕ):ℚ))=0

def series (R : Type*) [CommRing R] : PowerSeries R := 1-unitSeries (canonical R)

theorem one_sub_series {R : Type*} [CommRing R] :
    1-series R=unitSeries (canonical R) := by unfold series; ring

theorem defines_series : Defines (series ℚ) := by
  constructor
  · simp [series,unitSeries_const]
  · intro n hn
    obtain ⟨j,rfl⟩ : ∃ j,n=j+2 := ⟨n-2,by omega⟩
    rw [one_sub_series,show j+2-1=j+1 by omega]
    change coeff (j+1) (unitSeries (canonical ℚ)^degree j*geom (degree j:ℚ))=0
    rw [← diagonal_mul,canonical_diagonal,mul_zero]

theorem original_unique {a : ℚ⟦X⟧} (h : Defines a) : a=series ℚ := by
  obtain ⟨az,raw⟩:=h
  obtain ⟨v,hv⟩:=X_dvd_iff.mpr (show constantCoeff (-a)=0 by simp [az])
  have eq : 1-a=unitSeries v := by unfold unitSeries; linear_combination hv
  have sol (j : ℕ) : diagonal (unitSeries v) j=0 := by
    have z:=raw (j+2) (by omega)
    rw [show j+2-1=j+1 by omega,eq] at z
    have e:=diagonal_mul (unitSeries v) j
    change coeff (j+1) (unitSeries v^degree j*geom (degree j:ℚ))=0 at z
    rw [z] at e
    exact (mul_eq_zero.mp e).resolve_left (by exact_mod_cast (show degree j≠0 by unfold degree; positivity))
  rw [canonical_unique sol] at eq
  unfold series
  linear_combination -eq

theorem series_map {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) :
    map φ (series R)=series S := by rw [series,map_sub,map_one,unitSeries_map,canonical_map,series]

theorem odd_iff (n : ℕ) (hn : 2<n) :
    ((coeff n (series ℤ):ℤ):ZMod 2)=1 ↔ Block n := by
  have h:=congrArg (coeff n) (series_map (Int.castRingHom (ZMod 2)))
  rw [coeff_map,show series (ZMod 2)=1-target by unfold series; rw [target_eq],map_sub,coeff_one,if_neg (by omega : n≠0),zero_sub] at h
  change ((coeff n (series ℤ):ℤ):ZMod 2)= -coeff n target at h
  rw [h,← neg_one_mul,show (-1:ZMod 2)=1 by decide,one_mul]
  exact target_parity n hn

theorem hanna397902 : (∃! a : ℚ⟦X⟧, Defines a) ∧
    ∀ a : ℚ⟦X⟧, Defines a → ∃ f : ℤ⟦X⟧, a=map (Int.castRingHom ℚ) f ∧
    ∀ n : ℕ, 2<n → (((coeff n f:ℤ):ZMod 2)=1 ↔ Block n) := by
  refine ⟨⟨series ℚ,defines_series,fun _ => original_unique⟩,?_⟩
  intro a h
  exact ⟨series ℤ,(original_unique h).trans (series_map _).symm,odd_iff⟩

#print axioms hanna397902
end
end Conjectures.SquareDiagonal
