import PartialPanels
import DagPackets
namespace FiroozCount.Wheel30

/-- All the factors used in a segmented sieve are consecutive primes after 5.
The periodic row for each of those primes can be frozen once for many intervals. -/
structure SweepFamily (width : ℕ) where
  level : ℕ→ℕ
  row : ℕ→SweepRow
  size : ℕ
  first : level 0=5
  grows : ∀ i<size,level i<level (i+1)
  prime : ∀ i<size,(level (i+1)).Prime
  above : ∀ i<size,5<level (i+1)
  gap : ∀ i<size,emptyGap (level i) (level (i+1))=true
  exact_row : ∀ i<size,row i=sweepRow width (level (i+1))

def clippedStrike (bits width base : ℕ) (r : SweepRow) :=
  bits &&& ((2^width-1) ^^^ (clippedRow width base r%2^width))

theorem clipped_strike_prime {width base bits : ℕ} (f : SweepFamily width) {i : ℕ}
    (fit : i<f.size) (prev : RoughTile bits base width (f.level i).factorial) :
    RoughTile (clippedStrike bits width base (f.row i)) base width (f.level (i+1)).factorial := by
  have move:=strike_prime prev (f.prime i fit) (f.above i fit) (f.grows i fit) (f.gap i fit)
  intro j hj
  rw [←move j hj,←f.exact_row i fit]
  simp only [clippedStrike,strike,Nat.testBit_and,Nat.testBit_xor,Nat.testBit_mod_two_pow,
    clippedRow_ok hj base (f.row i)]

/-- Interpret the bit planes of the first factor index as a survivor mask.
The certificate independently checks every successive strike. -/
def greaterPlanes : List ℕ→ℕ→ℕ→ℕ
  | [],_,carry => carry
  | col::cols,cut,carry =>
    greaterPlanes cols (cut/2) (if cut%2=0 then col ||| carry else col &&& carry)

def transitions {w : ℕ} (f : SweepFamily w) (base : ℕ) (masks : ℕ→ℕ) (i : ℕ) :=
  decide (masks (i+1)=clippedStrike (masks i) w base (f.row i))

theorem family_masks {w base count : ℕ} (f : SweepFamily w) (masks : ℕ→ℕ)
    (low : masks 0=2^w-1) (bound : count≤f.size)
    (all : ∀ i<count,transitions f base masks i=true) :
    ∀ i≤count,RoughTile (masks i) base w (f.level i).factorial := by
  intro i
  induction i with
  | zero => intro _;rw [f.first,low];exact factorial_start base w
  | succ i ih =>
    intro h
    have eq:=of_decide_eq_true (all i (by omega))
    change masks (i+1)=clippedStrike (masks i) w base (f.row i) at eq
    rw [eq];exact clipped_strike_prime f (by omega) (ih (by omega))

def localPrefix (bits lanes k : ℕ) := popWords (bits%2^k) lanes

def thin_range {a lo hi base lanes bits before after : ℕ}
    (cut : 5≤a) (ordered : lo≤hi) (width : 16*lanes<65535)
    (left : slot (lo+1)=base) (right : slot (hi+1)=base+16*lanes)
    (tile : RoughTile bits base (16*lanes) a.factorial)
    (end_value : before+localPrefix bits lanes (16*lanes)=after) : RoughRange a lo hi before after := by
  have covered:=dvd_trans (by decide : 30∣(5:ℕ).factorial) (Nat.factorial_dvd_factorial cut)
  have withinCount (x : ℕ) (l : lo≤x) (h : x≤hi) :
      phi x a.factorial=phi lo a.factorial+localPrefix bits lanes (slot (x+1)-base) := by
    have lb:=slot_mono (Nat.succ_le_succ l)
    have ub:=slot_mono (Nat.succ_le_succ h)
    change slot (lo+1)≤slot (x+1) at lb
    change slot (x+1)≤slot (hi+1) at ub
    rw [left] at lb
    rw [right] at ub
    have fit : slot (x+1)-base≤16*lanes := by omega
    rw [phi_wheel covered,phi_wheel covered,left,localPrefix,pop_prefix width fit bits]
    conv_lhs => rw [show slot (x+1)=base+(slot (x+1)-base) by omega]
    exact tile_counts tile _ fit
  refine ⟨fun x=>before+localPrefix bits lanes (slot (x+1)-base),?_,?_⟩
  · intro start x l h;rw [withinCount x l h,start]
  · intro start
    rw [withinCount hi ordered le_rfl,right,Nat.add_sub_cancel_left,start];exact end_value

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.family_masks
#print axioms FiroozCount.Wheel30.thin_range
