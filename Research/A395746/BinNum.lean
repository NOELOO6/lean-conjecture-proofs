-- Credit: @NOELOO6 with Codex.
-- Reciprocal-sum estimates for A395746, conditional on a counting bound.
-- Follows reduction R1 by @lettucrisp, with H1 proved by @Jakeybakeypants.
-- Check with Lean 4.33.1 and matching Mathlib. This file does not prove H2.
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace BinSieve
theorem cubicBound (j m : ℚ) (hj : 43 ≤ j)
    (h : (m-3)^4 ≤ (j^4)^3/2+12+12*m*(j^4)^2) : m ≤ j^3 := by
  by_contra! hn
  have J : 43^3 ≤ j^3 := by gcongr
  have M : 1000 ≤ m := by linarith
  have h1 : (j^3)^4 ≤ m^4 := by gcongr
  have h2 : 43*m*j^8 ≤ m^4 := calc
    _ ≤ j*m*j^8 := by gcongr
    _ = m*(j^3)^3 := by ring
    _ ≤ m*m^3 := by gcongr
    _ = m^4 := by ring
  have h3 : (99*m/100)^4 ≤ (m-3)^4 := by gcongr; linarith
  have h4 : (1000:ℚ)^4 ≤ m^4 := by gcongr
  nlinarith only [h,h1,h2,h3,h4]

theorem termBound (j : ℚ) (hj : 2 ≤ j) :
    (j+1)^3*(1/j^4-1/(j+1)^4) ≤ 4/(j-1)-4/j := by
  have hp : 0 < j-1 := by linarith
  field_simp
  nlinarith [show 0 ≤ j^3 by positivity]

theorem endpoint (j : ℚ) (hj : 2 ≤ j) : (j+1)^3 / j^4 ≤ 4/j := by
  field_simp
  nlinarith [show 0 ≤ j^2*(j-2) by positivity]
end BinSieve

namespace BinSieve
open Finset
private def cap (s : Finset ℕ) (j : ℕ) : ℚ :=
  ∑ p ∈ s, 1 / max (p:ℚ) ((j:ℚ)^4)

private theorem cap_step (s : Finset ℕ) (j : ℕ) (hj : 43 ≤ j)
    (h : (s.filter (· ≤ (j+1)^4)).card ≤ (j+1)^3) :
    cap s j - cap s (j+1) ≤ 4/((j:ℚ)-1)-4/j := by
  have J : (2:ℚ) ≤ j := by exact_mod_cast (show 2 ≤ j by omega)
  have P : 0 < (j:ℚ)^4 := by positivity
  have L : (j:ℚ)^4 ≤ ((j:ℚ)+1)^4 := by gcongr; linarith
  let D := 1/(j:ℚ)^4 - 1/((j:ℚ)+1)^4
  have D0 : 0 ≤ D := sub_nonneg.mpr (one_div_le_one_div_of_le P L)
  have H : ((s.filter (· ≤ (j+1)^4)).card : ℚ) ≤ ((j:ℚ)+1)^3 := by exact_mod_cast h
  calc
    _ ≤ ∑ p ∈ s, (if p ≤ (j+1)^4 then D else 0) := by
      simp only [cap, Nat.cast_add, Nat.cast_one, ← sum_sub_distrib]
      apply sum_le_sum
      intro p _
      split
      · rename_i e
        have E : (p:ℚ) ≤ ((j:ℚ)+1)^4 := by exact_mod_cast e
        rw [max_eq_right E]
        exact sub_le_sub_right (one_div_le_one_div_of_le P (le_max_right _ _)) _
      · rename_i e
        have E : ((j:ℚ)+1)^4 ≤ p := by exact_mod_cast le_of_not_ge e
        rw [max_eq_left E, max_eq_left (L.trans E), sub_self]
    _ = ((s.filter (· ≤ (j+1)^4)).card : ℚ) * D := by
      rw [← sum_filter, sum_const,nsmul_eq_mul]
    _ ≤ ((j:ℚ)+1)^3 * D := mul_le_mul_of_nonneg_right H D0
    _ ≤ _ := termBound j J

theorem tailBound (s : Finset ℕ) (hp : ∀ p ∈ s, 43^4 ≤ p)
    (h : ∀ j : ℕ, 43 ≤ j → (s.filter (· ≤ j^4)).card ≤ j^3) :
    ∑ p ∈ s, 1/(p:ℚ) ≤ 4/42 := by
  have H : ∀ b : ℕ, ∀ j : ℕ, 43 ≤ j → s.card ≤ j+b → cap s j ≤ 4/((j:ℚ)-1) := by
    intro b
    induction b with
    | zero =>
      intro j hj hc
      have J : (2:ℚ) ≤ j := by exact_mod_cast (show 2 ≤ j by omega)
      have Hc : (s.card:ℚ) ≤ j := by exact_mod_cast (show s.card ≤ j by omega)
      have hm : 0 < (j:ℚ)-1 := by linarith
      calc
        _ ≤ ∑ _p ∈ s, 1/(j:ℚ)^4 := sum_le_sum fun _ _ =>
            one_div_le_one_div_of_le (by positivity) (le_max_right _ _)
        _ = (s.card:ℚ)/(j:ℚ)^4 := by rw [sum_const,nsmul_eq_mul,mul_one_div]
        _ ≤ ((j:ℚ)+1)^3/(j:ℚ)^4 := by gcongr; nlinarith [show 0 ≤ (j:ℚ)^3 by positivity]
        _ ≤ 4/j := endpoint j J
        _ ≤ _ := by gcongr; linarith
    | succ b ih =>
      intro j hj hc
      have H1 := ih (j+1) (by omega) (by omega)
      rw [Nat.cast_add,Nat.cast_one,add_sub_cancel_right] at H1
      linarith only [H1, cap_step s j hj (h (j+1) (by omega))]
  have eq : cap s 43 = ∑ p ∈ s, 1/(p:ℚ) := by
    apply sum_congr rfl
    intro p hps
    rw [max_eq_left (by exact_mod_cast hp p hps)]
  have HH := H s.card 43 (by omega) (by omega)
  rw [eq] at HH
  norm_num at HH ⊢
  exact HH
end BinSieve

namespace BinSieve
open Finset

private def R (n : ℕ) : ℚ := 1/(n:ℚ)
private def H (n : ℕ) : ℚ := ∑ i ∈ range n, R i
private theorem Hs (n : ℕ) : H (n+1) = H n + R n := sum_range_succ _ _
private theorem half (n : ℕ) (hn : 0 < n) : R (2*n) + R (2*n+1) ≤ R n := by
  unfold R
  push_cast
  have h : (0:ℚ) < n := by exact_mod_cast hn
  field_simp
  linarith

private theorem dyad (n j : ℕ) (hn : 0 < n) :
    H (2*(n+j)) - H (2*n) ≤ H (n+j) - H n := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [show n+(j+1)=n+j+1 by omega, show 2*(n+j+1)= (2*(n+j)+1)+1 by omega,
      Hs (2*(n+j)+1),Hs (2*(n+j)),Hs (n+j)]
    linarith only [ih,half (n+j) (by omega)]

private theorem hstep (n : ℕ) (hn : 0 < n) :
    H (4*n) - H (2*n) ≤ H (2*n) - H n := by
  simpa only [show n+n=2*n by omega,show 2*(2*n)=4*n by omega] using dyad n n hn

set_option maxRecDepth 4000 in
private theorem h16 : H 16 ≤ 332/100 ∧ H 32 - H 16 ≤ 71/100 := by
  norm_num [H,R,sum_range_succ]

theorem harmonicBound : ∑ i ∈ range 4096, 1/(i:ℚ) ≤ 9 := by
  change H 4096 ≤ _
  have a := hstep 16 (by decide)
  have b := hstep 32 (by decide)
  have c := hstep 64 (by decide)
  have d := hstep 128 (by decide)
  have e := hstep 256 (by decide)
  have f := hstep 512 (by decide)
  have g := hstep 1024 (by decide)
  norm_num only [Nat.reduceMul] at a b c d e f g
  linarith only [h16.1,h16.2,a,b,c,d,e,f,g]
end BinSieve
namespace BinSieve
open Finset

private def A1 : Finset ℕ := {73, 97, 193, 241, 313, 337, 409, 433, 457, 577, 601, 673, 769}
private def B1 : Finset ℕ := {1, 73, 97, 121, 169, 193, 241, 289, 313, 337, 361, 409, 433, 457, 481, 529, 577, 601, 649, 673, 697, 769, 793, 817}
set_option maxRecDepth 4000 in
set_option maxHeartbeats 2000000 in
private theorem memA1 (i : ℕ) (h : i < 35) (hp : (24*i+1).Prime) :
    24*i+1 ∈ A1 := by
  interval_cases i <;> first | decide | norm_num at hp

set_option maxRecDepth 4000 in
private theorem memB1 (i : ℕ) (h : i < 35)
    (h5 : (24*i+1)%5 ≠ 0) (h7 : (24*i+1)%7 ≠ 0) :
    24*i+1 ∈ B1 := by
  interval_cases i <;> first | decide | contradiction

set_option maxRecDepth 4000 in
private theorem cardB1 : B1.card = 24 := by decide

set_option maxRecDepth 4000 in
set_option maxHeartbeats 1000000 in
private theorem sumA1 : ∑ i ∈ A1, R i ≤ 53/1000 := by
  norm_num [A1,R, sum_insert]


private def A17 : Finset ℕ := {17, 41, 89, 113, 137, 233, 257, 281, 353, 401, 449, 521, 569, 593, 617, 641, 761, 809}
private def B17 : Finset ℕ := {17, 41, 89, 113, 137, 209, 233, 257, 281, 353, 377, 401, 449, 473, 521, 569, 593, 617, 641, 689, 713, 737, 761, 809}
set_option maxRecDepth 4000 in
set_option maxHeartbeats 2000000 in
private theorem memA17 (i : ℕ) (h : i < 35) (hp : (24*i+17).Prime) :
    24*i+17 ∈ A17 := by
  interval_cases i <;> first | decide | norm_num at hp

set_option maxRecDepth 4000 in
private theorem memB17 (i : ℕ) (h : i < 35)
    (h5 : (24*i+17)%5 ≠ 0) (h7 : (24*i+17)%7 ≠ 0) :
    24*i+17 ∈ B17 := by
  interval_cases i <;> first | decide | contradiction

set_option maxRecDepth 4000 in
private theorem cardB17 : B17.card = 24 := by decide

set_option maxRecDepth 4000 in
set_option maxHeartbeats 1000000 in
private theorem sumA17 : ∑ i ∈ A17, R i ≤ 141/1000 := by
  norm_num [A17,R, sum_insert]

end BinSieve
namespace BinSieve
open Finset

private theorem Rpos (p : ℕ) : 0 ≤ R p := by unfold R; positivity
private theorem small_aux (c : ℕ) (A B : Finset ℕ)
    (hA : ∀ i < 35, (24*i+c).Prime → 24*i+c ∈ A)
    (hB : ∀ i < 35, (24*i+c)%5 ≠ 0 → (24*i+c)%7 ≠ 0 → 24*i+c ∈ B)
    (hb : B.card = 24) (s : Finset ℕ)
    (hs : ∀ p ∈ s, p.Prime ∧ p%24=c ∧ p<43^4) :
    ∑ p ∈ s, R p ≤ (∑ p ∈ A, R p) + 9/35 := by
  let T (j : ℕ) := s.filter (fun p => p/840=j)
  have T0 : T 0 ⊆ A := by
    intro p h
    obtain ⟨hm,hj⟩ := mem_filter.mp h
    obtain ⟨hp,e,_⟩ := hs p hm
    have E : 24*(p/24)+c=p := by omega
    simpa [E] using hA (p/24) (by omega) (E.symm ▸ hp)
  have tj (j : ℕ) (hj : j ≠ 0) : (T j).card ≤ 24 := by
    have sub : T j ⊆ B.image (fun i => 840*j+i) := by
      intro p h
      obtain ⟨hm,hj'⟩ := mem_filter.mp h
      obtain ⟨hp,e,_⟩ := hs p hm
      have nd (t : ℕ) (ht : 2 ≤ t) (hu : t < 840) : p%t ≠ 0 := by
        intro eq
        have := hp.eq_one_or_self_of_dvd t (Nat.dvd_of_mod_eq_zero eq)
        omega
      have h5 := nd 5 (by decide) (by decide)
      have h7 := nd 7 (by decide) (by decide)
      have E : 24*(p%840/24)+c=p%840 := by omega
      apply mem_image.mpr
      refine ⟨p%840,?_,by omega⟩
      rw [← E]
      refine hB _ (by omega) ?_ ?_ <;> rw [E] <;> omega
    exact (card_le_card sub).trans (card_image_le.trans_eq hb)
  have tbound (j : ℕ) : ∑ p ∈ T j, R p ≤
      (if j=0 then ∑ p ∈ A,R p else 0) + R j / 35 := by
    by_cases hj : j=0
    · subst j
      simp only [if_true,show R 0 = 0 by norm_num [R],zero_div,add_zero]
      exact sum_le_sum_of_subset_of_nonneg T0 (fun p _ _ => Rpos p)
    rw [if_neg hj,zero_add]
    calc
      _ ≤ ∑ _p ∈ T j, R (840*j) := by
        apply sum_le_sum
        intro p h
        have e := (mem_filter.mp h).2
        have E : 840*j ≤ p := by omega
        apply one_div_le_one_div_of_le (by positivity)
        exact_mod_cast E
      _ = ((T j).card:ℚ) * R (840*j) := by rw [sum_const,nsmul_eq_mul]
      _ ≤ 24 * R (840*j) := mul_le_mul_of_nonneg_right (by exact_mod_cast tj j hj) (Rpos _)
      _ = R j / 35 := by unfold R; push_cast; ring
  have hall : ∀ p ∈ s, p/840 ∈ range 4096 := by
    intro p h
    have := (hs p h).2.2
    norm_num only [Nat.reducePow] at this
    apply mem_range.mpr
    omega
  calc
    _ = ∑ j ∈ range 4096, ∑ p ∈ T j, R p := (sum_fiberwise_of_maps_to hall R).symm
    _ ≤ ∑ j ∈ range 4096, ((if j=0 then ∑ p ∈ A,R p else 0) + R j / 35) :=
      sum_le_sum (fun j _ => tbound j)
    _ = (∑ p ∈ A,R p) + H 4096 / 35 := by
      simp only [div_eq_mul_inv]
      rw [sum_add_distrib, ← sum_mul, sum_ite_eq']
      simp only [mem_range,Nat.zero_lt_succ,if_true,H]
    _ ≤ _ := by
      have hr : H 4096 ≤ 9 := harmonicBound
      linarith only [hr]
end BinSieve
namespace BinSieve
open Finset
theorem dominantBound (s : Finset ℕ) (p₀ c : ℕ) (hc : c=1 ∨ c=17)
    (hs : ∀ p ∈ s, p.Prime ∧ p%24=c)
    (h : ∀ j : ℕ, 43 ≤ j → ((s.erase p₀).filter (· ≤ j^4)).card ≤ j^3) :
    ∑ p ∈ s, 1/(p:ℚ) ≤ if c=1 then 407/1000 else 495/1000 := by
  let S := s.filter (· < 43^4)
  let T := s.filter (fun p => ¬p < 43^4)
  have E : (∑ p ∈ S, R p) + (∑ p ∈ T, R p) = (∑ p ∈ s, R p) :=
    sum_filter_add_sum_filter_not s _ R
  have hS : ∀ p ∈ S, p.Prime ∧ p%24=c ∧ p<43^4 := by
    intro p hm
    obtain ⟨h₁,h₂⟩ := mem_filter.mp hm
    exact ⟨(hs p h₁).1,(hs p h₁).2,h₂⟩
  have hT : ∀ p ∈ T, 43^4 ≤ p := fun p hp => le_of_not_gt (mem_filter.mp hp).2
  have HT : ∑ p ∈ T.erase p₀, R p ≤ 4/42 := by
    apply tailBound _ (fun p hp => hT p (mem_of_mem_erase hp))
    intro j hj
    apply le_trans (card_le_card ?_) (h j hj)
    intro p hm
    simp only [mem_filter,mem_erase,T] at hm ⊢
    tauto
  have htotal : ∑ p ∈ T, R p ≤ 4/42 + 1/10000 := by
    by_cases hp : p₀ ∈ T
    · have hP : (10000:ℚ) ≤ p₀ := by
        exact_mod_cast (show 10000 ≤ p₀ from (by norm_num : 10000 ≤ 43^4).trans (hT p₀ hp))
      have H0 : R p₀ ≤ 1/10000 := one_div_le_one_div_of_le (by norm_num) hP
      linarith only [HT,H0,sum_erase_add T R hp]
    · rw [erase_eq_self.mpr hp] at HT
      linarith only [HT]
  change ∑ p ∈ s, R p ≤ _
  rcases hc with rfl | rfl
  · rw [if_pos rfl]
    linarith only [E,htotal,small_aux _ _ _ memA1 memB1 cardB1 S hS,sumA1]
  · rw [if_neg (by decide)]
    linarith only [E,htotal,small_aux _ _ _ memA17 memB17 cardB17 S hS,sumA17]
end BinSieve
namespace BinSieve
open Finset
private def sq (p : ℕ) : ℚ := 1/(p:ℚ)^2
private theorem sq_tail (s : Finset ℕ) (n : ℕ) (hn : 2 ≤ n)
    (hs : ∀ p ∈ s, p%4=1 ∧ 4*n ≤ p) :
    ∑ p ∈ s, sq p ≤ 1/(16*((n:ℚ)-1)) := by
  induction s using Finset.strongInduction generalizing n with
  | H s ih =>
    have N : (2:ℚ) ≤ n := by exact_mod_cast hn
    have nm : 0 < (n:ℚ)-1 := by linarith
    by_cases ne : s.Nonempty
    swap
    · rw [not_nonempty_iff_eq_empty.mp ne,sum_empty]
      positivity
    let p := s.min' ne
    have hp : p ∈ s := s.min'_mem ne
    let j := p/4
    have hj : n ≤ j := by have := hs p hp; unfold j; omega
    have J : (n:ℚ) ≤ j := by exact_mod_cast hj
    have jpos : (0:ℚ) < j := by linarith
    have jm : 0 < (j:ℚ)-1 := by linarith
    have ht : ∀ x ∈ s.erase p, x%4=1 ∧ 4*(j+1) ≤ x := by
      intro x hx
      obtain ⟨e,hm⟩ := mem_erase.mp hx
      have hx' := hs x hm
      have hp' := hs p hp
      have le : p ≤ x := min'_le s x hm
      unfold j
      omega
    have H1 := ih _ (erase_ssubset hp) (j+1) (by omega) ht
    rw [Nat.cast_add,Nat.cast_one,add_sub_cancel_right] at H1
    have H2 : sq p ≤ 1/(16*((j:ℚ)-1))-1/(16*(j:ℚ)) := by
      have eq : p=4*j+1 := by have := hs p hp; unfold j; omega
      rw [eq,sq]
      push_cast
      field_simp
      nlinarith
    have H3 : 1/(16*((j:ℚ)-1)) ≤ 1/(16*((n:ℚ)-1)) := by gcongr
    linarith only [H1,H2,H3,sum_erase_add s sq hp]

theorem squareBound (s : Finset ℕ) (hs : ∀ p ∈ s, p.Prime ∧ p%4=1) :
    ∑ p ∈ s, 1/(p:ℚ)^2 ≤ 72/1000 := by
  have HH : ∑ p ∈ s.erase 5, sq p ≤ 1/(16*((3:ℚ)-1)) := by
    apply sq_tail _ 3 (by decide)
    intro p h
    obtain ⟨e,hm⟩ := mem_erase.mp h
    obtain ⟨hp,hc⟩ := hs p hm
    have hn := hp.two_le
    have h9 : p ≠ 9 := by rintro rfl; norm_num at hp
    omega
  change ∑ p ∈ s, sq p ≤ _
  by_cases hp : 5 ∈ s
  · have E := sum_erase_add s sq hp
    have H5 : sq 5 = 1/25 := by norm_num [sq]
    linarith only [HH,E,H5]
  · rw [erase_eq_self.mpr hp] at HH
    linarith only [HH]
end BinSieve
#print axioms BinSieve.dominantBound
#print axioms BinSieve.squareBound
