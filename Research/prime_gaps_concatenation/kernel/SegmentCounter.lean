import PrimeSegment
namespace FiroozCount

def segmentNumber (rows : List (ℕ×ℕ)) (base len : ℕ) :=
  len - rankPrefix (mark base rows) len

theorem segmentNumber_spec {base width y k : ℕ} (seven : 7≤y) (above : y<base)
    (cap : base+k≤(y+1)^2) (fit : k≤width) (bound : k≤524288) :
    Nat.count Nat.Prime (base+k) = Nat.count Nat.Prime base + segmentNumber (rowsOf width y) base k := by
  have eq := segment_card seven above cap fit bound
  have mono := Nat.count_monotone Nat.Prime (Nat.le_add_right base k)
  unfold segmentNumber
  omega

def runs (rows : List (ℕ×ℕ)) (width base : ℕ) : ℕ → ℕ
  | 0 => 0
  | b+1 => runs rows width base b + segmentNumber rows (base+b*width) width

theorem runs_spec {base width y b : ℕ} (seven : 7≤y) (above : y<base)
    (cap : base+b*width≤(y+1)^2) (bound : width≤524288) :
    Nat.count Nat.Prime (base+b*width) = Nat.count Nat.Prime base + runs (rowsOf width y) width base b := by
  induction b with
  | zero => simp [runs]
  | succ b ih =>
    rw [Nat.succ_mul,←Nat.add_assoc]
    rw [Nat.succ_mul,←Nat.add_assoc] at cap
    rw [segmentNumber_spec seven (by omega : y<base+b*width) cap le_rfl bound,
      ih (by omega),runs,Nat.add_assoc]

def segmented (width x : ℕ) : ℕ :=
  let y := x.sqrt
  if y<7 then x.primeCounting else
    let base := y+1
    let len := x-y
    let blocks := len/width
    let rows := rowsOf width y
    (levels y).length + 4 + runs rows width base blocks +
      segmentNumber rows (base+blocks*width) (len%width)

theorem segmented_spec {width : ℕ} (hw : 0<width) (limit : width≤524288) (x : ℕ) :
    segmented width x = x.primeCounting := by
  unfold segmented; dsimp only
  split
  · rfl
  · rename_i h
    let y := x.sqrt
    have sev : 7≤y := by omega
    let n := x-y
    let b := n/width
    let r := n%width
    have bl : b*width+r=n := by dsimp [b,r]; rw [Nat.mul_comm]; exact Nat.div_add_mod _ _
    have endp : y+1+b*width+r = x+1 := by have := Nat.sqrt_le_self x; dsimp [n,y] at *; omega
    have cap : x+1 ≤ (y+1)^2 := by simpa [y,pow_two] using Nat.lt_succ_sqrt x
    have fit : r<width := Nat.mod_lt _ hw
    have start := runs_spec (base:=y+1) (b:=b) sev (by omega) (by omega) limit
    have tail := segmentNumber_spec (base:=y+1+b*width) (k:=r) (width:=width) sev (by omega)
      (by omega) fit.le (fit.le.trans limit)
    have len := levels_length sev
    change (levels y).length+4 + runs (rowsOf width y) width (y+1) b +
      segmentNumber (rowsOf width y) (y+1+b*width) r = Nat.count Nat.Prime (x+1)
    change (levels y).length+4 = Nat.count Nat.Prime (y+1) at len
    rw [endp] at tail
    omega

end FiroozCount
#print axioms FiroozCount.segmented_spec
