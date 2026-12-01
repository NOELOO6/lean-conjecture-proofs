import FastLevels
import SegmentCounter
namespace FiroozCount

def countSpan (ps : List ℕ) (w lo len : ℕ) :=
  let rows := ps.map (rowOf w)
  let b := len/w
  runs rows w lo b + segmentNumber rows (lo+b*w) (len%w)

theorem span_spec {w y lo len : ℕ} {ps : List ℕ} (plist : ps=listPrimes y)
    (wpos : 0<w) (bound : w≤524288) (seven : 7≤y) (above : y<lo) (cap : lo+len≤(y+1)^2) :
    Nat.count Nat.Prime (lo+len) = Nat.count Nat.Prime lo + countSpan ps w lo len := by
  let b := len/w
  let r := len%w
  have div : b*w+r=len := by dsimp [b,r];rw [Nat.mul_comm]; exact Nat.div_add_mod _ _
  have lt : r<w := Nat.mod_lt _ wpos
  have s := runs_spec (base:=lo) (b:=b) seven above (by omega) bound
  have t := segmentNumber_spec (base:=lo+b*w) (k:=r) (width:=w) seven (by omega) (by omega) lt.le (lt.le.trans bound)
  have last : lo+b*w+r=lo+len := by omega
  rw [last,s,Nat.add_assoc] at t
  simpa only [plist,countSpan,rowsOf,b,r] using t

theorem starting {y : ℕ} (seven : 7≤y) {ps : List ℕ} (plist : ps=listPrimes y) :
    Nat.count Nat.Prime (y+1) = ps.length := by
  rw [plist,listPrimes,List.length_append]
  exact (levels_length seven).symm

theorem extend_count {w y lo len v t : ℕ} {ps : List ℕ} (plist : ps=listPrimes y)
    (wpos : 0<w) (bound : w≤524288) (seven : 7≤y) (above : y<lo) (cap : lo+len≤(y+1)^2)
    (prev : Nat.count Nat.Prime lo=v) (numeric : countSpan ps w lo len=t) :
    Nat.count Nat.Prime (lo+len)=v+t := by
  rw [span_spec plist wpos bound seven above cap,prev,numeric]

end FiroozCount
