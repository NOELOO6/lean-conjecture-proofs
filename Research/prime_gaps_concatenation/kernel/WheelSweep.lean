import WheelChain
namespace FiroozCount.Wheel30

def locations (p : ℕ) := [1,7,11,13,17,19,23,29].map (fun k=>slot (p*k))

def relative (period base point : ℕ) :=
  let s:=base%period
  if s≤point then point-s else period-s+point

theorem relative_equal {g base v i : ℕ} (vg : v<g) (ig : i<g) :
    i=relative g base v ↔ (base+i)%g=v := by
  let s:=base%g
  have sg : s<g:=Nat.mod_lt _ (by omega)
  have changeBase : (base+i)%g=(s+i)%g := (Nat.mod_add_mod ..).symm
  rw [changeBase]
  change i=(if s≤v then v-s else g-s+v) ↔ (s+i)%g=v
  by_cases small : s+i<g
  · rw [Nat.mod_eq_of_lt small];split <;> omega
  · rw [Nat.mod_eq_sub_mod (by omega : g≤s+i),Nat.mod_eq_of_lt (by omega : s+i-g<g)]
    split <;> omega

inductive SweepRow where
  | dense (period mask : ℕ)
  | sparse (period : ℕ) (points : List ℕ)
deriving DecidableEq, Lean.ToExpr

def sweepRow (width p : ℕ) : SweepRow :=
  let g:=8*p
  if width≤g then .sparse g (locations p)
  else .dense g ((copies g (firstMask p) ((width/g+2).log2+1))%(2^(width+g)))

def swept (base : ℕ) : SweepRow→ℕ
  | .dense period mask => mask>>>(base%period)
  | .sparse period points => flags (points.map (relative period base))

theorem sweep_one {base width p i : ℕ} (hp : 0<p) (cop : p.Coprime 30) (hi : i<width) :
    (swept base (sweepRow width p)).testBit i ↔ p∣value (base+i) := by
  have pos : 0<8*p:=by omega
  have hm:=Nat.mod_lt base pos
  have loc (v : ℕ) : v∈locations p ↔ v<8*p ∧ p∣value v := by
    change v∈[1,7,11,13,17,19,23,29].map (fun k=>slot (p*k)) ↔ _
    rw [←flags_spec,←firstMask_spec hp cop];rfl
  unfold sweepRow
  by_cases sparse : width≤8*p
  · have location : (base+i)%(8*p)∈locations p ↔ p∣value ((base+i)%(8*p)) :=
      (loc _).trans (and_iff_right (Nat.mod_lt _ pos))
    rw [if_pos sparse,swept,flags_spec,List.mem_map,←divisor_period hp (base+i),←location]
    change (∃ v∈locations p,relative (8*p) base v=i) ↔ (base+i)%(8*p)∈locations p
    constructor
    · rintro ⟨v,hv,eq⟩
      rw [(relative_equal ((loc v).mp hv).1 (hi.trans_le sparse)).mp eq.symm];exact hv
    · intro h
      exact ⟨_,h,((relative_equal (Nat.mod_lt _ pos) (hi.trans_le sparse)).mpr rfl).symm⟩
  · rw [if_neg sparse,swept,Nat.testBit_shiftRight,Nat.testBit_mod_two_pow]
    have cap:=row_fits (width:=width) pos
    have fit : base%(8*p)+i<width+8*p:=by omega
    have far : base%(8*p)+i<8*p*2^((width/(8*p)+2).log2+1):=by omega
    simp only [fit,decide_true,Bool.true_and]
    rw [copies_spec pos (fun j h=>((firstMask_spec hp cop j).mp h).1),firstMask_spec hp cop,
      and_iff_right far,and_iff_right (Nat.mod_lt _ pos),Nat.mod_add_mod,divisor_period hp]

def sweep (base : ℕ) : List SweepRow→ℕ
  | [] => 0
  | r::rs => swept base r ||| sweep base rs

theorem sweep_spec {base width i : ℕ} (hi : i<width) (ps : List ℕ)
    (good : ∀ p∈ps,0<p ∧ p.Coprime 30) :
    (sweep base (ps.map (sweepRow width))).testBit i ↔ ∃ p∈ps,p∣value (base+i) := by
  induction ps with
  | nil => simp [sweep]
  | cons p ps ih =>
    have hp:=good p List.mem_cons_self
    simp only [List.map_cons,sweep,Nat.testBit_or,Bool.or_eq_true,sweep_one hp.1 hp.2 hi,
      ih (fun q h=>good q (List.mem_cons_of_mem _ h)),List.exists_mem_cons_iff]

def sweepBits (width base : ℕ) (rs : List SweepRow) (small : ℕ) :=
  let bad:=sweep base rs ||| (1>>>base)
  ((2^width-1) ^^^ (bad%2^width)) ||| ((small>>>base)%2^width)

theorem sweep_prime {y base width i : ℕ} (seven : 7≤y) (hi : i<width) (cap : value (base+i)<(y+1)^2) :
    (sweepBits width base ((wheelPrimes (listPrimes y)).map (sweepRow width)) (smallMask (listPrimes y))).testBit i ↔
      (value (base+i)).Prime := by
  let ps:=wheelPrimes (listPrimes y)
  have good (p : ℕ) (h : p∈ps) : 0<p ∧ p.Coprime 30 :=
    let v:=(mem_wheel seven).mp h
    ⟨v.1.pos,large_coprime v.1 v.2.2⟩
  have eq : (sweep base (ps.map (sweepRow width))).testBit i=(mark base (ps.map (wheelRow width))).testBit i :=
    Bool.eq_iff_iff.mpr ((sweep_spec hi ps good).trans (mark_wheel hi ps good).symm)
  rw [←wheel_bits_spec seven hi cap]
  change (sweepBits width base (ps.map (sweepRow width)) _).testBit i ↔ (wheelBits width base (ps.map (wheelRow width)) _).testBit i
  simp only [sweepBits,wheelBits,Nat.testBit_or,Nat.testBit_xor,Nat.testBit_mod_two_pow,eq]

end FiroozCount.Wheel30
#print axioms FiroozCount.Wheel30.sweep_prime
