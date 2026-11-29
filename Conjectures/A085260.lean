/-
Ratio-determined insertion sequences

Does repeated insertion between neighboring terms stabilize, and which recurrence
describes the limiting sequence?

At every stage, Layman’s rule inserts the sum of two neighbors when the left neighbor is
at least 0.0833344 times the right. Each position eventually stabilizes, and the limiting
sequence starts at 1 and 12 with recurrence a(n+2) = 13a(n+1) − a(n). The proof follows a
frozen prefix through the actual finite insertion rows. It also proves pointwise
stabilization at every reciprocal ratio 1/m, and characterizes the positive coordinates
of the conic x² − 13xy + y² + 11 = 0 by descent.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A085260.md
-/

module

public import Mathlib.Tactic

/-! # Ratio-determined insertion and OEIS A085260

John W. Layman defined the simultaneous insertion process in 2003.
The OEIS record conjectures a linear recurrence at ratio 0.0833344.
-/

@[expose] public section
namespace Conjectures.RatioInsertion

/-- For the ratio A/B, insert x+y between adjacent x,y exactly when
A*y ≤ B*x. Every neighboring pair is examined in the original row. -/
def insertRow (A B : Nat) : List Nat → List Nat
  | [] => []
  | [x] => [x]
  | x::y::w => if A*y ≤ B*x then x::(x+y)::insertRow A B (y::w)
                else x::insertRow A B (y::w)

def row (A B : Nat) : Nat → List Nat
  | 0 => [1,1]
  | t+1 => insertRow A B (row A B t)

def stabilizes (A B : Nat) (v : Nat → Nat) : Prop :=
  ∀ i, ∃ s, ∀ t ≥ s, (row A B t)[i]?=some (v i)

/-- Consecutive pairs, indexed from the initial pair (1,y). -/
def pairs (d y : Nat) : Nat → Nat × Nat
  | 0 => (1,y)
  | n+1 => let q := pairs d y n
           (q.2,(q.2-q.1)+(d+1)*q.2)

def term (d y : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => (pairs d y n).2

private def frozen (A B : Nat) : List Nat → Nat → Prop
  | [], _ => True
  | x::xs,y => B*x < A*(xs.headD y) ∧ frozen A B xs y

private theorem lock_append (A B : Nat) (p : List Nat) (x y : Nat)
    (h : frozen A B p x) (stop : B*x < A*y) : frozen A B (p++[x]) y := by
  induction p with
  | nil => exact ⟨stop,trivial⟩
  | cons c cs ih =>
    obtain ⟨u,v⟩ := h
    refine ⟨?_,ih v⟩
    cases cs <;> exact u

private theorem insert_frozen (A B : Nat) (p : List Nat) (x : Nat) (w : List Nat)
    (h : frozen A B p x) : insertRow A B (p++x::w)=p++insertRow A B (x::w) := by
  induction p with
  | nil => rfl
  | cons c cs ih =>
    obtain ⟨u,v⟩ := h
    cases cs with
    | nil =>
      change B*c < A*x at u
      simp only [List.cons_append,List.nil_append,insertRow,if_neg (not_le.mpr u)]
    | cons z zs =>
      change B*c < A*z at u
      change (if A*z ≤ B*c then _ else c::insertRow A B ((z::zs)++x::w))=_
      rw [if_neg (not_le.mpr u),ih v]
      rfl

private theorem insert_head (A B x : Nat) (w : List Nat) :
    ∃ v, insertRow A B (x::w)=x::v := by
  cases w with
  | nil => exact ⟨[],rfl⟩
  | cons y w => by_cases e : A*y ≤ B*x <;> simp [insertRow,e]

private theorem persists (A B s : Nat) (p : List Nat) (x : Nat) (w : List Nat)
    (h : frozen A B p x) (atS : row A B s=p++x::w) (k : Nat) :
    ∃ v, row A B (s+k)=p++x::v := by
  induction k with
  | zero => exact ⟨w,atS⟩
  | succ k ih =>
    obtain ⟨v,hv⟩ := ih
    obtain ⟨u,hu⟩ := insert_head A B x v
    exact ⟨u,by rw [Nat.add_succ,row,hv,insert_frozen _ _ _ _ _ h,hu]⟩

private theorem builds (A B s x b t : Nat) (p w : List Nat)
    (lock : frozen A B p x) (atS : row A B s=p++x::b::w)
    (on : ∀ k < t, A*(b+k*x) ≤ B*x) :
    ∃ v, row A B (s+t)=p++x::(b+t*x)::v := by
  induction t with
  | zero => exact ⟨w,by simpa using atS⟩
  | succ t ih =>
    obtain ⟨v,hv⟩ := ih (fun k hk => on k (by omega))
    obtain ⟨u,hu⟩ := insert_head A B (b+t*x) v
    refine ⟨(b+t*x)::u,?_⟩
    rw [Nat.add_succ,row,hv,insert_frozen _ _ _ _ _ lock,insertRow,
      if_pos (on t (by omega)),hu]
    rw [Nat.succ_mul]
    congr 3; omega

private theorem last_insert (A B s x b d : Nat) (p w : List Nat)
    (lock : frozen A B p x) (atS : row A B s=p++x::b::w)
    (on : ∀ k ≤ d, A*(b+k*x) ≤ B*x) :
    ∃ v, row A B (s+d+1)=p++x::(b+(d+1)*x)::(b+d*x)::v := by
  obtain ⟨v,hv⟩ := builds A B s x b d p w lock atS (fun k hk => on k (by omega))
  obtain ⟨u,hu⟩ := insert_head A B (b+d*x) v
  refine ⟨u,?_⟩
  rw [row,hv,insert_frozen _ _ _ _ _ lock,insertRow,if_pos (on d le_rfl),hu,Nat.add_mul]
  simp only [Nat.one_mul]
  congr 3; omega

private theorem bounds_pair (d y n : Nat) (hy : 1 < y) (hh : y ≤ d+2) :
    0 < (pairs d y n).1 ∧ (pairs d y n).1 < (pairs d y n).2 ∧
    (pairs d y n).2 ≤ (d+2)*(pairs d y n).1 := by
  induction n with
  | zero => simpa [pairs] using (show 0 < 1 ∧ 1 < y ∧ y ≤ d+2 from ⟨by decide,hy,hh⟩)
  | succ n ih =>
    obtain ⟨a,b,c⟩ := ih
    simp only [pairs,Nat.add_mul,Nat.one_mul]
    have id : (2:Nat)*(pairs d y n).2=(pairs d y n).2+(pairs d y n).2 := by omega
    omega

private theorem pair_terms (d y n : Nat) : pairs d y n=(term d y n,term d y (n+1)) := by
  cases n <;> rfl

/-- The stable prefix advances whenever its leftmost unfrozen pair makes
the stated number of insertions. The interval test is uniform in the
length of the finite rows. -/
theorem stable_of_threshold (A B d y : Nat) (hy : 1 < y) (hh : y ≤ d+2)
    (firstOn : ∀ k ≤ y-2, A*(1+k) ≤ B)
    (firstOff : B < A*y)
    (on : ∀ x z, 0 < x → x < z → z ≤ (d+2)*x → ∀ k ≤ d, A*((z-x)+k*z) ≤ B*z)
    (off : ∀ x z, 0 < x → x < z → z ≤ (d+2)*x → B*z < A*((z-x)+(d+1)*z)) :
    stabilizes A B (term d y) := by
  have front (i : Nat) : ∃ s p w, p.length=i+1 ∧ frozen A B p (pairs d y i).2 ∧
      row A B s=p++(pairs d y i).2::((pairs d y i).2-(pairs d y i).1)::w := by
    induction i with
    | zero =>
      obtain ⟨w,h⟩ := last_insert A B 0 1 1 (y-2) [] [] trivial rfl
        (fun k hk => by simpa using firstOn k hk)
      simp only [List.nil_append,Nat.zero_add,Nat.mul_one] at h
      have p : 1+(y-2+1)=y := by omega
      have q : 1+(y-2)=y-1 := by omega
      rw [p,q] at h
      exact ⟨_,[1],w,rfl,⟨by simpa [pairs] using firstOff,trivial⟩,h⟩
    | succ i ih =>
      obtain ⟨s,p,w,len,lock,atS⟩ := ih
      obtain ⟨hp,hx,hb⟩ := bounds_pair d y i hy hh
      let x := (pairs d y i).1
      let z := (pairs d y i).2
      obtain ⟨v,hv⟩ := last_insert A B s z (z-x) d p w lock atS (on x z hp hx hb)
      refine ⟨s+d+1,p++[z],v,by simp [len],lock_append _ _ _ _ _ lock (off x z hp hx hb),?_⟩
      have eq : (z-x+(d+1)*z)-z=z-x+d*z := by rw [Nat.add_mul,Nat.one_mul]; omega
      change row A B (s+d+1)=(p++[z])++(z-x+(d+1)*z)::((z-x+(d+1)*z)-z)::v
      simpa only [List.append_assoc,List.singleton_append,eq] using hv
  intro i
  cases i with
  | zero =>
    refine ⟨0,fun t _ => ?_⟩
    obtain ⟨v,h⟩ := persists A B 0 [] 1 [1] trivial rfl t
    simp only [Nat.zero_add,List.nil_append] at h
    rw [h]
    rfl
  | succ i =>
    obtain ⟨s,p,w,len,lock,atS⟩ := front i
    refine ⟨s,fun t ht => ?_⟩
    obtain ⟨v,hv⟩ := persists A B s p _ (((pairs d y i).2-(pairs d y i).1)::w) lock atS (t-s)
    rw [show s+(t-s)=t by omega] at hv
    rw [hv,← len,List.getElem?_append_right (by omega)]
    simp [term,len]

/-- The ratio 0.0833344 is exactly 13021/156250. -/
theorem decimal_stability : stabilizes 13021 156250 (term 11 12) := by
  apply stable_of_threshold
  · decide
  · decide
  · intro k hk
    omega
  · decide
  · intro x z pos inc bound k hk
    have kz := Nat.mul_le_mul_right z hk
    omega
  · intro x z pos inc bound
    omega

theorem decimal_recurrence (n : Nat) :
    term 11 12 (n+2)+term 11 12 n=13*term 11 12 (n+1) := by
  obtain ⟨_,inc,_⟩ := bounds_pair 11 12 n (by decide) (by decide)
  have p := pair_terms 11 12 n
  change (pairs 11 12 (n+1)).2+_=_
  rw [p] at inc
  rw [pairs,p]
  change term 11 12 n < term 11 12 (n+1) at inc
  change (term 11 12 (n+1)-term 11 12 n+12*term 11 12 (n+1))+term 11 12 n=_
  omega

/-- At the exact reciprocal ratio 1/m, the coefficient is m+1 and
the second term is m+1, as in Layman's examples. -/
theorem reciprocal_stability (m : Nat) :
    stabilizes 1 (m+1) (term m (m+2)) := by
  apply stable_of_threshold
  · omega
  · omega
  · intro k hk
    simp only [Nat.one_mul]
    omega
  · simp
  · intro x z pos inc bound k hk
    have kz := Nat.mul_le_mul_right z hk
    simp only [Nat.one_mul,Nat.add_mul]
    omega
  · intro x z pos inc bound
    simp only [Nat.one_mul]
    omega

def conic (x y : Nat) : Prop :=
  (x:ℤ)^2-13*(x:ℤ)*y+(y:ℤ)^2+11=0

private theorem conic_symm (x y : Nat) : conic x y ↔ conic y x := by
  unfold conic
  constructor <;> intro h <;> linarith only [h]

private theorem conic_terms (n : Nat) : conic (term 11 12 n) (term 11 12 (n+1)) := by
  induction n with
  | zero => norm_num [conic,term,pairs]
  | succ n ih =>
    have r : (term 11 12 (n+2):ℤ)+(term 11 12 n:ℤ)=13*(term 11 12 (n+1):ℤ) := by
      exact_mod_cast decimal_recurrence n
    have eq := eq_sub_of_add_eq r
    unfold conic at ih ⊢
    change (term 11 12 (n+1):ℤ)^2-13*(term 11 12 (n+1):ℤ)*term 11 12 (n+2)+
      (term 11 12 (n+2):ℤ)^2+11=0
    rw [eq]
    linarith only [ih]

private theorem conic_descent (x y : Nat) (pos : 0 < x) (ord : x ≤ y) (h : conic x y) :
    (x=1 ∧ y=1) ∨ ∃ n, pairs 11 12 n=(x,y) := by
  induction x using Nat.strong_induction_on generalizing y with
  | h x ih =>
    by_cases one : x=1
    · subst x
      unfold conic at h
      norm_num at h
      have e : ((y:ℤ)-1)*((y:ℤ)-12)=0 := by linarith only [h]
      rcases mul_eq_zero.mp e with e|e
      · left; exact ⟨rfl,by omega⟩
      · right
        have ey : y=12 := by omega
        subst y
        exact ⟨0,rfl⟩
    · have xx : (1:ℤ)<x := by omega
      have yy : (0:ℤ)<y := by omega
      have ord' : (x:ℤ) ≤ y := by exact_mod_cast ord
      unfold conic at h
      have pro : (y:ℤ)*(13*x-y)=(x:ℤ)^2+11 := by linarith only [h]
      have cy : 0 < 13*(x:ℤ)-y := by
        by_contra! neg
        nlinarith only [mul_nonpos_of_nonneg_of_nonpos yy.le neg,pro,sq_nonneg (x:ℤ)]
      have drop : 13*(x:ℤ)-y<x := by
        by_contra! bad
        have neg := mul_nonpos_of_nonneg_of_nonpos (sub_nonneg.mpr ord') (sub_nonpos.mpr bad)
        nlinarith only [neg,h,mul_pos (sub_pos.mpr xx) (show (0:ℤ)<x+1 by omega)]
      let c := 13*x-y
      have ceq : c+y=13*x := by dsimp [c]; omega
      have cp : 0 < c := by omega
      have cx : c < x := by omega
      have ceq' : (c:ℤ)=13*(x:ℤ)-y := by omega
      have hc : conic c x := by unfold conic; rw [ceq']; linarith only [h]
      rcases ih c cx x cp cx.le hc with h1|⟨n,hn⟩
      · omega
      · right
        refine ⟨n+1,?_⟩
        rw [pairs,hn]
        change (x,(x-c)+12*x)=(x,y)
        congr 1
        omega

/-- The positive coordinates on Barker’s conic are exactly the limiting
sequence of the insertion process. -/
theorem conic_classification (x : Nat) :
    (∃ y, 0 < x ∧ 0 < y ∧ conic x y) ↔ ∃ n, term 11 12 n=x := by
  constructor
  · rintro ⟨y,hx,hy,h⟩
    by_cases ord : x ≤ y
    · rcases conic_descent x y hx ord h with h1|⟨n,hn⟩
      · exact ⟨0,by simpa [term] using h1.1.symm⟩
      · rw [pair_terms] at hn
        exact ⟨n,congrArg Prod.fst hn⟩
    · rcases conic_descent y x hy (by omega) ((conic_symm _ _).mp h) with h1|⟨n,hn⟩
      · exact ⟨0,by simpa [term] using h1.2.symm⟩
      · rw [pair_terms] at hn
        exact ⟨n+1,congrArg Prod.snd hn⟩
  · rintro ⟨n,rfl⟩
    obtain ⟨hp,hg,_⟩ := bounds_pair 11 12 n (by decide) (by decide)
    rw [pair_terms] at hp hg
    exact ⟨_,hp,lt_trans hp hg,conic_terms n⟩

end Conjectures.RatioInsertion
