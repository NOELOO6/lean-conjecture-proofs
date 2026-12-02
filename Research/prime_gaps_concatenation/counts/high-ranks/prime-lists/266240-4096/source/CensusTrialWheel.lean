module
public import Mathlib.Algebra.BigOperators.Group.List.Lemmas
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
@[expose] public section
namespace FiroozCount.CensusTrialWheel
def term (j : Nat) :=
  let x := 210*j
  let v := x*(x+210)
  (((((v+209)*((v+2189)*(v+2561)))*((v+3281)*((v+3629)*(v+4301))))*(((v+5249)*((v+5549)*(v+6401)))*((v+6929)*((v+7181)*(v+7661)))))*((((v+8321)*((v+8909)*(v+9089)))*((v+9581)*((v+9869)*(v+10001))))*(((v+10349)*((v+10541)*(v+10769)))*((v+10961)*((v+11009)*(v+11021))))))
-- Each bottom block is an exact product. Reductions at higher levels bound allocation.
def small : Nat → Nat → Nat
  | 0,j => term j
  | d+1,j => small d (2*j) * small d (2*j+1)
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

end FiroozCount.CensusTrialWheel
