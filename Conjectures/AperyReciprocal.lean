import Conjectures.AperyOperatorSymmetry

namespace AperyODE

open Polynomial
variable {K : Type*} [Field K]

/-- The homogeneous change of variable x ↦ c/x, in degree p−1. -/
noncomputable def reciprocal (d : ℕ) (c : K) (f : K[X]) : K[X] :=
  reflect d (f.comp (C c * X))

theorem reciprocal_coeff {d j : ℕ} (h : j ≤ d) (c : K) (f : K[X]) :
    (reciprocal d c f).coeff j = f.coeff (d-j)*c^(d-j) := by
  simp [reciprocal, coeff_reflect, revAt_le h]

private theorem reciprocal_initial {p : ℕ} [CharP K p] (hp : 2 ≤ p)
    {b c a : K} {f : K[X]} (hf : op b c a f = 0) :
    (op b c a (reciprocal (p-1) c f)).coeff 0 = 0 := by
  let j := p-2
  have e : j+2=p := by dsimp [j]; omega
  have z : (j:K)+2 = 0 := by
    simpa using (show ((j+2 : ℕ) : K)=0 by rw [e, CharP.cast_eq_zero K p])
  have z' : (j:K)+1 = -1 := by linear_combination z
  have eq := op_succ b c a f j
  rw [hf, coeff_zero, z, z'] at eq
  rw [op_zero, reciprocal_coeff (by omega), reciprocal_coeff (by omega)]
  simp only [Nat.sub_zero, show p-1=j+1 by omega, Nat.add_sub_cancel, pow_succ]
  linear_combination -(c^j*c)*eq

private theorem reciprocal_interior {p : ℕ} [CharP K p] {b c a : K}
    {f : K[X]} (hf : op b c a f = 0) (k : ℕ) (hk : k+2<p) :
    (op b c a (reciprocal (p-1) c f)).coeff (k+1) = 0 := by
  let j := p-3-k
  have e : j+k+3=p := by dsimp [j]; omega
  have z : (j:K)+(k:K)+3=0 := by
    simpa using (show ((j+k+3 : ℕ) : K)=0 by rw [e, CharP.cast_eq_zero K p])
  have z1 : (j:K)+1 = -((k:K)+2) := by linear_combination z
  have z2 : (j:K)+2 = -((k:K)+1) := by linear_combination z
  have eq := op_succ b c a f j
  rw [hf, coeff_zero, z1, z2] at eq
  rw [op_succ, reciprocal_coeff (by omega), reciprocal_coeff (by omega),
    reciprocal_coeff (by omega)]
  rw [show p-1-k=j+2 by omega, show p-1-(k+1)=j+1 by omega, show p-1-(k+2)=j by omega]
  simp only [show j+2=(j+1)+1 by omega, pow_succ]
  linear_combination -(c^j*c)*eq

private theorem reciprocal_endpoint {p : ℕ} [CharP K p] (hp : 2 ≤ p) {b c a : K}
    {f : K[X]} (hf : op b c a f = 0) (k : ℕ) (hk : k+2=p) :
    (op b c a (reciprocal (p-1) c f)).coeff (k+1)=0 := by
  have z : (k:K)+2 = 0 := by
    simpa using (show ((k+2 : ℕ) : K)=0 by rw [hk, CharP.cast_eq_zero K p])
  have z' : (k:K)+1 = -1 := by linear_combination z
  have eq := op_zero b c a f
  rw [hf, coeff_zero] at eq
  rw [op_succ, z, z', reciprocal_coeff (by omega), reciprocal_coeff (by omega)]
  simp only [show p-1-k=1 by omega, show p-1-(k+1)=0 by omega, pow_one, pow_zero]
  linear_combination -eq

theorem reciprocal_solves {p : ℕ} [CharP K p] (hp : 2 ≤ p) {b c a : K}
    {f : K[X]} (hf : op b c a f = 0) (deg : f.natDegree < p) :
    op b c a (reciprocal (p-1) c f) = 0 := by
  have high (i : ℕ) (hi : p ≤ i) : (reciprocal (p-1) c f).coeff i=0 := by
    have di : p - 1 < i := by omega
    have fi : f.natDegree < i := by omega
    simp [reciprocal, coeff_reflect, revAt_eq_self_of_lt di, coeff_eq_zero_of_natDegree_lt fi]
  ext n
  change (op b c a (reciprocal (p-1) c f)).coeff n = 0
  cases n with
  | zero => exact reciprocal_initial hp hf
  | succ k =>
    by_cases lt : k+2<p
    · exact reciprocal_interior hf k lt
    by_cases eq : k+2=p
    · exact reciprocal_endpoint hp hf k eq
    by_cases endpt : k+1=p
    · have z : (k:K)+1 = 0 := by
        simpa using (show ((k+1 : ℕ) : K)=0 by rw [endpt, CharP.cast_eq_zero K p])
      rw [op_succ, z, high (k+1) (by omega), high (k+2) (by omega)]
      ring
    · simp [op_succ, high k (by omega), high (k+1) (by omega), high (k+2) (by omega)]

end AperyODE
