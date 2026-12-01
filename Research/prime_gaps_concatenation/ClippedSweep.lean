import WheelSweep
namespace FiroozCount.Wheel30

def clippedPositions (width : ℕ) (ps : List ℕ) := flags (ps.filter (fun t=>t<width))

def clippedRow (width base : ℕ) : SweepRow→ℕ
  | .dense period mask => mask >>> (base%period)
  | .sparse period points => clippedPositions width (points.map (relative period base))

theorem clippedRow_ok {width i : ℕ} (fit : i<width) (base : ℕ) (r : SweepRow) :
    (clippedRow width base r).testBit i = (swept base r).testBit i := by
  cases r with
  | dense period mask => rfl
  | sparse period points =>
    apply Bool.eq_iff_iff.mpr
    simp only [clippedRow,swept,clippedPositions,flags_spec,List.mem_filter,decide_eq_true_eq,and_iff_left fit]

def clippedSweep (width base : ℕ) : List SweepRow→ℕ
  | [] => 0
  | r::rs => clippedRow width base r ||| clippedSweep width base rs

theorem clippedSweep_ok {width i : ℕ} (fit : i<width) (base : ℕ) (rs : List SweepRow) :
    (clippedSweep width base rs).testBit i = (sweep base rs).testBit i := by
  induction rs with
  | nil => rfl
  | cons r rs ih => simp only [clippedSweep,sweep,Nat.testBit_or,clippedRow_ok fit,ih]

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.clippedSweep_ok
