import Leaves
import RoughTable
namespace FiroozCount

/-- Summaries retain the number of sieve survivors, the signed weights
of queries in the range, and their sum against the local prefix count. -/
structure RangeSum where
  survivors : ℕ
  weights : ℤ
  weighted : ℤ
deriving DecidableEq

def RangeSum.join (a b : RangeSum) : RangeSum :=
  ⟨a.survivors+b.survivors,a.weights+b.weights,
   a.weighted+b.weighted+(a.survivors:ℤ)*b.weights⟩

theorem RangeSum.join_assoc (a b c : RangeSum) :
    (a.join b).join c=a.join (b.join c) := by
  cases a; cases b; cases c
  simp only [RangeSum.join,Nat.add_assoc,Int.add_assoc,Nat.cast_add,RangeSum.mk.injEq,true_and]
  ring

def RangeSum.value (base : ℕ) (s : RangeSum) := s.weighted+(base:ℤ)*s.weights

theorem RangeSum.value_join (base : ℕ) (a b : RangeSum) :
    (a.join b).value base = a.value base + b.value (base+a.survivors) := by
  simp only [RangeSum.value,RangeSum.join,Nat.cast_add]
  ring

theorem weigh_congr {f g : ℕ→ℤ} {ts : Terms} (eq : ∀ t∈ts,f t.1=g t.1) :
    weigh f ts=weigh g ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    obtain ⟨m,s⟩:=t
    rw [weigh,weigh,eq _ List.mem_cons_self,ih (fun t h => eq t (List.mem_cons_of_mem _ h))]

theorem weigh_add (f g : ℕ→ℤ) (ts : Terms) :
    weigh (fun n => f n+g n) ts=weigh f ts+weigh g ts := by
  induction ts with
  | nil => simp [weigh]
  | cons t ts ih => obtain ⟨m,s⟩:=t; simp only [weigh,ih];ring

theorem weigh_constant (c : ℤ) (ts : Terms) :
    weigh (fun _ => c) ts=c*weigh (fun _ => 1) ts := by
  induction ts with
  | nil => simp [weigh]
  | cons t ts ih => obtain ⟨m,s⟩:=t; simp only [weigh,ih];ring

/-- A packet of special-leaf arguments lying in one bit segment. Each
pair contains the local endpoint and its signed inclusion–exclusion weight. -/
def packetRange (bits table width : ℕ) (ts : Terms) : RangeSum :=
  ⟨flatQuery bits table width,weigh (fun _=>1) ts,weigh (fun t=>(flatQuery bits table t:ℤ)) ts⟩

theorem packetRange_spec {y bytes j bits table : ℕ} (seven : 7≤y) (width : 8*bytes≤524288)
    (mask : bits=RoughRank.roughBits (8*bytes) (j*(8*bytes)) (rowsOf (8*bytes) y))
    (pref : table=bytePrefixes bits 0 bytes) (ts : Terms) (fits : ∀ t∈ts,t.1≤8*bytes) :
    let w := 8*bytes
    let base := j*w
    let s := packetRange bits table w ts
    phi (base+w) y.factorial=phi base y.factorial+s.survivors ∧
    weigh (fun n=>(phi (base+n) y.factorial:ℤ)) ts=s.value (phi base y.factorial) := by
  let w := 8*bytes
  let gen i := RoughRank.roughBits w (i*w) (rowsOf w y)
  have src : RoughRank.source (fun t => (t+1).Coprime y.factorial) gen w ((j+1)*w) := by
    intro i r hr _
    exact RoughRank.rough_bits_spec seven hr
  have count (n : ℕ) (hn : n≤w) :
      phi (j*w+n) y.factorial=phi (j*w) y.factorial+flatQuery bits table n := by
    have endp : (j+1)*w=j*w+w := Nat.succ_mul _ _
    have h := RoughRank.leaf_rank src width j n hn (by omega)
    rw [RoughRank.phi_count,RoughRank.phi_count,flatQuery_spec pref (by omega) n hn]
    rw [rankPrefix_spec _ _ (hn.trans width)] at h
    simpa only [mask,gen,w] using h
  dsimp only
  constructor
  · exact count _ le_rfl
  · change weigh _ ts=weigh _ ts+(phi (j*w) y.factorial:ℤ)*weigh _ ts
    rw [←weigh_constant,Int.add_comm,←weigh_add]
    apply weigh_congr
    intro t ht
    rw [count t.1 (fits t ht),Nat.cast_add]

end FiroozCount
#print axioms FiroozCount.packetRange_spec
