module

public import Conjectures.DenseDivisorAverages
public import Conjectures.StaircaseHeights

/-! # Integer diagonal sections of the original consecutive-partition paths -/
@[expose] public section
namespace Conjectures.DenseDivisors
open Finset

def leftEnd (n d : ℕ) : ℤ := (d:ℤ)-2*((n/d:ℕ):ℤ)

def rightEnd (n d : ℕ) := -leftEnd n (oddPart n/d)

def band (n d : ℕ) (t : ℤ) : ℤ := if leftEnd n d<2*t ∧ 2*t<rightEnd n d then 1 else 0

theorem quot_pair {n d : ℕ} (hd : d∈oddDiv n) : n/d=2^(n.factorization 2)*(oddPart n/d) := by
  have h := mem_filter.mp hd
  have div := Nat.dvd_ordCompl_of_dvd_not_dvd (Nat.mem_divisors.mp h.1).1 h.2
  unfold oddPart
  rw [←Nat.mul_div_assoc _ div];exact congrArg (·/d) (Nat.ordProj_mul_ordCompl_eq_self n 2).symm

theorem band_ends {n d : ℕ} (hd : d∈oddDiv n) :
    rightEnd n d-leftEnd n d=(scale n:ℤ)*((d:ℤ)+(oddPart n/d:ℕ)) := by
  have h := quot_pair hd
  have c := quot_pair (odd_partner_mem hd)
  rw [odd_invol hd] at c
  have pos : 0<2^(n.factorization 2+1) := by positivity
  unfold scale
  rw [Nat.cast_sub pos]
  simp only [rightEnd,leftEnd,h,c,
    Nat.cast_mul,Nat.cast_one,Nat.cast_pow,Nat.cast_ofNat,pow_succ]
  ring

theorem band_pos {n d : ℕ} (hd : d∈oddDiv n) : leftEnd n d<rightEnd n d := by
  have dp := Nat.pos_of_mem_divisors (mem_filter.mp hd).1
  have e := band_ends hd
  have sc : 0<scale n := by
    unfold scale;rw [pow_succ]
    have hh : 0<2^(n.factorization 2) := Nat.two_pow_pos _
    omega
  have h : (0:ℤ)<(scale n:ℤ)*((d:ℤ)+(oddPart n/d:ℕ)) := by positivity
  omega

theorem reflect_sum {M : Type*} [AddCommMonoid M] (n : ℕ) (f : ℕ → M) :
    (∑ d∈oddDiv n,f (oddPart n/d))=∑ d∈oddDiv n,f d := by
  apply sum_bij' (fun d _ => oddPart n/d) (fun d _ => oddPart n/d)
  · exact fun _ h => odd_partner_mem h
  · exact fun _ h => odd_partner_mem h
  · exact fun _ h => odd_invol h
  · exact fun _ h => odd_invol h
  · intro _ _;rfl

theorem layer_width (n t : ℕ) :
    (Conjectures.DivisorStaircase.yVertex (n+1) t:ℤ)-Conjectures.DivisorStaircase.yVertex n t=
    ∑ d∈oddDiv (n+1),band (n+1) d t := by
  rw [Conjectures.DivisorStaircase.ordinate,Conjectures.DivisorStaircase.ordinate,
    Conjectures.DivisorStaircase.width_sum,Conjectures.DivisorStaircase.width_sum,
    sum_Icc_succ_top (by omega),add_sub_cancel_left]
  let N := n+1
  have doeq : (N.divisors.filter Odd)=oddDiv N := by ext d;simp only [oddDiv,mem_filter,Nat.odd_iff];constructor <;> rintro ⟨h,a⟩ <;> exact ⟨h,by omega⟩
  change (∑ d∈N.divisors.filter Odd,Conjectures.DivisorStaircase.factorWidth t d (N/d))=_
  rw [doeq]
  let lo := fun d => if leftEnd N d< -2*(t:ℤ) then (1:ℤ) else 0
  let hi := fun d => if 2*(t:ℤ)<leftEnd N d then (1:ℤ) else 0
  have single (d : ℕ) (hd : d∈oddDiv N) : Conjectures.DivisorStaircase.factorWidth t d (N/d)=lo d-hi d := by
    have oh := (mem_filter.mp hd).2
    rw [Conjectures.DivisorStaircase.width_term (Nat.odd_iff.mpr (by omega))]
    dsimp [lo,hi,leftEnd]
    split_ifs <;> omega
  have joint (d : ℕ) (hd : d∈oddDiv N) : band N d t=lo (oddPart N/d)-hi d := by
    have le := band_pos hd
    have odd := (mem_filter.mp hd).2
    have ne : leftEnd N d≠2*(t:ℤ) := by unfold leftEnd;omega
    unfold band lo hi rightEnd at *
    split_ifs <;> omega
  change _=∑ d∈oddDiv N,band N d t
  rw [sum_congr rfl single,sum_congr rfl joint,sum_sub_distrib,sum_sub_distrib,reflect_sum N lo]

theorem band_reflect {n d : ℕ} (hd : d∈oddDiv n) (t : ℤ) :
    band n d (-t)=band n (oddPart n/d) t := by
  unfold band rightEnd;rw [odd_invol hd];split_ifs <;> omega

noncomputable def cells (n d : ℕ) := Icc ((leftEnd n d+1)/2) ((rightEnd n d-1)/2)

theorem mem_cells (n d : ℕ) (t : ℤ) (hd : d∈oddDiv n) :
    t∈cells n d ↔ leftEnd n d<2*t ∧ 2*t<rightEnd n d := by
  have a := (mem_filter.mp hd).2
  have b := (mem_filter.mp (odd_partner_mem hd)).2
  simp only [cells,mem_Icc,leftEnd,rightEnd];omega

theorem cells_size {n d : ℕ} (hd : d∈oddDiv n) :
    2*((cells n d).card:ℤ)=(scale n:ℤ)*((d:ℤ)+(oddPart n/d:ℕ)) := by
  have h := band_pos hd
  have a := (mem_filter.mp hd).2
  have b := (mem_filter.mp (odd_partner_mem hd)).2
  rw [←band_ends hd,cells,Int.card_Icc]
  simp only [rightEnd,leftEnd] at *;omega

end Conjectures.DenseDivisors
