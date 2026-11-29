module

public import Conjectures.CarrylessSearch

/-! # Finite certificates for equivalence of two binary multiplication tests

An active state stores the high parts left over by the two products. A
mismatching low digit moves to the dead state. Equality of the two tests
for every input follows by induction on its binary digits from closure
of a finite list of paired states under both digit transitions.
-/

@[expose] public section
namespace Conjectures.Carryless

abbrev State := Option (ℕ × ℕ)

def rest (x y : ℕ) : State := if x%2=y%2 then some (x/2,y/2) else none

def advance (n m : ℕ) (b : Bool) : State → State
  | none => none
  | some (x,y) => rest (if b then x ^^^ n else x) (if b then y+m else y)

def acceptsSuffix (n m : ℕ) (i : ℕ) : State → Prop
  | none => False
  | some (x,y) => x ^^^ product n i = y+m*i

private theorem split_iff (x y a b : ℕ) :
    x ^^^ (2*a)=y+2*b ↔ x%2=y%2 ∧ x/2 ^^^ a=y/2+b := by
  have hd : (x ^^^ (2*a))/2=x/2 ^^^ a := by simp [Nat.xor_div_two]
  have hm : (x ^^^ (2*a))%2=x%2 := by simp [Nat.xor_mod_two_eq,Nat.add_mod]
  have yd : (y+2*b)/2=y/2+b := by simp [Nat.add_mul_div_left]
  have ym : (y+2*b)%2=y%2 := by omega
  omega

private theorem rest_matches (n m x y i : ℕ) :
    acceptsSuffix n m i (rest x y) ↔ x%2=y%2 ∧ x/2 ^^^ product n i=y/2+m*i := by
  unfold rest;split <;> simp_all [acceptsSuffix]

theorem digit_matches (n m i : ℕ) (b : Bool) (s : State) :
    acceptsSuffix n m (Nat.bit b i) s ↔ acceptsSuffix n m i (advance n m b s) := by
  rcases s with _|⟨x,y⟩
  · rfl
  cases b
  · simp only [Nat.bit_false_apply,acceptsSuffix,product_even,Nat.mul_left_comm m 2,
      advance,Bool.false_eq_true,if_false,rest_matches,split_iff]
    exact (rest_matches n m x y i).symm
  · simp only [Nat.bit_true_apply,acceptsSuffix,product_odd,←Nat.xor_assoc,Nat.mul_add,
      Nat.mul_one,Nat.mul_left_comm m 2,advance,if_true,rest_matches]
    rw [show y+(2*(m*i)+m)=y+m+2*(m*i) by omega,split_iff]
    exact (rest_matches n m (x ^^^ n) (y+m) i).symm

def finish : State → Bool
  | none => false
  | some (x,y) => x==y

private theorem match_zero (n m : ℕ) (s : State) : acceptsSuffix n m 0 s ↔ finish s=true := by
  rcases s with _|⟨x,y⟩ <;> simp [acceptsSuffix,finish]

abbrev Start : State := some (0,0)

def paired (n m N M : ℕ) (b : Bool) (s : State × State) : State × State :=
  (advance n m b s.1,advance N M b s.2)

/-- A finite relation witnessing equality of the two accepted languages. -/
def certificate (n m N M : ℕ) (states : List (State × State)) : Bool :=
  states.contains (Start,Start) && states.all fun s =>
    (finish s.1==finish s.2) && states.contains (paired n m N M false s) &&
    states.contains (paired n m N M true s)

theorem equivalent_of_certificate (n m N M : ℕ) (states : List (State × State))
    (h : certificate n m N M states=true) (i : ℕ) :
    product n i=m*i ↔ product N i=M*i := by
  simp only [certificate,Bool.and_eq_true,List.contains_iff_mem,List.all_eq_true,beq_iff_eq] at h
  have all (k : ℕ) (s : State × State) (hs : s∈states) :
      acceptsSuffix n m k s.1 ↔ acceptsSuffix N M k s.2 := by
    induction k using Nat.strong_induction_on generalizing s with
    | h k ih =>
      obtain ⟨⟨eq,hf⟩,ht⟩ := h.2 s hs
      by_cases hz : k=0
      · simp [hz,match_zero,eq]
      by_cases he : k%2=0
      · have e : k=Nat.bit false (k/2) := by rw [Nat.bit_false_apply];omega
        rw [e,digit_matches,digit_matches]
        exact ih (k/2) (by omega) _ hf
      · have e : k=Nat.bit true (k/2) := by rw [Nat.bit_true_apply];omega
        rw [e,digit_matches,digit_matches]
        exact ih (k/2) (by omega) _ ht
  simpa [Start,acceptsSuffix] using all i _ h.1

end Conjectures.Carryless
