module
public import CensusCoprime
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Tactic.IntervalCases
@[expose] public section
namespace FiroozCount.PrimeBatch.PackedList
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def baseProd (base bits : ℕ) := ((((base+((bits >>> 0)%65536))*(base+((bits >>> 16)%65536)))*((base+((bits >>> 32)%65536))*(base+((bits >>> 48)%65536))))*(((base+((bits >>> 64)%65536))*(base+((bits >>> 80)%65536)))*((base+((bits >>> 96)%65536))*(base+((bits >>> 112)%65536)))))
def prod (base : ℕ) : ℕ → ℕ → ℕ
  | 0,bits => baseProd base bits
  | k+1,bits =>
    let width:=128*2^k
    prod base k (bits%(1 <<< width)) * prod base k (bits>>>width)
def ones16 (n : ℕ) := ((1 <<< (16*n))-1)/65535
def cell (v i : ℕ) := (v >>> (16*i)) % 65536

private theorem cell_succ (v i : ℕ) : cell v (i+1)=cell (v>>>16) i := by
  simp only [cell,show 16*(i+1)=16+16*i by omega,Nat.shiftRight_add]

private theorem at_zero (v : ℕ) : cell v 0=v%65536 := by simp [cell]

private theorem cut_cell (v k i : ℕ) (h : i < k) : cell (v%(1 <<< (16*k))) i=cell v i := by
  apply Nat.eq_of_testBit_eq
  intro j
  simp only [cell,show 65536=2^16 by decide,Nat.shiftLeft_eq,Nat.one_mul,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]
  by_cases hj : j<16
  · simp [hj,show 16*i+j<16*k by omega]
  · simp [hj]

private theorem shift_cell (v k i : ℕ) : cell (v>>>(16*k)) i=cell v (k+i) := by
  simp only [cell, Nat.mul_add,Nat.shiftRight_add]

private def units : ℕ→ℕ
  | 0 => 0
  | n+1 => 1+65536*units n

private theorem units_value (n : ℕ) : 65535*units n+1=65536^n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [units,pow_succ,←ih];omega

private theorem ones16_ok (n : ℕ) : ones16 n=units n := by
  rw [ones16,Nat.shiftLeft_eq,Nat.one_mul,Nat.pow_mul,show 2^16=65536 by decide,←units_value];omega

private theorem one_succ (n : ℕ) : ones16 (n+1)=1+65536*ones16 n := by rw [ones16_ok,ones16_ok,units]

abbrev fits (n v : ℕ) := v &&& (32768*ones16 n)=0

private theorem fits_parts {n v : ℕ} (h : fits (n+1) v) : v%65536<32768 ∧ fits n (v>>>16) := by
  change v &&& (32768*ones16 (n+1))=0 at h
  have mask : 32768*ones16 (n+1)=32768+65536*(32768*ones16 n) := by rw [one_succ];ring
  rw [mask] at h
  have low := congrArg (·%(2^16)) h
  have high := congrArg (·>>>16) h
  simp only [Nat.and_mod_two_pow] at low
  have maskLo (u : ℕ) : (32768+65536*u)%2^16=32768 := by omega
  have maskHi (u : ℕ) : (32768+65536*u)>>>16=u := by rw [Nat.shiftRight_eq_div_pow];omega
  rw [maskLo,show 32768=2^15 by decide,Nat.and_two_pow] at low
  have raw : v%2^16<2^16 := Nat.mod_lt _ (by decide)
  rw [Nat.shiftRight_and_distrib,maskHi] at high
  refine ⟨?_,by exact high⟩
  have off : (v%2^16).testBit 15=false := by
    cases bit : (v%2^16).testBit 15
    · rfl
    · rw [bit] at low;contradiction
  rw [Nat.testBit_eq_decide_div_mod_eq] at off
  have no := of_decide_eq_false off
  change (v%65536)/32768%2≠1 at no
  omega

private theorem add_fields {n a g b : ℕ} (fa : fits n a) (fg : fits n g) (eq : a+ones16 n+g=b)
    (i : ℕ) (inside : i<n) : cell b i=cell a i+1+cell g i := by
  induction n generalizing a g b i with
  | zero => omega
  | succ n ih =>
    obtain ⟨pa,ha⟩:=fits_parts fa
    obtain ⟨pg,hg⟩:=fits_parts fg
    have parts : b=(a%65536+1+g%65536)+65536*((a>>>16)+ones16 n+(g>>>16)) := by
      rw [←eq,one_succ];simp only [Nat.shiftRight_eq_div_pow];omega
    cases i with
    | zero => simp only [at_zero];rw [parts,Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt (by omega)]
    | succ i =>
      rw [cell_succ,cell_succ,cell_succ]
      apply ih ha hg _ _ (by omega)
      conv_rhs => rw [parts,Nat.shiftRight_eq_div_pow,show 2^16=65536 by decide, Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt (by omega : a%65536+1+g%65536<65536),Nat.zero_add]

def correctOrder (n bits : ℕ) :=
  let slots:=n-1
  let low:=bits % (1 <<< (16*slots))
  let next:=bits >>> 16
  let u:=ones16 slots
  let g:=next-low-u
  decide (fits slots low ∧ fits slots g ∧ low+u+g=next)

theorem ordered_cells {n b : ℕ} (ok : correctOrder n b=true) (i : ℕ) (hi : i+1<n) :
    cell b i < cell b (i+1) := by
  unfold correctOrder at ok;simp only [decide_eq_true_eq] at ok
  obtain ⟨left,right,eq⟩:=ok
  have val:=add_fields left right eq i (by omega)
  rw [cut_cell _ _ _ (by omega),←cell_succ] at val
  omega

theorem candidate_dvd (base bits k i : ℕ) (hi : i<8*2^k) :
    base+cell bits i ∣ prod base k bits := by
  induction k generalizing bits i with
  | zero =>
    have h : i<8 := by simpa using hi
    interval_cases i <;> unfold prod baseProd cell <;>
      solve_by_elim (maxDepth:=5) [dvd_refl,dvd_mul_of_dvd_left,dvd_mul_of_dvd_right]
  | succ k ih =>
    rw [prod]
    have w : 128*2^k=16*(8*2^k) := by ring
    rw [w]
    by_cases small : i<8*2^k
    · apply dvd_mul_of_dvd_left
      have := ih (bits%(1 <<< (16*(8*2^k)))) i small
      rwa [cut_cell _ _ _ small] at this
    · apply dvd_mul_of_dvd_right
      rw [pow_succ] at hi
      have j : i-8*2^k < 8*2^k := by omega
      have :=ih (bits>>>(16*(8*2^k))) _ j
      rwa [shift_cell,show 8*2^k+(i-8*2^k)=i by omega] at this

private theorem monotone_upto {f : ℕ→ℕ} {a b k : ℕ} (adj : ∀ i < k,f i<f (i+1)) (low : a≤b) (bound : b≤k) :
    f a≤f b := by
  induction b with
  | zero => rw [show a=0 by omega]
  | succ j ih =>
    by_cases same : a=j+1
    · rw [same]
    · exact (ih (by omega) (by omega)).trans (adj j (by omega)).le

private theorem count_chain {f : ℕ→ℕ} (k : ℕ) (adj : ∀ i < k,f i<f (i+1))
    (all : ∀ i ≤ k,(f i).Prime) :
    Nat.count Nat.Prime (f 0)+(k+1)≤Nat.count Nat.Prime (f k+1) := by
  induction k with
  | zero => rw [Nat.count_succ,if_pos (all 0 le_rfl)]
  | succ j ih =>
    have prev := ih (fun i h=>adj i (by omega)) (fun i h=>all i (by omega))
    have step : Nat.count Nat.Prime (f j+1) ≤ Nat.count Nat.Prime (f (j+1)) :=
      (Nat.count_monotone Nat.Prime) (adj j (by omega))
    rw [Nat.count_succ,if_pos (all _ le_rfl)]
    omega

def block (base k bits : ℕ) : Segment :=
  let n:=8*2^k
  ⟨base+cell bits 0,base+cell bits (n-1)+1,n,prod base k bits,correctOrder n bits⟩

theorem block_sound (base k bits : ℕ) : Sound (block base k bits) := by
  let n:=8*2^k
  let f:=fun i=>base+cell bits i
  have pos : 0<n := by dsimp [n];positivity
  intro ok
  change correctOrder n bits=true at ok
  have adj (i : ℕ) (h : i<n-1) : f i<f (i+1) :=
    Nat.add_lt_add_left (ordered_cells ok i (by omega)) base
  have mono {a b : ℕ} (h : a≤b) (j : b≤n-1) : f a≤f b := monotone_upto adj h j
  change f 0≤f (n-1)+1 ∧ _
  refine ⟨(mono (Nat.zero_le _) le_rfl).trans (Nat.le_succ _),?_⟩
  intro primes
  have all (i : ℕ) (hi : i≤n-1) : (f i).Prime :=
    primes _ (mono (Nat.zero_le _) hi) (Nat.lt_succ_of_le (mono hi le_rfl))
      (candidate_dvd base bits k i (by omega))
  have count:=count_chain (n-1) adj all
  rw [Nat.sub_add_cancel (by omega : 1≤n)] at count
  exact count

inductive Blocks where
  | packed (base depth bits : ℕ)
  | small (b : Batch)
  | join (l r : Blocks)

def Blocks.eval : Blocks→Segment
  | .packed a k bits => block a k bits
  | .small b => b.eval
  | .join l r => combine l.eval r.eval

theorem Blocks.sound (b : Blocks) : Sound b.eval := by
  induction b with
  | packed a k bits => exact block_sound a k bits
  | small b => exact b.sound
  | join l r hl hr => exact combine_ok hl hr

theorem lower {b : Blocks} {lo hi n divisor : ℕ} (two : 2≤lo) (limit : hi≤215880^2)
    (trial : divisor=trialProduct) (check : lowerCheck divisor lo hi n b.eval=true) :
    Nat.count Nat.Prime lo+n≤Nat.count Nat.Prime hi := by
  obtain ⟨order,fields⟩:=Bool.and_eq_true_iff.mp check
  obtain ⟨left,right,amount,unit⟩:=of_decide_eq_true fields
  have count:=(b.sound order).2 (fun p low high dvd=>prime_of_gcd dvd (two.trans (left.trans low))
    (high.trans_le (right.trans limit)) trial unit)
  rw [←amount]
  exact ((Nat.add_le_add_right ((Nat.count_monotone _) left) _).trans count).trans ((Nat.count_monotone _) right)

end FiroozCount.PrimeBatch.PackedList
#print axioms FiroozCount.PrimeBatch.PackedList.ordered_cells

#print axioms FiroozCount.PrimeBatch.PackedList.lower
