import Conjectures.AperyFirstInvolution

namespace AperyODE

open Polynomial OMA.S_oeis_a228143
variable {K : Type*} [Field K]

/-- A monic polynomial solution spans all solutions through the top characteristic coefficient. -/
theorem top_normalization {p : ℕ} [CharP K p] (hp : 0<p) {b c a : K}
    (hc : c ≠ 0) {f g : K[X]} (hf : op b c a f=0) (hg : op b c a g=0)
    (ht : f.coeff (p-1)=1) (k : ℕ) (hk : k<p) :
    g.coeff k = g.coeff (p-1)*f.coeff k := by
  have nz : f.coeff 0 ≠ 0 := by
    intro hz
    have h := solution_coeff_unique (z:=(0:K)) hc hf hf (by simp [hz]) (p-1) (by omega)
    simp [ht] at h
  let z := g.coeff 0 / f.coeff 0
  have h0 : g.coeff 0 = z * f.coeff 0 := by simp [z,nz]
  have h := solution_coeff_unique hc hf hg h0
  have htop := h (p-1) (by omega)
  rw [ht,mul_one] at htop
  rw [htop]
  exact h k hk

theorem trunc_top {p : ℕ} [CharP K p] (hp : 5<p) : (trunc (K:=K) p).coeff (p-1)=1 := by
  have e := congrArg (fun f : K[X] => f.coeff (p-1)) (first_involution (K:=K) hp)
  change (reciprocal (p-1) (-1:K) (trunc p)).coeff (p-1) = _ at e
  rw [reciprocal_coeff le_rfl, Nat.sub_self, pow_zero, mul_one] at e
  rw [← e,trunc_coeff]
  have init : apery' 0=1 := by decide
  simp [init,show 0<p by omega]

/-- Translation preserves the top coefficient even when the regular solution vanishes elsewhere. -/
private theorem translated_top {p : ℕ} [CharP K p] (hp : 5<p) (t : K) :
    (taylor t (trunc (K:=K) p)).coeff (p-1) = 1 := by
  have deg := trunc_natDegree (K:=K) (p:=p) (by omega)
  have d : (trunc (K:=K) p).natDegree = p-1 :=
    natDegree_eq_of_le_of_coeff_ne_zero (by omega) (by rw [trunc_top hp]; exact one_ne_zero)
  have dt : (taylor t (trunc p)).natDegree=p-1 := by rw [natDegree_taylor,d]
  rw [← dt,coeff_natDegree,taylor_apply,leadingCoeff_comp (by simp : (X+C t).natDegree ≠ 0),
    leadingCoeff_X_add_C,one_pow,mul_one,← coeff_natDegree,d,trunc_top hp]

/-- The generator with denominator X−t acts on the solution line through the
explicit multiplier given by the value at the second root. -/
theorem second_involution {p : ℕ} [CharP K p] (hp : 5<p) (t : K)
    (root : t^3+(-11)*t^2+(-1)*t=0) (simple : 3*t^2+2*(-11)*t+(-1) ≠ 0) :
    let c := 3*t^2+2*(-11)*t+(-1)
    let f := taylor t (trunc (K:=K) p)
    reciprocal (p-1) c f = C ((trunc p).eval t)*f := by
  let c := 3*t^2+2*(-11)*t+(-1)
  let f := taylor t (trunc (K:=K) p)
  change reciprocal (p-1) c f = C ((trunc p).eval t)*f
  have deg : f.natDegree < p := by simpa [f] using (trunc_natDegree (K:=K) (p:=p) (by omega))
  have sol : op (3*t-11) c (t-3) f = 0 := by
    have e := translate_at_root (-11) (-1) (-3) t root (trunc p)
    rw [trunc_solves hp, map_zero] at e
    simpa [f,c,sub_eq_add_neg] using e.symm
  have rsol := reciprocal_solves (by omega : 2 ≤ p) sol deg
  have rt : (reciprocal (p-1) c f).coeff (p-1)=(trunc p).eval t := by
    simp [reciprocal_coeff le_rfl,f,taylor_coeff_zero]
  have rd := reciprocal_degree (p-1) c f (by omega)
  ext i
  rw [coeff_C_mul]
  by_cases hi : i < p
  · rw [← rt]
    exact top_normalization (by omega : 0 < p) simple sol rsol (translated_top hp t) i hi
  · have fi : f.natDegree < i := by omega
    have ri : (reciprocal (p-1) c f).natDegree < i := by omega
    rw [coeff_eq_zero_of_natDegree_lt fi,coeff_eq_zero_of_natDegree_lt ri,mul_zero]

end AperyODE
