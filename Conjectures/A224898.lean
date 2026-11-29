/-
Beck’s signed count of gap partitions

Does the signed count of gap-restricted partitions give Beck’s proposed sequence?

George Beck proposed that a(n+1) equals the number of even-length partitions of n minus
the number of odd-length partitions of n, with parts at least two and gaps at least two.
At n = 1 both partition counts vanish, while a(2) = −1. The identity holds at degree n
for every n ≥ 0.

Lean proves the corrected identity from the original generating series and actual lists
of parts. Subtracting the minimum staircase leaves one free integer per gap, so the
series for exactly m parts is x^(m(m+1)) divided by the product of 1−x^j for j from 1
through m. The proof also verifies that every coefficient stabilizes in the infinite sum.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A224898.md
-/

module

public import Conjectures.GapPartitions

/-! # Beck’s signed partition counts and the index shift

The coefficient in degree n is the number of even-length gap partitions
of n minus the number of odd-length ones. Both OEIS counting sequences
start at zero. The proposed shift by one already fails at n = 1.
-/

@[expose] public section
namespace Conjectures.GapPartitions
open PowerSeries Finset
open scoped PowerSeries
noncomputable section

def Parts (n p : ℕ) := {L : List ℕ // gaps 0 L ∧ L.sum=n ∧ L.length%2=p}
def Slot (m n p : ℕ) := {x : Dials m // mass m x=n ∧ m%2=p}

instance slotFinite (m n p : ℕ) : Finite (Slot m n p) := Finite.of_injective
  (fun t => (⟨t.val,t.2.1⟩ : Fibre m n)) (fun _ _ eq => Subtype.ext (congrArg (fun u : Fibre m n => u.val) eq))

def assemble (n p : ℕ) (z : Σ i : Fin (n+1),Slot i.val n p) : Parts n p :=
  ⟨decode z.1.val 0 z.2.val,(decoding ..).2.1,by
    rw [(decoding ..).2.2,Nat.mul_zero,zero_add,z.2.2.1],by rw [(decoding ..).1,z.2.2.2]⟩

theorem assemble_bijective (n p : ℕ) : Function.Bijective (assemble n p) := by
  constructor
  · rintro ⟨a,u⟩ ⟨b,v⟩ h
    have e:=congrArg Subtype.val h
    change decode a.val 0 u.val=decode b.val 0 v.val at e
    have l:=congrArg List.length e
    rw [(decoding ..).1,(decoding ..).1] at l
    have ab:=Fin.ext l
    subst b
    exact congrArg (Sigma.mk a) (Subtype.ext (decode_inj _ _ e))
  · rintro ⟨L,hg,hs,hp⟩
    obtain ⟨t,ht⟩:=decode_exists L.length 0 L rfl hg
    have m:= (decoding L.length 0 t).2.2
    rw [ht,hs,Nat.mul_zero,zero_add] at m
    have b:=mass_length _ t
    let i : Fin (n+1) := ⟨L.length,by omega⟩
    exact ⟨⟨i,t,m.symm,hp⟩,Subtype.ext ht⟩

theorem parts_count (n p : ℕ) : Nat.card (Parts n p)=
    ∑ m∈range (n+1),if m%2=p then Nat.card (Fibre m n) else 0 := by
  rw [← Nat.card_congr (Equiv.ofBijective _ (assemble_bijective n p)),Nat.card_sigma,
    ← Fin.sum_univ_eq_sum_range]
  apply sum_congr rfl
  intro m _
  by_cases eq : m.val%2=p
  · rw [if_pos eq]
    exact Nat.card_congr (Equiv.subtypeEquivProp (by funext t; simp only [eq,and_true,eq_self]) :
      Slot m.val n p ≃ Fibre m.val n)
  · rw [if_neg eq]
    haveI : IsEmpty (Slot m.val n p) := ⟨fun t => eq t.2.2⟩
    simp

def partialSum (N : ℕ) : ℤ⟦X⟧ := ∑ m∈range (N+1),C ((-1:ℤ)^m)*terms m
def signedGF : ℤ⟦X⟧ := mk fun n => coeff n (partialSum n)

theorem fixed_coeff (m n : ℕ) : coeff n (terms m)=(Nat.card (Fibre m n):ℤ) := by
  rw [← fixed_length,Graded.series,coeff_mk]

theorem stable {n N : ℕ} (h : n≤N) : coeff n (partialSum N)=coeff n signedGF := by
  simp only [signedGF,coeff_mk,partialSum,map_sum,coeff_C_mul,fixed_coeff]
  symm
  apply sum_subset_zero_on_sdiff (range_mono (by omega : n+1≤N+1)) _ (fun _ _ => rfl)
  intro m hm
  have lt : n<m := by simp only [mem_sdiff,mem_range] at hm; omega
  haveI : IsEmpty (Fibre m n) := ⟨fun t => by have := mass_length _ t.val; have := t.2; omega⟩
  simp

theorem beck_unshifted (n : ℕ) : coeff n signedGF=
    (Nat.card (Parts n 0):ℤ)-(Nat.card (Parts n 1):ℤ) := by
  simp only [signedGF,coeff_mk,partialSum,map_sum,coeff_C_mul,fixed_coeff,parts_count,Nat.cast_sum,
    ← sum_sub_distrib]
  apply sum_congr rfl
  intro m _
  rcases Nat.even_or_odd m with even|odd
  · simp [Nat.even_iff.mp even,even.neg_one_pow]
  · simp [Nat.odd_iff.mp odd,odd.neg_one_pow]

theorem initial : coeff 0 signedGF=1 ∧ coeff 1 signedGF=0 ∧ coeff 2 signedGF= -1 := by
  norm_num [signedGF,partialSum,sum_range_succ,terms,prod_range_succ,coeff_X_pow_mul',ray,
    coeff_C_mul,coeff_expand,invOneSubPow_val_succ_eq_mk_add_choose,coeff_zero_eq_constantCoeff_apply]

theorem beck :
    (∀ n N : ℕ, n≤N → coeff n (partialSum N)=coeff n signedGF) ∧
    (∀ n : ℕ, coeff n signedGF=(Nat.card (Parts n 0):ℤ)-(Nat.card (Parts n 1):ℤ)) ∧
    coeff 1 signedGF≠(Nat.card (Parts 0 0):ℤ)-(Nat.card (Parts 0 1):ℤ) ∧
    coeff 2 signedGF≠(Nat.card (Parts 1 0):ℤ)-(Nat.card (Parts 1 1):ℤ) := by
  refine ⟨fun _ _ h => stable h,beck_unshifted,?_,?_⟩ <;>
    rw [← beck_unshifted] <;> have h:=initial <;> omega

#print axioms beck
end
end Conjectures.GapPartitions
