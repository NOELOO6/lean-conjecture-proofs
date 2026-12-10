module
public import Density
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.Tactic

@[expose] public section
namespace BitPowers
open scoped Classical

open scoped Classical in
/-- All residues of the exact binary language, including words shorter than the modulus. -/
noncomputable def suffixes (k L : ℕ) : Finset ℕ :=
  (Finset.range (2^L)).filter fun z => ∃ n, Shape k n ∧ n % 2^L = z

private theorem mem_suffixes {k n : ℕ} (h : Shape k n) (L : ℕ) :
    n % 2^L ∈ suffixes k L :=
  Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.mod_lt _ (by positivity)),n,h,rfl⟩

/-- Each word is the initial word, ends in one, or ends in k zeros. When k≥5
the last case needs at most L suffix bits to determine the last L+5 bits. -/
theorem suffix_recurrence {k : ℕ} (hk : 5≤k) (L : ℕ) :
    (suffixes k (L+5)).card ≤ 1+(suffixes k (L+4)).card+(suffixes k L).card := by
  classical
  let m := 2^(L+5)
  let initial : Finset ℕ := {(2^(k-1))%m}
  let oddLast := (suffixes k (L+4)).image (fun t => (2*t+1)%m)
  let zeroLast := (suffixes k L).image (fun t => (2^k*t)%m)
  have hsub : suffixes k (L+5) ⊆ (initial ∪ oddLast) ∪ zeroLast := by
    intro z hz
    obtain ⟨_,n,hn,rfl⟩ := Finset.mem_filter.mp hz
    cases hn with
    | base => exact Finset.mem_union_left _ (Finset.mem_union_left _ (Finset.mem_singleton_self _))
    | @odd t ht =>
      apply Finset.mem_union_left
      apply Finset.mem_union_right
      apply Finset.mem_image.mpr
      refine ⟨t%2^(L+4), mem_suffixes ht _, ?_⟩
      have h := ((Nat.mod_modEq t (2^(L+4))).mul_left' 2).add_right 1
      simpa only [Nat.ModEq,m,show L+5=(L+4)+1 by omega,pow_succ'] using h
    | @shift t ht =>
      apply Finset.mem_union_right
      apply Finset.mem_image.mpr
      refine ⟨t%2^L, mem_suffixes ht _, ?_⟩
      have hd : 2^(L+5) ∣ 2^k*2^L := by rw [←pow_add]; exact pow_dvd_pow _ (by omega)
      exact ((Nat.mod_modEq t (2^L)).mul_left' (2^k)).of_dvd hd
  have u1 := Finset.card_union_le initial oddLast
  have u2 := Finset.card_union_le (initial ∪ oddLast) zeroLast
  have hi : initial.card=1 := Finset.card_singleton ..
  have ho : oddLast.card ≤ (suffixes k (L+4)).card := Finset.card_image_le
  have hz : zeroLast.card ≤ (suffixes k L).card := Finset.card_image_le
  exact (Finset.card_le_card hsub).trans (by omega)

/-- The characteristic growth rate is the positive solution of R^5=R^4+1. -/
theorem suffix_growth {k : ℕ} (hk : 5≤k) {R : ℝ} (hR : 1 ≤ R)
    (hroot : R^4+1 ≤ R^5) (L : ℕ) : ((suffixes k L).card : ℝ)+1 ≤ 17*R^L := by
  induction L using Nat.strong_induction_on with
  | h L ih =>
    by_cases hL : L<5
    · have hb := Finset.card_filter_le (Finset.range (2^L))
          (fun z => ∃ n, Shape k n ∧ n % 2^L=z)
      have hc : (suffixes k L).card ≤ 16 := by
        rw [Finset.card_range] at hb
        exact hb.trans (Nat.pow_le_pow_right (by decide) (by omega : L≤4))
      have hh := one_le_pow₀ hR (n := L)
      linarith [show ((suffixes k L).card : ℝ)≤16 by exact_mod_cast hc]
    · let d := L-5
      have hd : L=d+5 := by dsimp [d]; omega
      have h1 := ih (d+4) (by omega)
      have h2 := ih d (by omega)
      have h3 : ((suffixes k (d+5)).card : ℝ) ≤ 1+(suffixes k (d+4)).card+(suffixes k d).card := by
        exact_mod_cast suffix_recurrence hk d
      have h4 := mul_le_mul_of_nonneg_left hroot (show 0 ≤ 17*R^d by positivity)
      rw [hd,pow_add]
      rw [pow_add] at h1
      nlinarith only [h1,h2,h3,h4]

private theorem unshift {k t : ℕ} (hk : 1<k) (h : Shape k (2^k*t)) : Shape k t := by
  generalize hm : 2^k*t=m at h
  cases h with
  | base =>
    have hb : (2:ℕ)^(k-1)<2^k := Nat.pow_lt_pow_right (by decide) (by omega)
    have hpos : (0:ℕ)<2^(k-1) := by positivity
    cases t with
    | zero => simp only [Nat.mul_zero] at hm; omega
    | succ t =>
      have hh := Nat.le_mul_of_pos_right (2^k) (Nat.zero_lt_succ t)
      exact False.elim (Nat.not_le_of_gt hb (hm ▸ hh))
  | @odd n _ =>
    have he : 2 ∣ 2^k*t := dvd_mul_of_dvd_left (dvd_pow_self _ (by omega)) _
    omega
  | @shift n hn => exact (Nat.eq_of_mul_eq_mul_left (by positivity : 0<2^k) hm) ▸ hn

theorem shape_unshift_root {k t : ℕ} (hk : 1<k) (h : Shape k ((2*t)^k)) :
    Shape k (t^k) := unshift hk (by simpa only [mul_pow] using h)

open scoped Classical in
noncomputable def shaped (k N : ℕ) : Finset ℕ :=
  (Finset.range N).filter fun n => 0<n ∧ Shape k (n^k)

open scoped Classical in
noncomputable def oddShaped (k N : ℕ) : Finset ℕ :=
  (shaped k N).filter Odd

theorem oddShaped_card {k : ℕ} (hk : Odd k) (L : ℕ) :
    (oddShaped k (2^L)).card ≤ (suffixes k L).card := by
  classical
  let f := fun x : ℕ => x^k % 2^L
  have hinj : Set.InjOn f (oddShaped k (2^L) : Set ℕ) := by
    intro x hx y hy h
    obtain ⟨hx,hox⟩ := Finset.mem_filter.mp hx
    obtain ⟨hy,hoy⟩ := Finset.mem_filter.mp hy
    have hxy := odd_pow_injective hk hox hoy (show x^k ≡ y^k [MOD 2^L] from h)
    have hxlt := Finset.mem_range.mp (Finset.mem_filter.mp hx).1
    have hylt := Finset.mem_range.mp (Finset.mem_filter.mp hy).1
    simpa only [Nat.ModEq, Nat.mod_eq_of_lt hxlt, Nat.mod_eq_of_lt hylt] using hxy
  rw [← Finset.card_image_of_injOn hinj]
  apply Finset.card_le_card
  rintro z hz
  obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hz
  exact mem_suffixes ((Finset.mem_filter.mp (Finset.mem_filter.mp hx).1).2.2) L

theorem shaped_recurrence {k : ℕ} (hk : 1<k) (L : ℕ) :
    (shaped k (2^(L+1))).card ≤ (oddShaped k (2^(L+1))).card + (shaped k (2^L)).card := by
  classical
  let evenPart := (shaped k (2^L)).image (2*·)
  have hs : shaped k (2^(L+1)) ⊆ oddShaped k (2^(L+1)) ∪ evenPart := by
    intro n hn
    rcases Nat.even_or_odd n with he|ho
    · obtain ⟨v,hv⟩ := he
      obtain ⟨hr,hpos,hshape⟩ := Finset.mem_filter.mp hn
      have hlt := Finset.mem_range.mp hr
      rw [pow_succ'] at hlt
      have heq : n=2*v := by omega
      rw [heq] at hr hpos hshape hlt ⊢
      apply Finset.mem_union_right
      exact Finset.mem_image.mpr ⟨v,Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),
        by omega, shape_unshift_root hk hshape⟩,rfl⟩
    · exact Finset.mem_union_left _ (Finset.mem_filter.mpr ⟨hn,ho⟩)
  exact (Finset.card_le_card hs).trans ((Finset.card_union_le _ _).trans
    (Nat.add_le_add_left Finset.card_image_le _))

/-- For any R at least 53/40 the exact finite bound holds, once R^5≥R^4+1.
One can also take the positive root of R^3=R+1, which is greater than 13/10. -/
theorem shaped_growth {k : ℕ} (hk : 5≤k) (ho : Odd k) {R : ℝ}
    (hR : (13:ℝ)/10 ≤ R) (hroot : R^4+1 ≤ R^5) (L : ℕ) :
    ((shaped k (2^L)).card : ℝ) ≤ 100*R^L := by
  induction L with
  | zero =>
    have h := Finset.card_filter_le (Finset.range (2^0)) (fun n => 0<n ∧ Shape k (n^k))
    have h' : (shaped k (2^0)).card ≤ 1 := by simpa only [shaped, Finset.card_range, pow_zero] using h
    simp only [pow_zero,mul_one]
    exact le_trans (by exact_mod_cast h' : ((shaped k 1).card:ℝ) ≤ 1) (by norm_num)
  | succ L ih =>
    have h1 := shaped_recurrence (k := k) (by omega) L
    have h2 := oddShaped_card ho (L+1)
    have h3 := suffix_growth hk (by linarith : 1 ≤ R) hroot (L+1)
    have h4 : ((shaped k (2^(L+1))).card : ℝ) ≤
        ((suffixes k (L+1)).card : ℝ) + (shaped k (2^L)).card := by exact_mod_cast
      (h1.trans (Nat.add_le_add_right h2 _))
    have ha : 100 ≤ 83*R := by linarith
    have hb := mul_le_mul_of_nonneg_left ha (show 0 ≤ R^L by positivity)
    rw [show R^(L+1)=R^L*R by rw [pow_succ]] at h3 ⊢
    nlinarith only [ih,h3,h4,hb]

private theorem counterexamples_empty_of_block {k N : ℕ} (hk : 1<k)
    (h : ∀ n, 0<n → ¬ Shape k (n^k)) : counterexamples k N = ∅ := by
  apply Finset.eq_empty_iff_forall_notMem.mpr
  intro n hn
  obtain ⟨_,hn,x,hx,he⟩ := Finset.mem_filter.mp hn
  exact h n hn (shape_of_power (by positivity) hk he)

/-- For every exponent, at most 100·R^L bases below 2^L can violate the registered
conjecture, for every R≥1.3 with R^5≥R^4+1. -/
theorem counterexamples_sharp {k : ℕ} (hk : 1<k) {R : ℝ}
    (hR : (13:ℝ)/10 ≤ R) (hroot : R^4+1 ≤ R^5) (L : ℕ) :
    ((counterexamples k (2^L)).card : ℝ) ≤ 100*R^L := by
  have hp : 0 ≤ R := by linarith
  rcases Nat.even_or_odd k with he|ho
  · obtain ⟨v,hv⟩ := he
    have empty : counterexamples k (2^L)=∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro n hn
      obtain ⟨_,hn,x,hx,eq⟩ := Finset.mem_filter.mp hn
      have rew (j : ℕ) : j^k=(j^v)^2 := by rw [← pow_mul]; congr 1; omega
      rw [rew n,rew x] at eq
      exact noPower2 _ (shape_of_power (by positivity) (by decide) eq)
    rw [empty]; simp only [Finset.card_empty,Nat.cast_zero]; positivity
  · by_cases h3 : k=3
    · subst k
      rw [counterexamples_empty_of_block (by decide) (fun n _ => noPower3 n)]
      simp only [Finset.card_empty,Nat.cast_zero]; positivity
    · have h5 : 5≤k := by obtain ⟨t,ht⟩ := ho; omega
      have incl : counterexamples k (2^L) ⊆ shaped k (2^L) := by
        intro n hn
        obtain ⟨hr,hn,x,hx,eq⟩ := Finset.mem_filter.mp hn
        exact Finset.mem_filter.mpr ⟨hr,hn,shape_of_power (by positivity) hk eq⟩
      exact (show ((counterexamples k (2^L)).card : ℝ) ≤ (shaped k (2^L)).card by
        exact_mod_cast Finset.card_le_card incl).trans (shaped_growth h5 ho hR hroot L)

private theorem counterexamples_mono (k : ℕ) {N M : ℕ} (h : N≤M) :
    counterexamples k N ⊆ counterexamples k M := by
  intro n hn
  obtain ⟨hr,hgood⟩ := Finset.mem_filter.mp hn
  exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ((Finset.mem_range.mp hr).trans_le h),hgood⟩

/-- The potential counterexample bases for each fixed exponent have natural density zero. -/
theorem counterexamples_density_zero {k : ℕ} (hk : 1<k) :
    Filter.Tendsto (fun N : ℕ => ((counterexamples k N).card : ℝ)/N)
      Filter.atTop (nhds 0) := by
  let R : ℝ := 53/40
  have hR : (13:ℝ)/10 ≤ R := by norm_num [R]
  have hroot : R^4+1 ≤ R^5 := by norm_num [R]
  have hlog : Filter.Tendsto (Nat.log 2) Filter.atTop Filter.atTop := by
    apply Filter.tendsto_atTop.2
    intro j
    filter_upwards [Filter.eventually_ge_atTop (2^j)] with N hN
    exact (Nat.le_log_iff_pow_le (by decide) (by have := Nat.two_pow_pos j; omega)).mpr hN
  have hsmall := (tendsto_pow_atTop_nhds_zero_of_lt_one (show 0≤R/2 by norm_num [R])
    (show R/2<1 by norm_num [R])).comp hlog
  have hlimit : Filter.Tendsto (fun N : ℕ => (100*R)*(R/2)^(Nat.log 2 N))
      Filter.atTop (nhds 0) := by simpa using hsmall.const_mul (100*R)
  apply squeeze_zero' (Filter.Eventually.of_forall (fun _ => by positivity)) ?_ hlimit
  filter_upwards [Filter.eventually_ge_atTop 1] with N hpos
  let d := Nat.log 2 N
  have hlo : 2^d ≤ N := Nat.pow_log_le_self _ (by omega)
  have hhi : N ≤ 2^(d+1) := (Nat.lt_pow_succ_log_self (by decide) _).le
  have hC : ((counterexamples k N).card : ℝ) ≤ 100*R^(d+1) :=
    (show ((counterexamples k N).card : ℝ) ≤ (counterexamples k (2^(d+1))).card by
      exact_mod_cast Finset.card_le_card (counterexamples_mono k hhi)).trans
      (counterexamples_sharp hk hR hroot _)
  have hl : (2:ℝ)^d ≤ N := by exact_mod_cast hlo
  have hnv : 0 < (N:ℝ) := by exact_mod_cast (show 0<N by omega)
  calc
    ((counterexamples k N).card : ℝ)/N ≤ (100*R^(d+1))/2^d :=
      div_le_div₀ (by positivity) hC (by positivity) hl
    _ = (100*R)*(R/2)^d := by
      rw [show R^(d+1)=R^d*R by rw [pow_succ], div_pow R 2 d]
      simp only [div_eq_mul_inv]; ac_rfl

end BitPowers
