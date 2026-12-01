import SweepFamilies
namespace FiroozCount.Wheel30

structure MultipleRange (level enter leave : ℕ→ℕ) (access : ℕ→ℕ→ℕ) (count lo hi : ℕ) : Prop where
  values : ∀ i≤count,phi lo (level i).factorial=enter i → ∀ t,lo≤t → t≤hi →
    access i t=phi t (level i).factorial
  end_count : ∀ i≤count,phi lo (level i).factorial=enter i → phi hi (level i).factorial=leave i

def localRead (bits enter : ℕ→ℕ) (lanes base i x : ℕ) :=
  enter i+localPrefix (bits i) lanes (slot (x+1)-base)

def endTest (bits enter leave : ℕ→ℕ) (lanes i : ℕ) :=
  decide (enter i+localPrefix (bits i) lanes (16*lanes)=leave i)

def nextTest {lanes : ℕ} (f : SweepFamily (16*lanes)) (base : ℕ) (bits enter leave : ℕ→ℕ) (i : ℕ) :=
  transitions f base bits i && endTest bits enter leave lanes (i+1)

theorem multiple_range_points {lanes base count lo hi : ℕ} (f : SweepFamily (16*lanes))
    (bits enter leave : ℕ→ℕ) (length : count≤f.size) (width : 16*lanes<65535)
    (ordered : lo≤hi) (left : slot (lo+1)=base) (right : slot (hi+1)=base+16*lanes)
    (first : bits 0=2^(16*lanes)-1) (initial : endTest bits enter leave lanes 0=true)
    (trace : ∀ i<count,nextTest f base bits enter leave i=true) :
    MultipleRange f.level enter leave (localRead bits enter lanes base) count lo hi := by
  have item (i : ℕ) (h : i<count) := Bool.and_eq_true_iff.mp (trace i h)
  have masks:=family_masks f bits first length (fun i h=>(item i h).1)
  have size (i : ℕ) (h : i≤count) : 5≤f.level i := by
    induction i with
    | zero => rw [f.first]
    | succ i ih => exact (ih (by omega)).trans (f.grows i (by omega)).le
  have last (i : ℕ) (h : i≤count) : endTest bits enter leave lanes i=true := by
    cases i with
    | zero => exact initial
    | succ j => exact (item j (by omega)).2
  let certified (i : ℕ) (h : i≤count) :=
    thin_range (a:=f.level i) (before:=enter i) (after:=leave i) (size i h) ordered width left right
      (masks i h) (of_decide_eq_true (last i h))
  exact ⟨fun i h=>(certified i h).sound,fun i h=>(certified i h).end_count⟩

theorem multiple_range {lanes base count lo hi : ℕ} (f : SweepFamily (16*lanes))
    (bits enter leave : ℕ→ℕ) (length : count≤f.size) (width : 16*lanes<65535)
    (ordered : lo≤hi) (left : slot (lo+1)=base) (right : slot (hi+1)=base+16*lanes)
    (first : bits 0=2^(16*lanes)-1) (initial : endTest bits enter leave lanes 0=true)
    (trace : batchCheck (nextTest f base bits enter leave) 0 count=true) :
    MultipleRange f.level enter leave (localRead bits enter lanes base) count lo hi := by
  apply multiple_range_points f bits enter leave length width ordered left right first initial
  intro i h
  exact batchCheck_ok _ 0 count trace i (Nat.zero_le _) (by omega)

def gridRead (span : ℕ) (localValue : ℕ→ℕ→ℕ→ℕ) (i x : ℕ) :=
  if x=0 then 0 else localValue ((x-1)/span) i x

theorem grid_correct {level depth tiles : ℕ→ℕ} {counter : ℕ→ℕ→ℕ} {localValue : ℕ→ℕ→ℕ→ℕ}
    {span : ℕ} (pos : 0<span) (empty : ∀ i,counter 0 i=0)
    (coverage : ∀ j i,j<tiles i → i≤depth j)
    (blocks : ∀ j,(∃ i,j<tiles i) → MultipleRange level (counter j) (counter (j+1)) (localValue j)
      (depth j) (j*span) ((j+1)*span)) :
    ∀ i x,x≤tiles i*span → gridRead span localValue i x=phi x (level i).factorial := by
  have before (i j : ℕ) (h : j≤tiles i) : phi (j*span) (level i).factorial=counter j i := by
    induction j with
    | zero => simp [phi_zero,empty]
    | succ j ih =>
      have lt : j<tiles i:=by omega
      exact (blocks j ⟨i,lt⟩).end_count i (coverage j i lt) (ih (by omega))
  intro i x safe
  by_cases zero : x=0
  · simp [gridRead,zero,phi_zero]
  let j:=(x-1)/span
  have under : j<tiles i := (Nat.div_lt_iff_lt_mul pos).mpr (by omega)
  have l:=Nat.div_mul_le_self (x-1) span
  have r:=Nat.mod_lt (x-1) pos
  have total:=Nat.mod_add_div (x-1) span
  rw [Nat.mul_comm span _] at total
  change _+j*span=x-1 at total
  have low : j*span≤x := by dsimp [j];omega
  have high : x≤(j+1)*span := by rw [Nat.add_mul,Nat.one_mul];omega
  rw [gridRead,if_neg zero]
  exact (blocks j ⟨i,under⟩).values i (coverage j i under) (before i j under.le) x low high

def gridCache (index level cap : ℕ→ℕ) (get : ℕ→ℕ→ℕ) (backup : ℕ→ℕ→Option ℕ) (p x : ℕ) :=
  let i:=index p
  if level i=p ∧ x≤cap i then some (get i x) else backup p x

theorem grid_cache_ok (index level cap : ℕ→ℕ) (get : ℕ→ℕ→ℕ) {backup : ℕ→ℕ→Option ℕ}
    (valid : CacheSound backup) (sound : ∀ i x,x≤cap i → get i x=phi x (level i).factorial) :
    CacheSound (gridCache index level cap get backup) := by
  intro p x v prime h
  simp only [gridCache] at h
  split at h
  · rename_i good
    have q:=sound (index p) x good.2
    rw [good.1] at q
    exact (Option.some.inj h).symm.trans q
  · exact valid _ _ _ prime h
end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.grid_correct
