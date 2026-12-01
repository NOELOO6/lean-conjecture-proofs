import PackedPrefixes
namespace FiroozCount

def cellMask (cell n : ℕ) := cell*laneMask n
theorem cellMask_succ (cell n : ℕ) : cellMask cell (n+1)=cell+65536*cellMask cell n := by
  simp only [cellMask,laneMask_eq,stripes];ring

theorem mask_split (x cell rest : ℕ) (bound : cell<65536) :
    x &&& (cell+65536*rest)=(x%65536 &&& cell)+65536*((x>>>16) &&& rest) := by
  have eq:=Nat.mod_add_div (x &&& (cell+65536*rest)) (2^16)
  have low : (cell+65536*rest)%(2^16)=cell:=by omega
  have hi : (cell+65536*rest)>>>16=rest := by rw [Nat.shiftRight_eq_div_pow];omega
  rw [Nat.and_mod_two_pow,low,←Nat.shiftRight_eq_div_pow,Nat.shiftRight_and_distrib,hi] at eq
  exact eq.symm

theorem shifted_cell (x d cell : ℕ) (h : d≤16) (bound : cell<2^(16-d)) :
    ((x>>>d)%65536 &&& cell)=((x%65536)>>>d &&& cell) := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases small : i<16-d
  · have a : i<16:=by omega
    have b : d+i<16:=by omega
    change ((((x>>>d)%2^16) &&& cell).testBit i)=(((x%2^16)>>>d) &&& cell).testBit i
    simp only [Nat.testBit_and,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,a,b,decide_true,Bool.true_and]
  · have off:=Nat.testBit_lt_two_pow (bound.trans_le (Nat.pow_le_pow_right (by decide : 0<2) (by omega : 16-d ≤ i)))
    simp only [Nat.testBit_and,off,Bool.and_false]

def bitStage (d mask x : ℕ) := (x &&& mask)+((x>>>d) &&& mask)

theorem stage_split (x d c n : ℕ) (d16 : d≤16) (fit : c<2^(16-d)) (cap : c<65536) :
    bitStage d (cellMask c (n+1)) x=bitStage d c (x%65536)+65536*bitStage d (cellMask c n) (x>>>16) := by
  unfold bitStage
  rw [cellMask_succ,mask_split _ _ _ cap,mask_split _ _ _ cap,shifted_cell x d c d16 fit]
  have commute : (x>>>d)>>>16=(x>>>16)>>>d:=by rw [←Nat.shiftRight_add,←Nat.shiftRight_add,Nat.add_comm]
  rw [commute];ring

theorem stage_bounded (d mask x : ℕ) (h : 2*mask<65536) : bitStage d mask x<65536 := by
  unfold bitStage;have a:=@Nat.and_le_right x mask;have b:=@Nat.and_le_right (x>>>d) mask;omega

def stages (n x : ℕ) := bitStage 8 (cellMask 255 n) (bitStage 4 (cellMask 3855 n)
  (bitStage 2 (cellMask 13107 n) (bitStage 1 (cellMask 21845 n) x)))

def shortStages (x : ℕ) := bitStage 8 255 (bitStage 4 3855 (bitStage 2 13107 (bitStage 1 21845 x)))

theorem stage_parts (v a b : ℕ) (eq : v=a+65536*b) (bound : a<65536) :
    v%65536=a ∧ v>>>16=b := by rw [eq,Nat.shiftRight_eq_div_pow];constructor <;> omega

theorem stages_split (x n : ℕ) : stages (n+1) x=shortStages (x%65536)+65536*stages n (x>>>16) := by
  have a:=stage_split x 1 21845 n (by decide) (by decide) (by decide)
  have ap:=stage_parts _ _ _ a (stage_bounded _ _ _ (by decide))
  have b:=stage_split (bitStage 1 (cellMask 21845 (n+1)) x) 2 13107 n (by decide) (by decide) (by decide)
  rw [ap.1,ap.2] at b
  have bp:=stage_parts _ _ _ b (stage_bounded _ _ _ (by decide))
  have c:=stage_split (bitStage 2 (cellMask 13107 (n+1)) (bitStage 1 (cellMask 21845 (n+1)) x)) 4 3855 n (by decide) (by decide) (by decide)
  rw [bp.1,bp.2] at c
  have cp:=stage_parts _ _ _ c (stage_bounded _ _ _ (by decide))
  have d:=stage_split (bitStage 4 (cellMask 3855 (n+1)) (bitStage 2 (cellMask 13107 (n+1)) (bitStage 1 (cellMask 21845 (n+1)) x))) 8 255 n (by decide) (by decide) (by decide)
  rw [cp.1,cp.2] at d
  exact d

end FiroozCount
#print axioms FiroozCount.stages_split
