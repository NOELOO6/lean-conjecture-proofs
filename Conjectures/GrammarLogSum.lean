module

public import Conjectures.GrammarProduct
public import Conjectures.GrammarFormalLog
public import Mathlib.RingTheory.PowerSeries.Inverse

/-! # Summing the logarithms across branch weights

The branch series B is xA/(1−x), because the unary string attached to
an object has arbitrary positive length. The jth contribution to the
formal logarithm is therefore (−1)^(j+1) B(x^j)/j.
-/

@[expose] public section
namespace Conjectures.SetGrammar
open PowerSeries Finset Reversion GrammarLog
open scoped PowerSeries
noncomputable section

def signedWeight (k : ℕ) : ℚ := (-1:ℚ)^(k+1)/(k:ℚ)
def logTerm (k : ℕ) : Series := C (signedWeight k)*subst (X^k) A*X^k*(1-X^k)⁻¹
def argument : Series := mk fun n => coeff n (∑ j∈range n,logTerm (j+1))

theorem B_eq : B*(1-X)=X*A := by
  ext n
  rw [mul_sub,mul_one,map_sub]
  cases n with
  | zero => simp [branchCount,branchPool]
  | succ n =>
    rw [coeff_succ_mul_X,coeff_succ_X_mul,coeff_A,coeff_B,coeff_B]
    have h := branch_cumulative n
    rw [sum_range_succ] at h
    have old : (∑ k∈range n,objectCount k)=branchCount n := by
      cases n with
      | zero => simp [branchCount,branchPool]
      | succ n => exact (branch_cumulative n).symm
    rw [old] at h
    exact (Nat.cast_sub (R:=ℚ) (show branchCount n≤branchCount (n+1) by omega)).symm.trans (by rw [first_difference])

theorem xvan {w : ℕ} (h : 0<w) : Vanish ((X:Series)^w) :=
  vanish_pow (by simp [Vanish]) h

theorem logTerm_eq {k : ℕ} (hk : 0<k) : logTerm k=C (signedWeight k)*subst (X^k) B := by
  have hx:=HasSubst.of_constantCoeff_zero' (xvan hk)
  have h:=congrArg (subst ((X:Series)^k) : Series → Series) B_eq
  rw [subst_mul hx,subst_sub hx,subst_unit hx,subst_X hx,subst_mul hx,subst_X hx] at h
  have u : constantCoeff (1-(X:Series)^k)≠0 := by simp [zero_pow hk.ne']
  have e : subst (X^k) B=(X:Series)^k*subst (X^k) A*(1-(X:Series)^k)⁻¹ := by
    rw [← h,mul_assoc,PowerSeries.mul_inv_cancel _ u,mul_one]
  rw [logTerm,e];ring

def poolSeries (N : ℕ) : Series := ∑ b∈branchPool N,X^(weight b)

theorem coeff_pool {n N : ℕ} (hn : n≤N) : coeff n (poolSeries N)=coeff n B := by
  rw [poolSeries,map_sum,coeff_B]
  simp_rw [coeff_X_pow]
  rw [sum_boole]
  have eq : ((branchPool N).filter (fun b => n=weight b))=((branchPool n).filter (fun b => weight b=n)) := by
    rw [← pool_same N n hn]
    ext b;simp only [mem_filter,eq_comm]
  rw [eq];rfl

theorem sub_pool {k : ℕ} (hk : 0<k) (N : ℕ) : subst ((X:Series)^k) (poolSeries N)=
    ∑ b∈branchPool N,(X:Series)^(weight b*k) := by
  let hx:=HasSubst.of_constantCoeff_zero' (xvan hk)
  unfold poolSeries
  rw [← coe_substAlgHom (R:=ℚ) hx,map_sum]
  apply sum_congr rfl
  intro b _
  rw [map_pow,coe_substAlgHom,subst_X hx,← pow_mul,Nat.mul_comm]

theorem atom_coeff {w : ℕ} (hw : 0<w) (n : ℕ) : coeff n (atom w)=
    ∑ j∈range n,signedWeight (j+1)*coeff n ((X:Series)^(w*(j+1))) := by
  rw [atom,coeff_comp _ _ (xvan hw),sum_range_succ']
  simp only [logOne,coeff_mk,if_neg (Nat.succ_ne_zero _),← pow_mul,signedWeight]
  simp

theorem argument_coeff {n N : ℕ} (hn : n≤N) :
    coeff n argument=coeff n (∑ b∈branchPool N,atom (weight b)) := by
  rw [argument,coeff_mk,map_sum,map_sum]
  simp_rw [atom_coeff (weight_pos _) n]
  rw [sum_comm]
  apply sum_congr rfl
  intro j hj
  rw [logTerm_eq (Nat.succ_pos _),coeff_C_mul,← mul_sum,← map_sum,← sub_pool (Nat.succ_pos _)]
  apply congrArg (fun v : ℚ => signedWeight (j+1)*v)
  have cp : Close (n+1) B (poolSeries N) := (close_iff ..).mpr (fun i hi => (coeff_pool (by omega : i≤N)).symm)
  exact (close_iff ..).mp (close_comp (xvan (Nat.succ_pos j)) (xvan (Nat.succ_pos j)) (close_refl _ _) cp) n (by omega)

/-- Every finite logarithmic sum past the requested degree gives that coefficient. -/
theorem sum_stable {n N : ℕ} (hn : n≤N) :
    coeff n (∑ j∈range N,logTerm (j+1))=coeff n argument := by
  rw [argument,coeff_mk,map_sum,map_sum]
  symm
  apply sum_subset (range_mono hn)
  intro j _ hj
  have lt : n<j+1 := by simp only [mem_range] at hj; omega
  apply (X_pow_dvd_iff.mp (show (X:Series)^(j+1)∣logTerm (j+1) from
    ⟨C (signedWeight (j+1))*subst (X^(j+1)) A*(1-X^(j+1))⁻¹,by unfold logTerm; ring⟩)) n lt

theorem argument_zero : Vanish argument := by rw [Vanish,← coeff_zero_eq_constantCoeff_apply,argument,coeff_mk];simp

theorem manyama_exp : A=formalExp argument := by
  ext n
  let s:=∑ b∈branchPool n,atom (weight b)
  have vs : Vanish s := by
    rw [Vanish,map_sum];exact sum_eq_zero fun b _ => atom_zero (weight_pos b)
  have h : Close (n+1) argument s := (close_iff ..).mpr (fun i hi => argument_coeff (by omega : i≤n))
  have he : coeff n (formalExp argument)=coeff n (formalExp s) :=
    (close_iff ..).mp (close_comp argument_zero vs h (close_refl _ (PowerSeries.exp ℚ))) n (by omega)
  rw [he,show formalExp s=objectProduct n from exp_pool _ _ (fun b _ => weight_pos b),coeff_objectProduct (le_refl n)]

end
end Conjectures.SetGrammar
