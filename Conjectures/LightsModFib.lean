import Conjectures.LightsBits
import Conjectures.LightsRank

namespace LightsModFib
open LightsBits LightsRank LightsOut Polynomial
open scoped Polynomial

/-- Fast doubling, with a fixed number of binary digits. Doubling is checked
in the quotient by an arbitrary binary polynomial. -/
def pair (g x : Bits) : ℕ → ℕ → Bits × Bits
  | 0,_ => ([],[true])
  | h+1,n =>
    let (a,b):=pair g x h (n/2)
    let aa:=reduce g (times a a)
    let bb:=reduce g (times b b)
    let mid:=reduce g (plus aa bb)
    if n%2=0 then (reduce g (times x aa),mid) else (mid,reduce g (times x bb))

noncomputable def atRoot (g s : Bits) := AdjoinRoot.mk (poly g) (poly s)

theorem weak_two (g : Bits) (a : AdjoinRoot (poly g)) : a+a=0 := by
  obtain ⟨p,rfl⟩ := AdjoinRoot.mk_surjective a
  rw [←map_add,CharTwo.add_self_eq_zero,map_zero]

theorem pair_ok (g x : Bits) (h n : ℕ) (size : n<2^h) :
    atRoot g (pair g x h n).1 = fibEval (atRoot g x) n ∧
    atRoot g (pair g x h n).2 = fibEval (atRoot g x) (n+1) := by
  induction h generalizing n with
  | zero =>
    have z : n=0 := by simpa using size
    subst n
    simp [pair,atRoot,poly,bit]
  | succ h ih =>
    have limit : n/2<2^h := by rw [pow_succ] at size; omega
    obtain ⟨a,b⟩ := ih (n/2) limit
    have add (s t : Bits) : atRoot g (reduce g (plus s t)) = atRoot g s+atRoot g t := by
      unfold atRoot; rw [mk_reduce,poly_plus,map_add]
    have mul (s t : Bits) : atRoot g (reduce g (times s t)) = atRoot g s*atRoot g t := by
      unfold atRoot; rw [mk_reduce,poly_times,map_mul]
    by_cases even : n%2=0
    · have e : n=2*(n/2) := by omega
      have e1 : n+1=2*(n/2)+1 := by omega
      simp only [pair,if_pos even,mul,add,a,b]
      constructor
      · conv_rhs => rw [e,fib_even_double _ (weak_two g)]
        ring
      · conv_rhs => rw [e1,fib_odd_double]
        ring
    · have e : n=2*(n/2)+1 := by omega
      have e1 : n+1=2*(n/2+1) := by omega
      simp only [pair,if_neg even,mul,add,a,b]
      constructor
      · conv_rhs => rw [e,fib_odd_double]
        ring
      · conv_rhs => rw [e1,fib_even_double _ (weak_two g)]
        ring

def remFib (g x : Bits) (n : ℕ) := (pair g x 12 n).1

theorem remFib_ok (g x : Bits) (n : ℕ) (bound : n<4096) :
    atRoot g (remFib g x n)=fibEval (atRoot g x) n :=
  (pair_ok g x 12 n bound).1

def var : Bits := [false,true]
def varShift : Bits := [true,true]

@[simp] theorem poly_var : poly var= X := by simp [var,poly,bit]
@[simp] theorem poly_varShift : poly varShift = X+1 := by simp [varShift,poly,bit,add_comm]

theorem mk_fibP (g : Bits) (n : ℕ) :
    AdjoinRoot.mk (poly g) (fibP n)=fibEval (atRoot g var) n := by
  simpa [fibP,atRoot] using fib_map (AdjoinRoot.mk (poly g)) (X : LightsBits.K[X]) n

theorem translate_fibP (n : ℕ) : translate (fibP n)=fibEval (X+1) n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [fibP,translate]
  | one => simp [fibP,translate]
  | more n a b =>
    simp only [fibP,translate,fib_next,add_comp,mul_comp,X_comp] at *
    rw [a,b]

theorem mk_shifted (g : Bits) (n : ℕ) :
    AdjoinRoot.mk (poly g) (translate (fibP n)) = fibEval (atRoot g varShift) n := by
  rw [translate_fibP]
  rw [fib_map (AdjoinRoot.mk (poly g)) (X+1)]
  change _=fibEval (AdjoinRoot.mk _ (poly varShift)) n
  rw [poly_varShift]

#print axioms remFib_ok
end LightsModFib
