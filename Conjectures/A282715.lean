/-
Nonzero entries in the ternary generalized Pascal triangle

Which recurrences and reversal symmetries follow from counting distinct scattered words
in a ternary expansion?

Grouping the distinct scattered subwords of a ternary expansion by their last digit gives
a three-entry state. Appending a digit replaces its entry by the sum of the three
entries. This proves all seven equations of Conjecture 26, all six leading-digit
recurrences and the palindromic block identity in Section 7 of Leroy, Rigo and
Stipulanti. The authors subsequently established the base-b results.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A282715.md
-/

module

public import Mathlib.Data.Nat.Digits.Lemmas
public import Mathlib.Data.List.Sublists
public import Mathlib.Tactic

/-! # The ternary generalized Pascal triangle, OEIS A282715

Leroy, Rigo and Stipulanti formulated these recurrences in Section 7 of
arXiv:1705.08343 and established regularity in arXiv:1705.10065.
This proof counts subwords according to their final digit, treating the
empty word as part of the zero bucket.
-/

@[expose] public section
namespace Conjectures.TernaryPascal

/-- The columns having a positive word-binomial coefficient are exactly
the distinct scattered subwords of the base-three expansion. The digits
here are least significant first, as in Mathlib. Reading a subword as a
number discards leading zeros and includes the empty word, column zero. -/
def support (w : List Nat) : Finset Nat :=
  (w.sublists'.map (Nat.ofDigits 3)).toFinset

def S (n : Nat) : ℤ := (support (Nat.digits 3 n)).card

private def appendDigit (s : Finset Nat) (d : Nat) := s ∪ s.image (fun x => d+3*x)

private theorem support_cons (w : List Nat) (d : Nat) :
    support (d::w)=appendDigit (support w) d := by
  ext x
  simp only [support,appendDigit,List.sublists'_cons,List.map_append,List.map_map,
    List.mem_toFinset,List.mem_append,List.mem_map,Finset.mem_union,Finset.mem_image,
    Function.comp_apply,Nat.ofDigits_cons]
  constructor
  · rintro (h|⟨v,h,rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨_,⟨_,h,rfl⟩,rfl⟩
  · rintro (h|⟨_,⟨v,h,rfl⟩,rfl⟩)
    · exact Or.inl h
    · exact Or.inr ⟨v,h,rfl⟩

private theorem divided_mem (w : List Nat) (digits : ∀ d ∈ w, d<3) (x : Nat)
    (hx : x∈support w) : x/3∈support w := by
  induction w generalizing x with
  | nil => simp [support] at hx; subst x; simp [support]
  | cons d w ih =>
    have hd := digits d (by simp)
    have ds : ∀ j∈w,j<3 := fun j h => digits j (by simp [h])
    rw [support_cons] at hx ⊢
    simp only [appendDigit,Finset.mem_union,Finset.mem_image] at hx ⊢
    rcases hx with h|⟨i,h,rfl⟩
    · exact Or.inl (ih ds _ h)
    · exact Or.inl (by simpa [show (d+3*i)/3=i by omega] using h)

private abbrev V := Fin 3 → ℤ
private def total (v : V) := v 0+v 1+v 2
private def update (r : Fin 3) (v : V) : V := fun j => if j=r then total v else v j
private def buckets (s : Finset Nat) : V := fun j => (s.filter (fun x => x%3=j.val)).card
private def vector (n : Nat) : V := buckets (support (Nat.digits 3 n))

private theorem sum_buckets (s : Finset Nat) : total (buckets s)=(s.card:ℤ) := by
  classical
  induction s using Finset.induction with
  | empty => simp [total,buckets]
  | insert a s ha ih =>
    simp only [total,buckets] at ih ⊢
    simp only [Finset.filter_insert,Finset.card_insert_of_notMem ha,Nat.cast_add,Nat.cast_one]
    norm_num at ih
    have rem : a%3=0 ∨ a%3=1 ∨ a%3=2 := by omega
    rcases rem with h|h|h <;> simp [h,Finset.card_insert_of_notMem,ha] <;> omega

private theorem vec_sum (n : Nat) : S n=total (vector n) := (sum_buckets _).symm

private theorem step (s : Finset Nat) (r : Fin 3) (closed : ∀ x∈s,x/3∈s) :
    buckets (appendDigit s r.val)=update r (buckets s) := by
  funext j
  by_cases e : j=r
  · subst j
    have same : (appendDigit s r.val).filter (fun x => x%3=r.val)=s.image (fun x => r.val+3*x) := by
      ext x
      simp only [appendDigit,Finset.mem_filter,Finset.mem_union,Finset.mem_image]
      constructor
      · rintro ⟨h,hr⟩
        rcases h with old|new
        · exact ⟨x/3,closed x old,by omega⟩
        · exact new
      · rintro ⟨a,ha,rfl⟩
        exact ⟨Or.inr ⟨a,ha,rfl⟩,by omega⟩
    simp only [buckets,update,ite_true,same]
    rw [Finset.card_image_of_injective _ (by intro a b eq; dsimp at eq; omega),sum_buckets]
  · have ne : j.val≠r.val := fun h => e (Fin.ext h)
    have same : (appendDigit s r.val).filter (fun x => x%3=j.val)=s.filter (fun x => x%3=j.val) := by
      ext x
      simp only [appendDigit,Finset.mem_filter,Finset.mem_union,Finset.mem_image]
      constructor
      · rintro ⟨h,hr⟩
        rcases h with old|⟨a,ha,rfl⟩
        · exact ⟨old,hr⟩
        · omega
      · rintro ⟨h,hr⟩; exact ⟨Or.inl h,hr⟩
    simp [buckets,update,e,same]

private theorem vec_zero : vector 0=fun j => if j=0 then 1 else 0 := by
  funext j; fin_cases j <;> decide

private theorem vec_digit (n : Nat) (d : Fin 3) : vector (3*n+d.val)=update d (vector n) := by
  by_cases z : 3*n+d.val=0
  · have hn : n=0 := by omega
    have hd : d=0 := Fin.ext (by omega)
    subst n; subst d
    rw [z,vec_zero]; funext j; fin_cases j <;> rfl
  · unfold vector
    rw [Nat.digits_eq_cons_digits_div (by decide) z]
    have r : (3*n+d.val)%3=d.val := by omega
    have q : (3*n+d.val)/3=n := by omega
    rw [r,q,support_cons]
    apply step
    exact divided_mem _ (fun t ht => Nat.digits_lt_base (by decide) ht)

private theorem totals_three (v : V) :
    total (update 0 v)+total (update 1 v)+total (update 2 v)=5*total v := by
  simp [total,update]; ring

private theorem S_digit (n : Nat) (d : Fin 3) : S (3*n+d.val)=total (update d (vector n)) := by
  rw [vec_sum,vec_digit]

/-- The seven scalar equations in Conjecture 26 of Leroy, Rigo and Stipulanti. -/
theorem seven (n : Nat) :
    S (3*n+2)=5*S n-S (3*n)-S (3*n+1) ∧
    S (9*n)= -S n+2*S (3*n) ∧
    S (9*n+1)= -2*S n+2*S (3*n)+S (3*n+1) ∧
    S (9*n+3)= -2*S n+S (3*n)+2*S (3*n+1) ∧
    S (9*n+4)= -S n+2*S (3*n+1) ∧
    S (9*n+6)=8*S n-S (3*n)-2*S (3*n+1) ∧
    S (9*n+7)=8*S n-2*S (3*n)-S (3*n+1) := by
  have single (r : Fin 3) := S_digit n r
  have double (r s : Fin 3) :
      S (9*n+3*r.val+s.val)=total (update s (update r (vector n))) := by
    rw [show 9*n+3*r.val+s.val=3*(3*n+r.val)+s.val by ring,S_digit,vec_digit]
  have d0 := double 0 0; have d1 := double 0 1; have d3 := double 1 0
  have d4 := double 1 1; have d6 := double 2 0; have d7 := double 2 1
  have s0 := single 0; have s1 := single 1; have s2 := single 2
  have h01 : (0:Fin 3)≠1 := by decide
  have h02 : (0:Fin 3)≠2 := by decide
  have h12 : (1:Fin 3)≠2 := by decide
  norm_num [Nat.add_assoc,update,total,h01,h02,h12,Ne.symm h01,Ne.symm h02,Ne.symm h12] at s0 s1 s2 d0 d1 d3 d4 d6 d7
  rw [vec_sum n]
  unfold total
  omega

private def suffix : Nat → Nat → V → V
  | 0,_,v => v
  | k+1,r,v => update ⟨r%3,by omega⟩ (suffix k (r/3) v)

private theorem vector_suffix (x k r : Nat) (hr : r<3^k) :
    vector (x*3^k+r)=suffix k r (vector x) := by
  induction k generalizing r with
  | zero =>
    have h : r=0 := by simpa using hr
    subst r; simp [suffix]
  | succ k ih =>
    rw [pow_succ] at hr ⊢
    have eq : x*(3^k*3)+r=3*(x*3^k+r/3)+(r%3) := by
      rw [show x*(3^k*3)=3*(x*3^k) by ring]; omega
    rw [eq]
    exact (vec_digit _ ⟨r%3,by omega⟩).trans (congrArg (update _) (ih (r/3) (by omega)))

private theorem suffix_linear (k r : Nat) (a b c : ℤ) (u v w : V) :
    suffix k r (fun j => a*u j+b*v j+c*w j)=
      fun j => a*suffix k r u j+b*suffix k r v j+c*suffix k r w j := by
  induction k generalizing r with
  | zero => rfl
  | succ k ih =>
    simp only [suffix,ih]
    funext j
    by_cases h : j=(⟨r%3,by omega⟩:Fin 3)
    · simp [update,h,total]; ring
    · simp [update,h]

private theorem prefix_linear (x y z t k r : Nat) (hr : r<3^k) (a b c : ℤ)
    (h : vector x=fun j => a*vector y j+b*vector z j+c*vector t j) :
    S (x*3^k+r)=a*S (y*3^k+r)+b*S (z*3^k+r)+c*S (t*3^k+r) := by
  simp only [vec_sum,vector_suffix _ k r hr,h,suffix_linear,total]
  ring

/-- The six leading-digit recurrences in Section 7, expressed using the
common k-digit suffix r of all terms (with leading zeroes allowed). -/
theorem leading (k r : Nat) (hr : r<3^k) :
    S (3*3^k+r)=S (3^k+r)+S r ∧
    S (4*3^k+r)=2*S (3^k+r)-S r ∧
    S (5*3^k+r)=S (3^k+r)+2*S (2*3^k+r)-2*S r ∧
    S (6*3^k+r)=S (2*3^k+r)+S r ∧
    S (7*3^k+r)=S (2*3^k+r)+2*S (3^k+r)-2*S r ∧
    S (8*3^k+r)=2*S (2*3^k+r)-S r := by
  have e3 := prefix_linear 3 1 0 0 k r hr 1 1 0 (by funext j; fin_cases j <;> decide)
  have e4 := prefix_linear 4 1 0 0 k r hr 2 (-1) 0 (by funext j; fin_cases j <;> decide)
  have e5 := prefix_linear 5 1 2 0 k r hr 1 2 (-2) (by funext j; fin_cases j <;> decide)
  have e6 := prefix_linear 6 2 0 0 k r hr 1 1 0 (by funext j; fin_cases j <;> decide)
  have e7 := prefix_linear 7 2 1 0 k r hr 1 2 (-2) (by funext j; fin_cases j <;> decide)
  have e8 := prefix_linear 8 2 0 0 k r hr 2 (-1) 0 (by funext j; fin_cases j <;> decide)
  simp only [one_mul,zero_mul,zero_add,add_zero,neg_one_mul] at e3 e4 e5 e6 e7 e8
  omega

private def flip (d : Fin 3) : Fin 3 := ⟨2-d.val,by omega⟩

private theorem flip_update (r : Fin 3) (v : V) :
    update (flip r) (fun j => v (flip j))=fun j => update r v (flip j) := by
  funext j
  have e : j=flip r ↔ flip j=r := by
    rw [Fin.ext_iff,Fin.ext_iff]; simp only [flip]; omega
  simp only [update,e,total]
  have h0 : flip 0=2 := rfl
  have h1 : flip 1=1 := rfl
  have h2 : flip 2=0 := rfl
  rw [h0,h1,h2]
  split <;> ring

private theorem suffix_flip (k r : Nat) (hr : r<3^k) (v : V) :
    suffix k (3^k-1-r) (fun j => v (flip j))=fun j => suffix k r v (flip j) := by
  induction k generalizing r with
  | zero => rfl
  | succ k ih =>
    simp only [suffix,pow_succ] at hr ⊢
    have p : 0<(3:Nat)^k := by positivity
    have eq : (3^k*3-1-r)/3=3^k-1-r/3 := by omega
    have md : (⟨(3^k*3-1-r)%3,by omega⟩:Fin 3)=flip ⟨r%3,by omega⟩ := by
      apply Fin.ext; simp only [flip]; omega
    rw [eq,md,ih (r/3) (by omega),flip_update]

/-- Reversing the order of the block whose leading ternary digit is 2
preserves every row count. -/
theorem palindrome (k r : Nat) (hr : r<3^k) :
    S (2*3^k+r)=S (2*3^k+(3^k-1-r)) := by
  have ht : 3^k-1-r<3^k := by omega
  simp only [vec_sum,vector_suffix _ k r hr,vector_suffix _ k _ ht]
  have fix : vector 2=fun j => vector 2 (flip j) := by funext j; fin_cases j <;> decide
  conv_rhs => rw [fix,suffix_flip _ _ hr]
  unfold total
  change _=suffix k r (vector 2) 2+suffix k r (vector 2) 1+suffix k r (vector 2) 0
  ring

end Conjectures.TernaryPascal
