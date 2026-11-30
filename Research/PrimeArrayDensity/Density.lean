module
public import Mathlib.Tactic
public import Mathlib.Data.Nat.ChineseRemainder
public import Mathlib.NumberTheory.SumPrimeReciprocals
@[expose] public section
namespace PrimeArray.Density
open Finset
open scoped BigOperators

def period (s : Finset Nat.Primes) : ℕ := ∏ p ∈ s,p.val
def allowed (s : Finset Nat.Primes) : ℕ := ∏ p ∈ s,(p.val-1)

theorem congr_prod (s : Finset Nat.Primes) {x y : ℕ}
    (h : ∀ p∈s,Nat.ModEq p.val x y) : Nat.ModEq (period s) x y := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [period,Nat.modEq_one]
  | @insert a s ha ih =>
    rw [period,prod_insert ha,←Nat.modEq_and_modEq_iff_modEq_mul]
    · exact ⟨h _ (mem_insert_self ..),ih (fun p hp => h _ (mem_insert_of_mem hp))⟩
    · apply Nat.Coprime.prod_right
      intro p hp
      exact (Nat.coprime_primes a.prop p.prop).mpr (fun eq => ha ((Subtype.ext eq) ▸ hp))

theorem count (s : Finset Nat.Primes) (a : (p : Nat.Primes) → Fin p.val)
    (missing : ℕ → Prop) [DecidablePred missing]
    (avoid : ∀ x, missing x → ∀ p : Nat.Primes, x % p.val ≠ (a p).val) (N : ℕ) :
    ((range N).filter missing).card ≤ (N / period s + 1) * allowed s := by
  classical
  let S := (range N).filter missing
  let B (p : s) := {z : Fin p.val.val // z≠a p.val}
  let f (x : S) : Fin (N/period s + 1) × ((p : s) → B p) :=
    (⟨x.val/period s,Nat.lt_succ_of_le (Nat.div_le_div_right (mem_range.mp (mem_filter.mp x.property).1).le)⟩,
     fun p => ⟨⟨x.val%p.val.val,Nat.mod_lt _ p.val.prop.pos⟩,fun e =>
       avoid x.val (mem_filter.mp x.property).2 p.val (congrArg Fin.val e)⟩)
  have inj : Function.Injective f := by
    intro x y eq
    have hd := congrArg (fun z => (z.1:ℕ)) eq
    have he := congr_prod s (x:=x.val) (y:=y.val) (fun p hp =>
      by
        change x.val%p.val=y.val%p.val
        exact congrArg (fun z : Fin (N/period s+1) × ((p:s) → B p) => ((z.2 ⟨p,hp⟩).val).val) eq)
    change x.val/period s=y.val/period s at hd
    change x.val%period s=y.val%period s at he
    apply Subtype.ext
    have hx := Nat.mod_add_div x.val (period s)
    have hy := Nat.mod_add_div y.val (period s)
    rw [he,hd,hy] at hx
    exact hx.symm
  have card (p : s) : Fintype.card (B p) = p.val.val-1 := by
    change Fintype.card {z : Fin p.val.val // ¬z=a p.val}=_
    rw [Fintype.card_subtype_compl]
    simp
  have bound := Fintype.card_le_of_injective f inj
  have prodEq := Finset.prod_attach s (fun p : Nat.Primes => p.val-1)
  simpa [S,Fintype.card_prod,Fintype.card_pi,card,prodEq,allowed] using bound
end PrimeArray.Density
