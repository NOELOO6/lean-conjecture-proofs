import Window3
import SharpPsi
open Finset Real ArithmeticFunction
open scoped Chebyshev
namespace ProgressionEstimate
noncomputable section

theorem weighted_count (cert : HasKernel) {X a : ℕ} (hX : 65536≤X) (ha : a.Coprime 3) (hu : a<3) :
  5000*(X:ℝ) ≤ ((1000000:ℝ)*(classSet X a).card-500000*(otherSet X a).card)*Real.log X := by
  have hw := upper_sum cert hX ha hu
  have hl := form_lower hX ha
  have hx : (65536:ℝ) ≤ X := by exact_mod_cast hX
  have hsqrt : (256:ℝ) ≤ √(X:ℝ) := (Real.le_sqrt (by norm_num) (by positivity)).2 (by linarith)
  have hnn := Real.sqrt_nonneg (X:ℝ)
  have hh := Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) X)
  have he := DyadicAP.psi_powers (x:=(X:ℝ)) (by linarith)
  have hnon : (∑ d ∈ (Ioc 0 X).filter (fun d => ¬d.Prime), vonMangoldt d) =
      ψ (X:ℝ) - θ (X:ℝ) := by rw [Chebyshev.psi_sub_theta_eq_sum_not_prime, Nat.floor_natCast]
  rw [hnon] at hw
  have hp (j : Fin 16) : (∑ d ∈ Ioc 0 (X/gate j), vonMangoldt d) = ψ ((X:ℝ)/gate j) := by
    rw [Chebyshev.psi,Nat.floor_div_natCast,Nat.floor_natCast]
  simp_rw [hp] at hw
  have hrow (j : Fin 16) : (gweight j:ℝ)* ψ ((X:ℝ)/gate j) ≤ (X:ℝ)*(7/5)*((gweight j:ℝ)/gate j) := by
    have hb := DyadicAP.psi_sharp (x:=(X:ℝ)/gate j) (by positivity)
    calc
      _ ≤ (gweight j:ℝ)*((7/5)*((X:ℝ)/gate j)) := mul_le_mul_of_nonneg_left hb (Nat.cast_nonneg _)
      _ = _ := by ring
  have hgs := sum_le_sum (s:=univ) (fun j (_ : j∈(univ : Finset (Fin 16))) => hrow j)
  rw [← mul_sum] at hgs
  have hg : (7/5:ℝ)*(∑ j : Fin 16, (gweight j:ℝ)/(gate j:ℝ)) ≤ 41300 := by
    simpa only [Rat.cast_mul,Rat.cast_div,Rat.cast_sum,Rat.cast_natCast,Rat.cast_ofNat] using ((Rat.cast_le (K:=ℝ)).2 gate_cost)
  have htot := mul_le_mul_of_nonneg_left hg (Nat.cast_nonneg (α:=ℝ) X)
  nlinarith only [hw,hl,he,hgs,htot,hsqrt,hnn,hh,mul_nonneg (sub_nonneg.mpr hsqrt) hnn]

def allSet (X : ℕ) := (Ioc (X/2) X).filter Nat.Prime

theorem all_eq {X a : ℕ} : (allSet X).card = (classSet X a).card + (otherSet X a).card := by
  have dis : Disjoint (classSet X a) (otherSet X a) := by
    rw [disjoint_left]; intro z h1 h2; simp [classSet,otherSet] at h1 h2; tauto
  rw [← card_union_of_disjoint dis]; congr 1; ext z
  by_cases h : z%3=a <;> simp [allSet,classSet,otherSet,h] <;> omega

theorem class_eq {X a : ℕ} : classSet X a = (Ioc (X/2) X).filter (fun d => d.Prime ∧ d%3=a) := by
  ext z; simp [classSet]; omega

theorem large_balance (cert : HasKernel) {X a : ℕ} (hX : 65536≤X) (ha : a.Coprime 3) (hu : a<3) :
    (allSet X).card ≤ 3*(classSet X a).card := by
  have h := weighted_count cert hX ha hu
  have hp : (0:ℝ)<X := by exact_mod_cast (show 0<X by omega)
  have hl := Real.log_pos (show (1:ℝ)<X by exact_mod_cast (show 1<X by omega))
  have pos : (0:ℝ) ≤ 1000000*(classSet X a).card - 500000*(otherSet X a).card := by
    by_contra! hneg
    have hn := mul_neg_of_neg_of_pos hneg hl
    linarith only [hn,h,hp]
  have hl' : ((otherSet X a).card : ℝ) ≤ 2*(classSet X a).card := by linarith
  have H : (otherSet X a).card≤2*(classSet X a).card := by exact_mod_cast hl'
  rw [all_eq (a:=a)]; omega

theorem class_eventually (cert : HasKernel) {a : ℕ} (ha : a.Coprime 3) (hu : a<3) (m : ℕ) :
    ∃ R : ℕ, ∀ X : ℕ, R≤X → m≤(classSet X a).card := by
  refine ⟨max 65536 ((400*m)^2),?_⟩
  intro X hx
  have hX : 65536≤X := (le_max_left _ _).trans hx
  have hs : (400*m)^2 ≤ X := (le_max_right _ _).trans hx
  have hs' : ((400:ℝ)*m)^2 ≤ X := by exact_mod_cast hs
  have hroot : (400:ℝ)*m ≤ √(X:ℝ) := (Real.le_sqrt (by positivity) (by positivity)).2 hs'
  have hw := weighted_count cert hX ha hu
  have h0 := Nat.cast_nonneg (α:=ℝ) (otherSet X a).card
  have hlog := Real.log_nonneg (show (1:ℝ) ≤ X by exact_mod_cast (show 1≤X by omega))
  have ht := mul_nonneg h0 hlog
  have htop := log_le_two_sqrt (Nat.cast_nonneg (α:=ℝ) X)
  have hmul := mul_le_mul_of_nonneg_left htop (Nat.cast_nonneg (α:=ℝ) (classSet X a).card)
  have hr := Real.sq_sqrt (Nat.cast_nonneg (α:=ℝ) X)
  have hpos : 0<√(X:ℝ) := Real.sqrt_pos.mpr (by exact_mod_cast (show 0<X by omega))
  have hmid : √(X:ℝ)*√(X:ℝ) ≤ (400*(classSet X a).card)*√(X:ℝ) := by nlinarith only [hw,ht,hmul,hr]
  have hsroot := (le_of_mul_le_mul_right hmid hpos)
  exact_mod_cast (show (m:ℝ) ≤ (classSet X a).card by linarith only [hroot,hsroot])
end
end ProgressionEstimate
