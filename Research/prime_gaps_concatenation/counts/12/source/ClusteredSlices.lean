import LazyRow
namespace FiroozCount

def linearSum (f : ℕ→ℕ) (lo : ℕ) : ℕ→ℕ
  | 0 => 0
  | k+1 => linearSum f lo k+f (lo+k)

theorem linear_add (f : ℕ→ℕ) (lo a b : ℕ) :
    linearSum f lo (a+b)=linearSum f lo a+linearSum f (lo+a) b := by
  induction b with
  | zero => simp [linearSum]
  | succ k ih => rw [Nat.add_succ,linearSum,ih,linearSum];simp only [Nat.add_assoc]

theorem linear_constant {f : ℕ→ℕ} (lo n v : ℕ) (all : ∀ i<n,f (lo+i)=v) :
    linearSum f lo n=n*v := by
  induction n with
  | zero => simp [linearSum]
  | succ n ih => rw [linearSum,ih (fun i h=>all i (by omega)),all n (by omega),Nat.succ_mul]

def sumBlock (f : ℕ→ℕ) (lo len : ℕ) :=
  if len≤1 then len*f lo
  else let a:=f lo
       if a=f (lo+len-1) then len*a else linearSum f lo len

theorem sumBlock_ok {f : ℕ→ℕ} (lo len : ℕ)
    (anti : ∀ (i j : ℕ), lo ≤ i → i ≤ j → j < lo + len → f j ≤ f i) :
    sumBlock f lo len=linearSum f lo len := by
  unfold sumBlock
  split
  · rename_i h;rcases (show len=0 ∨ len=1 by omega) with rfl|rfl <;> simp [linearSum]
  · rename_i big;dsimp only;split
    · rename_i equal
      apply (linear_constant lo len (f lo) ?_).symm
      intro i hi
      have l:=anti lo (lo+i) (by omega) (by omega) (by omega)
      have r:=anti (lo+i) (lo+len-1) (by omega) (by omega) (by omega)
      omega
    · rfl

/-- Only the endpoints of a proposed constant run are used. A failed hint falls back to the full sum. -/
def clusteredSum (f jump : ℕ→ℕ) : ℕ→ℕ→ℕ→ℕ
  | 0,lo,len => linearSum f lo len
  | fuel+1,lo,len =>
    if len=0 then 0 else
      let k:=min len (max 1 (jump lo))
      sumBlock f lo k+clusteredSum f jump fuel (lo+k) (len-k)

theorem clusteredSum_ok {f jump : ℕ→ℕ} (fuel lo len : ℕ)
    (anti : ∀ (i j : ℕ), lo ≤ i → i ≤ j → j < lo + len → f j ≤ f i) :
    clusteredSum f jump fuel lo len=linearSum f lo len := by
  induction fuel generalizing lo len with
  | zero => rfl
  | succ n ih =>
    rw [clusteredSum]
    by_cases zero : len=0
    · subst len;simp [linearSum]
    · rw [if_neg zero]
      let k:=min len (max 1 (jump lo))
      have fit : k≤len:=min_le_left _ _
      change sumBlock f lo k+clusteredSum f jump n (lo+k) (len-k)=_
      rw [sumBlock_ok lo k (fun i j a b c=>anti i j a b (by omega)),
        ih (lo+k) (len-k) (fun i j a b c=>anti i j (by omega) b (by omega)),
        ←linear_add, Nat.add_sub_of_le fit]

theorem checked_nth {atPrime : ℕ→ℕ} {y : ℕ}
    (index : ∀ n≤y,n.Prime → atPrime (n.primeCounting-1)=n) {i : ℕ} (h : i<y.primeCounting) :
    atPrime i=Nat.nth Nat.Prime i := by
  let p:=Nat.nth Nat.Prime i
  have hp : p.Prime:=Nat.prime_nth_prime i
  have bound : p<y+1 := Nat.nth_lt_of_lt_count h
  have rank : p.primeCounting=i+1 := by
    change Nat.count Nat.Prime (p+1)=i+1
    rw [Nat.count_succ,if_pos hp];exact congrArg (·+1) (Nat.primeCounting'_nth_eq i)
  have get:=index p (by omega) hp
  rwa [rank,Nat.add_sub_cancel] at get

theorem antitone_queries {atPrime field : ℕ→ℕ} {x y p : ℕ}
    (index : ∀ n≤y,n.Prime → atPrime (n.primeCounting-1)=n)
    (exactField : ∀ u,field u=phi u (p-1).factorial) (pos : 0<p) {i j : ℕ}
    (le : i≤j) (high : j<y.primeCounting) :
    field (x/(p*atPrime j))≤field (x/(p*atPrime i)) := by
  rw [checked_nth index high,checked_nth index (le.trans_lt high),exactField,exactField]
  exact phi_monotone _ (Nat.div_le_div_left
    (Nat.mul_le_mul_left p ((Nat.nth_le_nth Nat.infinite_setOfPred_prime).mpr le))
    (Nat.mul_pos pos (Nat.prime_nth_prime i).pos))

theorem linear_slice (atPrime f : ℕ→ℕ) (lo len : ℕ) :
    sliceValues atPrime (fun q=>(f q:ℤ)) lo len=(linearSum (fun i=>f (atPrime i)) lo len:ℤ) := by
  induction len with
  | zero => rfl
  | succ k ih =>
    change (f (atPrime (lo+k)):ℤ)+sliceValues atPrime _ lo k=_
    rw [ih,linearSum,Nat.cast_add,add_comm]

theorem cluster_slice {atPrime field : ℕ→ℕ} {x y p : ℕ}
    (index : ∀ n≤y,n.Prime → atPrime (n.primeCounting-1)=n)
    (sound : ∀ u,field u=phi u (p-1).factorial) (pos : 0<p) (jump : ℕ→ℕ)
    (fuel lo len : ℕ) (fit : lo+len≤y.primeCounting) :
    sliceValues atPrime (fun q=>(field (x/(p*q)):ℤ)) lo len =
      (clusteredSum (fun i=>field (x/(p*atPrime i))) jump fuel lo len:ℤ) := by
  rw [linear_slice,clusteredSum_ok fuel lo len (fun i j _ l r=>antitone_queries index sound pos l (r.trans_le fit))]

end FiroozCount
#print axioms FiroozCount.cluster_slice
