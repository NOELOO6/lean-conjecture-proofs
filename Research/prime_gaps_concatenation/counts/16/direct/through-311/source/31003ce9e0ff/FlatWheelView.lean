import WheelChain
import DagPackets
namespace FiroozCount.Wheel30

def pageBits (raw bytes : ℕ) := raw % (1 <<< (8*bytes))
def pageTable (raw bytes : ℕ) := raw >>> (8*bytes)
def pageRank (raw bytes k : ℕ) := flatQuery (pageBits raw bytes) (pageTable raw bytes) k

def matchesPage (t : TileData) (off bytes raw : ℕ) :=
  let bits := pageBits raw bytes
  let base := t.rank off
  decide (bits = (t.bits >>> off) % (1 <<< (8*bytes)) ∧
    pageTable raw bytes = bytePrefixes bits base bytes ∧ base+8*bytes < 2^32)

theorem tile_rank_ones {t : TileData} {base lanes stop : ℕ}
    (good : TileValid t base lanes stop) (bound : 16*lanes<65536) (n : ℕ) (hn : n≤16*lanes) :
    t.rank n = t.before+ones t.bits n := by
  obtain ⟨bits,pref,seed,compact⟩:=t
  cases compact
  · exact congrArg (seed+·) (packedQuery_spec good.2.1 bound hn)
  · exact congrArg (seed+·) (rank128_spec good.2.1 bound hn)

private theorem crop (z w i : ℕ) (fit : i≤w) : ones (z%(1<<<w)) i = ones z i := by
  simp only [Nat.shiftLeft_eq,Nat.one_mul,ones]
  apply Finset.sum_congr rfl
  intro j hj
  have lt := (Finset.mem_range.mp hj).trans_le fit
  simp [Nat.testBit_mod_two_pow,lt]

theorem matched_rank {t : TileData} {base lanes stop off bytes raw : ℕ}
    (good : TileValid t base lanes stop) (bound : 16*lanes<65536)
    (test : matchesPage t off bytes raw=true) (k : ℕ) (fit : k<8*bytes)
    (inside : off+k≤16*lanes) : pageRank raw bytes k=t.rank (off+k) := by
  obtain ⟨mask,pref,small⟩ := of_decide_eq_true test
  have localRank := local_prefix (pageBits raw bytes) (t.rank off) bytes (k/8) (k%8)
    (by omega) small (by omega)
  rw [Nat.div_add_mod] at localRank
  rw [pageRank,flatQuery,pref,localRank,mask,crop _ _ _ fit.le,
    tile_rank_ones good bound off (by omega),tile_rank_ones good bound _ inside,ones_add]
  omega

/-- Each packed page contains one wheel flag byte and a preceding prime count per period of 30. -/
def viewRank (pages : ℕ→ℕ) (width bytes per k : ℕ) :=
  let off := k%width
  pageRank (pages (k/width*per+off/(8*bytes))) bytes (off%(8*bytes))

theorem view_correct {get : ℕ → TileData} {pages : ℕ → ℕ} {lanes per bytes blocks : ℕ}
    (good : ∀ j<blocks,TileValid (get j) (j*(16*lanes)) lanes (get (j+1)).before)
    (pos : 0<lanes) (small : 16*lanes<65536) (nonzero : 0<bytes)
    {k : ℕ} (tile : k/(16*lanes)<blocks)
    (test : ∀ j p, j=k/(16*lanes) → p=(k%(16*lanes))/(8*bytes) →
      matchesPage (get j) (p*(8*bytes)) bytes (pages (j*per+p))=true) :
    viewRank pages (16*lanes) bytes per k = compressedRank get (16*lanes) k := by
  let j := k/(16*lanes)
  let off := k%(16*lanes)
  let p := off/(8*bytes)
  have size : 0<16*lanes := by omega
  have split : p*(8*bytes)+off%(8*bytes)=off := by
    dsimp [p];rw [Nat.mul_comm,Nat.div_add_mod]
  have lt : off<16*lanes := Nat.mod_lt _ size
  have h := matched_rank (good j tile) small (test j p rfl rfl) (off%(8*bytes))
    (Nat.mod_lt _ (by omega)) (by omega)
  simpa only [viewRank,compressedRank,split,j,off,p] using h
end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.view_correct
