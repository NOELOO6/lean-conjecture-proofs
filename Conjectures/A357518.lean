/-
Factor frequencies of Dekking’s two-block word

Are factor frequencies rational, and do they persist when positions are restricted to
progressions with step coprime to three?

The limiting frequency of every finite binary word is rational. Restricting to any
arithmetic progression whose step is coprime to three gives the same limit. A three-phase
recursion gives every mass, proves reversal invariance, and evaluates all eight of
Dekking’s proposed four-letter frequencies. For example, 0010 has frequency 1/30 and 0110
has frequency 2/15. Every occurring word recurs at bounded gaps and its reversal also
occurs.

Cassaigne, Espinoza, Rigo and Stipulanti established frequency existence and uniform
recurrence for the complementary difference word. The Lean proof works directly with
Dekking’s substitution and counts all overlapping occurrences.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A357518.md
-/

module

public import Mathlib.Tactic
public import Mathlib.Analysis.SpecificLimits.Basic

/-! # Factor frequencies for Dekking's two-block word, OEIS A357518

The complement of this word is the difference word in Proposition 11 of
Cassaigne, Espinoza, Rigo and Stipulanti, arXiv:2602.21895. They proved the
existence of factor frequencies from regular Toeplitz structure and obtained
the one-letter frequencies. Here a ternary decomposition computes the exact
mass of each finite factor, including Dekking's length-four predictions.
-/

@[expose] public section
namespace Conjectures.TwoBlockFactors

/-- The zero-based form of Dekking's word (OEIS uses offset one).
The first output of each triple is 1; the other two are the complements
of the corresponding input pair. -/
def word (n : Nat) : Bool :=
  if h : n%3=0 then true else !(word (2*(n/3)+(n%3)/2))
termination_by n
decreasing_by omega

def occurs : List Bool → Nat → Bool
  | [],_ => true
  | x::xs,i => decide (word i=x) && occurs xs (i+1)

/-- Count starting positions 0 through N-1, including overlapping factors. -/
def occurrences (w : List Bool) (N : Nat) : Nat :=
  ∑ i ∈ Finset.range N, if occurs w i then 1 else 0

def frequency (w : List Bool) (v : ℝ) : Prop :=
  Filter.Tendsto (fun N : Nat => (occurrences w N : ℝ)/N) Filter.atTop (nhds v)

private theorem word_rule (n : Nat) :
    word n=if n%3=0 then true else !(word (2*(n/3)+(n%3)/2)) := by
  rw [word]; split <;> rfl

/-- Delete known 1s and complement the other symbols. An incompatible
letter at a known position rules out the entire occurrence. -/
def restrictWord : Nat → List Bool → Option (List Bool)
  | _,[] => some []
  | r,c::cs =>
    if r%3=0 then if c then restrictWord (r+1) cs else none
    else (restrictWord (r+1) cs).map ((!c)::·)

private def consumed (n : Nat) := 2*(n/3)+(n%3)/2

private theorem consumed_floor (n : Nat) : consumed n=2*n/3 := by
  obtain ⟨q,r,hr,rfl⟩ : ∃ q r : Nat, r<3 ∧ n=3*q+r := ⟨n/3,n%3,by omega,by omega⟩
  interval_cases r <;> unfold consumed <;> omega

private theorem consumed_mono : Monotone consumed := by
  intro i j le
  rw [consumed_floor,consumed_floor]
  exact Nat.div_le_div_right (by omega)

private theorem restriction_mod (r s : Nat) (eq : r%3=s%3) (w : List Bool) :
    restrictWord r w=restrictWord s w := by
  induction w generalizing r s with
  | nil => rfl
  | cons c w ih =>
    simp only [restrictWord,eq,ih (r+1) (s+1) (by omega)]

private theorem occurs_restrict (w : List Bool) (i : Nat) :
    occurs w i=((restrictWord i w).map (fun v => occurs v (consumed i))).getD false := by
  induction w generalizing i with
  | nil => rfl
  | cons c cs ih =>
    rw [occurs,word_rule]
    by_cases z : i%3=0
    · have same : consumed (i+1)=consumed i := by unfold consumed; omega
      cases c <;> simp [restrictWord,z,ih,same]
    · have next : consumed (i+1)=consumed i+1 := by unfold consumed; omega
      rw [ih (i+1),next]
      simp only [restrictWord,if_neg z]
      cases hh : restrictWord (i+1) cs with
      | none => simp
      | some rest =>
        change (decide ((!word (consumed i))=c) && occurs rest (consumed i+1)) =
          (decide (word (consumed i)=(!c)) && occurs rest (consumed i+1))
        cases c <;> cases word (consumed i) <;> rfl

/-- Number of positions among the next m that are inherited from the input. -/
private def holes : Nat → Nat → Nat
  | _,0 => 0
  | r,m+1 => (if r%3=0 then 0 else 1)+holes (r+1) m

private theorem holes_eq (r m : Nat) : holes r m=consumed (r+m)-consumed r := by
  induction m generalizing r with
  | zero => simp [holes]
  | succ m ih =>
    rw [holes,ih]
    rw [show r+(m+1)=r+1+m by omega]
    have mon := consumed_mono (show r+1 ≤ r+1+m by omega)
    change consumed (r+1) ≤ consumed (r+1+m) at mon
    by_cases z : r%3=0
    · have same : consumed (r+1)=consumed r := by unfold consumed; omega
      rw [if_pos z,same]; omega
    · have next : consumed (r+1)=consumed r+1 := by unfold consumed; omega
      rw [if_neg z,next]; rw [next] at mon; omega

private theorem length_restrict (r : Nat) (w v : List Bool) (h : restrictWord r w=some v) :
    v.length=holes r w.length := by
  induction w generalizing r v with
  | nil => simpa [restrictWord,holes] using congrArg (fun a => (a.getD []).length) h.symm
  | cons c cs ih =>
    simp only [restrictWord] at h
    by_cases z : r%3=0
    · simp only [if_pos z] at h
      cases c with
      | false => simp at h
      | true => simpa [holes,z] using ih (r+1) v h
    · simp only [if_neg z] at h
      cases hh : restrictWord (r+1) cs with
      | none => simp [hh] at h
      | some vs =>
        simp [hh] at h; subst v
        simp only [List.length_cons,holes,if_neg z,ih (r+1) vs hh]; omega

private theorem shortens (r : Nat) (w v : List Bool) (big : 3≤w.length)
    (eq : restrictWord r w=some v) : v.length<w.length := by
  rw [length_restrict r w v eq,holes_eq]
  unfold consumed; omega

/-- Explicit masses for the empty word, single letters, and pairs. All
larger words reduce to strictly shorter words. -/
def shortMass : List Bool → ℚ
  | [] => 1
  | [false] => 2/5
  | [true] => 3/5
  | [false,false] => 1/10
  | [false,true] | [true,false] | [true,true] => 3/10
  | _ => 0

def mass (w : List Bool) : ℚ :=
  if h : w.length<3 then shortMass w else
    let branch := fun r : Nat =>
      match _eq : restrictWord r w with
      | none => 0
      | some v => mass v
    (branch 0+branch 1+branch 2)/3
termination_by w.length
decreasing_by exact shortens _ _ _ (by omega) _eq

private theorem mass_short {w : List Bool} (h : w.length<3) : mass w=shortMass w := by
  rw [mass,dif_pos h]

private def part (r : Nat) (w : List Bool) := ((restrictWord r w).map mass).getD 0

private theorem balance (w : List Bool) : 3*mass w=part 0 w+part 1 w+part 2 w := by
  by_cases h : w.length<3
  · match w with
    | [] => norm_num [part,restrictWord,mass_short,shortMass]
    | [a] => cases a <;> norm_num [part,restrictWord,mass_short,shortMass]
    | [a,b] => cases a <;> cases b <;> norm_num [part,restrictWord,mass_short,shortMass]
    | _::_::_::_ => simp only [List.length_cons] at h; omega
  · rw [mass, dif_neg h]
    unfold part
    dsimp only
    split <;> split <;> split <;> simp_all <;> ring

private theorem mass_bounds (w : List Bool) : 0 ≤ mass w ∧ mass w≤1 := by
  induction len : w.length using Nat.strong_induction_on generalizing w with
  | h n ih =>
    by_cases sm : w.length<3
    · match w with
      | [] => norm_num [part,restrictWord,mass_short,shortMass]
      | [a] => cases a <;> norm_num [part,restrictWord,mass_short,shortMass]
      | [a,b] => cases a <;> cases b <;> norm_num [part,restrictWord,mass_short,shortMass]
      | _::_::_::_ => simp only [List.length_cons] at sm; omega
    have bound (r : Nat) : 0≤part r w ∧ part r w≤1 := by
      unfold part
      cases h : restrictWord r w with
      | none => norm_num
      | some v => exact ih _ (len ▸ shortens r w v (by omega) h) v rfl
    have eq := balance w
    have b0 := bound 0; have b1 := bound 1; have b2 := bound 2
    constructor <;> linarith

def tally (w : List Bool) (s o N : Nat) : ℝ :=
  ∑ i ∈ Finset.range N, if occurs w (s*i+o) then 1 else 0

private def branchCount (w : List Bool) (s o r N : Nat) : ℝ :=
  match restrictWord (s*r+o) w with
  | none => 0
  | some v => tally v (2*s) (consumed (s*r+o)) N

private theorem triples (F : Nat → ℝ) (n : Nat) :
    ∑ i ∈ Finset.range (3*n), F i =
      (∑ i ∈ Finset.range n, F (3*i))+(∑ i ∈ Finset.range n, F (3*i+1))+
        ∑ i ∈ Finset.range n, F (3*i+2) := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [Nat.mul_succ,Finset.sum_range_succ,ih]; ring

private theorem tally_split (w : List Bool) (s o N : Nat) :
    tally w s o (3*N)=branchCount w s o 0 N+branchCount w s o 1 N+branchCount w s o 2 N := by
  have single (r : Nat) :
      (∑ i ∈ Finset.range N, (if occurs w (s*(3*i+r)+o) then 1 else 0 : ℝ))=branchCount w s o r N := by
    have item (i : Nat) : occurs w (s*(3*i+r)+o)=
        ((restrictWord (s*r+o) w).map (fun v => occurs v (2*s*i+consumed (s*r+o)))).getD false := by
      rw [occurs_restrict]
      have h : s*(3*i+r)+o=3*(s*i)+(s*r+o) := by ring
      rw [restriction_mod _ (s*r+o) (by rw [h]; omega)]
      have val : consumed (s*(3*i+r)+o)=2*s*i+consumed (s*r+o) := by
        rw [h]; unfold consumed
        rw [show (3*(s*i)+(s*r+o))/3=s*i+(s*r+o)/3 by omega,
          show (3*(s*i)+(s*r+o))%3=(s*r+o)%3 by omega]
        ring
      rw [val]
    unfold branchCount
    cases h : restrictWord (s*r+o) w with
    | none => simp [item,h]
    | some v => simp [item,h,tally]
  unfold tally
  rw [triples]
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

private theorem holes_mod (r s : Nat) (eq : r%3=s%3) (m : Nat) : holes r m=holes s m := by
  induction m generalizing r s with
  | zero => rfl
  | succ m ih => simp only [holes,eq,ih (r+1) (s+1) (by omega)]

private theorem holes_three (m : Nat) : holes 0 m+holes 1 m+holes 2 m=2*m := by
  simp only [holes_eq,consumed_floor]
  obtain ⟨q,r,hr,rfl⟩ : ∃ q r : Nat, r<3 ∧ m=3*q+r := ⟨m/3,m%3,by omega,by omega⟩
  interval_cases r <;> omega

private theorem block_error (d : Nat) (w : List Bool) (s o : Nat) (hs : s%3≠0) :
    |tally w s o (3^d)-(3:ℝ)^d*(mass w:ℝ)| ≤ (w.length:ℝ)*2^d := by
  induction d generalizing w s o with
  | zero =>
    cases w with
    | nil => simp [tally,occurs,mass_short,shortMass]
    | cons c cs =>
      have b := mass_bounds (c::cs)
      have bounds : (0:ℝ) ≤ mass (c::cs) ∧ (mass (c::cs):ℝ)≤1 := by exact_mod_cast b
      simp only [pow_zero,Finset.range_one,tally,Finset.sum_singleton,Nat.mul_zero,Nat.zero_add,
        one_mul,mul_one,List.length_cons,Nat.cast_add_one]
      split <;> apply abs_le.mpr <;> constructor <;> linarith [Nat.cast_nonneg (α:=ℝ) cs.length]
  | succ d ih =>
    let count := fun r => branchCount w s o r (3^d)
    let massAt := fun r : Nat => (part (s*r+o) w : ℝ)
    let holesAt := fun r : Nat => (holes (s*r+o) w.length : ℝ)
    have err (r : Nat) : |count r-(3:ℝ)^d*massAt r|≤holesAt r*2^d := by
      dsimp [count,massAt,holesAt,branchCount,part]
      cases h : restrictWord (s*r+o) w with
      | none => simp
      | some v =>
        simp only [Option.map_some,Option.getD_some]
        have hh := ih v (2*s) (consumed (s*r+o)) (by omega)
        rw [length_restrict _ _ _ h] at hh; exact hh
    have sumM : massAt 0+massAt 1+massAt 2=3*(mass w:ℝ) := by
      refine (phases (fun r => (part r w:ℝ)) s o hs ?_).trans ?_
      · intro r; unfold part; rw [restriction_mod r (r%3) (by omega)]
      · exact_mod_cast (balance w).symm
    have sumH : holesAt 0+holesAt 1+holesAt 2=2*(w.length:ℝ) := by
      refine (phases (fun r => (holes r w.length:ℝ)) s o hs ?_).trans ?_
      · intro r; rw [holes_mod r (r%3) (by omega)]
      · exact_mod_cast holes_three w.length
    rw [pow_succ' 3 d,tally_split]
    change |count 0+count 1+count 2-(3:ℝ)^(d+1)*(mass w:ℝ)|≤_
    have e0 := abs_le.mp (err 0); have e1 := abs_le.mp (err 1); have e2 := abs_le.mp (err 2)
    have weights := congrArg (·*(3:ℝ)^d) sumM
    have sizes := congrArg (·*(2:ℝ)^d) sumH
    simp only [pow_succ]
    apply abs_le.mpr; constructor <;> linarith

private theorem tally_add (w : List Bool) (s o M N : Nat) :
    tally w s o (M+N)=tally w s o M+tally w s (s*M+o) N := by
  unfold tally
  rw [Finset.sum_range_add]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [show s*(M+i)+o=s*i+(s*M+o) by ring]

private theorem tail_error (w : List Bool) (s o N : Nat) :
    |tally w s o N-(N:ℝ)*(mass w:ℝ)| ≤ N := by
  have ht : 0 ≤ tally w s o N := by unfold tally; positivity
  have hu : tally w s o N ≤ N := by
    calc tally w s o N ≤ ∑ _i ∈ Finset.range N, (1:ℝ) := by
           apply Finset.sum_le_sum; intro i _; split <;> norm_num
         _ = N := by simp
  have bm : (0:ℝ) ≤ mass w ∧ (mass w:ℝ)≤1 := by exact_mod_cast mass_bounds w
  have p := mul_nonneg (Nat.cast_nonneg (α:=ℝ) N) bm.1
  have u := mul_le_mul_of_nonneg_left bm.2 (Nat.cast_nonneg (α:=ℝ) N)
  apply abs_le.mpr; constructor <;> linarith

private theorem many_blocks (w : List Bool) (s o d q : Nat) (hs : s%3≠0) :
    |tally w s o (q*3^d)-(q:ℝ)*3^d*(mass w:ℝ)| ≤ (q:ℝ)*w.length*2^d := by
  induction q with
  | zero => simp [tally]
  | succ q ih =>
    rw [Nat.succ_mul,tally_add]
    have one := block_error d w s (s*(q*3^d)+o) hs
    have a := abs_le.mp ih; have b := abs_le.mp one
    push_cast
    apply abs_le.mpr; constructor <;> linarith

private theorem prefix_error (w : List Bool) (s o N d : Nat) (hs : s%3≠0) (hn : 0<N) :
    |tally w s o N/(N:ℝ)-(mass w:ℝ)| ≤ (w.length:ℝ)*(2/3:ℝ)^d+3^d/(N:ℝ) := by
  let q := N/3^d
  let r := N%3^d
  have decomp : N=q*3^d+r := (Nat.div_add_mod' N (3^d)).symm
  have pp : 0<(3:Nat)^d := by positivity
  have small : r<3^d := Nat.mod_lt N pp
  have nr : (N:ℝ)=(q:ℝ)*3^d+(r:ℝ) := by exact_mod_cast decomp
  have sr : (r:ℝ)≤(3:ℝ)^d := by exact_mod_cast small.le
  have nn : (0:ℝ)<N := by exact_mod_cast hn
  have qbound : (q:ℝ)*3^d≤N := by linarith [Nat.cast_nonneg (α:=ℝ) r]
  have main := abs_le.mp (many_blocks w s o d q hs)
  have tail := abs_le.mp (tail_error w s (s*(q*3^d)+o) r)
  have c : tally w s o N=tally w s o (q*3^d)+tally w s (s*(q*3^d)+o) r := by
    conv_lhs => rw [decomp,tally_add]
  have a : |tally w s o N-(N:ℝ)*(mass w:ℝ)| ≤ (q:ℝ)*w.length*2^d+3^d := by
    rw [c,nr]; apply abs_le.mpr; constructor <;> linarith
  have factor := mul_le_mul_of_nonneg_right qbound
    (show 0 ≤ (w.length:ℝ)*(2/3:ℝ)^d by positivity)
  rw [div_pow] at factor ⊢
  have p3 : (3:ℝ)^d≠0 := by positivity
  have cancel : (q:ℝ)*3^d*((w.length:ℝ)*(2^d/3^d))=q*w.length*2^d := by field_simp
  rw [cancel] at factor
  rw [show tally w s o N/(N:ℝ)-(mass w:ℝ)=(tally w s o N-N*(mass w:ℝ))/N by field_simp,
    abs_div,abs_of_pos nn,div_le_iff₀ nn,add_mul,div_mul_cancel₀ _ nn.ne']
  linarith

/-- Every factor has an exact rational limiting frequency, even if starting
positions are restricted to any progression with step prime to three. -/
theorem progression_frequency (w : List Bool) (s o : Nat) (hs : s%3≠0) :
    Filter.Tendsto (fun N : Nat => tally w s o N/N) Filter.atTop (nhds (mass w:ℝ)) := by
  apply Metric.tendsto_atTop.mpr
  intro ε hε
  have hp := (tendsto_pow_atTop_nhds_zero_of_lt_one (show (0:ℝ)≤2/3 by norm_num)
    (show (2/3:ℝ)<1 by norm_num)).const_mul (w.length:ℝ)
  obtain ⟨d,hd⟩ := Metric.tendsto_atTop.mp hp (ε/2) (by positivity)
  have first := hd d le_rfl
  simp only [mul_zero,Real.dist_eq,sub_zero] at first
  obtain ⟨K,hK⟩ := Metric.tendsto_atTop.mp (tendsto_const_div_atTop_nhds_zero_nat ((3:ℝ)^d))
    (ε/2) (by positivity)
  refine ⟨max 1 K,?_⟩
  intro N hN
  have second := hK N (le_trans (le_max_right _ _) hN)
  simp only [Real.dist_eq,sub_zero] at second
  rw [Real.dist_eq]
  refine (prefix_error w s o N d hs (by omega)).trans_lt ?_
  linarith [le_abs_self ((w.length:ℝ)*(2/3:ℝ)^d),le_abs_self ((3:ℝ)^d/N)]

theorem word_frequency (w : List Bool) : frequency w (mass w) := by
  have h := progression_frequency w 1 0 (by decide)
  have count (N : Nat) : (occurrences w N:ℝ)=tally w 1 0 N := by
    unfold occurrences tally
    push_cast
    simp only [one_mul,Nat.add_zero]
  simpa only [frequency,count] using h

private def appendAt (r : Nat) (c : Bool) (v : List Bool) : Option (List Bool) :=
  if r%3=0 then if c then some v else none else some (v++[!c])

private theorem restrict_append (r : Nat) (w : List Bool) (c : Bool) :
    restrictWord r (w++[c]) = (restrictWord r w).bind (appendAt (r+w.length) c) := by
  induction w generalizing r with
  | nil =>
    cases c <;> by_cases h : r%3=0 <;> simp [restrictWord,appendAt,h]
  | cons b w ih =>
    simp only [List.cons_append,restrictWord,ih,List.length_cons]
    rw [show r+(w.length+1)=r+1+w.length by omega]
    by_cases h : r%3=0
    · cases b <;> simp [h]
    · simp only [if_neg h]
      cases eq : restrictWord (r+1) w with
      | none => rfl
      | some v =>
        cases c <;> by_cases j : (r+1+w.length)%3=0 <;> simp [appendAt,j]

private theorem restrict_reverse (r s : Nat) (w : List Bool) (phase : (r+s+w.length)%3=1) :
    restrictWord r w.reverse=(restrictWord s w).map List.reverse := by
  induction w generalizing r s with
  | nil => rfl
  | cons c w ih =>
    simp only [List.length_cons] at phase
    rw [List.reverse_cons,restrict_append,ih r (s+1) (by omega),List.length_reverse]
    rw [restrictWord]
    have z : (r+w.length)%3=0 ↔ s%3=0 := by omega
    cases h : restrictWord (s+1) w <;> cases c <;> by_cases j : s%3=0 <;>
      simp [appendAt,z,j]

/-- Exact reversal invariance of the limiting distribution. -/
theorem mass_reverse (w : List Bool) : mass w.reverse=mass w := by
  induction len : w.length using Nat.strong_induction_on generalizing w with
  | h n ih =>
    by_cases sm : w.length<3
    · have sr : w.reverse.length<3 := by simpa
      rw [mass_short sm,mass_short sr]
      match w with
      | [] => rfl
      | [a] => rfl
      | [a,b] => cases a <;> cases b <;> rfl
      | _::_::_::_ => simp only [List.length_cons] at sm; omega
    have pair (r s : Nat) (p : (r+s+w.length)%3=1) : part r w.reverse=part s w := by
      unfold part
      rw [restrict_reverse r s _ p]
      cases h : restrictWord s w with
      | none => rfl
      | some v =>
        exact ih _ (len ▸ shortens s w v (by omega) h) v rfl
    have f := balance w.reverse
    have g := balance w
    have split : w.length%3=0 ∨ w.length%3=1 ∨ w.length%3=2 := by omega
    rcases split with m|m|m
    · rw [pair 0 1 (by omega),pair 1 0 (by omega),pair 2 2 (by omega)] at f
      linarith
    · rw [pair 0 0 (by omega),pair 1 2 (by omega),pair 2 1 (by omega)] at f
      linarith
    · rw [pair 0 2 (by omega),pair 1 1 (by omega),pair 2 0 (by omega)] at f
      linarith

private theorem position_period (d i k : Nat) (small : i<d) : word (3^d*k+i)=word i := by
  induction d generalizing i k with
  | zero => omega
  | succ d ih =>
    rw [word_rule (3^(d+1)*k+i),word_rule i,pow_succ' 3 d]
    have e : 3*3^d*k+i=3*(3^d*k)+i := by ring
    rw [e]
    have residue : (3*(3^d*k)+i)%3=i%3 := by omega
    rw [residue]
    by_cases h : i%3=0
    · simp [h]
    · simp only [if_neg h]
      rw [show (3*(3^d*k)+i)/3=3^d*k+i/3 by omega]
      rw [show 2*(3^d*k+i/3)+i%3/2=3^d*(2*k)+(2*(i/3)+i%3/2) by ring]
      rw [ih _ _ (by omega)]

private theorem pattern_period (w : List Bool) (i d k : Nat) (hd : i+w.length≤d) :
    occurs w (3^d*k+i)=occurs w i := by
  induction w generalizing i with
  | nil => rfl
  | cons c cs ih =>
    simp only [List.length_cons] at hd
    simp only [occurs,position_period d i k (by omega),Nat.add_assoc,ih (i+1) (by omega)]

/-- Every individual occurrence recurs on an entire arithmetic progression. -/
theorem bounded_gaps (w : List Bool) (i : Nat) (h : occurs w i=true) :
    ∃ B : Nat, ∀ n : Nat, ∃ j : Nat, n≤j ∧ j≤n+B ∧ occurs w j=true := by
  let P := 3^(i+w.length)
  have pp : 0<P := Nat.pow_pos (by decide)
  refine ⟨P+i,fun n => ⟨P*(n/P+1)+i,?_,?_,?_⟩⟩
  · have := Nat.mod_lt n pp; have := Nat.div_add_mod n P
    rw [Nat.mul_add,Nat.mul_one]; omega
  · have := Nat.div_add_mod n P
    rw [Nat.mul_add,Nat.mul_one]; omega
  · exact (pattern_period w i (i+w.length) _ le_rfl).trans h

private theorem positive_when_present (w : List Bool) (i : Nat) (present : occurs w i=true) :
    0 < mass w := by
  induction len : w.length using Nat.strong_induction_on generalizing w i with
  | h n ih =>
    by_cases sm : w.length<3
    · rw [mass_short sm]
      match w with
      | [] => norm_num [shortMass]
      | [a] => cases a <;> norm_num [shortMass]
      | [a,b] => cases a <;> cases b <;> norm_num [shortMass]
      | _::_::_::_ => simp only [List.length_cons] at sm; omega
    rw [occurs_restrict] at present
    have pos : 0<part (i%3) w := by
      unfold part
      rw [← restriction_mod i (i%3) (by omega)]
      cases eq : restrictWord i w with
      | none => simp [eq] at present
      | some v =>
        exact ih _ (len ▸ shortens i w v (by omega) eq) v (consumed i) (by simpa [eq] using present) rfl
    have nonneg (r : Nat) : 0≤part r w := by
      unfold part
      cases h : restrictWord r w with
      | none => norm_num
      | some v => exact (mass_bounds v).1
    have f := balance w
    have j : i%3=0 ∨ i%3=1 ∨ i%3=2 := by omega
    rcases j with h|h|h <;> rw [h] at pos <;> linarith [nonneg 0,nonneg 1,nonneg 2]

theorem occurs_iff_positive (w : List Bool) : (∃ i, occurs w i=true) ↔ 0 < mass w := by
  constructor
  · rintro ⟨i,h⟩; exact positive_when_present w i h
  · intro pos
    by_contra! missing
    have zero (N : Nat) : occurrences w N=0 := by simp [occurrences,missing]
    have h := word_frequency w
    simp only [frequency,zero,Nat.cast_zero,zero_div] at h
    have e : (0:ℝ)=(mass w:ℝ) := tendsto_nhds_unique tendsto_const_nhds h
    exact (ne_of_lt (show (0:ℝ) < mass w by exact_mod_cast pos)) e

theorem reversal_occurs (w : List Bool) : (∃ i, occurs w.reverse i=true) ↔ ∃ i, occurs w i=true := by
  rw [occurs_iff_positive,occurs_iff_positive,mass_reverse]

private theorem evaluate_mass (w : List Bool) : mass w =
    if w.length<3 then shortMass w else (part 0 w+part 1 w+part 2 w)/3 := by
  split
  · exact mass_short ‹_›
  · linarith [balance w]

/-- Dekking's listed values, with bits in their written order. -/
theorem listed_values :
    mass [true]=3/5 ∧
    mass [false,false,false,false]=0 ∧ mass [false,false,false,true]=0 ∧
    mass [false,false,true,false]=1/30 ∧ mass [false,false,true,true]=1/15 ∧
    mass [false,true,false,false]=1/30 ∧ mass [false,true,false,true]=1/15 ∧
    mass [false,true,true,false]=2/15 ∧ mass [false,true,true,true]=1/15 := by
  repeat' apply And.intro
  all_goals repeat' (rw [evaluate_mass]; norm_num [part,restrictWord,shortMass])

end Conjectures.TwoBlockFactors
