import Mathlib.Data.Nat.Fib.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith

/-!
The validity and value definitions below are copied from the registered A372846 statement
at https://github.com/lefttosolve2/open-math-agents/pull/78721.
The arithmetic compatibility and uniqueness proofs also appear in our upstream Lean reduction
at https://github.com/lefttosolve2/open-math-agents/pull/151848.
This file proves existence, uniqueness, and the exact representation of numerical
carry signatures by paired suffixes.
-/
namespace A372846.SuffixValues

def Valid (word : List Bool) : Prop :=
  ∀ left right : List Bool, word ≠ left ++ [true, true] ++ right

def value (word : List Bool) : ℕ :=
  let digits := word.reverse
  (Finset.range digits.length).sum fun i =>
    if digits.getD i false then Nat.fib (i + 2) else 0


/-- The Fibonacci value with every positional weight shifted by `r`. -/
private def lowWeight : Nat → List Bool → Nat
  | _, [] => 0
  | r, b :: t => (if b then Nat.fib (r+2) else 0) + lowWeight (r+1) t

private def weight (r : Nat) (w : List Bool) := lowWeight r w.reverse

private theorem lowWeight_sum (r : Nat) (l : List Bool) : lowWeight r l =
    ∑ i ∈ Finset.range l.length, if l.getD i false then Nat.fib (r+i+2) else 0 := by
  induction l generalizing r with
  | nil => simp [lowWeight]
  | cons b t ih =>
    simp only [List.length_cons, Finset.sum_range_succ', lowWeight, ih]
    simp [Nat.add_assoc,Nat.add_left_comm,Nat.add_comm]

theorem weight_value (w : List Bool) : weight 0 w = value w := by
  simp [weight,lowWeight_sum,value]

private theorem lowWeight_append (r : Nat) (s t : List Bool) :
    lowWeight r (s++t) = lowWeight r s + lowWeight (r+s.length) t := by
  induction s generalizing r with
  | nil => simp [lowWeight]
  | cons b s ih => simp [lowWeight,ih,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm]

theorem weight_append (r : Nat) (u v : List Bool) :
    weight r (u++v) = weight (r+v.length) u + weight r v := by
  simp [weight,lowWeight_append,Nat.add_comm]

theorem valid_double (a b : Bool) (w : List Bool) :
    Valid (a::b::w) ↔ ¬(a=true ∧ b=true) ∧ Valid (b::w) := by
  constructor
  · intro h
    refine ⟨?_,?_⟩
    · rintro ⟨rfl,rfl⟩
      exact h [] w rfl
    · intro l r e
      exact h (a::l) r (congrArg (List.cons a) e)
  · rintro ⟨hab,h⟩ l r e
    cases l with
    | nil =>
      have h1 := List.cons.inj e
      have h2 := List.cons.inj h1.2
      exact hab ⟨h1.1,h2.1⟩
    | cons c l => exact h l r (List.cons.inj e).2

private theorem valid_single (a : Bool) : Valid [a] := by
  intro l r h
  have := congrArg List.length h
  simp at this
  omega

private theorem valid_nil : Valid [] := by
  intro l r h
  have := congrArg List.length h
  simp at this

/-- Validity of a continuation following the preceding digit. -/
private def compatible : Bool → List Bool → Prop
  | _, [] => True
  | a,b::w => ¬(a=true ∧ b=true) ∧ compatible b w

private theorem compatible_iff (a : Bool) (w : List Bool) :
    compatible a w ↔ Valid (a::w) := by
  induction w generalizing a with
  | nil => exact iff_of_true trivial (valid_single _)
  | cons b w ih => rw [valid_double]; exact and_congr_right fun _ => ih b

private theorem valid_eq (w : List Bool) : Valid w ↔ compatible false w := by
  cases w with
  | nil => exact iff_of_true valid_nil trivial
  | cons b w => simp [compatible, compatible_iff]

theorem value_cons (b : Bool) (v : List Bool) :
    value (b::v) = (if b then Nat.fib (v.length+2) else 0) + value v := by
  change value ([b]++v) = _
  rw [← weight_value,weight_append]
  simp [weight,lowWeight,← weight_value]

private theorem compatible_bound (p : Bool) (v : List Bool) (hc : compatible p v) :
    value v < Nat.fib (v.length+2-p.toNat) := by
  induction v generalizing p with
  | nil =>
    cases p <;> simp [value,Nat.fib]
  | cons b v ih =>
    have hh := ih b hc.2
    rw [value_cons]
    cases p <;> cases b
    · simp only [Bool.false_eq_true,reduceIte,zero_add,List.length_cons,
        Bool.toNat_false,Nat.sub_zero] at hh ⊢
      exact lt_of_lt_of_le hh (Nat.fib_mono (by omega))
    · simp only [reduceIte,List.length_cons,Bool.toNat_false,
        Bool.toNat_true,Nat.sub_zero] at hh ⊢
      have e : v.length+2-1=v.length+1 := by omega
      rw [e] at hh
      have f : Nat.fib (v.length+1+2) = Nat.fib (v.length+1) + Nat.fib (v.length+2) := Nat.fib_add_two
      omega
    · simpa using hh
    · exact False.elim (hc.1 ⟨rfl,rfl⟩)

theorem compatible_arithmetic (p : Bool) (v : List Bool) :
    compatible p v ↔ Valid v ∧ value v < Nat.fib (v.length+2-p.toNat) := by
  constructor
  · intro hv
    refine ⟨?_,compatible_bound _ _ hv⟩
    rw [valid_eq]
    cases v with
    | nil => trivial
    | cons b v => exact ⟨by simp,hv.2⟩
  · rintro ⟨hv,hlt⟩
    cases p with
    | false => exact (valid_eq _).1 hv
    | true =>
      cases v with
      | nil => trivial
      | cons b v =>
        have tail := (valid_eq _).1 hv
        refine ⟨?_,tail.2⟩
        rintro ⟨_,rfl⟩
        rw [value_cons] at hlt
        simp at hlt

private theorem value_injective_valid {u v : List Bool} (hl : u.length=v.length)
    (hu : Valid u) (hv : Valid v) (he : value u=value v) : u=v := by
  induction u generalizing v with
  | nil =>
    have h : v.length=0 := by simpa using hl.symm
    simpa using (List.length_eq_zero_iff.mp h).symm
  | cons b u ih =>
    cases v with
    | nil => simp at hl
    | cons c v =>
      have len : u.length=v.length := by simpa using hl
      have tu := (compatible_arithmetic b u).1 ((valid_eq _).1 hu).2
      have tv := (compatible_arithmetic c v).1 ((valid_eq _).1 hv).2
      rw [value_cons,value_cons,len] at he
      have bits : b=c := by
        by_contra h
        cases b <;> cases c <;> (simp_all <;> omega)
      subst c
      have tail : value u = value v := Nat.add_left_cancel he
      exact congrArg (List.cons b) (ih len tu.1 tv.1 tail)


/-- The admissible values of a suffix governed by the preceding digit.
Every permitted integer has a unique fixed-length encoding, including leading zeros. -/
theorem fixed_length_zeckendorf (r : ℕ) (p : Bool) (x : ℕ)
    (hx : x < Nat.fib (r+2-p.toNat)) :
    ∃! w : List Bool, w.length=r ∧ Valid (p::w) ∧ value w=x := by
  have exist (k : ℕ) (a : Bool) (v : ℕ) (bound : v < Nat.fib (k+2-a.toNat)) :
      ∃ w : List Bool, w.length=k ∧ compatible a w ∧ value w=v := by
    induction k generalizing a v with
    | zero =>
      have hv : v=0 := by cases a <;> norm_num [Nat.fib] at bound <;> omega
      exact ⟨[],rfl,trivial,by simp [value,hv]⟩
    | succ k ih =>
      by_cases small : v < Nat.fib (k+2)
      · obtain ⟨w,hw,hc,hv⟩ := ih false v (by simpa using small)
        refine ⟨false::w,by simp [hw],⟨by simp,hc⟩,?_⟩
        simpa [value_cons] using hv
      · have ha : a=false := by
          cases a with
          | false => rfl
          | true => simp at bound; omega
        subst a
        have sum : Nat.fib (k+1+2)=Nat.fib (k+1)+Nat.fib (k+2) := Nat.fib_add_two
        have rest : v-Nat.fib (k+2)<Nat.fib (k+2-Bool.true.toNat) := by
          simp only [Bool.toNat_false,Nat.sub_zero] at bound
          simp only [Bool.toNat_true]
          rw [show k+2-1=k+1 by omega]
          omega
        obtain ⟨w,hw,hc,hv⟩ := ih true _ rest
        refine ⟨true::w,by simp [hw],⟨by simp,hc⟩,?_⟩
        simp only [value_cons,hw,reduceIte,hv]
        omega
  obtain ⟨w,hw,hc,hv⟩ := exist r p x hx
  refine ⟨w,⟨hw,(compatible_iff p w).mp hc,hv⟩,?_⟩
  intro t ht
  have drop {b : Bool} {z : List Bool} (hz : Valid (b::z)) : Valid z :=
    fun l r h => hz (b::l) r (congrArg (List.cons b) h)
  exact value_injective_valid (ht.1.trans hw.symm) (drop ht.2.1)
    (drop ((compatible_iff p w).mp hc)) (ht.2.2.trans hv.symm)


/-- Both coordinates of a numerical signature are represented by a unique joint suffix. -/
theorem fixed_length_zeckendorf_pair (r : ℕ) (a b : Bool) (u v : ℕ)
    (hu : u < Nat.fib (r+2-a.toNat)) (hv : v < Nat.fib (r+2-b.toNat)) :
    ∃! w : List (Bool × Bool), w.length=r ∧
      Valid (a::w.map Prod.fst) ∧ Valid (b::w.map Prod.snd) ∧
      value (w.map Prod.fst)=u ∧ value (w.map Prod.snd)=v := by
  obtain ⟨x,⟨hx,ax,ux⟩,uniqueX⟩ := fixed_length_zeckendorf r a u hu
  obtain ⟨y,⟨hy,by',vy⟩,uniqueY⟩ := fixed_length_zeckendorf r b v hv
  have same : x.length=y.length := hx.trans hy.symm
  have left := List.map_fst_zip same.le
  have right := List.map_snd_zip same.symm.le
  refine ⟨x.zip y,?_,?_⟩
  · simp [left,right,hx,hy,ax,by',ux,vy]
  · rintro t ⟨ht,at',bt,ut,vt⟩
    exact List.zip_of_prod (uniqueX _ ⟨by simpa using ht,at',ut⟩)
      (uniqueY _ ⟨by simpa using ht,bt,vt⟩)

/-- Every numerical solution of the signed carry equation is an actual paired suffix,
and every accepted paired suffix gives a numerical solution. -/
theorem carry_signature_iff_suffix (n r u v : ℕ) (d : ℤ) (a b : Bool) :
    (u < Nat.fib (r+2-a.toNat) ∧ v < Nat.fib (r+2-b.toNat) ∧ d = (n:ℤ)*u-v) ↔
    ∃ w : List (Bool × Bool), w.length=r ∧ Valid (a::w.map Prod.fst) ∧
      Valid (b::w.map Prod.snd) ∧ value (w.map Prod.fst)=u ∧ value (w.map Prod.snd)=v ∧
      d = (n:ℤ)*value (w.map Prod.fst)-value (w.map Prod.snd) := by
  constructor
  · rintro ⟨hu,hv,hd⟩
    obtain ⟨w,⟨hw,ha,hb,wu,wv⟩,_⟩ := fixed_length_zeckendorf_pair r a b u v hu hv
    exact ⟨w,hw,ha,hb,wu,wv,by simpa [wu,wv] using hd⟩
  · rintro ⟨w,hw,ha,hb,wu,wv,hd⟩
    have hu := compatible_bound a _ ((compatible_iff a _).mpr ha)
    have hv := compatible_bound b _ ((compatible_iff b _).mpr hb)
    simpa [List.length_map,hw,wu,wv] using And.intro hu (And.intro hv hd)


theorem valid_false_cons (w : List Bool) : Valid (false::w) ↔ Valid w :=
  (compatible_iff false w).symm.trans (valid_eq w).symm

theorem bounded_value {a : Bool} {w : List Bool} (h : Valid (a::w)) :
    value w < Nat.fib (w.length+2) := by
  have h' := compatible_bound a w ((compatible_iff a w).mpr h)
  exact lt_of_lt_of_le h' (Nat.fib_mono (Nat.sub_le _ _))

end A372846.SuffixValues
