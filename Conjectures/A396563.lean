/-
Kurkov’s determinant of Stirling numbers

Can the determinant of every square block of unsigned Stirling numbers be evaluated by
Kurkov’s multiple sum?

Mikhail Kurkov conjectured a multiple-sum formula for the determinant of a square block
of unsigned Stirling numbers of the first kind. The proof covers every block size and
both offsets, including zero. Passing to the complementary minor replaces first-kind
Stirling numbers by second-kind ones. The Cauchy–Binet formula then produces a sum over
subsets. Ordering each subset gives Kurkov’s decreasing chain, and two Vandermonde
determinants give the squared product of differences in each summand.

Full solution: https://github.com/NOELOO6/lean-conjecture-proofs/blob/main/solutions/A396563.md
-/

module

public import Conjectures.StirlingMinorFactors
public import Conjectures.StirlingChains

/-! # Kurkov's determinant of shifted unsigned Stirling numbers

The determinant of order k is expressed as an m-fold sum over weakly
decreasing indices between zero and n. All three parameters may be zero.
-/

@[expose] public section
namespace Conjectures.StirlingMinors
open Finset Matrix Classical
noncomputable section

def height {n m : ℕ} (a : Chain n m) (i : Fin m) : ℕ := (a.val i).val
def node {n m : ℕ} (a : Chain n m) (i : Fin m) : ℕ := n+i.val+1-height a i
def spread {n m : ℕ} (a : Chain n m) : ℚ :=
  ∏ i : Fin m,∏ j∈Ioi i, ((height a i:ℚ)-height a j+j.val-i.val)^2
def piece {n m : ℕ} (k : ℕ) (a : Chain n m) (i : Fin m) : ℚ :=
  ((n+i.val).descFactorial (height a i):ℚ)*(node a i:ℚ)^(n+k)/
    ((height a i+m-(i.val+1)).factorial:ℚ)
def summand {n m : ℕ} (k : ℕ) (a : Chain n m) : ℚ :=
  (-1:ℚ)^(∑ i : Fin m,height a i)*spread a*(∏ i : Fin m,piece k a i)
def prediction (n k m : ℕ) : ℚ :=
  (∑ a : Chain n m,summand k a)/(∏ i : Fin m,((n+i.val).factorial:ℚ))

private theorem node_eq {n m : ℕ} (a : Chain n m) (i : Fin m) :
    node a i=n+i.val-height a i+1 := by
  have h:=(a.val i).isLt;unfold node height;omega

private theorem node_index {n m : ℕ} (s : Selection (n+m) m) (i : Fin m) :
    (index s i).val+1=node (chainEquiv n m s) i := by
  rw [node_eq,index_node];rfl

private theorem delta_square {n m : ℕ} (a : Chain n m) :
    (delta (fun i => (node a i:ℚ)))^2=spread a := by
  unfold delta spread
  rw [← prod_pow]
  apply prod_congr rfl;intro i _
  rw [← prod_pow]
  apply prod_congr rfl;intro j _
  have h (x : Fin m) : height a x≤n+x.val+1 := by have:=(a.val x).isLt;unfold height;omega
  simp only [node,Nat.cast_sub (h _),Nat.cast_add,Nat.cast_one]
  ring

private theorem entry_product {n m : ℕ} (k : ℕ) (a : Chain n m) (i : Fin m) :
    ((node a i:ℚ)^(n+k+1)*
      ((-1:ℚ)^(node a i)/(((node a i).factorial:ℚ)*(n+m-node a i).factorial)))*
      (-1:ℚ)^(n+i.val+1)=(-1:ℚ)^(height a i)*piece k a i/((n+i.val).factorial:ℚ) := by
  have le : height a i≤n+i.val := by have:=(a.val i).isLt;unfold height;omega
  have pos := node_eq a i
  have tail : n+m-node a i=height a i+m-(i.val+1) := by have:=i.isLt;omega
  have sub : n+i.val+1-node a i=height a i := by omega
  have sign := parity_shift (n+i.val+1) (node a i) (by omega)
  rw [sub,mul_comm] at sign
  have f : ((n+i.val-height a i).factorial:ℚ)*(n+i.val).descFactorial (height a i)=(n+i.val).factorial := by
    exact_mod_cast Nat.factorial_mul_descFactorial le
  rw [sign,tail,piece,←f,pos,Nat.factorial_succ,Nat.cast_mul,pow_succ]
  have df : 0<(n+i.val).descFactorial (height a i) := Nat.pos_of_ne_zero (fun z => (Nat.descFactorial_eq_zero_iff_lt.mp z).not_ge le)
  field_simp
  <;> ring

private theorem term_identification (n k m : ℕ) (s : Selection (n+m) m) :
    ((powerMatrix n k m).submatrix id (index s)).det*
      ((differenceMatrix n m).submatrix (index s) id).det=
        summand k (chainEquiv n m s)/(∏ i : Fin m,((n+i.val).factorial:ℚ)) := by
  let a:=chainEquiv n m s
  rw [power_minor,difference_minor]
  have nd (i : Fin m) : ((index s i).val:ℚ)+1=(node a i:ℚ) := by exact_mod_cast node_index s i
  simp only [nd,node_index]
  let P (i : Fin m) := (node a i:ℚ)^(n+k+1)
  let Q (i : Fin m) := (-1:ℚ)^(node a i)/(((node a i).factorial:ℚ)*(n+m-node a i).factorial)
  let W (i : Fin m) := (-1:ℚ)^(n+i.val+1)
  let V:=delta (fun i : Fin m => (node a i:ℚ))
  change ((∏ i,P i)*V)*(((∏ i,Q i)*(∏ i,W i))*V)=_
  calc
    _ = (∏ i : Fin m,(P i*Q i)*W i)*V^2 := by simp only [prod_mul_distrib];ring
    _ = (∏ i : Fin m,(-1:ℚ)^(height a i)*piece k a i/((n+i.val).factorial:ℚ))*spread a := by
      rw [show V^2=spread a from delta_square a]
      congr 1
      apply prod_congr rfl;intro i _;exact entry_product k a i
    _ = _ := by rw [prod_div_distrib,prod_mul_distrib,prod_pow_eq_pow_sum];unfold summand;ring

theorem determinant_formula (n k m : ℕ) : original n k m=prediction n k m := by
  rw [original_as_second,second_factor,cauchy_binet,prediction,sum_div]
  apply Fintype.sum_equiv (chainEquiv n m)
  exact term_identification n k m

#print axioms determinant_formula

end
end Conjectures.StirlingMinors
