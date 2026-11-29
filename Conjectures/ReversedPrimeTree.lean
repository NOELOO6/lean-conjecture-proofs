module

public import Conjectures.ReversedDyadicBlocks
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Infinite
public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Order.Filter.Cofinite

/-! # A constructive recursion in the chronological order of A359416 -/
@[expose] public section
namespace Conjectures.ReverseDoudna
open Finset Filter
noncomputable section

def usable (s : Finset ℕ) (x m : ℕ) : Prop := m ∉ s ∧ ∃ p, p.Prime ∧ p≠2 ∧ m=x*p

open Classical in
def next (s : Finset ℕ) (x : ℕ) : ℕ :=
  if h : ∃ m, usable s x m then Nat.find h else 0

/-- Chronological times increase inside a block while the displayed indices decrease. -/
def value (t : ℕ) : ℕ :=
  if hz : t=0 then 0 else if he : t=base t then t else if hp : mirror (t-base t)<t then
    next (Finset.univ.image (fun i : Fin t => value i.val)) (value (mirror (t-base t))) else 0
termination_by t
decreasing_by
  all_goals first | exact Fin.isLt _ | exact hp

def sequence (n : ℕ) := value (mirror n)

def seen (t : ℕ) := Finset.univ.image (fun i : Fin t => value i.val)

theorem mem_seen {m t : ℕ} : m ∈ seen t ↔ ∃ i<t, value i=m := by
  simp only [seen,mem_image,mem_univ,true_and]
  exact ⟨fun ⟨i,h⟩ => ⟨i,i.isLt,h⟩,fun ⟨i,hi,h⟩ => ⟨⟨i,hi⟩,h⟩⟩

theorem value_zero : value 0=0 := by rw [value]; rfl

theorem value_power (d : ℕ) : value (2^d)=2^d := by
  rw [value,base_pow]
  simp [Nat.ne_of_gt (Nat.pow_pos (by decide : 0<2))]

theorem value_rest {t : ℕ} (ht : 0<t) (he : t≠base t) :
    value t = next (seen t) (value (mirror (t-base t))) := by
  rw [value,dif_neg ht.ne',dif_neg he,dif_pos (parent_lt ht he)]
  rfl

private theorem next_spec (s : Finset ℕ) {x : ℕ} (hx : 0<x) :
    usable s x (next s x) ∧ ∀ m, usable s x m → next s x ≤ m := by
  classical
  obtain ⟨p,hp,hprime⟩ := Nat.exists_infinite_primes (s.sup id+3)
  have hb : p ≤ x*p := Nat.le_mul_of_pos_left _ hx
  have ex : ∃ m, usable s x m := ⟨x*p,fun h => by
    have : x*p ≤ s.sup id := Finset.le_sup (f:=id) h
    omega,p,hprime,by omega,rfl⟩
  rw [next,dif_pos ex]
  exact ⟨Nat.find_spec ex,fun _ h => Nat.find_min' ex h⟩

theorem value_pos {t : ℕ} (ht : 0<t) : 0<value t := by
  induction t using Nat.strong_induction_on with
  | h t ih =>
    by_cases he : t=base t
    · rw [value,dif_neg ht.ne',dif_pos he]; exact ht
    · have hb := base_le ht
      have hpos := ih _ (parent_lt ht he) (mirror_pos (by omega))
      obtain ⟨p,hp,_,e⟩ := (next_spec (seen t) hpos).1.2
      rw [value_rest ht he,e]
      exact Nat.mul_pos hpos hp.pos

theorem step {t : ℕ} (ht : 0<t) (he : t≠base t) :
    usable (seen t) (value (mirror (t-base t))) (value t) ∧
    ∀ m, usable (seen t) (value (mirror (t-base t))) m → value t ≤ m := by
  have hb := base_le ht
  rw [value_rest ht he]
  exact next_spec _ (value_pos (mirror_pos (by omega)))

theorem fixed {t : ℕ} (he : t=base t) : value t=t := by
  calc value t = value (2^Nat.log 2 t) := congrArg value he
       _ = _ := (value_power _).trans he.symm

theorem power_preimage {i d : ℕ} (h : value i=2^d) : i=2^d := by
  rcases Nat.eq_zero_or_pos i with rfl|hi
  · rw [value_zero] at h
    exact h
  by_cases e : i=base i
  · rwa [fixed e] at h
  obtain ⟨p,hp,hp2,he⟩ := (step hi e).1.2
  have hd : p ∣ 2^d := h ▸ he ▸ dvd_mul_left _ _
  exact (hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp (hp.dvd_of_dvd_pow hd))).elim

theorem fresh {i t : ℕ} (hit : i<t) : value i≠value t := by
  intro eq
  have ht : 0<t := by omega
  by_cases he : t=base t
  · rw [fixed he] at eq
    have h : i=base t := power_preimage (eq.trans he)
    omega
  · exact (step ht he).1.1 (mem_seen.mpr ⟨i,hit,eq⟩)

theorem value_injective : Function.Injective value := by
  intro i j eq
  rcases lt_trichotomy i j with h|h|h
  · exact (fresh h eq).elim
  · exact h
  · exact (fresh h eq.symm).elim

end
end Conjectures.ReverseDoudna
