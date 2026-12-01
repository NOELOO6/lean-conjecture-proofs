import WheelBits
import CompactRanks
namespace FiroozCount.Wheel30

def sliceMask (large pos width : ℕ) := (large>>>pos)%(2^width)

theorem sliceMask_sound {large start offset whole width : ℕ}
    (source : ∀ i<whole,large.testBit i=true ↔ (value (start+i)).Prime) (fit : offset+width≤whole)
    (j : ℕ) (hj : j<width) :
    (sliceMask large offset width).testBit j=true ↔ (value (start+offset+j)).Prime := by
  simp only [sliceMask,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,hj,decide_true,Bool.true_and]
  simpa only [Nat.add_assoc] using source (offset+j) (by omega)

def SlotsPrime (i : ℕ) := (value i).Prime
instance (i : ℕ) : Decidable (SlotsPrime i) := inferInstanceAs (Decidable (value i).Prime)

structure TileData where
  bits : ℕ
  prefixes : ℕ
  before : ℕ
  compact : Bool := false

def TileData.makePrefixes (t : TileData) (n : ℕ) :=
  if t.compact then compactWords t.bits n else packedWords t.bits 0 n

def TileData.rank (t : TileData) (i : ℕ) := t.before+(if t.compact then rank128 t.bits t.prefixes i else packedQuery t.bits t.prefixes i)

def TileValid (t : TileData) (base lanes after : ℕ) : Prop :=
  (∀ i<16*lanes,t.bits.testBit i=true ↔ SlotsPrime (base+i)) ∧
  t.prefixes=t.makePrefixes lanes ∧ t.rank (16*lanes)=after

theorem consecutive_count {t : TileData} {base lanes after : ℕ} (ok : TileValid t base lanes after)
    (bound : 16*lanes<65536) (start : t.before=Nat.count SlotsPrime base) (k : ℕ) (hk : k≤16*lanes) :
    t.rank k=Nat.count SlotsPrime (base+k) := by
  have localRank : t.rank k=t.before+ones t.bits k := by
    obtain ⟨bits,prefixes,before,flag⟩:=t
    cases flag
    · exact congrArg (before+·) (packedQuery_spec ok.2.1 bound hk)
    · exact congrArg (before+·) (rank128_spec ok.2.1 bound hk)
  rw [localRank,start]
  clear localRank
  induction k with
  | zero => simp [ones]
  | succ k ih =>
    rw [show base+(k+1)=base+k+1 by omega,Nat.count_succ,ones,Finset.sum_range_succ]
    have prev := ih (by omega)
    simp only [ones] at prev
    have bit:=ok.1 k (by omega)
    by_cases h : SlotsPrime (base+k)
    · rw [if_pos h,bit.mpr h];simp only [Bool.toNat_true];omega
    · have off : t.bits.testBit k=false := Bool.eq_false_iff.mpr (fun z=>h (bit.mp z))
      rw [if_neg h,off];simp only [Bool.toNat_false];omega

def compressedRank (get : ℕ→TileData) (size n : ℕ) := (get (n/size)).rank (n%size)

theorem compressed_ok {get : ℕ→TileData} {lanes blocks : ℕ} (pos : 0<lanes) (bound : 16*lanes<65536)
    (zero : (get 0).before=0)
    (tiles : ∀ j<blocks,TileValid (get j) (j*(16*lanes)) lanes (get (j+1)).before)
    (n : ℕ) (fit : n<blocks*(16*lanes)) :
    compressedRank get (16*lanes) n=Nat.count SlotsPrime n := by
  let size:=16*lanes
  have p : 0<size:=by dsimp [size];omega
  have edge : ∀ j≤blocks,(get j).before=Nat.count SlotsPrime (j*size) := by
    intro j
    induction j with
    | zero => simp [zero]
    | succ j ih =>
      intro le
      have t:=tiles j (by omega)
      have v:=consecutive_count t bound (ih (by omega)) size le_rfl
      calc
        (get (j+1)).before = (get j).rank size := t.2.2.symm
        _ = Nat.count SlotsPrime (j*size+size) := v
        _ = Nat.count SlotsPrime ((j+1)*size) := by rw [Nat.add_one_mul j size]
  have hdiv : n/size<blocks := (Nat.div_lt_iff_lt_mul p).mpr fit
  have tailRank:=consecutive_count (tiles _ hdiv) bound (edge _ hdiv.le) (n%size) (Nat.mod_lt _ p).le
  have exactIndex : n/size*size+n%size=n:=by rw [Nat.mul_comm];exact Nat.div_add_mod _ _
  change _=Nat.count SlotsPrime (n/size*size+n%size) at tailRank
  rw [exactIndex] at tailRank
  exact tailRank

theorem slot_mono : Monotone slot := monotone_nat_of_le_succ (fun n=>by rw [slot_succ];omega)

def countTo (get : ℕ→TileData) (size n : ℕ) :=
  smallCount (n+1)+compressedRank get size (slot (n+1))

theorem countTo_spec {get : ℕ→TileData} {lanes blocks limit : ℕ} (pos : 0<lanes) (bound : 16*lanes<65536)
    (zero : (get 0).before=0)
    (tiles : ∀ j<blocks,TileValid (get j) (j*(16*lanes)) lanes (get (j+1)).before)
    (cap : slot (limit+1)<blocks*(16*lanes)) (n : ℕ) (le : n≤limit) :
    countTo get (16*lanes) n=n.primeCounting := by
  rw [countTo,compressed_ok pos bound zero tiles _ ((slot_mono (Nat.succ_le_succ le)).trans_lt cap)]
  exact (split_count (n+1)).symm

def bitAt (get : ℕ→TileData) (size n : ℕ) :=
  if (n%30).Coprime 30 then
    ((get ((slot n)/size)).bits).testBit ((slot n)%size)
  else decide (n=2 ∨ n=3 ∨ n=5)

theorem bitAt_spec {get : ℕ→TileData} {lanes blocks limit : ℕ} (pos : 0<lanes)
    (tiles : ∀ j<blocks,TileValid (get j) (j*(16*lanes)) lanes (get (j+1)).before)
    (cap : slot (limit+1)<blocks*(16*lanes)) (n : ℕ) (le : n≤limit) :
    bitAt get (16*lanes) n=decide n.Prime := by
  unfold bitAt
  by_cases cop : (n%30).Coprime 30
  · rw [if_pos cop]
    let size:=16*lanes
    have p : 0<size:=by dsimp [size];omega
    have hdiv : slot n/size<blocks := (Nat.div_lt_iff_lt_mul p).mpr ((slot_mono (show n≤limit+1 by omega)).trans_lt cap)
    have h:=(tiles _ hdiv).1 (slot n%size) (Nat.mod_lt _ p)
    have e : slot n/size*size+slot n%size=slot n := by rw [Nat.mul_comm];exact Nat.div_add_mod _ _
    change _ ↔ (value (slot n/size*size+slot n%size)).Prime at h
    rw [e,value_slot n ((coprime_mod n).mp cop)] at h
    exact Bool.eq_iff_iff.mpr (by simpa only [decide_eq_true_eq] using h)
  · rw [if_neg cop]
    apply Bool.eq_iff_iff.mpr;simp only [decide_eq_true_eq]
    constructor
    · rintro (rfl|rfl|rfl) <;> decide
    · intro prime;exact excluded_prime prime (fun h=>cop ((coprime_mod n).mpr h))

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.countTo_spec
#print axioms FiroozCount.Wheel30.bitAt_spec
