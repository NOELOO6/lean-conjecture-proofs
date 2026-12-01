import ClippedSlice
namespace FiroozCount

def clippedSum (pc atPrime : ℕ→ℕ) (X a n lo len : ℕ) :=
  linearSum (fun i=>let h:=pc (X/atPrime i)-a; h+min h n) lo len

theorem clipped_join (pc atPrime : ℕ→ℕ) (X a n lo l r vl vr : ℕ)
    (left : clippedSum pc atPrime X a n lo l=vl) (right : clippedSum pc atPrime X a n (lo+l) r=vr) :
    clippedSum pc atPrime X a n lo (l+r)=vl+vr := by
  unfold clippedSum at *;rw [linear_add,left,right]

theorem numerical_clipped {pc atPrime : ℕ→ℕ} {x y p X s a n k v top first limit : ℕ}
    (rank : ∀ t≤limit,pc t=t.primeCounting) (yl : y≤limit)
    (index : ∀ t≤y,t.Prime → atPrime (t.primeCounting-1)=t)
    (prime : p.Prime) (py : p≤y) (square : y<p*p) (xp : x/p=X)
    (large : y≤X) (cover : X/p≤limit) (terminal : X/p<p*p) (root : s=min y X.sqrt)
    (start : p≤s) (base : pc (p-1)=a) (top_ok : pc y=top)
    (n_ok : top-a=n) (k_ok : pc s-a=k) (first_ok : pc (X/p)-a=first)
    (total : clippedSum pc atPrime X a n a k=v) :
    crossed x y p= -((n-1+v-k^2-first:ℕ):ℤ) := by
  subst s
  have endp := Nat.min_le_left y X.sqrt
  rw [rank _ (by omega)] at base
  rw [rank _ yl] at top_ok
  rw [rank _ (endp.trans yl)] at k_ok
  rw [rank _ cover] at first_ok
  have n_eq : y.primeCounting-a=n := top_ok ▸ n_ok
  have nth : Nat.nth Nat.Prime a=p := by
    rw [←base,Nat.primeCounting_sub_one];exact Nat.nth_count prime
  have pRank : p.primeCounting=a+1 := by
    rw [←base,Nat.primeCounting_sub_one]
    exact (Nat.count_succ Nat.Prime p).trans (by rw [if_pos prime];rfl)
  have hc:=clipped_slice prime py large terminal start index a n k base n_eq k_ok
  have firstHeight : primeHeight X a 0=first := by simpa only [primeHeight,Nat.add_zero,nth] using first_ok
  have mono : (min y X.sqrt).primeCounting≤y.primeCounting := Nat.count_monotone _ (Nat.succ_le_succ endp)
  have relevant : linearSum (fun i=>primeHeight X a i+min (primeHeight X a i) n) 0 k=clippedSum pc atPrime X a n a k := by
    unfold clippedSum
    rw [linear_fin,linear_fin]
    apply Finset.sum_congr rfl
    intro i hi
    have fit:=Finset.mem_range.mp hi
    have qi : a+i<y.primeCounting := by omega
    rw [checked_nth index qi]
    have pq : p≤Nat.nth Nat.Prime (a+i) := by
      rw [←nth];exact (Nat.nth_le_nth Nat.infinite_setOfPred_prime).mpr (by omega)
    rw [rank _ ((Nat.div_le_div_left pq prime.pos).trans cover)];simp only [primeHeight,Nat.zero_add]
  rw [relevant,total,firstHeight] at hc
  rw [slicePair (sel:=fun t=>decide t.Prime) (atPrime:=atPrime) x prime.pos py square
    (fun _ _=>rfl) (fun q _ bound hp=>index q (by omega) hp)]
  have len : y.primeCounting-p.primeCounting=n-1 := by omega
  rw [len,pRank]
  change -(sliceValues atPrime (fun q=>(phi (x/(p*q)) (p-1).factorial:ℤ)) (a+1) (n-1))=_
  have fun_eq : (fun q=>(phi (x/(p*q)) (p-1).factorial:ℤ)) =
      (fun q=>(phi (X/q) (p-1).factorial:ℤ)) := by
    funext q;rw [←Nat.div_div_eq_div_mul,xp]
  rw [fun_eq,hc]

end FiroozCount
#print axioms FiroozCount.numerical_clipped
