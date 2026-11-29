module

public import Conjectures.TranslationConstruction
public import Conjectures.TangentIteration

/-! # Hanna's normalized series and its reduction modulo two -/

@[expose] public section
namespace Conjectures.TranslationFlow
open PowerSeries
open scoped PowerSeries
open Conjectures.Reversion Conjectures.OddDenominators
noncomputable section
variable {R S : Type*} [CommRing R] [IsDomain R] [CommRing S] [IsDomain S]

/-- The initial terms and full system of functional-iteration constraints. -/
def Defines (f : R⟦X⟧) : Prop :=
  Tangent f ∧ coeff 2 f=1 ∧ ∀ n : ℕ, 0 < n →
  coeff (n+2) (iterate f (2^n))=(n:R)*2^n*coeff (n+1) (iterate f (2^n))

def localSeries : Local⟦X⟧ := flow parameters 1
def canonical : ℚ⟦X⟧ := map ringOf.subtype localSeries

theorem local_defines : Defines localSeries := by
  refine ⟨⟨flow_vanish ..,flow_coeff_one ..⟩,?_,?_⟩
  · change coeff (0+2) (flow parameters 1)=1
    simp [flow_coeff]
  · intro n hn
    obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    simp only [localSeries,iterate_time,Nat.cast_pow,Nat.cast_ofNat,flow_coeff]
    have a := parameters_equation (m+1) (by omega)
    simp only [Equation,Nat.add_sub_cancel] at a
    change (2:Local)^(m+1)*coeff (m+1) (velocity parameters (2^(m+1))) = ((m+1:ℕ):Local)*2^(m+1)*(2^(m+1)*coeff m (velocity parameters (2^(m+1))))
    rw [a];ring

theorem map_defines (h : R →+* S) {f : R⟦X⟧} (hf : Defines f) : Defines (map h f) := by
  obtain ⟨⟨h0,h1⟩,h2,eq⟩ := hf
  refine ⟨⟨?_,?_⟩,?_,?_⟩
  · change constantCoeff (map h f)=0
    simpa only [←coeff_zero_eq_constantCoeff_apply,coeff_map,map_zero] using congrArg h h0
  · simp [coeff_map,h1]
  · simp [coeff_map,h2]
  · intro n hn
    rw [←map_iter h h0,coeff_map,coeff_map,eq n hn]
    simp only [map_mul,map_natCast,map_pow,map_ofNat]

theorem canonical_defines : Defines canonical := map_defines _ local_defines

private theorem zero_params_coeff {A : Type*} [CommRing A] (n : ℕ) :
    coeff n (velocity (fun _ => (0:A)) 1)=1 := by
  induction n with
  | zero => simp
  | succ n ih => rw [coefficient];simp [ih]

theorem local_odd (k : ℕ) : (2:Local) ∣ coeff (k+1) localSeries-1 := by
  cases k with
  | zero => simp [localSeries]
  | succ k =>
    change (2:Local) ∣ coeff (k+2) (flow parameters 1)-1
    rw [flow_coeff,one_mul]
    let I : Ideal Local := Ideal.span {2}
    let f := Ideal.Quotient.mk I
    have z (j : ℕ) : f (parameters j)=0 :=
      Ideal.Quotient.eq_zero_iff_mem.mpr (Ideal.mem_span_singleton.mpr (parameters_even j))
    have e := congrArg (coeff k) (map_velocity f parameters 1)
    simp only [coeff_map,map_one,funext z,zero_params_coeff] at e
    apply Ideal.mem_span_singleton.mp
    change _ ∈ I
    apply Ideal.Quotient.eq_zero_iff_mem.mp
    change f (_-1)=0
    rw [map_sub,e,map_one,sub_self]

theorem unique_defined {f g : ℚ⟦X⟧} (hf : Defines f) (hg : Defines g) : f=g := by
  ext d
  induction d using Nat.strong_induction_on with
  | h d ih =>
    rcases d with _|d
    · simpa only [coeff_zero_eq_constantCoeff_apply] using hf.1.1.trans hg.1.1.symm
    rcases d with _|d
    · exact hf.1.2.trans hg.1.2.symm
    rcases d with _|d
    · exact hf.2.1.trans hg.2.1.symm
    let n := d+1
    have cl : Close (n+2) f g := (close_iff ..).mpr ih
    have low := (close_iff ..).mp (iter_close hf.1 hg.1 _ cl (2^n)) (n+1) (by omega)
    have diff := iter_difference hf.1 hg.1 (n+2) (by omega) cl (2^n)
    rw [hf.2.2 n (by omega),hg.2.2 n (by omega),low,sub_self] at diff
    have p : (2:ℚ)^n≠0 := by positivity
    push_cast at diff
    exact sub_eq_zero.mp ((mul_eq_zero.mp diff.symm).resolve_left p)

end
end Conjectures.TranslationFlow
