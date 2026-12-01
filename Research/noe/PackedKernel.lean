import Packing

namespace NoeDyadic.Packing
private abbrev radix : ℤ := 1125899906842624

theorem pack_plus (f g : ℕ → ℤ) (a k : ℕ) :
    pack (fun i => f i + g i) a k = pack f a k + pack g a k := by
  simpa only [one_mul] using pack_linear f g 1 a k

def step (h : ℕ) (v : ℤ) (r : ℕ) : ℤ := if h≤r then v else 0
def staircase (h : ℕ) (v : ℤ) (a k : ℕ) :=
  let t := min k (h-a)
  radix^t * geom (k-t) * v

theorem staircase_eq (h : ℕ) (v : ℤ) (a k : ℕ) :
    staircase h v a k = pack (step h v) a k := by
  let t := min k (h-a)
  have le : t≤k := min_le_left .. 
  have bd : t≤h-a := min_le_right ..
  have early : pack (step h v) a t = 0 := by
    calc
      _ = pack (fun _ => 0) a t := pack_congr (fun j hj => by simp [step,show ¬h≤a+j by omega])
      _ = _ := by rw [pack_constant,mul_zero]
  have rest : pack (step h v) (a+t) (k-t) = geom (k-t)*v := by
    calc
      _ = pack (fun _ => v) (a+t) (k-t) := pack_congr (fun j hj => by
        have hmin : h ≤ a+t := by dsimp [t] at *; omega
        simp [step,show h ≤ a+t+j by omega])
      _ = _ := pack_constant .. 
  conv_rhs => rw [show k=t+(k-t) by omega,pack_append,early,zero_add,rest]
  unfold staircase; change _ = radix^t*(geom (k-t)*v); ring

def packedWeights (a k : ℕ) : List Term → ℤ
  | [] => 0
  | w::ws => w.weight * floors w.scale a k k + packedWeights a k ws

theorem weights_eq (a k : ℕ) (ws : List Term) (valid : ∀ w ∈ ws, 0<w.scale) :
    packedWeights a k ws = pack (kernel ws) a k := by
  induction ws with
  | nil => change 0 = pack (fun _ => 0) a k; rw [pack_constant,mul_zero]
  | cons w t ih =>
    have eq : kernel (w::t) = fun r => w.weight*((r/w.scale:ℕ):ℤ) + kernel t r := by
      funext r; simp [kernel]
    rw [eq,pack_linear,packedWeights,floors_eq _ (valid w (by simp)) _ _ _ le_rfl,
      ih (fun z hz => valid z (by simp [hz]))]

def packedGates (a k : ℕ) : List Gate → ℤ
  | [] => 0
  | g::gs => staircase g.1 g.2 a k + packedGates a k gs

theorem gates_eq (a k : ℕ) (gs : List Gate) : packedGates a k gs = pack (budget gs) a k := by
  induction gs with
  | nil => change 0 = pack (fun _ => 0) a k; rw [pack_constant,mul_zero]
  | cons g t ih =>
    have eq : budget (g::t) = fun r => step g.1 g.2 r + budget t r := by funext r; simp [budget,step]
    rw [eq,pack_plus,packedGates,staircase_eq,ih]

def slack (ws : List Term) (gs : List Gate) (u : ℤ) (r : ℕ) := wanted u r + budget gs r - kernel ws r

def packedSlack (ws : List Term) (gs : List Gate) (u : ℤ) (a k : ℕ) :=
  staircase 1 u a k + staircase 2 (-u) a k + packedGates a k gs - packedWeights a k ws

theorem slack_eq (ws : List Term) (gs : List Gate) (u : ℤ) (a k : ℕ)
    (valid : ∀ w ∈ ws, 0<w.scale) : packedSlack ws gs u a k = pack (slack ws gs u) a k := by
  have eq : slack ws gs u = fun r => (-1)*kernel ws r + ((step 1 u r+step 2 (-u) r)+budget gs r) := by
    funext r; unfold slack wanted step
    by_cases h : r=0
    · simp [h]; ring
    by_cases h1 : r=1
    · simp [h1]; ring
    simp [h1,show 1≤r by omega, show 2≤r by omega]; ring
  rw [eq,pack_linear,pack_plus,pack_plus,packedSlack,staircase_eq,staircase_eq,gates_eq,weights_eq _ _ _ valid]
  ring

def fits (v : ℤ) : ℕ → Bool
  | 0 => true
  | k+1 => decide (v%radix < radix/2) && fits (v/radix) k

theorem fits_sound (f : ℕ → ℤ) (a k : ℕ)
    (bound : ∀ j<k, -radix/2 < f (a+j) ∧ f (a+j)<radix/2)
    (ok : fits (pack f a k) k) : ∀ j<k, 0≤f (a+j) := by
  induction k generalizing a with
  | zero => omega
  | succ k ih =>
    have eq : pack f a (k+1) = f a + radix * pack f (a+1) k := by
      rw [show k+1=1+k by omega,pack_append]; simp [pack]
    rw [eq] at ok
    obtain ⟨low,tail⟩ := Bool.and_eq_true_iff.mp ok
    have low' := of_decide_eq_true low
    change (f a + radix*pack f (a+1) k)%radix < radix/2 at low'
    rw [Int.add_mul_emod_self_left] at low'
    have hb := bound 0 (Nat.zero_lt_succ _)
    simp only [Nat.add_zero] at hb
    have nf : 0 ≤ f a := by
      dsimp [radix] at hb low'
      omega
    have hi : f a < radix := by dsimp [radix] at hb ⊢; omega
    have quotient : (f a + radix*pack f (a+1) k)/radix = pack f (a+1) k := by
      rw [Int.add_mul_ediv_left _ _ (by decide : radix≠0),Int.ediv_eq_zero_of_lt nf hi,zero_add]
    change fits ((f a + radix*pack f (a+1) k)/radix) k at tail
    rw [quotient] at tail
    have next := ih (a+1) (fun j hj => by
      simpa only [Nat.add_assoc,Nat.add_comm 1 j] using bound (j+1) (by omega)) tail
    intro j hj
    cases j with
    | zero => simpa using nf
    | succ j => simpa only [Nat.add_assoc,Nat.add_comm 1 j] using next j (by omega)

end NoeDyadic.Packing
