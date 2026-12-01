import NumericLayers
namespace FiroozCount

theorem rank_tail {sel : ℕ→Bool} (z k y : ℕ) (endAt : z+k=y)
    (bits : ∀ q,z<q → q≤y → sel q=decide q.Prime) :
    intSum (fun p => -((y.primeCounting-p.primeCounting:ℕ):ℤ)) (desc sel (z+1) k)=
      -((triangle (y.primeCounting-z.primeCounting):ℕ):ℤ) := by
  induction k generalizing z with
  | zero => simp only [Nat.add_zero] at endAt;subst y;simp [desc,intSum,triangle]
  | succ k ih =>
    have step : (z+1).primeCounting=z.primeCounting+if (z+1).Prime then 1 else 0 := Nat.count_succ Nat.Prime _
    have head : sel (z+1)=decide (z+1).Prime := bits _ (by omega) (by omega)
    have tail := ih (z+1) (by omega) (fun q l u=>bits q (by omega) u)
    have le : (z+1).primeCounting≤y.primeCounting := Nat.count_monotone _ (show z+1+1≤y+1 by omega)
    rw [show k+1=1+k by omega,desc_append,intSum_append,tail]
    simp only [desc,Nat.add_zero,head]
    by_cases h : (z+1).Prime
    · simp only [h,decide_true,if_true,intSum,add_zero] at step ⊢
      have count : y.primeCounting-z.primeCounting=(y.primeCounting-(z+1).primeCounting)+1 := by omega
      rw [count,triangle,Nat.cast_add];ring
    · simp only [h,decide_false,if_false,Bool.false_eq_true,intSum,add_zero] at step ⊢
      rw [step]

theorem whole_trivial_tail {x y z : ℕ} (le : z≤y) (enough : y<(z+1)*(z+1))
    (above : x<(z+1)^3) (room : y*y≤x) :
    layerSum x y (z+1) (y-z)= -((triangle (y.primeCounting-z.primeCounting):ℕ):ℤ) := by
  unfold layerSum
  rw [←rank_tail (sel:=fastPrime) z (y-z) y (by omega) (fun q _ _ =>
    Bool.eq_iff_iff.mpr (by simp only [fastPrime_spec,decide_eq_true_eq]))]
  apply intSum_congr
  intro p h
  have v:=list_range fastPrime (z+1) (y-z) h
  have lo : z+1≤p:=by omega
  have hi : p≤y:=by omega
  exact trivial_row (by omega) hi (enough.trans_le (Nat.mul_le_mul lo lo))
    (above.trans_le (Nat.pow_le_pow_left lo 3)) room

theorem counted_trivial_tail {x y z n m limit : ℕ} {pc : ℕ→ℕ}
    (oracle : ∀ t≤limit,pc t=t.primeCounting) (le : z≤y) (fit : y≤limit)
    (enough : y<(z+1)*(z+1)) (above : x<(z+1)^3) (room : y*y≤x)
    (top : pc y=n) (bottom : pc z=m) :
    layerSum x y (z+1) (y-z)= -((triangleFast (n-m):ℕ):ℤ) := by
  rw [whole_trivial_tail le enough above room,←oracle y fit,←oracle z (le.trans fit),top,bottom,triangleFast_spec]

end FiroozCount
#print axioms FiroozCount.counted_trivial_tail
