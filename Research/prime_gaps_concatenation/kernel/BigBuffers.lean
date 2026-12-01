import Losses

namespace FiroozCount

def subBits (wide : ℕ→ℕ) (width stride j : ℕ) :=
  (wide (j/stride) >>> ((j%stride)*width)) % (2^width)

theorem sub_source {wide : ℕ→ℕ} {width stride cap : ℕ} (st : 0<stride)
    (source : bitSource wide (stride*width) cap) : bitSource (subBits wide width stride) width cap := by
  intro j i hi hc
  simp only [subBits,Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,hi,decide_true,Bool.true_and]
  have rem := Nat.mod_lt j st
  have fit : j%stride*width+i < stride*width := by
    have le := Nat.mul_le_mul_right width (Nat.succ_le_of_lt rem)
    rw [Nat.succ_mul] at le; omega
  have total : j/stride*(stride*width)+(j%stride*width+i)=j*width+i := by
    have h := Nat.div_add_mod j stride
    calc _ = (stride*(j/stride) + j%stride)*width+i := by ring
         _ = _ := by rw [h]
  simpa only [Bool.true_and, total] using source (j/stride) (j%stride*width+i) fit (total ▸ hc)

theorem buffer_bits {w y base j val : ℕ} {ps : List ℕ}
    (plist : ps=fastList y) (checked : primeBits w base (ps.map (rowOf w)) (flags ps) = val)
    (seven : 7≤y) (within : j<w) (safe : base+j<(y+1)^2) :
    val.testBit j ↔ (base+j).Prime := by
  rw [←checked,plist,fastList_spec]
  exact bits_spec seven within safe

theorem oracle_of_tree {gen : ℕ→ℕ} {w d limit : ℕ} {tree : RankTree}
    (sound : bitSource gen w (limit+1)) (bound : w≤524288)
    (fit : limit+1≤2^d*w) (h : tree=build gen w d 0) :
    ∀ t≤limit,lookup w d tree t=t.primeCounting := by
  intro t ht
  have eq := tree_prefix sound bound d 0 (t+1) (by omega) (by simp;omega)
  simpa only [Nat.zero_mul,Nat.zero_add,Nat.count_zero,lookup,h,Nat.primeCounting,Nat.primeCounting'] using eq.symm

theorem from_losses {pc : ℕ→ℕ} {limit x y val removed two : ℕ} {ps qs : List ℕ}
    (oracle : ∀ t≤limit, pc t=t.primeCounting)
    (seven : 7≤y) (within : y≤x) (cut : x<(y+1)^3) (sev : 7≤x.sqrt)
    (root : x.sqrt≤limit) (upper : x/(y+1)≤limit)
    (small : ps=fastLevels y) (large : qs=(fastList x.sqrt).filter (fun p => y<p))
    (pcheck : losses pc limit x ps (ps.length+4)=removed)
    (qcheck : sumValues (fun p => pc (x/p) - pc (p-1)) qs=two)
    (result : phi210 x-removed+(ps.length+4)-1-two=val) : x.primeCounting=val := by
  have eq := meisselWith_spec pc oracle seven within cut sev root upper
  rw [←eq];unfold meisselWith;dsimp only
  rw [small,fastLevels_spec] at pcheck result
  rw [evalFast_spec pc limit oracle seven]
  have phi := losses_spec pc limit oracle seven x
  have l : qs=outerList x y := by simpa only [fastList_spec,outerList] using large
  rw [semiprimeSum,←l,qcheck]
  omega

theorem sumValues_append (f : ℕ→ℕ) (ps qs : List ℕ) :
    sumValues f (ps++qs)=sumValues f ps + sumValues f qs := by
  induction ps with
  | nil => simp [sumValues]
  | cons p ps ih => rw [List.cons_append,sumValues,sumValues,ih,Nat.add_assoc]

theorem sumValues_split (f : ℕ→ℕ) (n : ℕ) (ps : List ℕ) :
    sumValues f ps = sumValues f (ps.take n) + sumValues f (ps.drop n) := by
  rw [←sumValues_append,List.take_append_drop]

end FiroozCount
#print axioms FiroozCount.from_losses
