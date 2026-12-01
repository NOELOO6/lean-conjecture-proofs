import Bands
namespace FiroozCount

theorem intSum_append (f : ℕ→ℤ) (as bs : List ℕ) :
    intSum f (as++bs)=intSum f as+intSum f bs := by
  induction as with
  | nil => simp [intSum]
  | cons a as ih => simp only [List.cons_append,intSum,ih,Int.add_assoc]

/-- A leaf records the number of consecutive integer arguments in one band. -/
inductive Partition where
  | band (length : ℕ)
  | split (left right : Partition)

def Partition.width : Partition→ℕ
  | .band k => k
  | .split l r => l.width+r.width

def shortPair (pc : ℕ→ℕ) (x a lo len : ℕ) : Option ℕ :=
  if len=0 then some 0 else
    let l:=easyPhi pc (pc a) (x/lo)
    let r:=easyPhi pc (pc a) (x/(lo+len-1))
    if l=r then some ((pc (lo+len-1)-pc (lo-1))*l) else none

def groupedPairs (pc : ℕ→ℕ) (x a lo : ℕ) : Partition→Option ℕ
  | .band len => shortPair pc x a lo len
  | .split l r => do
    let left ← groupedPairs pc x a lo l
    let right ← groupedPairs pc x a (lo+l.width) r
    return left+right

theorem shortPair_ok {sel : ℕ→Bool} {pc : ℕ→ℕ} {a x lo len limit val : ℕ}
    (oracle : ∀ t≤limit,pc t=t.primeCounting) (pos : 0<lo) (ale : a≤limit)
    (endp : lo+len-1≤limit) (upper : x/lo≤limit) (sq : x/lo<(a+1)^2)
    (bits : ∀ i<len,sel (lo+i)=decide (lo+i).Prime)
    (check : shortPair pc x a lo len=some val) :
    intSum (fun q => (phi (x/q) a.factorial:ℤ)) (desc sel lo len)=(val:ℤ) := by
  by_cases z : len=0
  · subst len;simp [shortPair] at check;subst val;rfl
  have far : x/(lo+len-1)≤x/lo := Nat.div_le_div_left (by omega) pos
  have left := easyPhi_spec (a:=a) oracle upper sq
  have right := easyPhi_spec (a:=a) oracle (far.trans upper) (far.trans_lt sq)
  simp only [shortPair,z,if_false,oracle _ ale,left,right] at check
  split at check
  · rename_i same
    have group := equal_band (sel:=sel) pos (rfl : phi (x/lo) a.factorial=_) same.symm
    rw [group]
    have count:=length_range lo len bits
    rw [oracle _ endp,oracle _ (by omega : lo-1≤limit),Nat.primeCounting_sub_one,
      Nat.primeCounting_sub_one] at check
    simp only [Option.some.injEq] at check
    have size : (desc sel lo len).length=Nat.count Nat.Prime (lo+len)-Nat.count Nat.Prime lo := by omega
    rw [←check,Nat.cast_mul,size]
    rfl
  · contradiction

theorem groupedPairs_ok {sel : ℕ→Bool} {pc : ℕ→ℕ} {a x limit : ℕ}
    (oracle : ∀ t≤limit,pc t=t.primeCounting) (ale : a≤limit)
    (parts : Partition) {lo val : ℕ} (pos : 0<lo) (endp : lo+parts.width-1≤limit)
    (upper : x/lo≤limit) (sq : x/lo<(a+1)^2)
    (bits : ∀ i<parts.width,sel (lo+i)=decide (lo+i).Prime)
    (check : groupedPairs pc x a lo parts=some val) :
    intSum (fun q => (phi (x/q) a.factorial:ℤ)) (desc sel lo parts.width)=(val:ℤ) := by
  induction parts generalizing lo val with
  | band len => exact shortPair_ok oracle pos ale endp upper sq bits check
  | split l r ihl ihr =>
    simp only [Partition.width] at endp bits ⊢
    rw [desc_append,intSum_append]
    cases hl : groupedPairs pc x a lo l with
    | none => simp [groupedPairs,hl] at check
    | some vl =>
      cases hr : groupedPairs pc x a (lo+l.width) r with
      | none => simp [groupedPairs,hl,hr] at check
      | some vr =>
        have add : vl+vr=val := by simpa [groupedPairs,hl,hr] using check
        have le : x/(lo+l.width)≤x/lo:=Nat.div_le_div_left (by omega) pos
        rw [ihl pos (by omega) upper sq (fun i hi=>bits i (by omega)) hl,
          ihr (by omega) (by omega) (le.trans upper) (le.trans_lt sq)
            (fun i hi=> by simpa only [Nat.add_assoc] using bits (l.width+i) (by omega)) hr]
        omega

end FiroozCount
#print axioms FiroozCount.groupedPairs_ok
