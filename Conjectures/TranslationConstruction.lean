module

public import Conjectures.TranslationParameters
public import Conjectures.OddDenominators

/-! # Constructing the conjugating coordinate

Before choosing coefficient n of U, the residual in Hanna's equation
is a multiple of 2ⁿ in the ring of odd-denominator rationals. The
linear coefficient of this parameter is n−1, so a new even parameter
can always be chosen.
-/

@[expose] public section
namespace Conjectures.TranslationFlow
open PowerSeries
open scoped PowerSeries
open Conjectures.Reversion Conjectures.OddDenominators
noncomputable section

def Equation {R : Type*} [CommRing R] (u : ℕ → R) (n : ℕ) : Prop :=
  coeff n (velocity u (2^n))=(n:R)*2^n*coeff (n-1) (velocity u (2^n))

structure Prefix (N : ℕ) (u : ℕ → Local) : Prop where
  tail : ∀ k, N<k → u k=0
  even : ∀ k, 2 ∣ u k
  weight : ∀ k : ℕ, (2:Local)^k ∣ ((k:Local)-1)*u k
  equations : ∀ n, 0 < n → n≤N → Equation u n

private theorem eq_one (u : ℕ → Local) : Equation u 1 := by
  simp only [Equation,pow_one,Nat.cast_one,Nat.sub_self,velocity_zero_coeff,one_mul,mul_one]
  rw [coefficient]
  simp [term_zero]

theorem zeroPrefix : Prefix 0 (fun _ => 0) where
  tail := by simp
  even := by simp
  weight := by simp
  equations := by intro n h h';omega

private theorem equation_congr {R : Type*} [CommRing R] (u w : ℕ → R) (n : ℕ)
    (h : ∀ k≤n,u k=w k) : Equation u n ↔ Equation w n := by
  have cl := (close_iff ..).mp (parameter_close u w ((2:R)^n) (n+1) (fun i hi => h i (by omega)))
  unfold Equation
  rw [cl n (by omega),cl (n-1) (by omega)]

theorem extend (N : ℕ) (u : ℕ → Local) (good : Prefix N u) :
    ∃ w, Prefix (N+1) w ∧ ∀ k≤N,w k=u k := by
  let n:=N+1
  have hn : 0 < n := by omega
  have un : u n=0 := good.tail n (by omega)
  by_cases one : n=1
  · refine ⟨u,⟨fun k hk => good.tail k (by omega),good.even,good.weight,?_⟩,by simp⟩
    intro j hj hj'
    have : j=1 := by omega
    simpa [this] using eq_one u
  let t : Local := 2^n
  let z := (n:Local)*t*coeff (n-1) (velocity u t)-coeff n (velocity u t)
  have h0 : t ∣ coeff n (velocity u 0) := velocity_weight u n fun k _ _ => good.weight k
  have hv : t ∣ coeff n (velocity u t) := by
    have a := parameter_reduction u t n
    convert dvd_add a h0 using 1 <;> ring
  have hz : t ∣ z := dvd_sub (dvd_mul_of_dvd_left (dvd_mul_left _ _) _) hv
  obtain ⟨r,hr⟩ := hz
  obtain ⟨c,hc,ec⟩ := divide_weight n (by omega) r
  let w := Function.update u n c
  have wn : w n=c := Function.update_self ..
  have old (j : ℕ) (hj : j<n) : w j=u j := Function.update_of_ne (by omega) ..
  have target : ((n:Local)-1)*c=z := hc.trans hr.symm
  have wgood : Prefix n w := by
    constructor
    · intro k hk;rw [show w k=u k from Function.update_of_ne (by omega) ..,good.tail k (by omega)]
    · intro k
      by_cases e : k=n
      · simpa [e,wn] using ec
      · rw [show w k=u k from Function.update_of_ne e ..];exact good.even _
    · intro k
      by_cases e : k=n
      · subst k;rw [wn,hc];exact dvd_mul_right _ _
      · rw [show w k=u k from Function.update_of_ne e ..];exact good.weight _
    · intro j hj hj'
      by_cases e : j=n
      · subst j
        have a := last_parameter w u t n hn old
        have b := (close_iff ..).mp (parameter_close w u t n old) (n-1) (by omega)
        change coeff n (velocity w t)=(n:Local)*t*coeff (n-1) (velocity w t)
        rw [a,b,wn,un,sub_zero,mul_comm c,target]
        dsimp [z];ring
      · apply (equation_congr w u j fun k hk => old k (by omega)).mpr
        exact good.equations j hj (by omega)
  exact ⟨w,wgood,fun k hk => old k (by omega)⟩

def approximation : (n : ℕ) → {u : ℕ → Local // Prefix n u}
  | 0 => ⟨_,zeroPrefix⟩
  | n+1 => ⟨(extend n (approximation n).1 (approximation n).2).choose,(extend n (approximation n).1 (approximation n).2).choose_spec.1⟩

private theorem prefix_coherent (n k : ℕ) (h : k≤n) : (approximation n).1 k=(approximation k).1 k := by
  induction n,h using Nat.le_induction with
  | base => rfl
  | succ n hk ih => exact ((extend n (approximation n).1 (approximation n).2).choose_spec.2 k hk).trans ih

def parameters (k : ℕ) : Local := (approximation k).1 k

theorem parameters_even (k : ℕ) : 2 ∣ parameters k := (approximation k).2.even k

theorem parameters_equation (n : ℕ) (hn : 0 < n) : Equation parameters n :=
  (equation_congr (approximation n).1 parameters n fun k hk => prefix_coherent n k hk).mp ((approximation n).2.equations n hn le_rfl)

end
end Conjectures.TranslationFlow
