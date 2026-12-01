import TriangleCounter
import Leaves
namespace FiroozCount

def intSum (f : ℕ→ℤ) : List ℕ→ℤ
  | [] => 0
  | p::ps => f p+intSum f ps

theorem intSum_sub (f g : ℕ→ℤ) (qs : List ℕ) :
    intSum (fun q => f q-g q) qs = intSum f qs-intSum g qs := by
  induction qs with
  | nil => simp [intSum]
  | cons p ps ih => simp only [intSum,ih];ring

theorem intSum_congr {f g : ℕ→ℤ} {qs : List ℕ} (h : ∀ q∈qs,f q=g q) :
    intSum f qs=intSum g qs := by
  induction qs with
  | nil => rfl
  | cons p ps ih => rw [intSum,intSum,h p List.mem_cons_self,ih (fun q hq => h q (List.mem_cons_of_mem _ hq))]

def linearSieve (x y : ℕ) (ps : List ℕ) : ℤ :=
  (phi x y.factorial:ℤ)-intSum (fun p => (phi (x/p) y.factorial:ℤ)) ps

theorem phi_diff {a : ℕ} (p : (a+1).Prime) (u : ℕ) :
    (phi u (a+1).factorial : ℤ)=(phi u a.factorial:ℤ)-(phi (u/(a+1)) a.factorial:ℤ) := by
  have eq := phi_step u a.factorial _ p
    (p.coprime_iff_not_dvd.mpr (fun d => by have := p.dvd_factorial.mp d;omega))
  rw [←Nat.factorial_succ] at eq
  omega

/-- Single out the next prime. All cross terms with larger, previously
processed primes become a single positive sum of partial sieve counts. -/
theorem high_pair_step {a : ℕ} (hp : (a+1).Prime) (x : ℕ) (seen : List ℕ) :
    linearSieve x (a+1) seen =
      linearSieve x a ((a+1)::seen) +
        intSum (fun q => (phi (x/((a+1)*q)) a.factorial:ℤ)) seen := by
  unfold linearSieve
  rw [phi_diff hp x,intSum]
  have terms := intSum_congr (qs:=seen) (fun q _ => phi_diff hp (x/q))
  rw [terms,intSum_sub]
  have swap (q : ℕ) : x/q/(a+1)=x/((a+1)*q) := by rw [Nat.div_div_eq_div_mul,Nat.mul_comm]
  simp only [swap]
  ring

def coverHigh (x v : ℕ) (sp : ℕ→ℕ→ℕ) : ℕ→List ℕ→ℤ
  | 0,seen => linearSieve x v seen
  | n+1,seen =>
    let p:=v+n+1
    if fastPrime p then
      coverHigh x v sp n (p::seen) + intSum (fun q => (sp (p-1) (x/(p*q)):ℤ)) seen
    else coverHigh x v sp n seen

theorem coverHigh_spec {v : ℕ} (sp : ℕ→ℕ→ℕ)
    (ok : ∀ a u,sp a u=phi u a.factorial) (x n : ℕ) (seen : List ℕ) :
    coverHigh x v sp n seen=linearSieve x (v+n) seen := by
  induction n generalizing seen with
  | zero => simp [coverHigh]
  | succ n ih =>
    simp only [coverHigh,Nat.add_succ]
    by_cases h : (v+n+1).Prime
    · rw [if_pos ((fastPrime_spec _).mpr h),ih,high_pair_step h x seen]
      simp only [Nat.add_zero,Nat.succ_eq_add_one,Nat.add_sub_cancel,ok]
    · have off : fastPrime (v+n+1)=false := by cases b : fastPrime (v+n+1) <;> simp_all [fastPrime_spec]
      rw [off];simp only [Bool.false_eq_true,if_false,ih,linearSieve,
        phi_composite h _ (Nat.succ_pos _),Nat.add_sub_cancel]

theorem phi_constant_band {a lo hi n : ℕ} (pos : 1≤lo) (start : a≤lo)
    (above : lo≤n) (below : n≤hi) (sieved : hi<(a+1)^2) (flat : lo.primeCounting=hi.primeCounting) :
    phi n a.factorial=lo.primeCounting+1-a.primeCounting := by
  have left : lo.primeCounting≤n.primeCounting := Nat.count_monotone _ (Nat.succ_le_succ above)
  have right : n.primeCounting≤hi.primeCounting := Nat.count_monotone _ (Nat.succ_le_succ below)
  have formula := full_sieve (by omega : 1≤n) (by omega : a≤n) (below.trans_lt sieved)
  omega

end FiroozCount
#print axioms FiroozCount.coverHigh_spec
