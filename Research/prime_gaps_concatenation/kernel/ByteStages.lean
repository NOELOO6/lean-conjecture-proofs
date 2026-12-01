import FastPop
namespace FiroozCount

private theorem byte_split (x cell rest : ℕ) (bound : cell<256) :
    x &&& (cell+256*rest)=(x%256 &&& cell)+256*((x>>>8) &&& rest) := by
  have eq:=Nat.mod_add_div (x &&& (cell+256*rest)) (2^8)
  have low : (cell+256*rest)%(2^8)=cell:=by omega
  have hi : (cell+256*rest)>>>8=rest := by rw [Nat.shiftRight_eq_div_pow];omega
  rw [Nat.and_mod_two_pow,low,←Nat.shiftRight_eq_div_pow,Nat.shiftRight_and_distrib,hi] at eq
  exact eq.symm

private theorem byte_shift (x d cell : ℕ) (d8 : d≤8) (bound : cell<2^(8-d)) :
    ((x>>>d)%256 &&& cell)=((x%256)>>>d &&& cell) := by
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases small : i<8-d
  · have a : i<8:=by omega
    have b : d+i<8:=by omega
    change ((((x>>>d)%2^8) &&& cell).testBit i)=(((x%2^8)>>>d) &&& cell).testBit i
    simp only [Nat.testBit_and,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,a,b,decide_true,Bool.true_and]
  · have off:=Nat.testBit_lt_two_pow (bound.trans_le (Nat.pow_le_pow_right (by decide : 0<2) (by omega : 8-d ≤ i)))
    simp only [Nat.testBit_and,off,Bool.and_false]

private theorem split_stage (x d c : ℕ) (d8 : d≤8) (fit : c<2^(8-d)) (cap : c<256) :
    bitStage d (c+256*c) x=bitStage d c (x%256)+256*bitStage d c (x>>>8) := by
  unfold bitStage
  rw [byte_split _ _ _ cap,byte_split _ _ _ cap,byte_shift x d c d8 fit]
  have commute : (x>>>d)>>>8=(x>>>8)>>>d:=by rw [←Nat.shiftRight_add,←Nat.shiftRight_add,Nat.add_comm]
  rw [commute];ring

private theorem parts {x a b : ℕ} (h : x=a+256*b) (bound : a<256) :
    x%256=a ∧ x>>>8=b := by rw [h,Nat.shiftRight_eq_div_pow];constructor <;> omega
private theorem enough (d c x : ℕ) (h : 2*c<256) : bitStage d c x<256 := by
  unfold bitStage;have a:=@Nat.and_le_right x c;have b:=@Nat.and_le_right (x>>>d) c;omega

def countByte (x : ℕ) := bitStage 4 15 (bitStage 2 51 (bitStage 1 85 x))
theorem countByte_ok : ∀ i : Fin 256,countByte i.val=byteWeight i.val := by decide +kernel

theorem two_bytes (a b : Fin 256) : shortStages (a.val+256*b.val)=byteWeight a.val+byteWeight b.val := by
  let x:=a.val+256*b.val
  have xp:=parts (rfl : x=a.val+256*b.val) a.isLt
  have u:=split_stage x 1 85 (by decide) (by decide) (by decide)
  rw [xp.1,xp.2] at u
  have v:=split_stage (bitStage 1 21845 x) 2 51 (by decide) (by decide) (by decide)
  -- Extract each byte after the first two parallel additions.
  have u0 : bitStage 1 21845 x%256=bitStage 1 85 a.val := (parts u (enough _ _ _ (by decide))).1
  have u1 : bitStage 1 21845 x>>>8=bitStage 1 85 b.val := (parts u (enough _ _ _ (by decide))).2
  rw [u0,u1] at v
  have vp:=parts v (enough _ _ _ (by decide))
  have t:=split_stage (bitStage 2 13107 (bitStage 1 21845 x)) 4 15 (by decide) (by decide) (by decide)
  have v0 : bitStage 2 13107 (bitStage 1 21845 x)%256=_ := vp.1
  have v1 : bitStage 2 13107 (bitStage 1 21845 x)>>>8=_ := vp.2
  rw [v0,v1] at t
  have tp:=parts t (enough _ _ _ (by decide))
  have t0 : bitStage 4 3855 (bitStage 2 13107 (bitStage 1 21845 x))%256=countByte a.val := tp.1
  have t1 : bitStage 4 3855 (bitStage 2 13107 (bitStage 1 21845 x))>>>8=countByte b.val := tp.2
  change bitStage 8 255 (bitStage 4 3855 (bitStage 2 13107 (bitStage 1 21845 x)))=_
  rw [bitStage,show (255:ℕ)=2^8-1 by decide,Nat.and_two_pow_sub_one_eq_mod,Nat.and_two_pow_sub_one_eq_mod,t0,t1]
  change countByte a.val+countByte b.val%256=_
  have cap : countByte b.val<256 := enough _ _ _ (by decide)
  rw [Nat.mod_eq_of_lt cap,countByte_ok a,countByte_ok b]

end FiroozCount
#print axioms FiroozCount.two_bytes
