import Conjectures.CoronaRotation

/-! # Jeffery’s four-parameter count of rhombus coronas.

The registry definitions were formalized by @retiredrats from L. Edson Jeffery’s counting formula.
-/

namespace Conjectures.Corona
open Finset
noncomputable section

/-- The four core parameters for index `m`, in the order used by Jeffery's
counting formula. -/
def coreParameter (n m : ℕ) (i : Fin 4) : ℕ :=
  1 + m / (n - 1) ^ (3 - i.val) % (n - 1)

/-- The angle available at side `i`, measured in units of `π / n`. -/
def availableAngle (n k m : ℕ) (i : Fin 4) : ℤ :=
  (if Even i.val then (k : ℤ) else (n : ℤ) - k) +
    (coreParameter n m (i - 1) : ℤ) - coreParameter n m i

/-- The number of compositions of the available angle into allowed parts.
A negative angle rules out the core. -/
def angleWays (n : ℕ) (angle : ℤ) : ℕ :=
  if angle < 0 then 0
  else (Finset.univ.filter fun c : Composition angle.toNat =>
    c.blocks.all fun part => decide (part ≤ n - 1)).card

/-- The number of first coronas of the rhombus with angles `k * π / n`
and `(n - k) * π / n`. -/
def coronaCount (n k : ℕ) : ℕ :=
  ∑ m ∈ Finset.range ((n - 1) ^ 4),
    ∏ i : Fin 4, angleWays n (availableAngle n k m i)

private lemma angle_eq (n : ℕ) (a : ℤ) : angleWays n a = ways n a := by
  unfold angleWays ways
  split_ifs
  · rfl
  · change _ = Fintype.card {c : Composition a.toNat //
        c.blocks.all (fun j => decide (j ≤ n-1)) = true}
    rw [Fintype.card_subtype]

private def encode (n : ℕ) : (Point n × Point n) ≃ Fin ((n-1)^4) :=
  (((finProdFinEquiv (m:=n-1) (n:=n-1)).prodCongr finProdFinEquiv).trans finProdFinEquiv).trans
    (finCongr (by ring))

private lemma encode_value (n : ℕ) (p q : Point n) : (encode n (p,q)).val =
    q.2.val + (n-1)*(q.1.val + (n-1)*(p.2.val + (n-1)*p.1.val)) := by
  change q.2.val + (n-1)*q.1.val + ((n-1)*(n-1))*(p.2.val+(n-1)*p.1.val) = _
  ring

private lemma peel_div {b x : ℕ} (hx : x<b) (z : ℕ) : (x+b*z)/b=z := by
  rw [Nat.add_mul_div_left _ _ (by omega),Nat.div_eq_of_lt hx,Nat.zero_add]

private lemma peel_mod {b x : ℕ} (hx : x<b) (z : ℕ) : (x+b*z)%b=x := by
  rw [Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hx]

private lemma encoded_core {n k : ℕ} (p q : Point n) :
    (∏ i : Fin 4,angleWays n (availableAngle n k (encode n (p,q)).val i)) =
    core n k p q := by
  let b := n-1
  let m := (encode n (p,q)).val
  have hm : m=q.2.val+b*(q.1.val+b*(p.2.val+b*p.1.val)) := encode_value n p q
  have h1 : m/b=q.1.val+b*(p.2.val+b*p.1.val) := by rw [hm,peel_div q.2.isLt]
  have h2 : m/b^2=p.2.val+b*p.1.val := by
    rw [pow_two,←Nat.div_div_eq_div_mul,h1,peel_div q.1.isLt]
  have h3 : m/b^3=p.1.val := by
    rw [pow_succ,←Nat.div_div_eq_div_mul,h2,peel_div p.2.isLt]
  have t0 : coreParameter n m 0=1+p.1.val := by
    change 1+(m/b^3)%b=_
    rw [h3,Nat.mod_eq_of_lt p.1.isLt]
  have t1 : coreParameter n m 1=1+p.2.val := by
    change 1+(m/b^2)%b=_
    rw [h2,peel_mod p.2.isLt]
  have t2 : coreParameter n m 2=1+q.1.val := by
    change 1+(m/b^1)%b=_
    rw [pow_one,h1,peel_mod q.1.isLt]
  have t3 : coreParameter n m 3=1+q.2.val := by
    change 1+(m/b^0)%b=_
    rw [pow_zero,Nat.div_one,hm,peel_mod q.2.isLt]
  change (∏ i : Fin 4,angleWays n (availableAngle n k m i)) = _
  simp only [Fin.prod_univ_succ, Fin.succ_zero_eq_one, Fin.succ_one_eq_two,
    angle_eq,availableAngle]
  have h0 : -(1:Fin 4)=3 := by decide
  have h2' : (2:Fin 4)-1=1 := by decide
  have h3' : (2:Fin 3).succ=(3:Fin 4) := by decide
  have h31 : (3:Fin 4)-1=2 := by decide
  have hodd : ¬Even (3:ℕ) := by decide
  norm_num [h0,h2',h3',h31,hodd,t0,t1,t2,t3,core,weight] <;> ring_nf
  rw [h0,t3]
  push_cast
  ring_nf

theorem count_congruence {n k : ℕ} (hn : 3≤n) (hk : 1≤k) (hk' : k≤n/2) :
    Nat.ModEq (2^(n-3)) (coronaCount n k) (n-2) := by
  by_cases hn4 : 4≤n
  · have he : coronaCount n k = ∑ p : Point n, ∑ q : Point n, core n k p q := by
      unfold coronaCount
      rw [←Fin.sum_univ_eq_sum_range (fun m => ∏ i : Fin 4, angleWays n (availableAngle n k m i)),
        ←(encode n).sum_comp,Fintype.sum_prod_type]
      exact Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => encoded_core p q
    rw [he]
    exact sum_core hn4 hk (by omega)
  · have : n-3=0 := by omega
    simp [this,Nat.ModEq,Nat.mod_one]

end
end Conjectures.Corona
