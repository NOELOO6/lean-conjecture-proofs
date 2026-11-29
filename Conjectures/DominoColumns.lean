module

public import Conjectures.DominoBoard

/-! # Five-cell columns and boundary masks

A bit at a vertical cut records a horizontal domino crossing in that row.
The masks computed independently from the two adjacent columns must agree.
A vertical pair or prescribed hole is checked within its own column. -/
@[expose] public section
namespace Conjectures.Domino

abbrev Col := Dir × Dir × Dir × Dir × Dir
abbrev Mask := Fin 32

def row (c : Col) : Row → Dir := ![c.1,c.2.1,c.2.2.1,c.2.2.2.1,c.2.2.2.2]
def pack (f : Row → Dir) : Col := (f 0,f 1,f 2,f 3,f 4)
@[simp] theorem row_pack (f : Row → Dir) (y : Row) : row (pack f) y=f y := by
  fin_cases y <;> rfl
@[simp] theorem pack_row (c : Col) : pack (row c)=c := rfl

def bits (a b c d e : Bool) : Mask :=
  ⟨a.toNat+2*b.toNat+4*c.toNat+8*d.toNat+16*e.toNat,by
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide⟩

def bit (p : Mask) (y : Row) := p.val.testBit y.val

def side (c : Col) (d : Dir) : Mask :=
  bits (c.1==d) (c.2.1==d) (c.2.2.1==d) (c.2.2.2.1==d) (c.2.2.2.2==d)

theorem bit_bits : ∀ a b c d e : Bool, ∀ y : Row,
    bit (bits a b c d e) y=(![a,b,c,d,e] y) := by decide

@[simp] theorem bit_side (c : Col) (d : Dir) (y : Row) :
    bit (side c d) y=true ↔ row c y=d := by
  unfold side
  rw [bit_bits]
  fin_cases y <;> simp [row]

theorem mask_ext : ∀ l r : Mask, (∀ y, bit l y=true ↔ bit r y=true) → l=r := by
  set_option maxRecDepth 12000 in decide

@[simp] theorem bit_zero : ∀ y : Row, bit 0 y=false := by decide

def Vertical (hole : Bool) (c : Col) : Prop :=
  ∀ y : Row, (row c y=.idle ↔ hole=true ∧ y.val=2) ∧
    (row c y=.up → ∃ z : Row, y.val+1=z.val ∧ row c z=.down) ∧
    (row c y=.down → ∃ z : Row, z.val+1=y.val ∧ row c z=.up)

instance (h : Bool) (c : Col) : Decidable (Vertical h c) := by unfold Vertical; infer_instance

def Horizontal {w : ℕ} (v : Fin w → Col) : Prop :=
  ∀ (x : Fin w) (y : Row),
    (row (v x) y=.east → ∃ z : Fin w, x.val+1=z.val ∧ row (v z) y=.west) ∧
    (row (v x) y=.west → ∃ z : Fin w, z.val+1=x.val ∧ row (v z) y=.east)

theorem local_iff {w mid : ℕ} (v : Fin w → Col) :
    Local mid (fun p => row (v p.1) p.2) ↔
      (∀ x : Fin w, Vertical (decide (x.val=mid)) (v x)) ∧ Horizontal v := by
  constructor
  · intro h
    have hm (x : Fin w) (y : Row) := (h (x,y)).2
    constructor
    · intro x y
      refine ⟨by simpa [IsHole] using (h (x,y)).1,?_,?_⟩
      · intro hd
        obtain ⟨⟨z,t⟩,ha,hb⟩:=hm x y
        simp [hd,Moves,Dir.flip] at ha hb
        obtain ⟨rfl,he⟩:=ha
        exact ⟨_,he,hb⟩
      · intro hd
        obtain ⟨⟨z,t⟩,ha,hb⟩:=hm x y
        simp [hd,Moves,Dir.flip] at ha hb
        obtain ⟨rfl,he⟩:=ha
        exact ⟨_,he,hb⟩
    · intro x y
      constructor <;> intro hd <;> obtain ⟨⟨z,t⟩,ha,hb⟩:=hm x y <;>
        simp [hd,Moves,Dir.flip] at ha hb <;> obtain ⟨rfl,he⟩:=ha <;> exact ⟨_,he,hb⟩
  · rintro ⟨hv,hh⟩ ⟨x,y⟩
    dsimp only
    refine ⟨by simpa [IsHole] using (hv x y).1,?_⟩
    cases hd : row (v x) y with
    | idle => exact ⟨(x,y),rfl,hd⟩
    | west =>
      obtain ⟨z,hz,h⟩:=(hh x y).2 hd
      exact ⟨(z,y),⟨rfl,hz⟩,h⟩
    | east =>
      obtain ⟨z,hz,h⟩:=(hh x y).1 hd
      exact ⟨(z,y),⟨rfl,hz⟩,h⟩
    | down =>
      obtain ⟨z,hz,h⟩:=(hv x y).2.2 hd
      exact ⟨(x,z),⟨rfl,hz⟩,h⟩
    | up =>
      obtain ⟨z,hz,h⟩:=(hv x y).2.1 hd
      exact ⟨(x,z),⟨rfl,hz⟩,h⟩

def Joined {w : ℕ} (l r : Mask) (v : Fin w → Col) : Prop :=
  Fin.cons (α:=fun _ => Mask) l (fun i => side (v i) .east) = Fin.snoc (α:=fun _ => Mask) (fun i => side (v i) .west) r

theorem before_bit {w : ℕ} (v : Fin w → Col) (j : Fin (w+1)) (y : Row) :
    bit (Fin.cons (α:=fun _ => Mask) (0 : Mask) (fun i => side (v i) .east) j) y=true ↔
      ∃ x : Fin w, x.val+1=j.val ∧ row (v x) y=.east := by
  induction j using Fin.cases with
  | zero => simp
  | succ i =>
    simp only [Fin.cons_succ,bit_side,Fin.val_succ,Nat.add_right_cancel_iff,← Fin.ext_iff]
    simp

theorem after_bit {w : ℕ} (v : Fin w → Col) (j : Fin (w+1)) (y : Row) :
    bit (Fin.snoc (α:=fun _ => Mask) (fun i => side (v i) .west) (0 : Mask) j) y=true ↔
      ∃ x : Fin w, x.val=j.val ∧ row (v x) y=.west := by
  induction j using Fin.lastCases with
  | last =>
    simp only [Fin.snoc_last,bit_zero,Bool.false_eq_true,Fin.val_last,false_iff,not_exists,
      not_and]
    intro x hx
    omega
  | cast i =>
    simp only [Fin.snoc_castSucc,bit_side,Fin.val_castSucc,← Fin.ext_iff]
    simp

theorem joined_iff {w : ℕ} (v : Fin w → Col) : Joined 0 0 v ↔ Horizontal v := by
  have eqv (j : Fin (w+1)) (y : Row) (h : Joined 0 0 v) :=
    (before_bit v j y).symm.trans ((congrArg (fun k : Fin (w+1) → Mask => bit (k j) y) h) ▸ (after_bit v j y))
  constructor
  · intro h x y
    constructor
    · intro hd
      exact (eqv x.succ y h).mp ⟨x,rfl,hd⟩ |>.imp fun z hz => ⟨hz.1.symm,hz.2⟩
    · intro hd
      exact (eqv x.castSucc y h).mpr ⟨x,rfl,hd⟩
  · intro h
    funext j
    apply mask_ext
    intro y
    rw [before_bit,after_bit]
    constructor
    · rintro ⟨x,hx,hd⟩
      obtain ⟨z,hz,hh⟩:=(h x y).1 hd
      exact ⟨z,hz.symm.trans hx,hh⟩
    · rintro ⟨x,hx,hd⟩
      obtain ⟨z,hz,hh⟩:=(h x y).2 hd
      exact ⟨z,hz.trans hx,hh⟩

end Conjectures.Domino
