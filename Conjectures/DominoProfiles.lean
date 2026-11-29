module

public import Conjectures.DominoColumns
public import Mathlib.Data.Fintype.Card

/-! # Recovering a column from its boundary masks

Scan upwards from the bottom. A horizontal arrow or the hole is prescribed.
Every other cell completes a vertical domino from below or starts one upwards.
Consequently each pair of masks allows at most one column. -/
@[expose] public section
namespace Conjectures.Domino

def nextDir (west east hole : Bool) (prev : Dir) : Dir :=
  if west then .west else if east then .east else if hole then .idle
  else if prev==.up then .down else .up

def recover (h : Bool) (l r : Mask) : Col :=
  let d0 := nextDir (bit l 0) (bit r 0) false .idle
  let d1 := nextDir (bit l 1) (bit r 1) false d0
  let d2 := nextDir (bit l 2) (bit r 2) h d1
  let d3 := nextDir (bit l 3) (bit r 3) false d2
  let d4 := nextDir (bit l 4) (bit r 4) false d3
  (d0,d1,d2,d3,d4)

def ColumnFits (h : Bool) (l r : Mask) (c : Col) : Prop :=
  Vertical h c ∧ side c .west=l ∧ side c .east=r

instance (h : Bool) (l r : Mask) (c : Col) : Decidable (ColumnFits h l r c) := by
  unfold ColumnFits; infer_instance

def allowed (h : Bool) (l r : Mask) : Bool := decide (ColumnFits h l r (recover h l r))

theorem bit_side_value (c : Col) (d : Dir) (y : Row) : bit (side c d) y=(row c y==d) := by
  apply Bool.eq_iff_iff.mpr
  simp

theorem next_correct (d prev : Dir) (hole : Bool) (hh : d=.idle ↔ hole=true)
    (hp : d=.down ↔ prev=.up) : nextDir (d==.west) (d==.east) hole prev=d := by
  cases d <;> cases prev <;> cases hole <;> simp_all [nextDir]

theorem down_up {h : Bool} {c : Col} (hc : Vertical h c) (i j : Row)
    (hij : i.val+1=j.val) : row c j=.down ↔ row c i=.up := by
  constructor
  · intro hd
    obtain ⟨z,hz,hh⟩:=(hc j).2.2 hd
    have : z=i := Fin.ext (by omega)
    rwa [this] at hh
  · intro hd
    obtain ⟨z,hz,hh⟩:=(hc i).2.1 hd
    have : z=j := Fin.ext (by omega)
    rwa [this] at hh

/-- The same vertical matching test written as five hole tests, four interior
seam tests and two exterior boundary tests. -/
def verticalBits (h : Bool) (c : Col) : Bool :=
  let (a,b,d,e,f):=c
  a != .idle && b != .idle && (d==.idle)==h && e != .idle && f != .idle &&
    a != .down && f != .up && ((a==.up)==(b==.down)) && ((b==.up)==(d==.down)) &&
    ((d==.up)==(e==.down)) && ((e==.up)==(f==.down))

theorem vertical_bits_iff (h : Bool) (c : Col) : verticalBits h c=true ↔ Vertical h c := by
  let f := row c
  have equiv_bool (a b : Bool) : (a==b)=true ↔ (a=true ↔ b=true) := by cases a <;> cases b <;> decide
  have eqv : verticalBits h c=true ↔
      f 0≠.idle ∧ f 1≠.idle ∧ (f 2=.idle ↔ h=true) ∧ f 3≠.idle ∧ f 4≠.idle ∧
      f 0≠.down ∧ f 4≠.up ∧ (f 0=.up ↔ f 1=.down) ∧ (f 1=.up ↔ f 2=.down) ∧
      (f 2=.up ↔ f 3=.down) ∧ (f 3=.up ↔ f 4=.down) := by
    simp only [verticalBits,Bool.and_eq_true, bne_iff_ne,equiv_bool,beq_iff_eq]
    simp [f,row,and_assoc]
  rw [eqv]
  constructor
  · rintro ⟨a,b,d,e,g,s,t,u,v,w,z⟩ y
    change (f y=.idle ↔ h=true ∧ y.val=2) ∧
      (f y=.up → ∃ j : Row, y.val+1=j.val ∧ f j=.down) ∧
      (f y=.down → ∃ j : Row, j.val+1=y.val ∧ f j=.up)
    fin_cases y
    · exact ⟨by simp [a],fun hu => ⟨1,rfl,u.mp hu⟩,fun hd => (s hd).elim⟩
    · exact ⟨by simp [b],fun hu => ⟨2,rfl,v.mp hu⟩,fun hd => ⟨0,rfl,u.mpr hd⟩⟩
    · exact ⟨by simpa using d,fun hu => ⟨3,rfl,w.mp hu⟩,fun hd => ⟨1,rfl,v.mpr hd⟩⟩
    · exact ⟨by simp [e],fun hu => ⟨4,rfl,z.mp hu⟩,fun hd => ⟨2,rfl,w.mpr hd⟩⟩
    · exact ⟨by simp [g],fun hu => (t hu).elim,fun hd => ⟨3,rfl,z.mpr hd⟩⟩
  · intro hv
    refine ⟨?_,?_,?_,?_,?_,?_,?_,(down_up hv 0 1 rfl).symm,(down_up hv 1 2 rfl).symm,
      (down_up hv 2 3 rfl).symm,(down_up hv 3 4 rfl).symm⟩
    · simpa [f] using (hv 0).1
    · simpa [f] using (hv 1).1
    · simpa [f] using (hv 2).1
    · simpa [f] using (hv 3).1
    · simpa [f] using (hv 4).1
    · intro hd; obtain ⟨j,hj,_⟩:=(hv 0).2.2 hd; change j.val+1=0 at hj; omega
    · intro hu; obtain ⟨j,hj,_⟩:=(hv 4).2.1 hu; change 4+1=j.val at hj; omega

def legal (h : Bool) (l r : Mask) : Bool :=
  let c:=recover h l r
  verticalBits h c && (side c .west==l) && (side c .east==r)

theorem legal_iff (h : Bool) (l r : Mask) : allowed h l r=true ↔ legal h l r=true := by
  rw [allowed,decide_eq_true_eq]
  simp [legal,ColumnFits,vertical_bits_iff,and_assoc]

theorem recover_valid (h : Bool) (c : Col) (hc : Vertical h c) :
    recover h (side c .west) (side c .east)=c := by
  have step (y : Row) (hole : Bool) (prev : Dir)
      (hh : hole=true ↔ h=true ∧ y.val=2) (hd : row c y=.down ↔ prev=.up) :
      nextDir (bit (side c .west) y) (bit (side c .east) y) hole prev=row c y := by
    rw [bit_side_value,bit_side_value]
    exact next_correct _ _ _ ((hc y).1.trans hh.symm) hd
  have zero : row c 0≠.down := by
    intro he
    obtain ⟨z,hz,_⟩:=(hc 0).2.2 he
    change z.val+1=0 at hz
    omega
  dsimp only [recover]
  rw [step 0 false .idle (by simp) (by simp [zero]),
    step 1 false _ (by simp) (down_up hc 0 1 rfl),
    step 2 h _ (by simp) (down_up hc 1 2 rfl),
    step 3 false _ (by simp) (down_up hc 2 3 rfl),
    step 4 false _ (by simp) (down_up hc 3 4 rfl)]
  rfl

theorem fits_recover {h : Bool} {l r : Mask} {c : Col} (hc : ColumnFits h l r c) :
    recover h l r=c := by
  obtain ⟨hv,rfl,rfl⟩:=hc
  exact recover_valid _ _ hv

theorem column_card (h : Bool) (l r : Mask) :
    Fintype.card {c : Col // ColumnFits h l r c} = if allowed h l r then 1 else 0 := by
  classical
  by_cases hh : allowed h l r=true
  · rw [if_pos hh,Fintype.card_eq_one_iff]
    exact ⟨⟨_,of_decide_eq_true hh⟩,fun c => Subtype.ext (fits_recover c.2).symm⟩
  · rw [if_neg hh,Fintype.card_eq_zero_iff]
    exact ⟨fun c => hh (decide_eq_true (fits_recover c.2 ▸ c.2))⟩

end Conjectures.Domino
