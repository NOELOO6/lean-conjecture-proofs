import Cached

/-! A bounded expansion of Legendre's sieve, with the ordinary and special
leaves of the Lagarias–Miller–Odlyzko method. Each record is a signed
squarefree divisor produced by the expansion. -/
namespace FiroozCount
abbrev Terms := List (ℕ × ℤ)

def weigh (f : ℕ→ℤ) : Terms → ℤ
  | [] => 0
  | (m,s)::ts => s*f m + weigh f ts

/-- Adding the prime p changes the sign of a term. A product exceeding
the chosen threshold is a special leaf and will be evaluated immediately. -/
def children (cut p : ℕ) (small : Bool) : Terms → Terms
  | [] => []
  | (m,s)::ts =>
    let tail := children cut p small ts
    if decide (p*m≤cut)=small then (p*m,-s)::tail else tail

theorem weigh_append (f : ℕ→ℤ) (a b : Terms) :
    weigh f (a++b) = weigh f a + weigh f b := by
  induction a with
  | nil => simp [weigh]
  | cons t ts ih => obtain ⟨m,s⟩ := t; simp [weigh,ih,add_assoc]

theorem children_split (cut p : ℕ) (f : ℕ→ℤ) (ts : Terms) :
    weigh f (children cut p true ts) + weigh f (children cut p false ts) =
    -weigh (fun m => f (p*m)) ts := by
  induction ts with
  | nil => simp [children,weigh]
  | cons t ts ih =>
    obtain ⟨m,s⟩ := t
    by_cases h : p*m≤cut <;> simp only [children,h,decide_true,decide_false,Bool.false_eq_true,
      Bool.true_eq_false,if_true,if_false,weigh,neg_mul] <;> omega

theorem weighted_step (x a cut : ℕ) (prime : (a+1).Prime) (ts : Terms) :
    weigh (fun m => (phi (x/m) (a+1).factorial : ℤ)) ts =
    weigh (fun m => (phi (x/m) a.factorial : ℤ)) (ts++children cut (a+1) true ts) +
    weigh (fun m => (phi (x/m) a.factorial : ℤ)) (children cut (a+1) false ts) := by
  rw [weigh_append,add_assoc,children_split]
  induction ts with
  | nil => simp [weigh]
  | cons t ts ih =>
    obtain ⟨m,s⟩ := t
    have h := phi_step (x/m) a.factorial (a+1) prime
      (prime.coprime_iff_not_dvd.mpr (fun d => by have := prime.dvd_factorial.mp d; omega))
    rw [←Nat.factorial_succ,Nat.div_div_eq_div_mul,Nat.mul_comm m (a+1)] at h
    have z := congrArg (fun u : ℕ => (u:ℤ)) h
    simp only [Nat.cast_add] at z
    simp only [weigh] at ih ⊢
    rw [ih,←z]; ring

/-- Expand only the terms whose products have not crossed the cutoff.
The oracle receives the unsieved primes, the number of primes used for
the partial sieve, and the argument of a special leaf. -/
def leaves (special : List ℕ→ℕ→ℕ→ℕ) (x cut : ℕ) : List ℕ→ℕ→Terms→ℤ
  | [],_,ts => weigh (fun m => (phi210 (x/m):ℤ)) ts
  | p::ps,k,ts =>
    weigh (fun m => (special ps (k-1) (x/m):ℤ)) (children cut p false ts) +
      leaves special x cut ps (k-1) (ts++children cut p true ts)

theorem leaves_spec (sp : List ℕ→ℕ→ℕ→ℕ)
    (ok : ∀ a, 7≤a → ∀ u, sp (levels a) ((levels a).length+4) u = phi u a.factorial)
    (x cut : ℕ) {a : ℕ} (ha : 7≤a) (ts : Terms) :
    leaves sp x cut (levels a) ((levels a).length+4) ts =
      weigh (fun m => (phi (x/m) a.factorial : ℤ)) ts := by
  induction a generalizing ts with
  | zero => omega
  | succ a ih =>
    by_cases base : a+1=7
    · simp only [base,show levels 7=[] by decide +kernel,leaves,phi_seven,phi210_spec]
    have gt : 7<a+1 := by omega
    rw [levels]
    by_cases hp : (a+1).Prime
    · rw [if_pos ⟨gt,hp⟩,leaves,weighted_step x a cut hp ts]
      have k : ((a+1)::levels a).length+4-1 = (levels a).length+4 := by simp
      simp only [k,ok _ (by omega : 7≤a),ih (by omega)]
      exact add_comm _ _
    · rw [if_neg (fun h => hp h.2),ih (by omega)]
      simp only [phi_composite hp _ (by omega : 0<a+1),Nat.add_sub_cancel]

theorem initial_leaves (sp : List ℕ→ℕ→ℕ→ℕ)
    (ok : ∀ a, 7≤a → ∀ u, sp (levels a) ((levels a).length+4) u = phi u a.factorial)
    (x cut : ℕ) {a : ℕ} (ha : 7≤a) :
    leaves sp x cut (levels a) ((levels a).length+4) [(1,1)] = (phi x a.factorial : ℤ) := by
  simpa [weigh] using leaves_spec sp ok x cut ha [(1,1)]

end FiroozCount
#print axioms FiroozCount.initial_leaves
