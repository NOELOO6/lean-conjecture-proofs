/-
Frequencies of every factor of Dekking’s word

What are the limiting frequencies of finite factors in Dekking’s word, and which
symmetries preserve them?

Every finite binary word has a rational limiting frequency in Dekking’s two-block word.
Reversing a factor or complementing its bits preserves the frequency. For instance, 00
has frequency 1/10 and 01 has frequency 2/5. The function factorMass computes the
rational value for any word. These results cover conjecture C4 in Section 1.4 of
Cassaigne, Espinoza, Rigo and Stipulanti. The authors proved the one-letter case, uniform
recurrence and the two symmetries of the set of factors.

The proof uses the authors’ representation of Dekking’s word as the image of the base-3/2
Thue–Morse word under 0 ↦ 010 and 1 ↦ 101. For the underlying word, applying the
substitution twice to a periodic signed weight multiplies its squared norm by at most 15
as the period grows by a factor of 4. This gives cancellation on blocks of length 9ᵏ and
yields the one-letter frequencies on dyadic residue classes. Pulling a factor of length L
back through its three possible starting positions leaves at most 2(L−1) unresolved
adjacent pairs in total. After d rounds their normalized contribution is bounded by
(L−1)(2/3)ᵈ. The resulting rational recursion also pairs each reversed factor with the
reflected starting position.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A357448.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.Periodic
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Algebra.Order.Chebyshev

/-! # Factor frequencies for the two-block substitution in OEIS A357448

Dekking introduced the word in 2023. Cassaigne, Espinoza, Rigo and
Stipulanti identified it as the three-uniform image of the standard
base-3/2 Thue--Morse sequence and proved the one-letter frequency theorem
and its dyadic residue-class version (arXiv:2602.21895).
-/

@[expose] public section
namespace Conjectures.TwoBlockThueMorse

/-- Dekking's fixed point starting at 0. Each input pair (x,y) produces
the output triple (x,!x,x). Bits and starting positions are zero-based. -/
def word (n : Nat) : Bool :=
  if h : n=0 then false else
    if n%3=1 then !(word (2*(n/3))) else word (2*(n/3))
termination_by n
decreasing_by all_goals omega

def occurs : List Bool → Nat → Bool
  | [],_ => true
  | c::w,i => decide (word i=c) && occurs w (i+1)

def frequency (w : List Bool) (v : ℝ) : Prop :=
  Filter.Tendsto (fun N : Nat =>
    (∑ i ∈ Finset.range N, if occurs w i then (1:ℝ) else 0)/N) Filter.atTop (nhds v)

def standard (n : Nat) := word (2*n)

private theorem word_triple (n : Nat) : word (3*n)=standard n ∧
    word (3*n+1)=(!standard n) ∧ word (3*n+2)=standard n := by
  unfold standard
  constructor
  · rcases n with _|n
    · rfl
    · rw [word, dif_neg (by omega)]
      rw [if_neg (by omega),show 3*(n+1)/3=n+1 by omega]
  · constructor
    · rw [word,dif_neg (by omega),if_pos (by omega),show (3*n+1)/3=n by omega]
    · rw [word,dif_neg (by omega),if_neg (by omega),show (3*n+2)/3=n by omega]

private theorem standard_triple (n : Nat) : standard (3*n)=standard (2*n) ∧
    standard (3*n+1)=standard (2*n) ∧ standard (3*n+2)=(!standard (2*n+1)) := by
  change word (2*(3*n))=_ ∧ word (2*(3*n+1))=_ ∧ word (2*(3*n+2))=_
  rw [show 2*(3*n)=3*(2*n) by ring,show 2*(3*n+1)=3*(2*n)+2 by ring,
    show 2*(3*n+2)=3*(2*n+1)+1 by ring]
  exact ⟨(word_triple _).1,(word_triple _).2.2,(word_triple _).2.1⟩

private def sign (n : Nat) : ℝ := if standard n then -1 else 1

private theorem sign_triple (n : Nat) : sign (3*n)=sign (2*n) ∧
    sign (3*n+1)=sign (2*n) ∧ sign (3*n+2)= -sign (2*n+1) := by
  obtain ⟨a,b,c⟩ := standard_triple n
  unfold sign
  rw [a,b,c]
  cases standard (2*n+1) <;> norm_num

private theorem pairs (F : Nat → ℝ) (n : Nat) :
    ∑ i ∈ Finset.range (2*n), F i =
      ∑ i ∈ Finset.range n, (F (2*i)+F (2*i+1)) := by
  induction n with
  | zero => simp
  | succ n ih => simp only [Nat.mul_succ,Finset.sum_range_succ,ih]; ring

private theorem triples (F : Nat → ℝ) (n : Nat) :
    ∑ i ∈ Finset.range (3*n), F i =
      ∑ i ∈ Finset.range n, (F (3*i)+F (3*i+1)+F (3*i+2)) := by
  induction n with
  | zero => simp
  | succ n ih => simp only [Nat.mul_succ,Finset.sum_range_succ,ih]; ring

private theorem perm_sum (P s r : Nat) (hp : 0<P) (hs : P.Coprime s)
    (F : Nat → ℝ) (hF : Function.Periodic F P) :
    ∑ i ∈ Finset.range P,F (s*i+r)=∑ i ∈ Finset.range P,F i := by
  let e : Fin P → Fin P := fun i => ⟨(s*i.val+r)%P,Nat.mod_lt _ hp⟩
  have inj : Function.Injective e := by
    intro i j h
    have eq : s*i.val+r ≡ s*j.val+r [MOD P] := congrArg Fin.val h
    have v := Nat.ModEq.cancel_left_of_coprime hs (Nat.ModEq.add_right_cancel' r eq)
    apply Fin.ext
    simpa only [Nat.ModEq,Nat.mod_eq_of_lt i.isLt,Nat.mod_eq_of_lt j.isLt] using v
  rw [← Fin.sum_univ_eq_sum_range,← Fin.sum_univ_eq_sum_range]
  apply Fintype.sum_bijective e ⟨inj,Finite.surjective_of_injective inj⟩
  exact fun i => (hF.map_mod_nat _).symm

private def pull (f : Nat → ℝ) (i : Nat) : ℝ :=
  if i%2=0 then f (3*(i/2))+f (3*(i/2)+1) else -f (3*(i/2)+2)

private theorem pull_even (f : Nat → ℝ) (i : Nat) : pull f (2*i)=f (3*i)+f (3*i+1) := by
  simp [pull]
private theorem pull_odd (f : Nat → ℝ) (i : Nat) : pull f (2*i+1)= -f (3*i+2) := by
  simp [pull,show (2*i+1)%2=1 by omega,show (2*i+1)/2=i by omega]

private theorem pull_period (f : Nat → ℝ) (P : Nat) (p : Function.Periodic f P) :
    Function.Periodic (pull f) (2*P) := by
  intro i
  have tr (a : Nat) : f (a+3*P)=f a := (p.nat_mul 3) a
  simp only [pull,show (i+2*P)%2=i%2 by omega,show (i+2*P)/2=i/2+P by omega]
  rw [show 3*(i/2+P)=3*(i/2)+3*P by ring,
    show 3*(i/2)+3*P+1=(3*(i/2)+1)+3*P by ring,
    show 3*(i/2)+3*P+2=(3*(i/2)+2)+3*P by ring,tr,tr,tr]

private def energy (P : Nat) (f : Nat → ℝ) := ∑ i ∈ Finset.range P,(f i)^2
private def corr (P : Nat) (f : Nat → ℝ) (d : Nat) := ∑ i ∈ Finset.range P, f i*f (i+d)

private theorem sq_samples (P s r : Nat) (hp : 0<P) (hs : P.Coprime s)
    (f : Nat → ℝ) (hf : Function.Periodic f P) :
    ∑ i ∈ Finset.range P,(f (s*i+r))^2=energy P f := by
  exact perm_sum P s r hp hs (fun j => (f j)^2) (fun j => by simp only [hf j])

private theorem corr_samples (P s r d : Nat) (hp : 0<P) (hs : P.Coprime s)
    (f : Nat → ℝ) (hf : Function.Periodic f P) :
    ∑ i ∈ Finset.range P,f (s*i+r)*f (s*i+r+d)=corr P f d := by
  apply perm_sum P s r hp hs (fun j => f j*f (j+d))
  intro j
  simp only [show j+P+d=(j+d)+P by omega,hf j,hf (j+d)]

private theorem energy_pull (P : Nat) (hp : 0<P) (hs : P.Coprime 3) (f : Nat → ℝ)
    (hf : Function.Periodic f P) : energy (2*P) (pull f)=3*energy P f+2*corr P f 1 := by
  have sq := fun r => sq_samples P 3 r hp hs f hf
  have cc := corr_samples P 3 0 1 hp hs f hf
  simp only [Nat.add_zero] at cc
  have sq0 := sq 0
  simp only [Nat.add_zero] at sq0
  unfold energy at ⊢
  rw [pairs]
  simp only [pull_even,pull_odd,neg_sq,add_sq,Finset.sum_add_distrib]
  simp_rw [mul_assoc (2:ℝ)]
  rw [← Finset.mul_sum,sq0,sq 1,sq 2,cc]
  unfold energy; ring

private theorem corr_pull (P : Nat) (hp : 0<P) (hs : P.Coprime 3) (f : Nat → ℝ)
    (hf : Function.Periodic f P) : corr (2*P) (pull f) 1= -2*(corr P f 1+corr P f 2) := by
  have c02 := corr_samples P 3 0 2 hp hs f hf
  have c11 := corr_samples P 3 1 1 hp hs f hf
  have c21 := corr_samples P 3 2 1 hp hs f hf
  have c22 := corr_samples P 3 2 2 hp hs f hf
  simp only [Nat.add_zero,Nat.add_assoc] at c02 c11 c21 c22
  unfold corr at ⊢
  rw [pairs]
  simp only [show ∀ i:Nat,2*i+1+1=2*(i+1) by intro; omega,pull_even,pull_odd]
  simp only [Nat.mul_one,Nat.add_assoc,add_mul,mul_add,mul_neg,neg_mul,
    Finset.sum_add_distrib,Finset.sum_neg_distrib]
  rw [c02,c11,c21,c22]
  unfold corr
  ring

private theorem corr_bound (P d : Nat) (hp : 0<P) (f : Nat → ℝ) (hf : Function.Periodic f P) :
    -energy P f≤corr P f d ∧ corr P f d≤energy P f := by
  have rotated := sq_samples P 1 d hp (by simp) f hf
  simp only [one_mul] at rotated
  have up : ∑ i ∈ Finset.range P,2*(f i*f (i+d)) ≤
      ∑ i ∈ Finset.range P,((f i)^2+(f (i+d))^2) := by
    apply Finset.sum_le_sum
    intro i _; nlinarith [sq_nonneg (f i-f (i+d))]
  have low : ∑ i ∈ Finset.range P, -(2*(f i*f (i+d))) ≤
      ∑ i ∈ Finset.range P,((f i)^2+(f (i+d))^2) := by
    apply Finset.sum_le_sum
    intro i _; nlinarith [sq_nonneg (f i+f (i+d))]
  rw [Finset.sum_add_distrib,rotated,← Finset.mul_sum] at up
  rw [Finset.sum_add_distrib,rotated,Finset.sum_neg_distrib,← Finset.mul_sum] at low
  unfold corr energy at *
  constructor <;> linarith

private theorem twice_energy (P : Nat) (hp : 0<P) (hs : P.Coprime 3) (f : Nat → ℝ)
    (hf : Function.Periodic f P) : energy (4*P) (pull (pull f))≤15*energy P f := by
  rw [show 4*P=2*(2*P) by omega,
    energy_pull (2*P) (by omega) ((by decide : Nat.Coprime 2 3).mul_left hs) (pull f) (pull_period f P hf),
    energy_pull P hp hs f hf,corr_pull P hp hs f hf]
  have h1 := corr_bound P 1 hp f hf
  have h2 := corr_bound P 2 hp f hf
  linarith

private def iter : Nat → (Nat → ℝ) → (Nat → ℝ)
  | 0,f => f
  | k+1,f => iter k (pull (pull f))

private theorem iter_energy (k P : Nat) (hp : 0<P) (hs : P.Coprime 3) (f : Nat → ℝ)
    (hf : Function.Periodic f P) : energy (4^k*P) (iter k f)≤15^k*energy P f := by
  induction k generalizing P f with
  | zero => simp [iter]
  | succ k ih =>
    rw [pow_succ,iter,Nat.mul_assoc]
    have p := pull_period (pull f) (2*P) (pull_period f P hf)
    rw [show 2*(2*P)=4*P by omega] at p
    have h := ih (4*P) (by omega) ((by decide : Nat.Coprime 4 3).mul_left hs) (pull (pull f)) p
    have u := mul_le_mul_of_nonneg_left (twice_energy P hp hs f hf) (show 0≤(15:ℝ)^k by positivity)
    rw [pow_succ]; linarith

private def dot (f : Nat → ℝ) (o N : Nat) := ∑ i ∈ Finset.range N, f i*sign (o+i)

private theorem dot_step (f : Nat → ℝ) (a n : Nat) : dot f (3*a) (3*n)=dot (pull f) (2*a) (2*n) := by
  unfold dot
  rw [triples,pairs]
  apply Finset.sum_congr rfl
  intro i _
  simp only [pull_even,pull_odd]
  rw [show 3*a+3*i=3*(a+i) by ring,show 3*a+(3*i+1)=3*(a+i)+1 by ring,
    show 3*a+(3*i+2)=3*(a+i)+2 by ring,(sign_triple _).1,(sign_triple _).2.1,(sign_triple _).2.2]
  rw [show 2*(a+i)=2*a+2*i by ring,show 2*a+(2*i+1)=2*a+2*i+1 by ring]
  ring

private theorem dot_two (f : Nat → ℝ) (a n : Nat) :
    dot f (9*a) (9*n)=dot (pull (pull f)) (4*a) (4*n) := by
  rw [show 9*a=3*(3*a) by omega,show 9*n=3*(3*n) by omega,dot_step,
    show 2*(3*a)=3*(2*a) by omega,show 2*(3*n)=3*(2*n) by omega,dot_step]
  congr 1 <;> omega

private theorem dot_iter (k : Nat) (f : Nat → ℝ) (a n : Nat) :
    dot f (9^k*a) (9^k*n)=dot (iter k f) (4^k*a) (4^k*n) := by
  induction k generalizing a n f with
  | zero => simp [iter]
  | succ k ih =>
    rw [pow_succ' 9 k,Nat.mul_assoc,Nat.mul_assoc,dot_two]
    rw [show 4*(9^k*a)=9^k*(4*a) by ring,show 4*(9^k*n)=9^k*(4*n) by ring,ih]
    simp only [pow_succ,iter,Nat.mul_assoc]

private theorem block_sign (k P a : Nat) (hp : 0<P) (hs : P.Coprime 3)
    (f : Nat → ℝ) (hf : Function.Periodic f P) (bu : ∀ i, |f i|≤1) :
    |dot f (9^k*a) (9^k)|≤(P:ℝ)*8^k := by
  have e0 : energy P f≤P := by
    calc energy P f ≤ ∑ _i ∈ Finset.range P,(1:ℝ) := by
           apply Finset.sum_le_sum; intro i _
           have h := abs_le.mp (bu i); nlinarith [mul_nonneg (by linarith : 0≤1-f i) (by linarith : 0≤1+f i)]
         _ = P := by simp
  have e := iter_energy k P hp hs f hf
  have size : 4^k≤4^k*P := by simpa using Nat.mul_le_mul_left (4^k) (show 1≤P by omega)
  have sub : energy (4^k) (iter k f)≤energy (4^k*P) (iter k f) := by
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono size) (fun i _ _ => sq_nonneg _)
  have cs := sq_sum_le_card_mul_sum_sq (s:=Finset.range (4^k)) (f:=fun i => (iter k f i)*sign (4^k*a+i))
  have sign_sq (j : Nat) : (sign j)^2=1 := by unfold sign; split <;> norm_num
  simp only [Finset.card_range,Nat.cast_pow,Nat.cast_ofNat,mul_pow,sign_sq,mul_one] at cs
  have boundsq : (dot (iter k f) (4^k*a) (4^k))^2≤(4:ℝ)^k*(15^k*P) := by
    exact cs.trans (mul_le_mul_of_nonneg_left (sub.trans <| e.trans <| mul_le_mul_of_nonneg_left e0 (by positivity)) (by positivity))
  have small : (60:ℝ)^k≤64^k := pow_le_pow_left₀ (by norm_num) (by norm_num) _
  have pr : (1:ℝ)≤P := by exact_mod_cast hp
  have ec : (4:ℝ)^k*(15^k*P)=60^k*P := by rw [← mul_assoc,← mul_pow]; norm_num
  rw [ec] at boundsq
  have lim : (60:ℝ)^k*P ≤ (P*8^k:ℝ)^2 := by
    calc _ ≤ (64:ℝ)^k*P := mul_le_mul_of_nonneg_right small (by positivity)
         _ ≤ (64:ℝ)^k*((P:ℝ)*P) := mul_le_mul_of_nonneg_left (by nlinarith) (by positivity)
         _ = (P*8^k:ℝ)^2 := by rw [mul_pow,← pow_mul, Nat.mul_comm k 2,pow_mul]; ring
  have eq := dot_iter k f a 1
  simp only [Nat.mul_one] at eq
  rw [eq]
  have b := boundsq.trans lim
  nlinarith [sq_abs (dot (iter k f) (4^k*a) (4^k)),abs_nonneg (dot (iter k f) (4^k*a) (4^k)),
    show 0≤(P:ℝ)*8^k by positivity]


private theorem signed_bound (f : Nat → ℝ) (bu : ∀ i, |f i|≤1) (o N : Nat) :
    |dot f o N|≤N := by
  calc |dot f o N| ≤ ∑ i ∈ Finset.range N, |f i*sign (o+i)| :=
         Finset.abs_sum_le_sum_abs ..
       _ ≤ ∑ _i ∈ Finset.range N,(1:ℝ) := by
         apply Finset.sum_le_sum
         intro i _
         rw [abs_mul]
         have : |sign (o+i)|=1 := by unfold sign; split <;> norm_num
         simpa [this] using bu i
       _ = N := by simp

private theorem dot_add (f : Nat → ℝ) (o M N : Nat) :
    dot f o (M+N)=dot f o M+dot (fun i => f (M+i)) (o+M) N := by
  unfold dot
  rw [Finset.sum_range_add]
  simp only [Nat.add_assoc]

private theorem many_signed (P k q : Nat) (hp : 0<P) (hs : P.Coprime 3)
    (f : Nat → ℝ) (hf : Function.Periodic f P) (bu : ∀ i, |f i|≤1) :
    |dot f 0 (q*9^k)|≤(q:ℝ)*P*8^k := by
  induction q with
  | zero => simp [dot]
  | succ q ih =>
    rw [Nat.succ_mul,dot_add]
    simp only [Nat.zero_add]
    have p : Function.Periodic (fun i => f (q*9^k+i)) P := by
      intro i; exact (congrArg f (Nat.add_assoc _ _ _).symm).trans (hf _)
    have one := block_sign k P q hp hs _ p (fun i => bu _)
    rw [Nat.mul_comm (9^k) q] at one
    refine (abs_add_le ..).trans ?_
    push_cast
    linarith

private theorem weighted_zero (P : Nat) (hp : 0<P) (hs : P.Coprime 3)
    (f : Nat → ℝ) (hf : Function.Periodic f P) (bu : ∀ i, |f i|≤1) :
    Filter.Tendsto (fun N : Nat => dot f 0 N/N) Filter.atTop (nhds 0) := by
  apply Metric.tendsto_atTop.mpr
  intro ε hε
  have lim := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ)≤8/9)
    (by norm_num : (8/9:ℝ)<1)).const_mul (P:ℝ)
  obtain ⟨k,hk⟩ := Metric.tendsto_atTop.mp lim (ε/2) (by positivity)
  have first := hk k le_rfl
  simp only [mul_zero,Real.dist_eq,sub_zero] at first
  obtain ⟨K,hK⟩ := Metric.tendsto_atTop.mp (tendsto_const_div_atTop_nhds_zero_nat ((9:ℝ)^k))
    (ε/2) (by positivity)
  refine ⟨max 1 K,?_⟩
  intro N hN
  have second := hK N (le_trans (le_max_right _ _) hN)
  simp only [Real.dist_eq,sub_zero] at second ⊢
  let q := N/9^k
  let r := N%9^k
  have dec : N=q*9^k+r := (Nat.div_add_mod' N (9^k)).symm
  have pp : 0<(9:Nat)^k := by positivity
  have rem : r<9^k := Nat.mod_lt _ pp
  have nr : (N:ℝ)=q*(9:ℝ)^k+r := by exact_mod_cast dec
  have sr : (r:ℝ)≤(9:ℝ)^k := by exact_mod_cast rem.le
  have qbound : (q:ℝ)*9^k≤N := by linarith [Nat.cast_nonneg (α:=ℝ) r]
  have nn : (0:ℝ)<N := by exact_mod_cast (show 0<N by omega)
  have err : |dot f 0 N| ≤ (q:ℝ)*P*8^k+9^k := by
    conv_lhs => rw [dec,dot_add]
    refine (abs_add_le ..).trans ?_
    exact add_le_add (many_signed P k q hp hs f hf bu)
      ((signed_bound _ (fun i => bu _) _ r).trans sr)
  have scale := mul_le_mul_of_nonneg_right qbound (show 0 ≤ (P:ℝ)*(8/9:ℝ)^k by positivity)
  rw [div_pow] at scale
  have cancel : (q:ℝ)*9^k*((P:ℝ)*(8^k/9^k))=q*P*8^k := by field_simp
  rw [cancel] at scale
  have hfirst : (P:ℝ)*(8/9:ℝ)^k<ε/2 := (le_abs_self _).trans_lt first
  have hsecond : (9:ℝ)^k/N<ε/2 := (le_abs_self _).trans_lt second
  rw [div_pow] at hfirst
  have v := mul_lt_mul_of_pos_left hfirst nn
  have z := (div_lt_iff₀ nn).mp hsecond
  rw [abs_div,abs_of_pos nn,div_lt_iff₀ nn]
  linarith

private def onClass (P r i : Nat) : ℝ := if i%P=r then 1 else 0
private def along (P r N : Nat) := ∑ i ∈ Finset.range N,sign (P*i+r)

private theorem masked (P r N : Nat) (hr : r<P) : dot (onClass P r) 0 (P*N)=along P r N := by
  induction N with
  | zero => simp [dot,along]
  | succ N ih =>
    rw [Nat.mul_succ,dot_add]
    have last : dot (fun i => onClass P r (P*N+i)) (0+P*N) P=sign (P*N+r) := by
      unfold dot
      rw [Finset.sum_eq_single r]
      · simp [onClass,Nat.mod_eq_of_lt hr]
      · intro b hb hbr
        have lt := Finset.mem_range.mp hb
        simp [onClass,Nat.mod_eq_of_lt lt,hbr]
      · simp [hr]
    rw [ih,last]; simp [along,Finset.sum_range_succ]

private theorem along_zero (P r : Nat) (hp : 0<P) (hs : P.Coprime 3) (hr : r<P) :
    Filter.Tendsto (fun N : Nat => along P r N/N) Filter.atTop (nhds 0) := by
  have hf : Function.Periodic (onClass P r) P := by intro i; simp [onClass]
  have bu (i : Nat) : |onClass P r i|≤1 := by unfold onClass; split <;> norm_num
  have w := weighted_zero P hp hs _ hf bu
  have toTop : Filter.Tendsto (fun N : Nat => P*N) Filter.atTop Filter.atTop :=
    Filter.tendsto_atTop_mono (f:=fun N : Nat => N) (fun N => by simpa using Nat.mul_le_mul_right N hp) Filter.tendsto_id
  have v := (w.comp toTop).const_mul (P:ℝ)
  rw [mul_zero] at v
  refine v.congr (fun N => ?_)
  simp only [Function.comp_apply,masked P r N hr,Nat.cast_mul]
  have nz : (P:ℝ)≠0 := by positivity
  by_cases hN : N=0
  · simp [hN]
  · field_simp

private def hit : List Bool → Nat → Bool
  | [],_ => true
  | c::w,i => decide (standard i=c) && hit w (i+1)

private def matchCount (w : List Bool) (s o N : Nat) : ℝ :=
  ∑ i ∈ Finset.range N,if hit w (s*i+o) then 1 else 0

private theorem singleton_count (c : Bool) (P r N : Nat) :
    2*matchCount [c] P r N=(N:ℝ)+(if c then -1 else 1)*along P r N := by
  have point (i : Nat) :
      2*(if hit [c] (P*i+r) then (1:ℝ) else 0)=
        1+(if c then -1 else 1)*sign (P*i+r) := by
    cases c <;> cases h : standard (P*i+r) <;> norm_num [hit,sign,h]
  unfold matchCount along
  rw [Finset.mul_sum,Finset.mul_sum]
  simp_rw [point]
  simp [Finset.sum_add_distrib]

private theorem singleton_frequency (c : Bool) (a r : Nat) (hr : r<2^a) :
    Filter.Tendsto (fun N : Nat => matchCount [c] (2^a) r N/N) Filter.atTop (nhds (1/2:ℝ)) := by
  have hz := along_zero (2^a) r (by positivity) ((by decide : Nat.Coprime 2 3).pow_left a) hr
  have h := ((hz.const_mul (if c then (-1:ℝ) else 1)).const_add 1).div_const 2
  norm_num at h
  refine h.congr' ?_
  filter_upwards [Filter.eventually_gt_atTop (0:Nat)] with n hn
  have nn : (n:ℝ)≠0 := by positivity
  have eq := singleton_count c (2^a) r n
  cases c <;> simp at eq ⊢ <;> field_simp <;> linarith

private def parent (i : Nat) := 2*(i/3)+(i%3)/2
private def readBit (r : Nat) (c : Bool) := if r%3=2 then !c else c

private def restrictWord : Nat → List Bool → Option (List Bool)
  | _,[] => some []
  | r,[c] => some [readBit r c]
  | r,c::b::w =>
    if r%3=0 then
      if b=c then restrictWord (r+1) (b::w) else none
    else (restrictWord (r+1) (b::w)).map ((readBit r c)::·)

private theorem standard_rule (n : Nat) : standard n=readBit n (standard (parent n)) := by
  obtain ⟨q,r,hr,rfl⟩ : ∃ q r : Nat,r<3 ∧ n=3*q+r := ⟨n/3,n%3,by omega,by omega⟩
  have h := standard_triple q
  have div : (3*q+r)/3=q := by omega
  have mod : (3*q+r)%3=r := by omega
  simp only [readBit,parent,div,mod]
  interval_cases r <;> norm_num <;> tauto

private theorem parent_step (i : Nat) (h : i%3≠0) : parent (i+1)=parent i+1 := by
  unfold parent; omega
private theorem parent_hold (i : Nat) (h : i%3=0) : parent (i+1)=parent i := by
  unfold parent; omega

private theorem restrict_mod (r s : Nat) (e : r%3=s%3) (w : List Bool) :
    restrictWord r w=restrictWord s w := by
  induction w generalizing r s with
  | nil => rfl
  | cons c w ih =>
    cases w with
    | nil => simp [restrictWord,readBit,e]
    | cons b bs =>
      simp only [restrictWord,readBit,e,ih (r+1) (s+1) (by omega)]

private theorem hit_restrict (w : List Bool) (i : Nat) : hit w i=
    ((restrictWord i w).map (fun v => hit v (parent i))).getD false := by
  induction w generalizing i with
  | nil => rfl
  | cons c w ih =>
    have t := standard_rule i
    cases w with
    | nil =>
      cases c <;> by_cases e : i%3=2 <;> cases h : standard (parent i) <;>
        simp_all [hit,restrictWord,readBit]
    | cons b bs =>
      rw [restrictWord]
      by_cases z : i%3=0
      · have a : standard i=standard (i+1) := by
          conv_lhs => rw [standard_rule]
          conv_rhs => rw [standard_rule]
          simp only [readBit,if_neg (show i%3≠2 by omega),if_neg (show (i+1)%3≠2 by omega),
            parent_hold i z]
        rw [if_pos z]
        by_cases e : b=c
        · subst b
          rw [if_pos rfl,← parent_hold i z,← ih (i+1)]
          simp [hit,a]
        · rw [if_neg e]
          cases c <;> cases b <;> cases h : standard (i+1) <;> simp_all [hit]
      · rw [if_neg z,hit,ih (i+1),parent_step i z]
        cases h : restrictWord (i+1) (b::bs) with
        | none => simp
        | some v =>
          simp only [Option.map_some,Option.getD_some,hit]
          rw [t]
          by_cases e : i%3=2 <;> cases c <;> cases standard (parent i) <;> simp [readBit,e]

private def span (r L : Nat) := if L=0 then 0 else 1+parent (r+(L-1))-parent r

private theorem parent_mono : Monotone parent := by
  have val (n : Nat) : parent n=2*n/3 := by
    unfold parent
    obtain hh|hh|hh : n%3=0 ∨ n%3=1 ∨ n%3=2 := by omega
    all_goals omega
  intro i j h; rw [val,val]; exact Nat.div_le_div_right (by omega)

private theorem length_restrict (w v : List Bool) (r : Nat) (h : restrictWord r w=some v) :
    v.length=span r w.length := by
  induction w generalizing v r with
  | nil => simpa [span,restrictWord] using congrArg (fun o => (o.getD []).length) h.symm
  | cons c w ih =>
    cases w with
    | nil =>
      simp [restrictWord] at h; subst v; simp [span]
    | cons b bs =>
      rw [restrictWord] at h
      have mon := parent_mono (show r+1≤(r+1)+bs.length by omega)
      change parent (r+1)≤parent (r+1+bs.length) at mon
      by_cases z : r%3=0
      · simp only [if_pos z] at h
        split at h
        · rw [ih _ (r+1) h]
          simp [span,parent_hold r z,Nat.add_assoc,Nat.add_comm bs.length 1]
        · contradiction
      · simp only [if_neg z] at h
        cases eq : restrictWord (r+1) (b::bs) with
        | none => simp [eq] at h
        | some u =>
          simp [eq] at h; subst v
          simp only [List.length_cons,ih u (r+1) eq]
          simp [span]
          rw [show r+(bs.length+1)=r+1+bs.length by omega,parent_step _ z] at *
          omega

private theorem shortens (w v : List Bool) (r : Nat) (large : 4≤w.length)
    (h : restrictWord r w=some v) : v.length<w.length := by
  rw [length_restrict w v r h]; unfold span parent; split <;> omega

private theorem nonempty_restrict (w v : List Bool) (r : Nat) (ne : w≠[])
    (h : restrictWord r w=some v) : 0<v.length := by
  rw [length_restrict w v r h]
  unfold span
  have L : w.length≠0 := by simpa using ne
  rw [if_neg L]
  have mon := parent_mono (Nat.le_add_right r (w.length-1))
  change parent r≤parent (r+(w.length-1)) at mon
  omega

private def initialMass : List Bool → ℚ
  | [] => 1
  | [_] => 1/2
  | [a,b] => if a=b then 3/10 else 1/5
  | [a,b,c] => if a=c ∧ a≠b then 1/20 else 3/20
  | _ => 0

private def standardMass (w : List Bool) : ℚ :=
  if h : w.length<4 then initialMass w else
    let atPhase := fun r : Nat =>
      match _eq : restrictWord r w with
      | none => 0
      | some v => standardMass v
    (atPhase 0+atPhase 1+atPhase 2)/3
termination_by w.length
decreasing_by exact shortens _ _ _ (by omega) _eq

private theorem mass_short {w : List Bool} (h : w.length<4) : standardMass w=initialMass w := by
  rw [standardMass,dif_pos h]

private def part (r : Nat) (w : List Bool) := ((restrictWord r w).map standardMass).getD 0

private theorem balance (w : List Bool) : 3*standardMass w=part 0 w+part 1 w+part 2 w := by
  by_cases h : w.length<4
  · match w with
    | [] => norm_num [part,restrictWord,readBit,mass_short,initialMass]
    | [a] => cases a <;> norm_num [part,restrictWord,readBit,mass_short,initialMass]
    | [a,b] => cases a <;> cases b <;> norm_num [part,restrictWord,readBit,mass_short,initialMass]
    | [a,b,c] => cases a <;> cases b <;> cases c <;> norm_num [part,restrictWord,readBit,mass_short,initialMass]
    | _::_::_::_::_ => simp only [List.length_cons] at h; omega
  · rw [standardMass,dif_neg h]
    unfold part
    dsimp only
    split <;> split <;> split <;> simp_all <;> ring

private theorem bounds (w : List Bool) : 0 ≤ standardMass w ∧ standardMass w ≤ 1 := by
  induction len : w.length using Nat.strong_induction_on generalizing w with
  | h n ih =>
    by_cases sm : w.length<4
    · rw [mass_short sm]
      match w with
      | [] => norm_num [initialMass]
      | [a] => norm_num [initialMass]
      | [a,b] => cases a <;> cases b <;> norm_num [initialMass]
      | [a,b,c] => cases a <;> cases b <;> cases c <;> norm_num [initialMass]
      | _::_::_::_::_ => simp only [List.length_cons] at sm; omega
    have b (r : Nat) : 0 ≤ part r w ∧ part r w ≤ 1 := by
      unfold part
      cases eq : restrictWord r w with
      | none => norm_num
      | some v => exact ih _ (len ▸ shortens w v r (by omega) eq) v rfl
    have eq := balance w
    constructor <;> linarith [(b 0).1,(b 0).2,(b 1).1,(b 1).2,(b 2).1,(b 2).2]

private def flipWord (w : List Bool) := w.map (!·)

private theorem restrict_flip (r : Nat) (w : List Bool) :
    restrictWord r (flipWord w)=(restrictWord r w).map flipWord := by
  induction w generalizing r with
  | nil => rfl
  | cons c w ih =>
    cases w with
    | nil =>
      cases c <;> by_cases p : r%3=2 <;> simp [flipWord,restrictWord,readBit,p]
    | cons b bs =>
      change restrictWord r ((!c)::flipWord (b::bs))=_
      change restrictWord r ((!c)::(!b)::flipWord bs)=_
      simp only [restrictWord]
      have neg : ((!b)=(!c)) ↔ b=c := by cases b <;> cases c <;> decide
      simp only [neg]
      change (if r%3=0 then (if b=c then restrictWord (r+1) (flipWord (b::bs)) else none)
        else (restrictWord (r+1) (flipWord (b::bs))).map ((readBit r (!c))::·))=_
      rw [ih (r+1)]
      by_cases z : r%3=0
      · by_cases eq : b=c <;> simp [z,eq]
      · simp only [if_neg z]
        cases restrictWord (r+1) (b::bs) <;> cases c <;> by_cases e : r%3=2 <;>
          simp [readBit,e,flipWord]

private theorem mass_flip (w : List Bool) : standardMass (flipWord w)=standardMass w := by
  induction len : w.length using Nat.strong_induction_on generalizing w with
  | h n ih =>
    by_cases sm : w.length<4
    · rw [mass_short (show (flipWord w).length<4 by simpa [flipWord]),mass_short sm]
      match w with
      | [] => rfl
      | [a] => rfl
      | [a,b] => cases a <;> cases b <;> rfl
      | [a,b,c] => cases a <;> cases b <;> cases c <;> rfl
      | _::_::_::_::_ => simp only [List.length_cons] at sm; omega
    have e (r : Nat) : part r (flipWord w)=part r w := by
      unfold part
      rw [restrict_flip]
      cases eq : restrictWord r w with
      | none => rfl
      | some v => exact ih _ (len ▸ shortens w v r (by omega) eq) v rfl
    have wa := balance (flipWord w)
    rw [e,e,e] at wa
    linarith [balance w]

private def branchCount (w : List Bool) (s o r N : Nat) : ℝ :=
  match restrictWord (s*r+o) w with
  | none => 0
  | some v => matchCount v (2*s) (parent (s*r+o)) N

private theorem matchCount_split (w : List Bool) (s o N : Nat) :
    matchCount w s o (3*N)=branchCount w s o 0 N+branchCount w s o 1 N+branchCount w s o 2 N := by
  have single (r : Nat) :
      (∑ i ∈ Finset.range N, (if hit w (s*(3*i+r)+o) then 1 else 0 : ℝ))=branchCount w s o r N := by
    have item (i : Nat) : hit w (s*(3*i+r)+o)=
        ((restrictWord (s*r+o) w).map (fun v => hit v (2*s*i+parent (s*r+o)))).getD false := by
      rw [hit_restrict]
      have h : s*(3*i+r)+o=3*(s*i)+(s*r+o) := by ring
      rw [restrict_mod _ (s*r+o) (by rw [h]; omega)]
      have val : parent (s*(3*i+r)+o)=2*s*i+parent (s*r+o) := by
        rw [h]; unfold parent
        rw [show (3*(s*i)+(s*r+o))/3=s*i+(s*r+o)/3 by omega,
          show (3*(s*i)+(s*r+o))%3=(s*r+o)%3 by omega]
        ring
      rw [val]
    unfold branchCount
    cases h : restrictWord (s*r+o) w with
    | none => simp [item,h]
    | some v => simp [item,h,matchCount]
  unfold matchCount
  rw [triples,Finset.sum_add_distrib,Finset.sum_add_distrib]
  simpa only [Nat.add_zero] using congrArg₂ (·+·) (congrArg₂ (·+·) (single 0) (single 1)) (single 2)

private theorem phases (F : Nat → ℝ) (s o : Nat) (hs : s%3≠0)
    (period : ∀ r, F r=F (r%3)) :
    F (s*0+o)+F (s*1+o)+F (s*2+o)=F 0+F 1+F 2 := by
  have modle := Nat.mod_lt o (by decide : 0<3)
  have smodle := Nat.mod_lt s (by decide : 0<3)
  have oo : o%3=0 ∨ o%3=1 ∨ o%3=2 := by omega
  have ss : s%3=1 ∨ s%3=2 := by omega
  rw [period (s*0+o),period (s*1+o),period (s*2+o)]
  rcases oo with h|h|h <;> rcases ss with j|j <;>
    simp only [Nat.mul_zero,Nat.zero_add,Nat.mul_one, Nat.add_mod _ o 3, Nat.mul_mod s 2 3,h,j] <;> norm_num <;> ring



private theorem span_mod (r s L : Nat) (e : r%3=s%3) : span r L=span s L := by
  unfold span parent
  split <;> omega

private theorem sum_excess (L : Nat) :
    (span 0 L-1)+(span 1 L-1)+(span 2 L-1)=2*(L-1) := by
  cases L with
  | zero => decide
  | succ L =>
    simp only [span,Nat.succ_ne_zero,if_false,Nat.add_sub_cancel]
    unfold parent
    obtain h|h|h : L%3=0 ∨ L%3=1 ∨ L%3=2 := by omega
    all_goals omega

private theorem matchCount_add (w : List Bool) (s o M N : Nat) :
    matchCount w s o (M+N)=matchCount w s o M+matchCount w s (s*M+o) N := by
  unfold matchCount
  rw [Finset.sum_range_add]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [show s*(M+i)+o=s*i+(s*M+o) by ring]

private theorem crude (w : List Bool) (s o N : Nat) :
    |matchCount w s o N-(N:ℝ)*(standardMass w:ℝ)|≤N := by
  have ht : 0 ≤ matchCount w s o N := by unfold matchCount; positivity
  have hu : matchCount w s o N ≤ N := by
    calc matchCount w s o N ≤ ∑ _i ∈ Finset.range N, (1:ℝ) := by
           apply Finset.sum_le_sum; intro i _; split <;> norm_num
         _ = N := by simp
  have bm : (0:ℝ) ≤ standardMass w ∧ (standardMass w:ℝ)≤1 := by exact_mod_cast bounds w
  have p := mul_nonneg (Nat.cast_nonneg (α:=ℝ) N) bm.1
  have u := mul_le_mul_of_nonneg_left bm.2 (Nat.cast_nonneg (α:=ℝ) N)
  apply abs_le.mpr; constructor <;> linarith

private theorem approximation (d : Nat) (w : List Bool) (a o : Nat) (ho : o<2^a)
    (ε : ℝ) (hε : 0<ε) : ∃ K : Nat, ∀ N≥K,
    |matchCount w (2^a) o N-(N:ℝ)*(standardMass w:ℝ)| ≤
      (N:ℝ)*((w.length-1:Nat):ℝ)*(2/3:ℝ)^d+N*ε := by
  induction d generalizing w a o ε with
  | zero =>
    cases w with
    | nil => exact ⟨0,fun n _ => by simp [matchCount,hit,mass_short,initialMass]; positivity⟩
    | cons c w =>
      cases w with
      | nil =>
        obtain ⟨K,hK⟩ := Metric.tendsto_atTop.mp (singleton_frequency c a o ho) ε hε
        refine ⟨max K 1,?_⟩
        intro N hN
        have nn : (0:ℝ)<N := by exact_mod_cast (show 0<N by omega)
        have err := hK N (le_trans (le_max_left _ _) hN)
        rw [Real.dist_eq,show matchCount [c] (2^a) o N/(N:ℝ)-1/2=
          (matchCount [c] (2^a) o N-N*(1/2))/N by field_simp,
          abs_div,abs_of_pos nn,div_lt_iff₀ nn] at err
        simpa [mass_short,initialMass,mul_comm] using err.le
      | cons b bs =>
        refine ⟨0,fun N _ => (crude _ _ _ _).trans ?_⟩
        have u : (1:ℝ) ≤ (( (c::b::bs).length-1 : Nat):ℝ) := by simp
        have := mul_le_mul_of_nonneg_left u (Nat.cast_nonneg (α:=ℝ) N)
        simp only [pow_zero,mul_one]; linarith [mul_nonneg (Nat.cast_nonneg (α:=ℝ) N) hε.le]
  | succ d ih =>
    let s := 2^a
    have sp : 0<s := by dsimp [s]; positivity
    have hs : s%3≠0 := by
      have cop := (by decide : Nat.Coprime 2 3).pow_left a
      intro h
      have dv : 3∣s := Nat.dvd_of_mod_eq_zero h
      change s.gcd 3=1 at cop
      rw [Nat.gcd_eq_right dv] at cop
      omega
    let ma := fun r : Nat => (part (s*r+o) w:ℝ)
    let ex := fun r : Nat => ((span (s*r+o) w.length-1:Nat):ℝ)
    have branch (r : Nat) (hr : r<3) : ∃ K : Nat, ∀ q≥K,
        |branchCount w s o r q-q*ma r| ≤ (q:ℝ)*ex r*(2/3:ℝ)^d+q*(ε/2) := by
      dsimp [branchCount,ma,ex,part]
      cases eq : restrictWord (s*r+o) w with
      | none => exact ⟨0,fun q _ => by simp; positivity⟩
      | some v =>
        have bound : parent (s*r+o)<2^(a+1) := by
          rw [pow_succ' 2 a]; change parent (s*r+o)<2*s
          unfold parent; change o<s at ho; interval_cases r <;> omega
        obtain ⟨K,hK⟩ := ih v (a+1) (parent (s*r+o)) bound (ε/2) (by positivity)
        refine ⟨K,fun q hq => ?_⟩
        have h := hK q hq
        rw [length_restrict w v _ eq,pow_succ' 2 a] at h
        exact h
    have sumM : ma 0+ma 1+ma 2=3*(standardMass w:ℝ) := by
      refine (phases (fun r => (part r w:ℝ)) s o hs ?_).trans ?_
      · intro r; unfold part; rw [restrict_mod r (r%3) (by omega)]
      · exact_mod_cast (balance w).symm
    have sumE : ex 0+ex 1+ex 2=2*((w.length-1:Nat):ℝ) := by
      refine (phases (fun r => ((span r w.length-1:Nat):ℝ)) s o hs ?_).trans ?_
      · intro r; rw [span_mod r (r%3) _ (by omega)]
      · exact_mod_cast sum_excess w.length
    obtain ⟨K0,b0⟩ := branch 0 (by decide)
    obtain ⟨K1,b1⟩ := branch 1 (by decide)
    obtain ⟨K2,b2⟩ := branch 2 (by decide)
    obtain ⟨A,hA⟩ := exists_nat_ge (4/ε)
    refine ⟨max (3*max K0 (max K1 K2)) A,?_⟩
    intro N hN
    let q := N/3
    let r := N%3
    have decomp : N=3*q+r := (Nat.div_add_mod N 3).symm
    have nr : (N:ℝ)=3*q+r := by exact_mod_cast decomp
    have rle : (r:ℝ)≤2 := by exact_mod_cast (show r≤2 by unfold r; omega)
    have q0 : K0≤q := by dsimp [q]; omega
    have q1 : K1≤q := by dsimp [q]; omega
    have q2 : K2≤q := by dsimp [q]; omega
    have e0 := abs_le.mp (b0 q q0); have e1 := abs_le.mp (b1 q q1); have e2 := abs_le.mp (b2 q q2)
    have tail := abs_le.mp (crude w s (s*(3*q)+o) r)
    have aN : (A:ℝ)≤N := by exact_mod_cast (show A≤N by omega)
    have four := (div_le_iff₀ hε).mp (hA.trans aN)
    have weight := congrArg (fun x : ℝ => q*x*(2/3:ℝ)^d) sumE
    have cent := congrArg (fun x : ℝ => q*x) sumM
    have nm := congrArg (fun x : ℝ => x*(standardMass w:ℝ)) nr
    have qN : 3*(q:ℝ)≤N := by linarith [Nat.cast_nonneg (α:=ℝ) r]
    have allow := mul_le_mul_of_nonneg_right qN
      (show 0≤((w.length-1:Nat):ℝ)*(2/3:ℝ)^d*(2/3) by positivity)
    have epsN := mul_le_mul_of_nonneg_right qN (show 0≤ε/2 by positivity)
    change |matchCount w s o N - (N:ℝ)*(standardMass w:ℝ)| ≤ _
    have cc : matchCount w s o N=branchCount w s o 0 q+branchCount w s o 1 q+
        branchCount w s o 2 q+matchCount w s (s*(3*q)+o) r := by
      conv_lhs => rw [decomp,matchCount_add,matchCount_split]
    rw [cc]
    rw [pow_succ]
    apply abs_le.mpr; constructor <;> linarith

private theorem standard_frequency (w : List Bool) (a o : Nat) (ho : o<2^a) :
    Filter.Tendsto (fun N : Nat => matchCount w (2^a) o N/N) Filter.atTop (nhds (standardMass w:ℝ)) := by
  apply Metric.tendsto_atTop.mpr
  intro ε hε
  have h := (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0:ℝ)≤2/3)
    (by norm_num : (2/3:ℝ)<1)).const_mul ((w.length-1:Nat):ℝ)
  obtain ⟨d,hd⟩ := Metric.tendsto_atTop.mp h (ε/2) (by positivity)
  have first := hd d le_rfl
  simp only [mul_zero,Real.dist_eq,sub_zero] at first
  obtain ⟨K,hK⟩ := approximation d w a o ho (ε/2) (by positivity)
  refine ⟨max K 1,?_⟩
  intro N hN
  have nn : (0:ℝ)<N := by exact_mod_cast (show 0<N by omega)
  have bound := hK N (le_trans (le_max_left _ _) hN)
  have half := mul_lt_mul_of_pos_left ((le_abs_self _).trans_lt first) nn
  rw [Real.dist_eq,show matchCount w (2^a) o N/(N:ℝ)-(standardMass w:ℝ)=
      (matchCount w (2^a) o N-N*(standardMass w:ℝ))/N by field_simp,
    abs_div,abs_of_pos nn,div_lt_iff₀ nn]
  linarith

private def originalBit (r : Nat) (c : Bool) := if r%3=1 then !c else c

private theorem original_rule (n : Nat) : word n=originalBit n (standard (n/3)) := by
  obtain ⟨q,r,hr,rfl⟩ : ∃ q r : Nat,r<3 ∧ n=3*q+r := ⟨n/3,n%3,by omega,by omega⟩
  have h := word_triple q
  have div : (3*q+r)/3=q := by omega
  have mod : (3*q+r)%3=r := by omega
  simp only [originalBit,div,mod]
  interval_cases r <;> norm_num <;> tauto

private def decode : Nat → List Bool → Option (List Bool)
  | _,[] => some []
  | r,[c] => some [originalBit r c]
  | r,c::b::w =>
    if r%3=2 then (decode (r+1) (b::w)).map (c::·)
    else if b=(!c) then decode (r+1) (b::w) else none

private theorem decode_mod (r s : Nat) (e : r%3=s%3) (w : List Bool) : decode r w=decode s w := by
  induction w generalizing r s with
  | nil => rfl
  | cons c w ih =>
    cases w with
    | nil => simp [decode,originalBit,e]
    | cons b bs => simp only [decode,e,ih (r+1) (s+1) (by omega)]

private theorem occurrence_decode (w : List Bool) (i : Nat) :
    occurs w i=((decode i w).map (fun v => hit v (i/3))).getD false := by
  induction w generalizing i with
  | nil => rfl
  | cons c w ih =>
    have t := original_rule i
    cases w with
    | nil =>
      cases c <;> by_cases e : i%3=1 <;> cases h : standard (i/3) <;>
        simp_all [occurs,hit,decode,originalBit]
    | cons b bs =>
      rw [decode]
      by_cases z : i%3=2
      · rw [if_pos z,occurs,ih (i+1),show (i+1)/3=i/3+1 by omega]
        cases eq : decode (i+1) (b::bs) with
        | none => simp
        | some v => simp [hit,t,originalBit,z]
      · have a : word (i+1)=(!word i) := by
          rw [original_rule (i+1),original_rule i,show (i+1)/3=i/3 by omega]
          unfold originalBit
          by_cases h : i%3=0
          · rw [if_pos (by omega),if_neg (by omega)]
          · rw [if_neg (by omega),if_pos (by omega)]; simp
        rw [if_neg z]
        by_cases e : b=(!c)
        · subst b
          rw [if_pos rfl,← show (i+1)/3=i/3 by omega,← ih (i+1)]
          cases c <;> cases h : word i <;> simp [occurs,a,h]
        · rw [if_neg e]
          cases c <;> cases b <;> cases h : word i <;> simp_all [occurs]

private theorem decode_flip (r : Nat) (w : List Bool) :
    decode r (flipWord w)=(decode r w).map flipWord := by
  induction w generalizing r with
  | nil => rfl
  | cons c w ih =>
    cases w with
    | nil => cases c <;> by_cases p : r%3=1 <;> simp [flipWord,decode,originalBit,p]
    | cons b bs =>
      change decode r ((!c)::(!b)::flipWord bs)=_
      simp only [decode]
      have eq : ((!b)=(!(!c))) ↔ b=(!c) := by cases b <;> cases c <;> decide
      simp only [eq]
      change (if r%3=2 then (decode (r+1) (flipWord (b::bs))).map ((!c)::·)
        else if b=(!c) then decode (r+1) (flipWord (b::bs)) else none)=_
      rw [ih (r+1)]
      by_cases z : r%3=2
      · cases decode (r+1) (b::bs) <;> simp [z,flipWord]
      · by_cases e : b=(!c) <;> simp [z,e]

private def originalPart (r : Nat) (w : List Bool) := ((decode r w).map standardMass).getD 0

private def originalMass (w : List Bool) : ℚ :=
  (originalPart 0 w+originalPart 1 w+originalPart 2 w)/3

private theorem original_flip (w : List Bool) : originalMass (flipWord w)=originalMass w := by
  have partEq (r : Nat) : originalPart r (flipWord w)=originalPart r w := by
    unfold originalPart
    rw [decode_flip]
    cases decode r w with
    | none => rfl
    | some v => exact mass_flip v
  simp only [originalMass,partEq]

private def originalCount (w : List Bool) (o N : Nat) : ℝ :=
  ∑ i ∈ Finset.range N,if occurs w (o+i) then 1 else 0

private theorem triple_limit (w : List Bool) : Filter.Tendsto
    (fun q : Nat => originalCount w 0 (3*q)/q) Filter.atTop (nhds (3*(originalMass w:ℝ))) := by
  let phase := fun (r q : Nat) => ∑ i ∈ Finset.range q, if occurs w (3*i+r) then (1:ℝ) else 0
  have lim (r : Nat) (hr : r<3) : Filter.Tendsto (fun q : Nat => phase r q/q)
      Filter.atTop (nhds (originalPart r w:ℝ)) := by
    have eq (i : Nat) : occurs w (3*i+r)=((decode r w).map (fun v => hit v i)).getD false := by
      rw [occurrence_decode,decode_mod (3*i+r) r (by omega),show (3*i+r)/3=i by omega]
    unfold originalPart
    cases dec : decode r w with
    | none => simp [phase,eq,dec]
    | some v =>
      simpa [phase,eq,dec,matchCount] using standard_frequency v 0 0 (by decide)
  have add := ((lim 0 (by decide)).add (lim 1 (by decide))).add (lim 2 (by decide))
  have target : 3*(originalMass w:ℝ)=originalPart 0 w+originalPart 1 w+originalPart 2 w := by
    unfold originalMass; push_cast; ring
  rw [target]
  refine add.congr (fun q => ?_)
  simp only [originalCount,Nat.zero_add,triples,Finset.sum_add_distrib,phase,← add_div]
  rfl

private theorem original_frequency (w : List Bool) : frequency w (originalMass w) := by
  apply Metric.tendsto_atTop.mpr
  intro ε hε
  obtain ⟨K,hK⟩ := Metric.tendsto_atTop.mp (triple_limit w) ε hε
  obtain ⟨A,hA⟩ := exists_nat_ge ((6+6*|((originalMass w):ℝ)|)/ε)
  refine ⟨max (3*(K+1)) A,?_⟩
  intro N hN
  let q := N/3
  let r := N%3
  have dec : N=3*q+r := (Nat.div_add_mod N 3).symm
  have qpos : (0:ℝ)<q := by exact_mod_cast (show 0<q by dsimp [q]; omega)
  have nn : (0:ℝ)<N := by exact_mod_cast (show 0<N by omega)
  have er := hK q (by dsimp [q]; omega)
  rw [Real.dist_eq,show originalCount w 0 (3*q)/(q:ℝ)-3*(originalMass w:ℝ)=
    (originalCount w 0 (3*q)-3*q*(originalMass w:ℝ))/q by field_simp,
    abs_div,abs_of_pos qpos,div_lt_iff₀ qpos] at er
  have qN : 3*(q:ℝ)≤N := by exact_mod_cast (show 3*q≤N by omega)
  have re : (r:ℝ)≤2 := by exact_mod_cast (show r≤2 by dsimp [r]; omega)
  have ct : originalCount w 0 N=originalCount w 0 (3*q)+originalCount w (3*q) r := by
    conv_lhs => rw [dec]
    simp only [originalCount,Nat.zero_add,Finset.sum_range_add]
  have rem0 : 0≤originalCount w (3*q) r := by unfold originalCount; positivity
  have rem2 : originalCount w (3*q) r≤2 := by
    refine le_trans ?_ re
    calc originalCount w (3*q) r ≤ ∑ _i ∈ Finset.range r,(1:ℝ) := by
           apply Finset.sum_le_sum; intro i _; split <;> norm_num
         _ = _ := by simp
  have eh := (div_le_iff₀ hε).mp (hA.trans (show (A:ℝ)≤N by exact_mod_cast (show A≤N by omega)))
  have mult := mul_le_mul_of_nonneg_right qN hε.le
  have rat : (N:ℝ)=3*q+r := by exact_mod_cast dec
  have center := congrArg (fun x:ℝ => x*(originalMass w:ℝ)) rat
  have aux := mul_le_mul_of_nonneg_right re (abs_nonneg (originalMass w:ℝ))
  have rh := abs_le.mp (show |(r:ℝ)*(originalMass w:ℝ)|≤2*|(originalMass w:ℝ)| by
    rw [abs_mul,abs_of_nonneg (Nat.cast_nonneg r)]; exact aux)
  have raw := abs_lt.mp er
  have counted : originalCount w 0 N=(∑ i ∈ Finset.range N,if occurs w i then (1:ℝ) else 0) := by
    simp only [originalCount,Nat.zero_add]
  rw [← counted]
  rw [Real.dist_eq,show originalCount w 0 N/N-(originalMass w:ℝ)=
    (originalCount w 0 N-N*(originalMass w:ℝ))/N by field_simp,abs_div,abs_of_pos nn,div_lt_iff₀ nn]
  apply abs_lt.mpr; constructor <;> linarith

private theorem pair_values :
    originalMass [false,false]=1/10 ∧ originalMass [false,true]=2/5 := by
  norm_num [originalMass,originalPart,decode,originalBit,mass_short,initialMass]

/-- All frequencies exist, are rational and invariant under interchanging
zero and one. The two specified pair frequencies are 1/10 and 4/10. -/
theorem dekking :
    ∃ μ : List Bool → ℚ, (∀ w, frequency w (μ w)) ∧
    (∀ w, μ (w.map (!·))=μ w) ∧ μ [false,false]=1/10 ∧ μ [false,true]=4/10 := by
  exact ⟨originalMass,original_frequency,original_flip,pair_values.1,by rw [pair_values.2]; norm_num⟩

private def extendStandard (i : Nat) (b c : Bool) (v : List Bool) : Option (List Bool) :=
  if i%3=1 then (if c=b then some v else none) else some (v++[readBit i c])

private theorem restrict_append (w : List Bool) (r : Nat) (b c : Bool) :
    restrictWord r (w++[b,c])=(restrictWord r (w++[b])).bind
      (extendStandard (r+w.length+1) b c) := by
  induction w generalizing r with
  | nil =>
    have h : r%3<3 := Nat.mod_lt _ (by decide)
    interval_cases e : r%3 <;> have s : (r+1)%3=(r%3+1)%3 := by omega
    all_goals cases b <;> cases c <;> simp [restrictWord,extendStandard,readBit,s,e]
  | cons a w ih =>
    cases w with
    | nil =>
      simp only [List.cons_append,List.nil_append,List.length_cons,List.length_nil]
      simp only [restrictWord]
      have h : r%3<3 := Nat.mod_lt _ (by decide)
      interval_cases e : r%3 <;> have s : (r+1)%3=(r%3+1)%3 := by omega
      all_goals have t : (r+1+1)%3=(r%3+2)%3 := by omega
      all_goals cases a <;> cases b <;> cases c <;> simp [extendStandard,readBit,s,t,e]
    | cons d ds =>
      simp only [List.cons_append,List.length_cons]
      simp only [restrictWord]
      have eq := ih (r+1)
      simp only [List.cons_append,List.length_cons] at eq
      rw [eq]
      have shift : r+(ds.length+1+1)+1=r+1+(ds.length+1)+1 := by omega
      rw [shift]
      by_cases z : r%3=0
      · by_cases ag : d=a <;> simp [if_pos z,ag]
      · simp only [if_neg z]
        cases restrictWord (r+1) (d::(ds++[b])) <;>
          by_cases tz : (r+1+(ds.length+1)+1)%3=1 <;> by_cases ag : c=b <;>
          simp [extendStandard,tz,ag]

private theorem restrict_reverse (w : List Bool) (r s : Nat) (e : (r+s+w.length)%3=2) :
    restrictWord r w.reverse=(restrictWord s w).map List.reverse := by
  induction w generalizing r s with
  | nil => rfl
  | cons c tail ih =>
    cases tail with
    | nil =>
      simp only [List.length_cons,List.length_nil] at e
      have p : r%3=2 ↔ s%3=2 := by omega
      simp [restrictWord,readBit,p]
    | cons b bs =>
      simp only [List.length_cons] at e
      have tailEq := ih r (s+1) (by simp only [List.length_cons]; omega)
      simp only [List.reverse_cons] at tailEq ⊢
      rw [List.append_assoc]
      change restrictWord r (bs.reverse++[b,c])=_
      rw [restrict_append]
      change restrictWord r (bs.reverse++[b])=_ at tailEq
      rw [tailEq]
      have p : (r+bs.length+1)%3=1 ↔ s%3=0 := by omega
      have q : (r+bs.length+1)%3=2 ↔ s%3=2 := by omega
      have sym : (c=b) ↔ b=c := eq_comm
      simp only [restrictWord]
      cases hv : restrictWord (s+1) (b::bs) <;> by_cases z : s%3=0 <;> cases b <;> cases c <;>
        simp_all [extendStandard,readBit]

private def extendOriginal (i : Nat) (b c : Bool) (v : List Bool) : Option (List Bool) :=
  if i%3=0 then some (v++[c]) else if c=(!b) then some v else none

private theorem decode_append (w : List Bool) (r : Nat) (b c : Bool) :
    decode r (w++[b,c])=(decode r (w++[b])).bind
      (extendOriginal (r+w.length+1) b c) := by
  induction w generalizing r with
  | nil =>
    have h : r%3<3 := Nat.mod_lt _ (by decide)
    interval_cases e : r%3 <;> have s : (r+1)%3=(r%3+1)%3 := by omega
    all_goals cases b <;> cases c <;> simp [decode,extendOriginal,originalBit,s,e]
  | cons a w ih =>
    cases w with
    | nil =>
      simp only [List.cons_append,List.nil_append,List.length_cons,List.length_nil]
      simp only [decode]
      have h : r%3<3 := Nat.mod_lt _ (by decide)
      interval_cases e : r%3 <;> have s : (r+1)%3=(r%3+1)%3 := by omega
      all_goals have t : (r+1+1)%3=(r%3+2)%3 := by omega
      all_goals cases a <;> cases b <;> cases c <;> simp [extendOriginal,originalBit,s,t,e]
    | cons d ds =>
      simp only [List.cons_append,List.length_cons]
      simp only [decode]
      have eq := ih (r+1)
      simp only [List.cons_append,List.length_cons] at eq
      rw [eq]
      have shift : r+(ds.length+1+1)+1=r+1+(ds.length+1)+1 := by omega
      rw [shift]
      by_cases z : r%3=2
      · simp only [if_pos z]
        cases decode (r+1) (d::(ds++[b])) <;>
          by_cases tz : (r+1+(ds.length+1)+1)%3=0 <;> by_cases ag : c=(!b) <;>
          simp [extendOriginal,tz,ag]
      · by_cases ag : d=(!a) <;> simp [if_neg z,ag]

private theorem decode_reverse (w : List Bool) (r s : Nat) (e : (r+s+w.length)%3=0) :
    decode r w.reverse=(decode s w).map List.reverse := by
  induction w generalizing r s with
  | nil => rfl
  | cons c tail ih =>
    cases tail with
    | nil =>
      simp only [List.length_cons,List.length_nil] at e
      have p : r%3=1 ↔ s%3=1 := by omega
      simp [decode,originalBit,p]
    | cons b bs =>
      simp only [List.length_cons] at e
      have tailEq := ih r (s+1) (by simp only [List.length_cons]; omega)
      simp only [List.reverse_cons] at tailEq ⊢
      rw [List.append_assoc]
      change decode r (bs.reverse++[b,c])=_
      rw [decode_append]
      change decode r (bs.reverse++[b])=_ at tailEq
      rw [tailEq]
      have p : (r+bs.length+1)%3=0 ↔ s%3=2 := by omega
      have sym : (c=(!b)) ↔ b=(!c) := by cases b <;> cases c <;> decide
      simp only [decode]
      cases hv : decode (s+1) (b::bs) <;> by_cases z : s%3=2 <;> cases b <;> cases c <;>
        simp_all [extendOriginal]

private theorem mass_reverse (w : List Bool) : standardMass w.reverse=standardMass w := by
  induction len : w.length using Nat.strong_induction_on generalizing w with
  | h n ih =>
    by_cases sm : w.length<4
    · rw [mass_short (show w.reverse.length<4 by simpa),mass_short sm]
      match w with
      | [] => rfl
      | [a] => rfl
      | [a,b] => cases a <;> cases b <;> rfl
      | [a,b,c] => cases a <;> cases b <;> cases c <;> rfl
      | _::_::_::_::_ => simp only [List.length_cons] at sm; omega
    have pe (r s : Nat) (e : (r+s+w.length)%3=2) : part r w.reverse=part s w := by
      unfold part
      rw [restrict_reverse w r s e]
      cases hv : restrictWord s w with
      | none => rfl
      | some v => exact ih _ (len ▸ shortens w v s (by omega) hv) v rfl
    have h := balance w.reverse
    have b := balance w
    have lt : w.length%3<3 := Nat.mod_lt _ (by decide)
    interval_cases m : w.length%3
    · rw [pe 0 2 (by omega),pe 1 1 (by omega),pe 2 0 (by omega)] at h
      linarith
    · rw [pe 0 1 (by omega),pe 1 0 (by omega),pe 2 2 (by omega)] at h
      linarith
    · rw [pe 0 0 (by omega),pe 1 2 (by omega),pe 2 1 (by omega)] at h
      linarith

private theorem original_reverse (w : List Bool) : originalMass w.reverse=originalMass w := by
  have pe (r s : Nat) (e : (r+s+w.length)%3=0) : originalPart r w.reverse=originalPart s w := by
    unfold originalPart
    rw [decode_reverse w r s e]
    cases decode s w with
    | none => rfl
    | some v => exact mass_reverse v
  unfold originalMass
  have lt : w.length%3<3 := Nat.mod_lt _ (by decide)
  interval_cases m : w.length%3
  · rw [pe 0 0 (by omega),pe 1 2 (by omega),pe 2 1 (by omega)]; ring
  · rw [pe 0 2 (by omega),pe 1 1 (by omega),pe 2 0 (by omega)]; ring
  · rw [pe 0 1 (by omega),pe 1 0 (by omega),pe 2 2 (by omega)]; ring

/-- The factor-frequency and reversal assertion (C4) in Cassaigne,
Espinoza, Rigo and Stipulanti, Sections 1.4–1.5, for Dekking's binary word. -/
theorem reversal_frequencies :
    ∃ μ : List Bool → ℚ, (∀ w, frequency w (μ w)) ∧ ∀ w, μ w.reverse=μ w :=
  ⟨originalMass,original_frequency,original_reverse⟩


/-- Compute the rational frequency of any finite word by desubstituting
it at each of the three possible starting positions modulo three. -/
@[no_expose] def factorMass (w : List Bool) : ℚ := originalMass w

theorem factorMass_spec (w : List Bool) :
    frequency w (factorMass w) ∧ factorMass w.reverse=factorMass w ∧
      factorMass (w.map (!·))=factorMass w :=
  ⟨original_frequency w,original_reverse w,original_flip w⟩

end Conjectures.TwoBlockThueMorse
