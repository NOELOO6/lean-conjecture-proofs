import OMAReductions.R_oeis_a395746_R1
-- Credit: @NOELOO6 with Codex.
/-!
Chai Wah Wu's A395746. Statement by @wtho704, reduction by @lettucrisp,
two-prime proof by @Jakeybakeypants. The three-or-more-prime proof below
builds on public restrictions discussed by @nijv, @perturbedmuffin and
@wtho704. It uses a new cubic character sieve and CRT inverse bound.
-/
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


namespace BinSieve
open Finset

theorem periodBound (f : ℕ → ℤ) (d : ℕ) (hd : 0<d)
    (hf : ∀ i, f (d+i) = f i) (he : ∑ i ∈ range d, f i = 0)
    (hb : ∀ i, f i ≤ 1) (N : ℕ) : ∑ i ∈ range N, f i ≤ d := by
  induction N using Nat.strong_induction_on with
  | h N ih =>
    by_cases h : N < d
    · calc
        _ ≤ ∑ _i ∈ range N, (1:ℤ) := sum_le_sum (fun i _ => hb i)
        _ ≤ _ := by simp; omega
    · have H := ih (N-d) (by omega)
      rw [show N=d+(N-d) by omega, sum_range_add, he,zero_add]
      simpa only [hf] using H

theorem momentBound (s : Finset ℕ) (f : ℕ → ℕ → ℤ) (L X : ℕ)
    (h : ∀ p ∈ s, ∀ q ∈ s, ∑ i ∈ range L, f p i * f q i ≤
        if p=q then (L:ℤ) else (X:ℤ)^2) :
    ∑ i ∈ range L, (∑ p ∈ s, f p i)^2 ≤ (s.card:ℤ)*L+(s.card:ℤ)^2*X^2 := by
  have E : (∑ i ∈ range L, (∑ p ∈ s, f p i)^2) =
      ∑ p ∈ s, ∑ q ∈ s, ∑ i ∈ range L, f p i*f q i := by
    simp only [pow_two,sum_mul,mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro p hp
    rw [sum_comm]
    simp only [mul_comm]
  rw [E]
  calc
    _ ≤ ∑ p ∈ s, ((L:ℤ)+ (s.card:ℤ)*X^2) := by
      apply sum_le_sum
      intro p hp
      calc
        _ ≤ ∑ q ∈ s, ((if p=q then (L:ℤ) else 0)+(X:ℤ)^2) := by
          apply sum_le_sum
          intro q hq
          refine le_trans (h p hp q hq) ?_
          split <;> linarith [sq_nonneg (X:ℤ)]
        _ = _ := by simp [sum_add_distrib,hp]
    _ = _ := by rw [sum_const,nsmul_eq_mul]; ring
end BinSieve
namespace BinSieve
open Finset
theorem tripleLower (s : Finset ℕ) (idx : Finset ℕ → ℕ)
    (inj : Set.InjOn idx (s.powersetCard 3))
    (F G : ℕ → ℤ) (L : ℕ)
    (good : ∀ t ∈ s.powersetCard 3, idx t < L ∧
      (F (idx t) = (s.card:ℤ)-3 ∨ G (idx t) = (s.card:ℤ)-3)) :
    (s.card.choose 3 : ℤ)*((s.card:ℤ)-3)^2 ≤
      (∑ i ∈ range L, (F i)^2) + ∑ i ∈ range L, (G i)^2 := by
  let S := s.powersetCard 3
  have sub : S.image idx ⊆ range L := by
    rintro x hx
    obtain ⟨t,ht,rfl⟩ := mem_image.mp hx
    exact mem_range.mpr (good t ht).1
  rw [← sum_add_distrib]
  calc
    _ = ∑ _t ∈ S, ((s.card:ℤ)-3)^2 := by simp [S]
    _ ≤ ∑ t ∈ S, (F (idx t)^2 + G (idx t)^2) := by
      apply sum_le_sum
      intro t ht
      rcases (good t ht).2 with eq | eq
      · rw [eq];exact le_add_of_nonneg_right (sq_nonneg _)
      · rw [eq];exact le_add_of_nonneg_left (sq_nonneg _)
    _ = ∑ i ∈ S.image idx, (F i ^ 2 + G i ^ 2) := by rw [sum_image inj]
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg sub (fun i _ _ => add_nonneg (sq_nonneg _) (sq_nonneg _))
end BinSieve
namespace BinSieve
private theorem choose3 (m : ℕ) (hm : 3 ≤ m) :
    6*(m.choose 3:ℚ) = (m:ℚ)*((m:ℚ)-1)*((m:ℚ)-2) := by
  have a := Nat.choose_succ_right_eq m 1
  have b := Nat.choose_succ_right_eq m 2
  simp only [Nat.reduceAdd,Nat.choose_one_right] at a b
  have A := congrArg (fun x : ℕ => (x:ℚ)) a
  have B := congrArg (fun x : ℕ => (x:ℚ)) b
  simp only [Nat.cast_mul,Nat.cast_ofNat,Nat.cast_sub (show 1 ≤ m by omega),
    Nat.cast_sub (show 2 ≤ m by omega),Nat.cast_one] at A B
  rw [← A]
  linarith only [B]
theorem sieveAlgebra (m L X : ℕ) (hm : 3 ≤ m) (hL : 24*L ≤ X^3+24)
    (H : (m.choose 3 : ℤ)*((m:ℤ)-3)^2 ≤ 2*((m:ℤ)*L+(m:ℤ)^2*X^2)) :
    ((m:ℚ)-3)^4 ≤ (X:ℚ)^3/2+12+12*m*(X:ℚ)^2 := by
  have A : (3:ℚ) ≤ m := by exact_mod_cast hm
  have Lb : (24:ℚ)*L ≤ (X:ℚ)^3+24 := by exact_mod_cast hL
  have B : (m.choose 3 : ℚ)*((m:ℚ)-3)^2 ≤ 2*((m:ℚ)*L+(m:ℚ)^2*X^2) := by
    exact_mod_cast H
  have pos : 0 ≤ (m:ℚ)-3 := by linarith
  have pos1 : 0 ≤ (m:ℚ)-1 := by linarith
  apply le_of_mul_le_mul_left _ (show (0:ℚ) < m by linarith)
  calc
    _ = (m:ℚ)*(m-3)*(m-3)*(m-3)^2 := by ring
    _ ≤ (m:ℚ)*(m-1)*(m-2)*(m-3)^2 := by gcongr <;> linarith
    _ = 6*(m.choose 3:ℚ)*((m:ℚ)-3)^2 := by rw [choose3 m hm]
    _ ≤ _ := by nlinarith only [B,mul_le_mul_of_nonneg_left Lb (show (0:ℚ) ≤ m by positivity)]
end BinSieve

namespace BinSieve
open Finset
noncomputable def sym (p n : ℕ) : ℤ :=
  if h : p.Prime then @legendreSym p ⟨h⟩ n else 0

theorem sym_char (p n : ℕ) [hp : Fact p.Prime] :
    sym p n = quadraticChar (ZMod p) n := by
  simp [sym,hp.out,legendreSym]

theorem sym_mul (p x y : ℕ) [Fact p.Prime] : sym p (x*y) = sym p x * sym p y := by
  simp only [sym_char,Nat.cast_mul,map_mul]

theorem sym_abs (p x : ℕ) [Fact p.Prime] : |sym p x| ≤ 1 := by
  rw [sym_char]
  by_cases h : (x:ZMod p)=0
  · simp [h]
  rcases quadraticChar_dichotomy h with a|a <;> simp [a]

private theorem affine (p c x y : ℕ) [Fact p.Prime] (h : (24:ZMod p) ≠ 0)
    (e : ((24*x+c:ℕ):ZMod p)=((24*y+c:ℕ):ZMod p)) : x ≡ y [MOD p] := by
  push_cast at e
  exact (ZMod.natCast_eq_natCast_iff _ _ _).mp (mul_left_cancel₀ h (add_right_cancel e))

theorem fullPeriod (p q c : ℕ) [P : Fact p.Prime] [Q : Fact q.Prime]
    (hp : (24:ZMod p) ≠ 0) (hq : (24:ZMod q) ≠ 0)
    (hp2 : p ≠ 2) (hc : p.Coprime q) :
    ∑ i ∈ range (p*q), sym p (24*i+c)*sym q (24*i+c) = 0 := by
  let f : Fin (p*q) → ZMod p × ZMod q := fun i =>
    (↑(24*i.val+c),↑(24*i.val+c))
  have inj : Function.Injective f := by
    intro x y e
    have a := affine p c x.val y.val hp (congrArg Prod.fst e)
    have b := affine q c x.val y.val hq (congrArg Prod.snd e)
    have d := (Nat.modEq_and_modEq_iff_modEq_mul hc).mp ⟨a,b⟩
    exact Fin.ext (by simpa [Nat.ModEq,Nat.mod_eq_of_lt x.isLt,Nat.mod_eq_of_lt y.isLt] using d)
  let E := Equiv.ofBijective f ((Fintype.bijective_iff_injective_and_card f).mpr
    ⟨inj,by simp [ZMod.card]⟩)
  let g : ZMod p × ZMod q → ℤ := fun x => quadraticChar (ZMod p) x.1 * quadraticChar (ZMod q) x.2
  have hpz : ∑ x : ZMod p, quadraticChar (ZMod p) x = 0 :=
    quadraticChar_sum_zero (by rw [ZMod.ringChar_zmod_n]; exact hp2)
  rw [← Fin.sum_univ_eq_sum_range]
  calc
    _ = ∑ x, g x := Fintype.sum_equiv E _ g (fun i => by simp [sym_char,E,g,f])
    _ = 0 := by
      rw [Fintype.sum_prod_type,sum_comm]
      simp only [g,← sum_mul,hpz,zero_mul,sum_const_zero]
end BinSieve
namespace BinSieve
open Finset
theorem sym_period (p q c i : ℕ) [Fact p.Prime] :
    sym p (24*(p*q+i)+c) = sym p (24*i+c) := by
  simp [sym_char]

theorem charMoment (s : Finset ℕ) (w : ℕ → ℤ) (L X c : ℕ)
    (hw : ∀ p ∈ s, |w p| ≤ 1)
    (hs : ∀ p ∈ s, p.Prime ∧ p ≤ X ∧ p ≠ 2 ∧ (24:ZMod p) ≠ 0) :
    ∑ i ∈ range L, (∑ p ∈ s, w p * sym p (24*i+c))^2
      ≤ (s.card:ℤ)*L+(s.card:ℤ)^2*X^2 := by
  apply momentBound s (fun p i => w p * sym p (24*i+c))
  intro p hps q hqs
  obtain ⟨hp,hx,hn,hc⟩ := hs p hps
  obtain ⟨hq,hy,_,hd⟩ := hs q hqs
  have : Fact p.Prime := ⟨hp⟩
  have : Fact q.Prime := ⟨hq⟩
  let f (i : ℕ) := (w p * sym p (24*i+c))*(w q * sym q (24*i+c))
  have hb (i : ℕ) : f i ≤ 1 := by
    apply le_trans (le_abs_self _)
    simp only [f,abs_mul]
    calc
      _ ≤ (1*1)*(1*1) := by
        gcongr <;> first | exact hw _ (by assumption) | exact sym_abs _ _
      _ = (1:ℤ) := by norm_num
  change ∑ i ∈ range L, f i ≤ _
  by_cases e : p=q
  · rw [if_pos e]
    simpa using sum_le_sum (s:=range L) (fun i _ => hb i)
  rw [if_neg e]
  have hf (i : ℕ) : f (p*q+i) = f i := by
    unfold f
    rw [sym_period p q, mul_comm p q, sym_period q p]
  have he : ∑ i ∈ range (p*q), f i = 0 := by
    have co : p.Coprime q := (Nat.coprime_primes hp hq).mpr e
    have eq (i : ℕ) : f i = (w p*w q)*(sym p (24*i+c)*sym q (24*i+c)) := by
      unfold f; ring
    simp only [eq,← mul_sum, fullPeriod p q c hc hd hn co, mul_zero]
  refine (periodBound f (p*q) (Nat.mul_pos hp.pos hq.pos) hf he hb L).trans ?_
  rw [pow_two]
  exact_mod_cast Nat.mul_le_mul hx hy
end BinSieve

namespace BinSieve
open Finset
private def val3 (t : Finset ℕ) := ∏ p ∈ t, p
private theorem subset_prod {s t : Finset ℕ} (hs : ∀ p ∈ s, p.Prime) (ht : ∀ p ∈ t, p.Prime)
    (h : val3 s = val3 t) : s ⊆ t := by
  intro p hp
  have D : p ∣ val3 t := h ▸ dvd_prod_of_mem (fun p => p) hp
  obtain ⟨q,hq,hd⟩ := ((hs p hp).prime.dvd_finsetProd_iff _).mp D
  have e := (ht q hq).eq_one_or_self_of_dvd p hd
  simpa only [e.resolve_left (hs p hp).ne_one] using hq

private theorem tripleResidue (c : ℕ) (hc : c=1 ∨ c=17)
    (t : Finset ℕ) (ht : t.card=3) (hs : ∀ p ∈ t, p%24=c) :
    val3 t % 24 = c := by
  obtain ⟨a,b,d,ab,ad,bd,rfl⟩ := card_eq_three.mp ht
  have A : a%24=c := hs a (by simp)
  have B : b%24=c := hs b (by simp)
  have D : d%24=c := hs d (by simp)
  simp only [val3,prod_insert (by simp [ab,ad] : a ∉ ({b,d}:Finset ℕ)),
    prod_insert (by simp [bd] : b ∉ ({d}:Finset ℕ)),prod_singleton]
  rw [Nat.mul_mod,Nat.mul_mod b d,A,B,D]
  rcases hc with rfl|rfl <;> decide

private theorem characterProd (s : Finset ℕ) (w : ℕ → ℤ) (k : ℕ → ℕ)
    (hs : ∀ p ∈ s, p.Prime)
    (hk : ∀ p ∈ s, ∀ q ∈ s, p≠q → sym p q = w p ^ k q)
    (p : ℕ) (hp : p ∈ s) (t : Finset ℕ) (ht : t ⊆ s) (hne : p ∉ t) :
    sym p (val3 t) = w p ^ (∑ q ∈ t,k q) := by
  have : Fact p.Prime := ⟨hs p hp⟩
  induction t using Finset.induction_on with
  | empty => simp [val3,sym_char]
  | @insert a t ha ih =>
    have h₁ := hk p hp a (ht (mem_insert_self ..)) (by intro e; simp [e] at hne)
    have h₂ := ih (Subset.trans (subset_insert _ _) ht) (fun h => hne (mem_insert_of_mem h))
    rw [show val3 (insert a t)=a*val3 t from prod_insert ha,
      sym_mul,h₁,h₂,sum_insert ha,pow_add]

private theorem charTotal (s t : Finset ℕ) (ht : t ⊆ s) (h3 : t.card=3)
    (hs : ∀ p ∈ s, p.Prime) (w : ℕ → ℤ)
    (he : ∀ p ∈ s, p ∉ t → w p * sym p (val3 t) = 1) :
    ∑ p ∈ s, w p * sym p (val3 t) = (s.card:ℤ)-3 := by
  have z : ∑ p ∈ t, w p * sym p (val3 t) = 0 := by
    apply sum_eq_zero
    intro p hp
    have : Fact p.Prime := ⟨hs p (ht hp)⟩
    have e : (val3 t:ZMod p)=0 := (ZMod.natCast_eq_zero_iff _ _).mpr
      (dvd_prod_of_mem (fun p => p) hp)
    simp [sym_char,e]
  have e : ∑ p ∈ s \ t, w p * sym p (val3 t) = ((s \ t).card:ℤ) := by
    calc
      _ = ∑ _p ∈ s \ t, (1:ℤ) := sum_congr rfl (fun p h => he p (mem_sdiff.mp h).1 (mem_sdiff.mp h).2)
      _ = _ := by simp
  rw [← sum_sdiff ht,z,add_zero,e,card_sdiff_of_subset ht,Nat.cast_sub (card_le_card ht),h3]
  rfl
end BinSieve
namespace BinSieve
open Finset
theorem patternCount (s : Finset ℕ) (c j : ℕ) (hc : c=1 ∨ c=17) (hj : 43 ≤ j)
    (w : ℕ → ℤ) (k : ℕ → ℕ)
    (hs : ∀ p ∈ s, p.Prime ∧ p%24=c ∧ p≤j^4)
    (hw : ∀ p ∈ s, w p = 1 ∨ w p = -1)
    (hk : ∀ p ∈ s, ∀ q ∈ s, p≠q → sym p q = w p ^ k q) :
    s.card ≤ j^3 := by
  let X := j^4
  let L := X^3/24+1
  let idx := fun t => val3 t / 24
  let F := fun (v : ℕ → ℤ) (i : ℕ) => ∑ p ∈ s,v p * sym p (24*i+c)
  have hp : ∀ p ∈ s, p.Prime := fun p h => (hs p h).1
  have hr (t : Finset ℕ) (ht : t ∈ s.powersetCard 3) : 24*idx t+c = val3 t := by
    obtain ⟨h,h'⟩ := mem_powersetCard.mp ht
    have := tripleResidue c hc t h' (fun p hm => (hs p (h hm)).2.1)
    unfold idx
    omega
  have inj : Set.InjOn idx (s.powersetCard 3) := by
    intro a ha b hb e
    have eq : val3 a = val3 b := by rw [← hr a ha, ← hr b hb,e]
    have pa : ∀ p ∈ a,p.Prime := fun p h => hp p ((mem_powersetCard.mp ha).1 h)
    have pb : ∀ p ∈ b,p.Prime := fun p h => hp p ((mem_powersetCard.mp hb).1 h)
    exact Subset.antisymm (subset_prod pa pb eq) (subset_prod pb pa eq.symm)
  have lower := tripleLower s idx inj (F (fun _ => 1)) (F w) L (by
    intro t ht
    obtain ⟨h,h'⟩ := mem_powersetCard.mp ht
    have b : val3 t ≤ X^3 := by
      calc
        _ ≤ ∏ _p ∈ t, X := prod_le_prod' (fun p hm => (hs p (h hm)).2.2)
        _ = _ := by simp [h']
    refine ⟨by unfold idx L; omega,?_⟩
    unfold F
    rw [hr t ht]
    rcases Nat.even_or_odd (∑ q ∈ t,k q) with he|ho
    · left
      apply charTotal s t h h' hp (fun _ => 1)
      intro p hm hn
      rw [characterProd s w k hp hk p hm t h hn]
      rcases hw p hm with e|e <;> simp [e,he.neg_one_pow]
    · right
      apply charTotal s t h h' hp w
      intro p hm hn
      rw [characterProd s w k hp hk p hm t h hn]
      rcases hw p hm with e|e <;> simp [e,ho.neg_one_pow])
  have H : ∀ p ∈ s, p.Prime ∧ p≤X ∧ p≠2 ∧ (24:ZMod p)≠0 := by
    intro p hm
    obtain ⟨pr,hr,hb⟩ := hs p hm
    have := pr.two_le
    refine ⟨pr,hb,by omega,?_⟩
    intro e
    have d : p ∣ 24 := (ZMod.natCast_eq_zero_iff 24 p).mp e
    have := Nat.le_of_dvd (by decide : 0<24) d
    have P : p=17 := by omega
    simp [P] at d
  have U := charMoment s (fun _ => 1) L X c (by simp) H
  have V := charMoment s w L X c (fun p hm => by rcases hw p hm with e|e <;> simp [e]) H
  unfold F at lower
  by_cases hb : 3 ≤ s.card
  · have C := sieveAlgebra s.card L X hb (by unfold L; omega) (by linarith only [lower,U,V])
    simp only [X,Nat.cast_pow] at C
    exact_mod_cast cubicBound j s.card (by exact_mod_cast hj) C
  · have : 43^3 ≤ j^3 := by gcongr
    omega
end BinSieve


namespace BinSieve
open Finset
noncomputable def ord2 (n : ℕ) : ℕ :=
  if h : n ≠ 0 then (Nat.exists_eq_two_pow_mul_odd h).choose else 0

theorem splitTwo (n : ℕ) (hn : n≠0) : ∃ u : ℕ, Odd u ∧ n=2^(ord2 n)*u := by
  rw [ord2,dif_pos hn]
  exact (Nat.exists_eq_two_pow_mul_odd hn).choose_spec

theorem powerSign (p x r : ℕ) (hp : p.Prime) (hlt : 2 < p) (hr : 0 < r)
    (e : (x:ZMod p)^r = -1) :
    ord2 r ≤ ord2 (p/2) ∧ sym p x = if ord2 r = ord2 (p/2) then -1 else 1 := by
  have : Fact p.Prime := ⟨hp⟩
  have : Fact (2<p) := ⟨hlt⟩
  have nz : (x : ZMod p) ≠ 0 := by intro h; simp [h,hr.ne'] at e
  have N : (-1:ZMod p) ≠ 1 := ZMod.neg_one_ne_one
  let k := ord2 r
  let d := ord2 (p/2)
  obtain ⟨u,ou,R⟩ := splitTwo r hr.ne'
  obtain ⟨v,ov,P⟩ := splitTwo (p/2) (by omega)
  change r=2^k*u at R
  change p/2=2^d*v at P
  have C : ((sym p x):ZMod p) = (x:ZMod p)^(p/2) := by
    simp [sym,hp,legendreSym.eq_pow]
  have D : sym p x = 1 ∨ sym p x = -1 := by rw [sym_char];exact quadraticChar_dichotomy nz
  have T : (x:ZMod p)^(r*v) = -1 := by rw [pow_mul,e,ov.neg_one_pow]
  have S : (x:ZMod p)^((p/2)*u) = (sym p x:ZMod p) := by
    rw [pow_mul,← C]
    rcases D with h|h <;> simp [h,ou.neg_one_pow]
  change k ≤ d ∧ sym p x = if k=d then -1 else 1
  rcases lt_trichotomy k d with lt|eq|gt
  · obtain ⟨t,ht⟩ : ∃ t : ℕ, d=k+t+1 := ⟨d-k-1,by omega⟩
    have E : (p/2)*u = (r*v)*(2^t*2) := by rw [P,R,ht,pow_succ,pow_add]; ring
    have evenT : Even (2^t*2) := ⟨2^t,by omega⟩
    rw [E,pow_mul,T,evenT.neg_one_pow] at S
    refine ⟨lt.le,?_⟩
    rw [if_neg lt.ne]
    rcases D with h|h
    · exact h
    · simp [h] at S
      exact (N S.symm).elim
  · have E : (p/2)*u = r*v := by rw [P,R,eq];ring
    rw [E,T] at S
    refine ⟨eq.le,?_⟩
    rw [if_pos eq]
    rcases D with h|h
    · simp [h] at S
      exact (N S).elim
    · exact h
  · obtain ⟨t,ht⟩ : ∃ t : ℕ, k=d+t+1 := ⟨k-d-1,by omega⟩
    have E : r*v = ((p/2)*u)*(2^t*2) := by rw [P,R,ht,pow_succ,pow_add];ring
    have evenT : Even (2^t*2) := ⟨2^t,by omega⟩
    rw [E,pow_mul,S] at T
    rcases D with h|h <;> simp [h,evenT.neg_one_pow] at T <;> exact (N T.symm).elim
end BinSieve
namespace BinSieve
open Finset
theorem classBound (s : Finset ℕ) (r : ℕ → ℕ) (c : ℕ) (hc : c=1 ∨ c=17)
    (hs : ∀ p ∈ s,p.Prime ∧ p%24=c)
    (hr : ∀ q ∈ s,0 < r q)
    (he : ∀ p ∈ s,∀ q ∈ s,p≠q → (q:ZMod p)^(r q) = -1) :
    ∑ p ∈ s, 1/(p:ℚ) ≤ if c=1 then 407/1000 else 495/1000 := by
  classical
  by_cases e : s.Nonempty
  swap
  · rw [not_nonempty_iff_eq_empty.mp e,sum_empty]
    split <;> norm_num
  let d := fun p : ℕ => ord2 (p/2)
  obtain ⟨a,ha,hmin⟩ := exists_min_image s d e
  have H (p : ℕ) (hp : p ∈ s) (q : ℕ) (hq : q ∈ s) (hne : p ≠ q) :
      ord2 (r q) ≤ d p ∧ sym p q = if ord2 (r q) = d p then -1 else 1 := by
    have h := (hs p hp).1.two_le
    have h' := (hs p hp).2
    exact powerSign p q (r q) (hs p hp).1 (by omega) (hr q hq) (he p hp q hq hne)
  apply dominantBound s a c hc hs
  intro j hj
  let w := fun p => if d p = d a then (-1:ℤ) else 1
  let k := fun q => if ord2 (r q) = d a then 1 else 0
  apply patternCount _ c j hc hj w k
  · intro p hp
    obtain ⟨hp,hj'⟩ := mem_filter.mp hp
    obtain ⟨pr,eq⟩ := hs p (mem_of_mem_erase hp)
    exact ⟨pr,eq,hj'⟩
  · intro p _; unfold w; split <;> simp
  · intro p hp q hq ne
    have ps := mem_of_mem_erase (mem_filter.mp hp).1
    obtain ⟨qa,qs⟩ := mem_erase.mp (mem_filter.mp hq).1
    have B := (H a ha q qs qa.symm).1
    have A := hmin p ps
    rw [(H p ps q qs ne).2]
    unfold w k
    split_ifs <;> omega
end BinSieve

namespace BinSieve
open Finset
def loss (a r : ℕ) := if Even a ∧ Even r then 2 else 1
theorem inverseBound (p a r : ℕ) (hp : 0<p) (ha : 0<a) (hr : 0<r) :
    ∃ d : ℤ, (p:ℤ)^a ∣ d*(1+(p:ℤ)^r)-1 ∧ |d| *(p:ℤ)^loss a r ≤ (p:ℤ)^a := by
  let t := (a-1)/r
  have A : r*t < a := by
    have := Nat.mod_add_div (a-1) r
    unfold t; omega
  have B : a ≤ r*(t+1) := by
    have := Nat.mod_add_div (a-1) r
    have := Nat.mod_lt (a-1) hr
    rw [mul_add,mul_one]
    unfold t; omega
  have T : r*t+loss a r ≤ a := by
    unfold loss
    split
    · rename_i e
      obtain ⟨x,hx⟩ := e.1
      obtain ⟨y,hy⟩ := e.2.mul_right t
      omega
    · omega
  let z := (p:ℤ)^r
  let d := ∑ i ∈ range (t+1),(-z)^i
  have zp : 1 ≤ z := one_le_pow₀ (by exact_mod_cast hp)
  have E : d*(1+z)=1-(-z)^(t+1) := by
    have H := geom_sum_mul (-z) (t+1)
    change d*(-z-1)=_ at H
    linarith only [H]
  refine ⟨d,?_,?_⟩
  · change (p:ℤ)^a ∣ d*(1+z)-1
    rw [E,sub_sub_cancel_left,neg_pow]
    apply dvd_neg.mpr
    apply dvd_mul_of_dvd_right
    rw [show z^(t+1)=(p:ℤ)^(r*(t+1)) by rw [pow_mul]]
    exact pow_dvd_pow _ B
  have DD : |d| ≤ z^t := by
    apply le_of_mul_le_mul_right _ (show 0 < 1+z by omega)
    calc
      _ = |1-(-z)^(t+1)| := by rw [← E,abs_mul,abs_of_nonneg (show 0 ≤ 1+z by omega)]
      _ ≤ |(1:ℤ)| + |(-z)^(t+1)| := abs_sub _ _
      _ ≤ z^t*(1+z) := by
        rw [abs_one,abs_pow,abs_neg,abs_of_nonneg (by omega : 0 ≤ z),pow_succ]
        linarith only [one_le_pow₀ (n:=t) zp]
  calc
    _ ≤ z^t * (p:ℤ)^loss a r := by gcongr
    _ = (p:ℤ)^(r*t+loss a r) := by rw [pow_add,pow_mul]
    _ ≤ _ := pow_le_pow_right₀ (by exact_mod_cast hp) T
end BinSieve
namespace BinSieve
open Finset
structure System (n : ℕ) (r : ℕ → ℕ) : Prop where
  odd : Odd n
  three : 3 ≤ n.primeFactors.card
  pos : ∀ p ∈ n.primeFactors, 0<r p
  eqn : ∀ p ∈ n.primeFactors, p^n.factorization p * (1+p^r p)=2*n

namespace System
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem nz : n ≠ 0 := by obtain ⟨k,hk⟩ := H.odd; omega
theorem pr {p} (h : p ∈ n.primeFactors) : p.Prime := Nat.prime_of_mem_primeFactors h
theorem gt {p} (h : p ∈ n.primeFactors) : 2<p := by
  have := (H.pr h).two_le
  have := H.odd
  have := Nat.dvd_of_mem_primeFactors h
  by_contra! he
  have : p=2 := by omega
  subst p
  exact (Nat.not_even_iff_odd.mpr H.odd) (even_iff_two_dvd.mpr (Nat.dvd_of_mem_primeFactors h))
theorem apos {p} (h : p ∈ n.primeFactors) : 0<n.factorization p :=
  (H.pr h).factorization_pos_of_dvd H.nz (Nat.dvd_of_mem_primeFactors h)
theorem co {p q} (hp : p ∈ n.primeFactors) (hq : q ∈ n.primeFactors) (hne : p≠q) :
    (p^n.factorization p).Coprime (q^n.factorization q) :=
  Nat.Coprime.pow _ _ ((Nat.coprime_primes (H.pr hp) (H.pr hq)).mpr hne)

theorem cross {p q} (hp : p ∈ n.primeFactors) (hq : q ∈ n.primeFactors) (hne : p≠q) :
    p^n.factorization p ∣ 1+q^r q := by
  apply (H.co hp hq hne).dvd_of_dvd_mul_left
  rw [H.eqn q hq,← H.eqn p hp]
  exact dvd_mul_right _ _

theorem neg {p q} (hp : p ∈ n.primeFactors) (hq : q ∈ n.primeFactors) (hne : p≠q) :
    (q:ZMod p)^r q = -1 := by
  have D := (dvd_pow_self p (H.apos hp).ne').trans (H.cross hp hq hne)
  have e := (ZMod.natCast_eq_zero_iff (1+q^r q) p).mpr D
  push_cast at e
  exact eq_neg_of_add_eq_zero_right e

theorem crtBound (hn : 100 < n) :
    495/1000 < ∑ p ∈ n.primeFactors, 1/(p:ℚ)^loss (n.factorization p) (r p) := by
  classical
  let s := n.primeFactors
  let b := fun p => loss (n.factorization p) (r p)
  let M := fun p : ℕ => (p:ℤ)^n.factorization p
  let x := fun p : ℕ => 1+(p:ℤ)^r p
  have inv : ∀ p : ℕ, ∃ d : ℤ, p ∈ s → M p ∣ d*x p-1 ∧ |d| * (p:ℤ)^b p ≤ M p := by
    intro p
    by_cases hp : p ∈ s
    · obtain ⟨d,hd⟩ := inverseBound p _ _ (H.pr hp).pos (H.apos hp) (H.pos p hp)
      exact ⟨d,fun _ => hd⟩
    · exact ⟨0,fun h => (hp h).elim⟩
  choose d hd using inv
  let y := fun p => d p*x p
  let t := ∑ p ∈ s, y p
  have prod : (∏ p ∈ s, M p) = (n:ℤ) := by
    unfold M s
    exact_mod_cast (Nat.prod_primeFactors_pow_factorization H.nz).symm
  have dv : (n:ℤ) ∣ t-1 := by
    rw [← prod]
    apply prod_dvd_of_coprime
    · intro p hp q hq he
      simpa [Function.onFun,M] using (H.co hp hq he).isCoprime
    · intro p hp
      have A : M p ∣ ∑ q ∈ s.erase p, y q := by
        apply dvd_sum
        intro q hq
        obtain ⟨ne,hq⟩ := mem_erase.mp hq
        have C : M p ∣ x q := by unfold M x; exact_mod_cast H.cross hp hq ne.symm
        exact dvd_mul_of_dvd_right C _
      rw [show t=(∑ q ∈ s.erase p,y q)+y p from (sum_erase_add s y hp).symm,add_sub_assoc]
      exact dvd_add A (hd p hp).1
  have ev : (2:ℤ) ∣ t := by
    apply dvd_sum
    intro p hp
    have op := (H.pr hp).odd_of_ne_two (by have := H.gt hp; omega)
    have cc : 2 ∣ 1+p^r p := (odd_one.add_odd op.pow).two_dvd
    have cc' : (2:ℤ) ∣ x p := by unfold x; exact_mod_cast cc
    exact dvd_mul_of_dvd_right cc' _
  have large : (n:ℤ)-1 ≤ |t| := by
    have a : 0 < |t-1| := abs_pos.mpr (by omega)
    have b := Int.le_of_dvd a ((dvd_abs _ _).mpr dv)
    have c := abs_sub t 1
    rw [abs_one] at c
    omega
  have each (p : ℕ) (hp : p ∈ s) :
      (|y p|:ℤ)*(p:ℤ)^b p ≤ 2*n := by
    have C : M p*x p = 2*n := by unfold M x; exact_mod_cast H.eqn p hp
    have X : 0 ≤ x p := by unfold x;positivity
    rw [← C,show |y p| = |d p| * x p by simp [y,abs_mul,abs_of_nonneg X],mul_right_comm]
    exact mul_le_mul_of_nonneg_right (hd p hp).2 X
  have all : (n:ℚ)-1 ≤ 2*n*(∑ p ∈ s, 1/(p:ℚ)^b p) := by
    calc
      _ ≤ ((∑ p ∈ s, |y p| : ℤ):ℚ) := by exact_mod_cast large.trans (abs_sum_le_sum_abs y s)
      _ ≤ _ := by
        rw [Int.cast_sum,mul_sum]
        apply sum_le_sum
        intro p hp
        have P := (H.pr hp).pos
        rw [mul_one_div,le_div_iff₀ (by positivity)]
        exact_mod_cast each p hp
  have N : (100:ℚ) < n := by exact_mod_cast hn
  change 495/1000 < ∑ p ∈ s, 1/(p:ℚ)^b p
  by_contra! hh
  linarith only [all,N,mul_le_mul_of_nonneg_left hh (show (0:ℚ) ≤ 2*n by positivity)]
end System
end BinSieve

namespace BinSieve
open Finset
theorem evenModPow {p m a : ℕ} (hp : p^2 ≡ 1 [MOD m]) (ha : Even a) :
    p^a ≡ 1 [MOD m] := by
  obtain ⟨k,rfl⟩ := ha
  rw [← two_mul,pow_mul]
  simpa using hp.pow k
theorem oddModPow {p m a : ℕ} (hp : p^2 ≡ 1 [MOD m]) (ha : Odd a) :
    p^a ≡ p [MOD m] := by
  obtain ⟨k,rfl⟩ := ha
  rw [pow_succ,pow_mul]
  simpa using (hp.pow k).mul_right p

namespace System
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem nin3 (h4 : ∀ p ∈ n.primeFactors,p%4=1) : n%3≠0 := by
  intro e
  have := h4 3 (Nat.mem_primeFactors.mpr ⟨by norm_num,Nat.dvd_of_mod_eq_zero e,H.nz⟩)
  omega

theorem mod3 (h4 : ∀ p ∈ n.primeFactors,p%4=1) {p : ℕ} (hp : p ∈ n.primeFactors) :
    (n%3=2 → p%3=2 ∧ ¬Even (n.factorization p)) ∧
    (n%3=1 → p%3≠1 → loss (n.factorization p) (r p)=2) := by
  have N := H.nin3 h4
  have P : p%3≠0 := by
    intro e
    exact N (Nat.mod_eq_zero_of_dvd ((Nat.dvd_of_mod_eq_zero e).trans (Nat.dvd_of_mem_primeFactors hp)))
  have E := congrArg (fun x : ℕ => x%3) (H.eqn p hp)
  rw [Nat.mul_mod,Nat.add_mod,Nat.mul_mod 2 n] at E
  by_cases e : p%3=1
  · have F (k : ℕ) : p^k%3=1 := by rw [Nat.pow_mod,e]; simp
    rw [F,F] at E
    omega
  have e' : p%3=2 := by omega
  have S : p^2 ≡ 1 [MOD 3] := by unfold Nat.ModEq;rw [Nat.pow_mod,e']
  have R : Even (r p) := by
    by_contra hh
    have f := oddModPow S (Nat.not_even_iff_odd.mp hh)
    unfold Nat.ModEq at f
    rw [f,e'] at E
    simp only [Nat.reduceMod,Nat.reduceAdd,mul_zero,Nat.zero_mod] at E
    omega
  have f := evenModPow S R
  unfold Nat.ModEq at f
  rw [f] at E
  by_cases A : Even (n.factorization p)
  · have g := evenModPow S A
    unfold Nat.ModEq at g
    rw [g] at E
    exact ⟨by omega,fun _ _ => if_pos ⟨A,R⟩⟩
  · have g := oddModPow S (Nat.not_even_iff_odd.mp A)
    unfold Nat.ModEq at g
    rw [g,e'] at E
    exact ⟨fun _ => ⟨e',A⟩,by omega⟩

theorem huge (h4 : ∀ p ∈ n.primeFactors,p%4=1) : 100 < n := by
  have h : 5^n.primeFactors.card ≤ ∏ p ∈ n.primeFactors,p := by
    rw [← prod_const]
    apply prod_le_prod'
    intro p hp
    have := H.gt hp
    have := h4 p hp
    omega
  have a : 5^3 ≤ 5^n.primeFactors.card := Nat.pow_le_pow_right (by decide) H.three
  have b := Nat.le_of_dvd (Nat.pos_of_ne_zero H.nz) (Nat.prod_primeFactors_dvd n)
  omega
end System
end BinSieve
namespace BinSieve.System
open Finset
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem noAll (h4 : ∀ p ∈ n.primeFactors,p%4=1)
    (h5 : ∀ p ∈ n.primeFactors,p%8=5 → Even (n.factorization p) ∧ Even (r p)) : False := by
  let s := n.primeFactors
  let f := fun p : ℕ => 1/(p:ℚ)^loss (n.factorization p) (r p)
  have L : 495/1000 < ∑ p ∈ s,f p := H.crtBound (H.huge h4)
  have U (t : Finset ℕ) (ht : t ⊆ s) (c : ℕ) (hc : c=1 ∨ c=17)
      (e : ∀ p ∈ t,p%24=c) :
      ∑ p ∈ t,f p ≤ if c=1 then 407/1000 else 495/1000 := by
    calc
      _ ≤ ∑ p ∈ t, 1/(p:ℚ) := by
        apply sum_le_sum
        intro p hp
        have hp' : (1:ℚ) ≤ p := by exact_mod_cast (H.pr (ht hp)).one_le
        unfold f loss
        split
        · apply one_div_le_one_div_of_le (by linarith)
          nlinarith
        · simp
      _ ≤ _ := classBound t r c hc (fun p hp => ⟨H.pr (ht hp),e p hp⟩)
        (fun p hp => H.pos p (ht hp)) (fun _ a _ b ne => H.neg (ht a) (ht b) ne)
  by_cases e : n%3=2
  · have hu := U s (Subset.refl _) 17 (Or.inr rfl) (by
      intro p hp
      obtain ⟨m,a⟩ := (H.mod3 h4 hp).1 e
      have b := h4 p hp
      have c : p%8≠5 := fun h => a (h5 p hp h).1
      omega)
    rw [if_neg (by decide)] at hu
    exact (not_le_of_gt L) hu
  have e' : n%3=1 := by have := H.nin3 h4; omega
  let a := s.filter (fun p => p%24=1)
  let b := s.filter (fun p => ¬p%24=1)
  have E : (∑ p ∈ a,f p) + (∑ p ∈ b,f p) = ∑ p ∈ s,f p :=
    sum_filter_add_sum_filter_not s _ f
  have A := U a (filter_subset ..) 1 (Or.inl rfl) (fun _ hp => (mem_filter.mp hp).2)
  rw [if_pos rfl] at A
  have B : ∑ p ∈ b,f p ≤ 72/1000 := by
    calc
      _ = ∑ p ∈ b,1/(p:ℚ)^2 := by
        apply sum_congr rfl
        intro p hp
        obtain ⟨hp,he⟩ := mem_filter.mp hp
        have c := h4 p hp
        have hl : loss (n.factorization p) (r p)=2 := by
          by_cases d : p%8=5
          · exact if_pos (h5 p hp d)
          · exact (H.mod3 h4 hp).2 e' (by omega)
        simp only [f,hl]
      _ ≤ _ := squareBound b (fun p h => ⟨H.pr (mem_filter.mp h).1,h4 p (mem_filter.mp h).1⟩)
  linarith only [E,A,B,L]
end BinSieve.System


namespace BinSieve
open Finset
theorem ordZero (a : ℕ) (ha : 0<a) : ord2 a=0 ↔ Odd a := by
  obtain ⟨u,ou,eu⟩ := splitTwo a ha.ne'
  constructor
  · intro h; rw [h,pow_zero,one_mul] at eu; rwa [eu]
  intro o
  by_contra h
  obtain ⟨k,e⟩ : ∃ k,ord2 a=k+1 := ⟨ord2 a-1,by omega⟩
  rw [e,pow_succ'] at eu
  exact Nat.not_even_iff_odd.mpr o (even_iff_two_dvd.mpr ⟨2^k*u,by rw [← mul_assoc,← eu]⟩)

theorem ordOne (a : ℕ) (ha : 0<a) : ord2 a=1 ↔ a%4=2 := by
  obtain ⟨u,⟨j,oj⟩,eu⟩ := splitTwo a ha.ne'
  constructor
  · intro h;rw [h,pow_one] at eu;omega
  intro e
  have h : ord2 a ≠ 0 := by intro t;rw [t,pow_zero,one_mul] at eu;omega
  by_contra hn
  obtain ⟨k,ek⟩ : ∃ k,ord2 a=2+k := ⟨ord2 a-2,by omega⟩
  rw [ek,pow_add,show 2^2=4 by decide,mul_assoc] at eu
  omega

theorem prodOne (s : Finset ℕ) (f : ℕ → ℕ) (m : ℕ)
    (h : ∀ p ∈ s, f p ≡ 1 [MOD m]) : (∏ p ∈ s,f p) ≡ 1 [MOD m] := by
  induction s using Finset.induction_on with
  | empty => rw [prod_empty]
  | @insert p s hp ih =>
    rw [prod_insert hp]
    simpa using (h p (mem_insert_self ..)).mul (ih (fun q hq => h q (mem_insert_of_mem hq)))

theorem oneModPow {p m : ℕ} (h : p ≡ 1 [MOD m]) (a : ℕ) : p^a ≡ 1 [MOD m] := by
  simpa using h.pow a

def comp (n p : ℕ) := ∏ q ∈ n.primeFactors.erase p,q^n.factorization q
namespace System
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem ident {p} (h : p ∈ n.primeFactors) : p^n.factorization p * comp n p = n :=
  (mul_prod_erase _ _ h).trans (Nat.prod_primeFactors_pow_factorization H.nz).symm
theorem complementary {p} (h : p ∈ n.primeFactors) : 2*comp n p = 1+p^r p := by
  apply mul_left_cancel₀ (pow_ne_zero (n.factorization p) (H.pr h).ne_zero)
  rw [mul_left_comm,H.ident h,H.eqn p h]

theorem sign {p q} (hp : p ∈ n.primeFactors) (hq : q ∈ n.primeFactors) (ne : p≠q) :
    ord2 (r q) ≤ ord2 (p/2) ∧ sym p q = if ord2 (r q)=ord2 (p/2) then -1 else 1 :=
  powerSign p q (r q) (H.pr hp) (H.gt hp) (H.pos q hq) (H.neg hp hq ne)

theorem recip {p q} (hp : p ∈ n.primeFactors) (hq : q ∈ n.primeFactors) (e : p%4=1) :
    sym q p = sym p q := by
  have : Fact p.Prime := ⟨H.pr hp⟩
  have : Fact q.Prime := ⟨H.pr hq⟩
  simp only [sym,dif_pos (H.pr hp),dif_pos (H.pr hq)]
  exact legendreSym.quadratic_reciprocity_one_mod_four e (by have := H.gt hq; omega)

theorem fiveEven (h4 : ∀ p ∈ n.primeFactors,p%4=1) {p} (hp : p ∈ n.primeFactors)
    (e : p%8=5) : Even (r p) := by
  have C : comp n p % 4 = 1 := prodOne _ _ 4 (fun q h =>
    oneModPow (h4 q (mem_of_mem_erase h)) _)
  by_contra hn
  have A : p^2 ≡ 1 [MOD 8] := by unfold Nat.ModEq; rw [Nat.pow_mod,e]
  have B := oddModPow A (Nat.not_even_iff_odd.mp hn)
  unfold Nat.ModEq at B
  have E := H.complementary hp
  omega
end System
end BinSieve

namespace BinSieve.System
open Finset
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H

theorem partner {p} (hp : p ∈ n.primeFactors) (e : p%8=5) :
    ∃ q ∈ n.primeFactors, q≠p ∧ Even (r q) := by
  have : Fact p.Prime := ⟨H.pr hp⟩
  have pd : ord2 (p/2)=1 := (ordOne _ (by omega)).mpr (by omega)
  by_contra! hh
  have E : quadraticChar (ZMod p) (comp n p) = 1 := by
    simp only [comp,Nat.cast_prod,Nat.cast_pow,map_prod,map_pow]
    apply prod_eq_one
    intro q hq
    obtain ⟨ne,hq⟩ := mem_erase.mp hq
    have F := (H.sign hp hq ne.symm).2
    have z := (ordZero _ (H.pos q hq)).mpr (Nat.not_even_iff_odd.mp (hh q hq ne))
    rw [pd,z,sym_char] at F
    simp [F]
  have C := congrArg (fun x : ℕ => (x:ZMod p)) (H.complementary hp)
  simp only [Nat.cast_mul,Nat.cast_ofNat,Nat.cast_add,Nat.cast_one,Nat.cast_pow,ZMod.natCast_self,
    zero_pow (H.pos p hp).ne',add_zero] at C
  have D := congrArg (quadraticChar (ZMod p)) C
  rw [map_mul,E,mul_one,map_one] at D
  have hns : ¬ IsSquare (2:ZMod p) := by
    rw [ZMod.exists_sq_eq_two_iff (by omega)]
    omega
  have F := (legendreSym.eq_neg_one_iff' p (a:=2)).mpr hns
  simp only [legendreSym,Int.cast_ofNat,Nat.cast_ofNat] at F
  omega

theorem parity5 {p} (hp : p ∈ n.primeFactors) (e : p%8=5)
    (h : ∀ q ∈ n.primeFactors,q≠p → q%8=1) : Even (n.factorization p) := by
  obtain ⟨q,hq,ne,eq⟩ := H.partner hp e
  have Q := h q hq ne
  have S : q^2 ≡ 1 [MOD 16] := by
    unfold Nat.ModEq
    rw [Nat.pow_mod]
    rcases (show q%16=1 ∨ q%16=9 by omega) with a|a <;> rw [a]
  have F := evenModPow S eq
  unfold Nat.ModEq at F
  have C := H.complementary hq
  have A : comp n q ≡ 1 [MOD 8] := by unfold Nat.ModEq;omega
  have N : n ≡ 1 [MOD 8] := by
    rw [← H.ident hq]
    simpa using (oneModPow (show q ≡ 1 [MOD 8] from Q) (n.factorization q)).mul A
  have B : comp n p ≡ 1 [MOD 8] := prodOne _ _ 8 (fun q hq =>
    oneModPow (h q (mem_erase.mp hq).2 (mem_erase.mp hq).1) _)
  by_contra hn
  have P : p^2 ≡ 1 [MOD 8] := by unfold Nat.ModEq;rw [Nat.pow_mod,e]
  have T := (oddModPow P (Nat.not_even_iff_odd.mp hn)).mul B
  rw [H.ident hp,mul_one] at T
  unfold Nat.ModEq at T N
  omega
end BinSieve.System
namespace BinSieve.System
open Finset
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem halfDiv {p k l : ℕ} (hp : p ∈ n.primeFactors) (e : r p=k*l) (ho : Odd l) :
    (1+p^k)/2 ∣ n := by
  have d : 1+p^k ∣ 1+p^r p := by
    rw [e,pow_mul]
    simpa only [one_pow] using ho.nat_add_dvd_pow_add_pow 1 (p^k)
  have odd := (H.pr hp).odd_of_ne_two (by have := H.gt hp;omega)
  have D : 2 ∣ 1+p^k := (odd_one.add_odd odd.pow).two_dvd
  have a := d.trans (show 1+p^r p ∣ 2*n by rw [← H.eqn p hp];exact dvd_mul_left _ _)
  rw [← Nat.mul_div_cancel' D] at a
  exact (mul_dvd_mul_iff_left (by decide : (2:ℕ)≠0)).mp a

theorem oddDiv {p : ℕ} (hp : p ∈ n.primeFactors) (ho : Odd (r p)) :
    (1+p)/2 ∣ n := by simpa using H.halfDiv hp (one_mul (r p)).symm ho

theorem multiData (h4 : ∀ p ∈ n.primeFactors,p%4=1)
    (many : ∀ p ∈ n.primeFactors, ∃ q ∈ n.primeFactors,q≠p ∧ q%8=5) :
    ∀ p ∈ n.primeFactors, (p%8=1 → Odd (r p)) ∧
      (p%8=5 → (r p)%4=2 ∧ comp n p%8=5 ∧ Odd (n.factorization p)) := by
  have bound (p) (hp : p ∈ n.primeFactors) : ord2 (r p) ≤ 1 := by
    obtain ⟨q,hq,ne,h5⟩ := many p hp
    have a := (H.sign hq hp ne).1
    have b := (ordOne (q/2) (by omega)).mpr (by omega)
    omega
  have five (p) (hp : p ∈ n.primeFactors) (e : p%8=5) :
      (r p)%4=2 ∧ comp n p%8=5 := by
    have b := bound p hp
    have z : ord2 (r p)≠0 := fun h => Nat.not_even_iff_odd.mpr
      ((ordZero _ (H.pos p hp)).mp h) (H.fiveEven h4 hp e)
    have a := (ordOne _ (H.pos p hp)).mp (show ord2 (r p)=1 by omega)
    have S : p^2 ≡ 9 [MOD 16] := by
      unfold Nat.ModEq
      rw [Nat.pow_mod]
      rcases (show p%16=5 ∨ p%16=13 by omega) with t|t <;> rw [t]
    have B := (S.pow (r p/2)).trans
      (oddModPow (p:=9) (m:=16) (by decide) (show Odd (r p/2) from ⟨r p/4,by omega⟩))
    rw [← pow_mul,show 2*(r p/2)=r p by omega] at B
    have C := H.complementary hp
    unfold Nat.ModEq at B
    omega
  intro p hp
  constructor
  · intro e
    obtain ⟨q,hq,ne,h5⟩ := many p hp
    have a := (H.sign hq hp ne).2
    have b := (H.sign hp hq ne.symm).2
    have c := H.recip hp hq (h4 p hp)
    have d := (ordOne (q/2) (by omega)).mpr (by omega)
    have f := (ordOne (r q) (H.pos q hq)).mpr (five q hq h5).1
    have g : ord2 (p/2) ≠ 1 := fun h => by
      have := (ordOne _ (by have := H.gt hp;omega)).mp h
      omega
    rw [f,if_neg g.symm] at b
    rw [d] at a
    apply (ordZero _ (H.pos p hp)).mp
    have := bound p hp
    split at a <;> omega
  intro e
  obtain ⟨a,b⟩ := five p hp e
  refine ⟨a,b,Nat.not_even_iff_odd.mp ?_⟩
  intro ev
  have S : p^2 ≡ 1 [MOD 8] := by unfold Nat.ModEq;rw [Nat.pow_mod,e]
  have F := (evenModPow S ev).mul (show comp n p ≡ 5 [MOD 8] from b)
  rw [H.ident hp] at F
  have C : n ≡ 1 [MOD 8] := by
    conv_lhs => rw [Nat.prod_primeFactors_pow_factorization H.nz]
    apply prodOne
    intro q hq
    have t := h4 q hq
    by_cases z : q%8=1
    · exact oneModPow z _
    have zz : q%8=5 := by omega
    have T : q^2 ≡ 1 [MOD 8] := by unfold Nat.ModEq;rw [Nat.pow_mod,zz]
    rcases Nat.even_or_odd (n.factorization q) with ee|oo
    · exact evenModPow T ee
    have X := ((oddModPow T oo).trans (show q ≡ 5 [MOD 8] from zz)).mul
      (show comp n q ≡ 5 [MOD 8] from (five q hq zz).2)
    rw [H.ident hq] at X
    unfold Nat.ModEq at X F
    omega
  unfold Nat.ModEq at C F
  omega
end BinSieve.System
namespace BinSieve.System
open Finset
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem noMulti (h4 : ∀ p ∈ n.primeFactors,p%4=1)
    (many : ∀ p ∈ n.primeFactors, ∃ q ∈ n.primeFactors,q≠p ∧ q%8=5) : False := by
  have ne : n.primeFactors.Nonempty := card_pos.mp (by have := H.three;omega)
  let p := n.primeFactors.min' ne
  have hp : p ∈ n.primeFactors := min'_mem _ ne
  have P : 5 ≤ p := by have := H.gt hp;have := h4 p hp;omega
  have min (t : ℕ) (ht : t ∣ n) (gt : 1<t) : p≤t.minFac :=
    min'_le _ _ (Nat.mem_primeFactors.mpr
      ⟨Nat.minFac_prime (by omega), (Nat.minFac_dvd t).trans ht,H.nz⟩)
  obtain ⟨a,b⟩ := H.multiData h4 many p hp
  have e : p%8=5 := by
    by_contra he
    have x := h4 p hp
    have A := min _ (H.oddDiv hp (a (by omega))) (by omega)
    have B := Nat.minFac_le (by omega : 0<(1+p)/2)
    omega
  obtain ⟨k,_,oa⟩ := b e
  let z := (1+p^2)/2
  have D : z ∣ n := H.halfDiv hp (show r p=2*(r p/2) by omega)
    (show Odd (r p/2) from ⟨r p/4,by omega⟩)
  have E : 2*z = 1+p^2 := Nat.mul_div_cancel' (odd_one.add_odd
    ((H.pr hp).odd_of_ne_two (by omega)).pow).two_dvd
  have Z : 2*p+1 < z := by nlinarith
  have pr : z.Prime := by
    by_contra hn
    have A := min z D (by omega)
    have B := Nat.minFac_sq_le_self (by omega : 0<z) hn
    nlinarith
  have hz := Nat.mem_primeFactors.mpr ⟨pr,D,H.nz⟩
  let m := z-1
  have M : 2*p < m := by unfold m;omega
  have z1 : z ≡ 1 [MOD m] := by
    rw [show z=m+1 by unfold m;omega]
    simp [Nat.ModEq]
  have p1 : p^2 ≡ 1 [MOD m] := by
    rw [show p^2=m*2+1 by unfold m;omega]
    simp [Nat.ModEq]
  have f : 2*n ≡ 2 [MOD m] := by
    rw [← H.eqn z hz]
    exact (oneModPow z1 _).mul ((Nat.ModEq.refl 1).add (oneModPow z1 _))
  have g : 2*n ≡ p*2 [MOD m] := by
    rw [← H.eqn p hp]
    exact (oddModPow p1 oa).mul ((Nat.ModEq.refl 1).add (evenModPow p1 (H.fiveEven h4 hp e)))
  have A := g.symm.trans f
  unfold Nat.ModEq at A
  rw [Nat.mod_eq_of_lt (by omega : p*2 < m),Nat.mod_eq_of_lt (by omega : 2 < m)] at A
  omega

theorem excludeOne (h4 : ∀ p ∈ n.primeFactors,p%4=1) : False := by
  apply H.noAll h4
  intro p hp e
  refine ⟨H.parity5 hp e ?_,H.fiveEven h4 hp e⟩
  intro q hq ne
  by_contra hn
  have a := h4 q hq
  apply H.noMulti h4
  intro t _
  by_cases eq : t=p
  · exact ⟨q,hq,by omega,by omega⟩
  · exact ⟨p,hp,Ne.symm eq,e⟩
end BinSieve.System

namespace BinSieve
open Finset
theorem squareProd (s : Finset ℕ) (a : ℕ → ℕ) (m : ℕ)
    (h : ∀ q ∈ s, (q:ZMod m)^2=1) :
    ((∏ q ∈ s, q^a q : ℕ) : ZMod m)^2=1 := by
  rw [Nat.cast_prod,← prod_pow]
  apply prod_eq_one
  intro q hq
  rw [Nat.cast_pow,pow_right_comm,h q hq,one_pow]

namespace System
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem threeEven {p} (hp : p ∈ n.primeFactors) (e : p%4=3) : Even (r p) := by
  by_contra h
  have D := H.oddDiv hp (Nat.not_even_iff_odd.mp h)
  have E : 2 ∣ (1+p)/2 := by omega
  exact Nat.not_even_iff_odd.mpr H.odd (even_iff_two_dvd.mpr (E.trans D))

theorem others {p q} (hp : p ∈ n.primeFactors) (e : p%4=3)
    (hq : q ∈ n.primeFactors) (ne : q ≠ p) :
    Odd (r q) ∧ q%4=1 ∧ ord2 (q/2)=ord2 (r p) := by
  have d : ord2 (p/2)=0 := (ordZero _ (by omega)).mpr ⟨p/4,by omega⟩
  obtain ⟨a,b⟩ := H.sign hp hq ne.symm
  have z : ord2 (r q)=0 := by omega
  have o := (ordZero _ (H.pos q hq)).mp z
  have t : q%4=1 := by
    obtain ⟨k,hk⟩ := (H.pr hq).odd_of_ne_two (by have := H.gt hq;omega)
    by_contra h
    exact Nat.not_even_iff_odd.mpr o (H.threeEven hq (by omega))
  rw [d,z,if_pos rfl,H.recip hq hp t] at b
  have F := (H.sign hq hp ne).2
  refine ⟨o,t,?_⟩
  split at F <;> omega

theorem allMinus {p q} (hp : p ∈ n.primeFactors) (e : p%4=3)
    (hq : q ∈ n.primeFactors) (ne : q ≠ p) : (q:ZMod p) = -1 := by
  let z := 2^ord2 (r p)
  have Z : 0<z := pow_pos (by decide) _
  have all (t) (ht : t ∈ n.primeFactors) (hn : t≠p) :
      ∃ j : ℕ,t=2*z*(2*j+1)+1 := by
    obtain ⟨_,e',f⟩ := H.others hp e ht hn
    obtain ⟨u,⟨j,hj⟩,hu⟩ := splitTwo (t/2) (by have := H.gt ht;omega)
    rw [f,hj] at hu
    refine ⟨j,?_⟩
    rw [mul_assoc,show z*(2*j+1)=t/2 from hu.symm]
    omega
  let y := (1+q)/2
  have Y : 2*y=1+q := by have := (H.others hp e hq ne).2.1;unfold y;omega
  have yd : y ∣ n := H.oddDiv hq (H.others hp e hq ne).1
  have py : p ∣ y := by
    by_contra hn
    have B : y ≡ 1 [MOD 2*z] := by
      conv_lhs => rw [Nat.prod_primeFactors_pow_factorization (by omega : y≠0)]
      apply prodOne
      intro t ht
      have td := Nat.dvd_of_mem_primeFactors ht
      have tn := Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors ht,td.trans yd,H.nz⟩
      obtain ⟨j,hj⟩ := all t tn (by rintro rfl;exact hn td)
      apply oneModPow
      simp [Nat.ModEq,hj]
    obtain ⟨j,hj⟩ := all q hq ne
    have eq : y=(2*z)*j+(z+1) := by nlinarith only [Y,hj]
    rw [eq] at B
    have C : z+1 ≡ 1 [MOD 2*z] := by simpa [Nat.ModEq] using B
    have D : z ≡ 0 [MOD 2*z] := (Nat.ModEq.add_right_cancel' 1) C
    have : 2*z ∣ z := Nat.modEq_zero_iff_dvd.mp D
    have := Nat.le_of_dvd Z this
    omega
  have E : p ∣ 1+q := by rw [← Y];exact dvd_mul_of_dvd_right py _
  have F := (ZMod.natCast_eq_zero_iff (1+q) p).mpr E
  push_cast at F
  exact eq_neg_of_add_eq_zero_right F

theorem forceThree {p} (hp : p ∈ n.primeFactors) (e : p%4=3) : p=3 := by
  have C : (comp n p:ZMod p)^2=1 := squareProd _ _ _ (fun q h => by
    rw [H.allMinus hp e (mem_erase.mp h).2 (mem_erase.mp h).1];ring)
  have D := congrArg (fun x : ℕ => (x:ZMod p)) (H.complementary hp)
  simp only [Nat.cast_mul,Nat.cast_ofNat,Nat.cast_add,Nat.cast_one,Nat.cast_pow,
    ZMod.natCast_self,zero_pow (H.pos p hp).ne',add_zero] at D
  have E := congrArg (fun x : ZMod p => x^2) D
  rw [mul_pow,C] at E
  have F : (3:ZMod p)=0 := by linear_combination E
  have := Nat.le_of_dvd (by decide : 0<3) ((ZMod.natCast_eq_zero_iff 3 p).mp F)
  omega
end System
end BinSieve

namespace BinSieve
open Finset
private def cycl (l b : ℕ) := 1+b*(b+1)*(if l=3 then 1 else 1+(b+1)^2)
private theorem cycl_eq {l b : ℕ} (hl : l=3 ∨ l=5) :
    (1+(b+1))*cycl l b = 1+(b+1)^l := by
  rcases hl with rfl|rfl <;> simp [cycl] <;> ring
private theorem bigCycl {l b : ℕ} (hl : l=3 ∨ l=5) (h : 2≤b) : l<cycl l b := by
  have A : 6 ≤ b*(b+1) := by nlinarith
  have B : 1 ≤ (if l=3 then 1 else 1+(b+1)^2) := by split <;> omega
  unfold cycl
  have := Nat.mul_le_mul A B
  omega
private theorem noSquare {l b : ℕ} (hl : l=3 ∨ l=5) : ¬l*l ∣ cycl l b := by
  intro D
  rcases hl with rfl|rfl
  · have E := (ZMod.natCast_eq_zero_iff (cycl 3 b) 9).mpr D
    simp [cycl] at E
    exact (show ∀ z:ZMod 9,1+z*(z+1)≠0 by decide) b E
  · have E := (ZMod.natCast_eq_zero_iff (cycl 5 b) 25).mpr D
    simp [cycl] at E
    exact (show ∀ z:ZMod 25,1+z*(z+1)*(1+(z+1)^2)≠0 by decide) b E

private theorem another {l F : ℕ} (hl : 2≤l) (h : l<F) (no : ¬l*l ∣ F) :
    ∃ t : ℕ,t.Prime ∧ t ∣ F ∧ t≠l := by
  by_cases e : l ∣ F
  · obtain ⟨k,rfl⟩ := e
    have a : k≠1 := by rintro rfl;simp at h
    refine ⟨k.minFac,Nat.minFac_prime a,(Nat.minFac_dvd k).trans (dvd_mul_left _ _),?_⟩
    intro E
    have T : l ∣ k := by rw [← E];exact Nat.minFac_dvd k
    exact no (mul_dvd_mul_left l T)
  · exact ⟨F.minFac,Nat.minFac_prime (by omega),Nat.minFac_dvd F,fun eq => e (eq ▸ Nat.minFac_dvd F)⟩

private theorem orderCycl {l t b : ℕ} (hl : l=3 ∨ l=5) (ht : t.Prime)
    (D : t ∣ cycl l b) (ne : t≠l) : l ∣ t-1 := by
  have pr : l.Prime := by rcases hl with rfl|rfl <;> norm_num
  have : Fact l.Prime := ⟨pr⟩
  have : Fact t.Prime := ⟨ht⟩
  let x : ZMod t := b+1
  have Z := (ZMod.natCast_eq_zero_iff (cycl l b) t).mpr D
  have E := congrArg (fun a : ℕ => (a:ZMod t)) (cycl_eq (b:=b) hl)
  simp only [Nat.cast_mul,Nat.cast_add,Nat.cast_one,Nat.cast_pow,Z,mul_zero] at E
  have P : (-x)^l=1 := by
    have o : Odd l := by rcases hl with rfl|rfl <;> decide
    rw [o.neg_pow]
    unfold x
    linear_combination E
  have Q : -x≠1 := by
    intro e
    have h : (b:ZMod t) = -2 := by unfold x at e;linear_combination -e
    have T : (l:ZMod t)=0 := by
      rcases hl with rfl|rfl <;> simp [cycl,h] at Z <;> push_cast <;> linear_combination Z
    exact ne ((pr.eq_one_or_self_of_dvd t ((ZMod.natCast_eq_zero_iff _ _).mp T)).resolve_left ht.ne_one)
  have nz : -x≠0 := by intro e;rw [e,zero_pow pr.ne_zero] at P;exact zero_ne_one P
  rw [← orderOf_eq_prime P Q]
  exact orderOf_dvd_of_pow_eq_one (ZMod.pow_card_sub_one_eq_one nz)
end BinSieve
namespace BinSieve.System
open Finset
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem avoid {l q : ℕ} (hl : l=3 ∨ l=5) (hm : l∈n.primeFactors)
    (hq : q∈n.primeFactors) : ¬l ∣ r q := by
  rintro ⟨u,hu⟩
  have un : u≠0 := by intro e;have := H.pos q hq;simp [hu,e] at this
  have qt := H.gt hq
  have Q : 3 ≤ q^u := le_trans qt (Nat.le_self_pow un q)
  let b := q^u-1
  have B : b+1=q^u := by unfold b;omega
  obtain ⟨t,pr,td,ne⟩ := another (by omega) (bigCycl (b:=b) hl (by omega)) (noSquare hl)
  have ord := orderCycl hl pr td ne
  have gt := pr.two_le
  have t2 : t≠2 := by intro h;subst t;rcases hl with rfl|rfl <;> norm_num at ord
  have tn : t ∣ 2*n := by
    rw [← H.eqn q hq,hu,mul_comm l u,pow_mul,← B,← cycl_eq hl]
    exact dvd_mul_of_dvd_right (dvd_mul_of_dvd_right td _) _
  have tm : t∈n.primeFactors := Nat.mem_primeFactors.mpr
    ⟨pr,(pr.dvd_mul.mp tn).resolve_left (by intro d; have := Nat.le_of_dvd (by decide : 0<2) d;omega),H.nz⟩
  have E : (t:ZMod l)=1 := by
    have := (ZMod.natCast_eq_zero_iff (t-1) l).mpr ord
    rw [Nat.cast_sub (by omega),Nat.cast_one,sub_eq_zero] at this
    exact this
  have : Fact (2<l) := ⟨by omega⟩
  have F := H.neg hm tm ne.symm
  rw [E,one_pow] at F
  exact ZMod.neg_one_ne_one F.symm

set_option maxRecDepth 4000 in
theorem minusPower {l q m : ℕ} (hl : l=3 ∨ l=5) (hm : l∈n.primeFactors)
    (hq : q∈n.primeFactors) (ne : l≠q) (ho : Odd (r q))
    (u : m=l ∨ m=l*l) (v : m∣l^n.factorization l) : (q:ZMod m) = -1 := by
  have : Fact (1 < m) := ⟨by rcases u with rfl|rfl <;> rcases hl with rfl|rfl <;> decide⟩
  let x := -(q:ZMod m)
  have E : x^(r q)=1 := by
    have D := (ZMod.natCast_eq_zero_iff (1+q^r q) m).mpr (v.trans (H.cross hm hq ne))
    push_cast at D
    unfold x
    rw [ho.neg_pow]
    linear_combination -D
  have tab : ∀ z:ZMod m, z^(4*l)=1 ∨ z^2=0 := by
    rcases u with rfl|rfl <;> rcases hl with rfl|rfl <;> decide
  have A : x^(4*l)=1 := (tab x).resolve_right (by
    intro eq
    have C := congrArg (fun z : ZMod m => z^2) E
    rw [pow_right_comm,eq,zero_pow (H.pos q hq).ne',one_pow] at C
    exact zero_ne_one C)
  have B : (4*l).Coprime (r q) := by
    have a : Nat.Coprime 2 (r q) := Nat.prime_two.coprime_iff_not_dvd.mpr
      (fun d => Nat.not_even_iff_odd.mpr ho (even_iff_two_dvd.mpr d))
    exact (a.mul_left a).mul_left ((H.pr hm).coprime_iff_not_dvd.mpr (H.avoid hl hm hq))
  have C := Nat.dvd_gcd (orderOf_dvd_of_pow_eq_one A) (orderOf_dvd_of_pow_eq_one E)
  rw [B.gcd_eq_one] at C
  have D : x=1 := orderOf_eq_one_iff.mp (Nat.dvd_one.mp C)
  exact neg_eq_iff_eq_neg.mp D
end BinSieve.System

namespace BinSieve.System
open Finset
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem compSquare {p : ℕ} (hp : p∈n.primeFactors) (hr : 2≤r p) :
    4*(comp n p:ZMod (p*p))^2=1 := by
  have dv : p*p ∣ p^r p := by rw [← pow_two];exact pow_dvd_pow _ hr
  have z := (ZMod.natCast_eq_zero_iff _ _).mpr dv
  have e := congrArg (fun a : ℕ => (a:ZMod (p*p))) (H.complementary hp)
  rw [Nat.cast_add,z,add_zero,Nat.cast_one,Nat.cast_mul,Nat.cast_ofNat] at e
  rw [show (4:ZMod (p*p))=2^2 by ring,← mul_pow,e,one_pow]

theorem expThree (h3 : 3∈n.primeFactors) : n.factorization 3=1 := by
  have k := H.apos h3
  by_contra h
  have v : 9 ∣ 3^n.factorization 3 := pow_dvd_pow 3 (show 2≤n.factorization 3 by omega)
  have C : (comp n 3:ZMod 9)^2=1 := squareProd _ _ _ (fun q h => by
    obtain ⟨ne,hq⟩ := mem_erase.mp h
    rw [H.minusPower (Or.inl rfl) h3 hq ne.symm (H.others h3 rfl hq ne).1 (Or.inr rfl) v]
    ring)
  obtain ⟨a,ha⟩ := H.threeEven h3 rfl
  have d := H.pos 3 h3
  have E : 4*(comp n 3:ZMod 9)^2=1 := H.compSquare h3 (by omega)
  rw [C,mul_one] at E
  exact (by decide : (4:ZMod 9)≠1) E

theorem extra (s : Finset ℕ) (hc : s.card<3) :
    ∃ q ∈ n.primeFactors, q ∉ s ∧ ∀ p ∈ n.primeFactors,p<q → p∈s := by
  have ne : (n.primeFactors \ s).Nonempty := sdiff_nonempty.mpr (by
    intro h
    have := card_le_card h
    have := H.three
    omega)
  let q := (n.primeFactors \ s).min' ne
  obtain ⟨hq,hn⟩ := mem_sdiff.mp (min'_mem _ ne)
  refine ⟨q,hq,hn,?_⟩
  intro p hp lt
  by_contra e
  have le : q ≤ p := min'_le _ p (mem_sdiff.mpr ⟨hp,e⟩)
  omega

theorem smallDiv {q} (hq : q∈n.primeFactors) (o : Odd (r q)) (s : Finset ℕ)
    (hs : ∀ p ∈ n.primeFactors,p<q → p∈s) :
    (1+q)/2 ∣ ∏ p ∈ s,p^n.factorization p := by
  let y := (1+q)/2
  have Q := H.gt hq
  have Y : y≠0 := by unfold y;omega
  have D : y∣n := H.oddDiv hq o
  have sub : y.primeFactors ⊆ s := by
    intro p hp
    have d := Nat.dvd_of_mem_primeFactors hp
    have le := Nat.le_of_dvd (Nat.pos_of_ne_zero Y) d
    exact hs p (Nat.mem_primeFactors.mpr ⟨Nat.prime_of_mem_primeFactors hp,d.trans D,H.nz⟩) (by unfold y at le;omega)
  change y ∣ _
  rw [Nat.prod_primeFactors_pow_factorization Y]
  have A : (∏ p ∈ y.primeFactors,p^y.factorization p) ∣ ∏ p ∈ y.primeFactors,p^n.factorization p :=
    prod_dvd_prod_of_dvd _ _ (fun p _ => pow_dvd_pow p ((Nat.factorization_le_iff_dvd Y H.nz).mpr D p))
  exact A.trans (prod_dvd_prod_of_subset _ _ _ sub)

theorem hasFive (h3 : 3∈n.primeFactors) : 5∈n.primeFactors := by
  obtain ⟨q,hq,ne,lt⟩ := H.extra {3} (by decide)
  have diff : q≠3 := by simpa using ne
  obtain ⟨o,h4,_⟩ := H.others h3 rfl hq diff
  have D := H.smallDiv hq o {3} lt
  simp only [prod_singleton,H.expThree h3,pow_one] at D
  have le := Nat.le_of_dvd (by decide : 0<3) D
  have Q := H.gt hq
  have : q=5 := by omega
  rwa [this] at hq
end BinSieve.System
namespace BinSieve.System
open Finset
variable {n : ℕ} {r : ℕ → ℕ} (H : System n r)
include H
theorem expFive (h3 : 3∈n.primeFactors) (h5 : 5∈n.primeFactors) : n.factorization 5=1 := by
  have hr : 2≤r 5 := by
    by_contra hh
    have := H.pos 5 h5
    have R : r 5=1 := by omega
    obtain ⟨q,hq,ne,_⟩ := H.extra {3,5} (by decide)
    simp only [mem_insert,mem_singleton,not_or] at ne
    have a := (dvd_pow_self q (H.apos hq).ne').trans (H.cross hq h5 ne.2)
    rw [R,pow_one] at a
    have b := Nat.le_of_dvd (by decide : 0<1+5) a
    have c := (H.others h3 rfl hq ne.1).2.1
    have d := H.gt hq
    omega
  have k := H.apos h5
  by_contra h
  have v : 25 ∣ 5^n.factorization 5 := pow_dvd_pow 5 (show 2≤n.factorization 5 by omega)
  let s := n.primeFactors.erase 5
  have hA : 3∈s := mem_erase.mpr ⟨by decide,h3⟩
  have C : ((∏ q ∈ s.erase 3,q^n.factorization q : ℕ):ZMod 25)^2=1 :=
    squareProd _ _ _ (fun q h => by
      obtain ⟨ne,hq⟩ := mem_erase.mp h
      obtain ⟨nf,hq⟩ := mem_erase.mp hq
      rw [H.minusPower (Or.inr rfl) h5 hq nf.symm (H.others h3 rfl hq ne).1 (Or.inr rfl) v]
      ring)
  have E : 4*(comp n 5:ZMod 25)^2=1 := H.compSquare h5 hr
  change 4*((∏ q ∈ s,q^n.factorization q : ℕ):ZMod 25)^2=1 at E
  rw [← mul_prod_erase _ _ hA,H.expThree h3,pow_one,Nat.cast_mul,mul_pow,C,mul_one] at E
  exact (by decide : (4:ZMod 25)*3^2≠1) E

theorem has29 (h3 : 3∈n.primeFactors) (h5 : 5∈n.primeFactors) : 29∈n.primeFactors := by
  obtain ⟨q,hq,ne,lt⟩ := H.extra {3,5} (by decide)
  simp only [mem_insert,mem_singleton,not_or] at ne
  obtain ⟨o,h4,_⟩ := H.others h3 rfl hq ne.1
  have D := H.smallDiv hq o {3,5} lt
  rw [prod_insert (by decide : 3∉({5}:Finset ℕ)),prod_singleton,H.expThree h3,H.expFive h3 h5,pow_one,pow_one] at D
  have le := Nat.le_of_dvd (by decide : 0<3*5) D
  have Q := H.gt hq
  have P := H.pr hq
  have Z : q=29 := by
    have ub : q≤29 := by omega
    interval_cases q <;> first | omega | norm_num at P | norm_num at D
  rwa [Z] at hq

set_option maxRecDepth 4000 in
theorem noThree (h3 : 3∈n.primeFactors) : False := by
  have h5 := H.hasFive h3
  have h29 := H.has29 h3 h5
  have E : (3:ZMod 29)^r 3 = -1 := H.neg h29 h3 (by decide)
  have T : (3:ZMod 29)^(r 3%28) = -1 := by
    rw [← Nat.mod_add_div (r 3) 28,pow_add,pow_mul,show (3:ZMod 29)^28=1 by decide,one_pow,mul_one] at E
    exact E
  have R : r 3%28=14 := by
    have tab : ∀ i:Fin 28,(3:ZMod 29)^i.val = -1 → i.val=14 := by decide
    exact tab ⟨_,by omega⟩ T
  have dv := H.halfDiv h3 (show r 3=14*(2*(r 3/28)+1) by omega) (show Odd (2*(r 3/28)+1) from ⟨_,rfl⟩)
  have D : 16493 ∣ n := (by norm_num : 16493 ∣ (1+3^14)/2).trans dv
  have ht : 16493∈n.primeFactors := Nat.mem_primeFactors.mpr ⟨by norm_num,D,H.nz⟩
  have o := (H.others h3 rfl ht (by decide)).1
  have C := H.minusPower (Or.inr rfl) h5 ht (by decide) o (Or.inl rfl) (dvd_pow_self 5 (H.apos h5).ne')
  exact (by decide : (16493:ZMod 5)≠ -1) C

theorem impossible : False := by
  apply H.excludeOne
  intro p hp
  obtain ⟨j,hj⟩ := (H.pr hp).odd_of_ne_two (by have := H.gt hp;omega)
  by_contra hn
  have e := H.forceThree hp (by omega)
  exact H.noThree (e ▸ hp)
end BinSieve.System

theorem BinSieve.finish : OMA.R_oeis_a395746_R1.H2 := by
  intro n ho hc _ he
  have hh : ∀ p : ℕ, ∃ r : ℕ, p ∈ n.primeFactors →
      0 < r ∧ p^n.factorization p*(1+p^r)=2*n := by
    intro p
    by_cases hp : p ∈ n.primeFactors
    · obtain ⟨r,hr,eq⟩ := he p hp
      exact ⟨r,fun _ => ⟨hr,by rw [add_comm 1,eq]⟩⟩
    · exact ⟨0,fun h => (hp h).elim⟩
  choose r hr using hh
  exact (BinSieve.System.mk ho hc (fun p hp => (hr p hp).1)
    (fun p hp => (hr p hp).2)).impossible

theorem OMA.solution : OMA.R_oeis_a395746_R1.H2 := BinSieve.finish
