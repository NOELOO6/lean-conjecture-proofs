import Mathlib.Algebra.BigOperators.Group.List.Lemmas
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import FactorBench
namespace BatchTest

def consts : List ℕ := [209,2189,2561,3281,3629,4301,5249,5549,6401,6929,7181,7661,8321,8909,9089,9581,9869,10001,10349,10541,10769,10961,11009,11021]

private theorem ordered_product {G : Type} [Monoid G] (f : ℕ → G) :
    (((((f 209)*((f 2189)*(f 2561)))*((f 3281)*((f 3629)*(f 4301))))*(((f 5249)*((f 5549)*(f 6401)))*((f 6929)*((f 7181)*(f 7661)))))*((((f 8321)*((f 8909)*(f 9089)))*((f 9581)*((f 9869)*(f 10001))))*(((f 10349)*((f 10541)*(f 10769)))*((f 10961)*((f 11009)*(f 11021)))))) = (consts.map f).prod := by
  simp only [consts,List.map_cons,List.map_nil,List.prod_cons,List.prod_nil,mul_one,mul_assoc]

theorem term_eq (j : ℕ) : term j = (consts.map (fun c => (210*j)*(210*j+210)+c)).prod :=
  ordered_product (fun c => (210*j)*(210*j+210)+c)

theorem covers_residues : ∀ r : Fin 210, r.val.Coprime 210 → r.val*(210-r.val) ∈ consts := by
  decide +kernel

theorem dvd_term {q : ℕ} (co : q.Coprime 210) : q ∣ term (q/210) := by
  let j := q/210
  let r := q%210
  have hr : r<210 := Nat.mod_lt _ (by decide)
  have hc : r.Coprime 210 := by
    change Nat.gcd (q%210) 210 = 1
    rw [← Nat.gcd_rec]
    exact co.symm
  have mem := covers_residues ⟨r,hr⟩ hc
  change r*(210-r) ∈ consts at mem
  have parts : 210*j+r=q := Nat.div_add_mod _ _
  have id : (210*j)*(210*j+210)+r*(210-r) = (210*j+r)*(210*j+(210-r)) := by
    have split : 210-r+r=210 := by omega
    nlinarith only [congrArg (fun z:ℕ => (210*j)*z) split]
  rw [term_eq]
  have dvd := List.dvd_prod (List.mem_map.mpr ⟨_,mem,rfl⟩ :
    (210*j)*(210*j+210)+r*(210-r) ∈ consts.map (fun c => (210*j)*(210*j+210)+c))
  rw [id,parts] at dvd
  exact dvd_trans (dvd_mul_right q _) dvd

theorem dvd_small (k d j : ℕ) (lo : j*2^d ≤ k) (hi : k<(j+1)*2^d) :
    term k ∣ small d j := by
  induction d generalizing j with
  | zero =>
    simp only [pow_zero,mul_one] at lo hi
    have : j=k := by omega
    subst j; exact dvd_refl _
  | succ d ih =>
    rw [small]
    rw [pow_succ] at lo hi
    by_cases h : k<(2*j+1)*2^d
    · apply dvd_mul_of_dvd_left
      apply ih <;> nlinarith
    · apply dvd_mul_of_dvd_right
      apply ih <;> nlinarith

theorem dvd_big {q M k : ℕ} (qm : q ∣ M) (qt : q ∣ term k) (d j : ℕ)
    (lo : j*(2^d*1024)≤k) (hi : k<(j+1)*(2^d*1024)) : q ∣ big M d j := by
  induction d generalizing j with
  | zero =>
    apply (Nat.dvd_mod_iff qm).mpr
    exact qt.trans (dvd_small k 10 j (by simpa using lo) (by simpa using hi))
  | succ d ih =>
    rw [big,Nat.dvd_mod_iff qm]
    rw [pow_succ] at lo hi
    by_cases h : k < (2*j+1)*(2^d*1024)
    · apply dvd_mul_of_dvd_left
      apply ih <;> nlinarith
    · apply dvd_mul_of_dvd_right
      apply ih <;> nlinarith

/-- One complete trial-division certificate certifies every factor of this product
that is in the positive interval below the displayed square. -/
theorem prime_of_batch {n M : ℕ} (two : 2 ≤ n) (bound : n < 100000001^2) (member : n ∣ M)
    (wheel : M.Coprime 210) (checks : ∀ j : Fin 8, (big M 6 j.val).Coprime M) : n.Prime := by
  by_contra hn
  let q := n.minFac
  have hp : q.Prime := Nat.minFac_prime (by omega)
  have qm : q ∣ M := (Nat.minFac_dvd n).trans member
  have sq := Nat.minFac_sq_le_self (by omega : 0<n) hn
  have hi : q ≤ 100000000 := by
    by_contra! h
    exact bound.not_ge ((Nat.pow_le_pow_left h 2).trans sq)
  have co : q.Coprime 210 := wheel.coprime_dvd_left qm
  let k := q/210
  let j := k/65536
  have hj : j < 8 := by dsimp [j,k]; omega
  have lo : j*(2^6*1024) ≤ k := by dsimp [j]; omega
  have hu : k < (j+1)*(2^6*1024) := by dsimp [j]; omega
  have trial := dvd_big qm (dvd_term co) 6 j lo hu
  have hc := (checks ⟨j,hj⟩).coprime_dvd_left trial
  exact hp.coprime_iff_not_dvd.mp hc qm

end BatchTest
#print axioms BatchTest.prime_of_batch
