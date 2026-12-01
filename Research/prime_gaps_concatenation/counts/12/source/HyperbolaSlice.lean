import PrimeHyperbola
namespace FiroozCount
open Finset

private theorem lin_equal {f g : ℕ→ℕ} (a b n : ℕ)
    (same : ∀ i<n,f (a+i)=g (b+i)) : linearSum f a n=linearSum g b n := by
  rw [linear_fin,linear_fin]
  exact sum_congr rfl (fun i hi=>same i (mem_range.mp hi))

private theorem lin_one (h : ℕ→ℕ) (lo len : ℕ) :
    linearSum (fun i=>1+h i) lo len = len+linearSum h lo len := by
  simp [linear_fin,sum_add_distrib]

/-- Above the hyperbola's cutoff, the rank sum over all remaining partners can be
recovered from the partners on its shorter side. Every rank lookup is bounded by the cut. -/
theorem hyperbola_slice {X y p : ℕ} (hp : p.Prime) (included : p≤y) (largeX : y≤X)
    (cover : X/p≤y) (terminal : X/p<p*p) (below : p≤X.sqrt) (upper : X.sqrt≤y)
    {atPrime : ℕ→ℕ} (index : ∀ n≤y,n.Prime → atPrime (n.primeCounting-1)=n)
    (a n k : ℕ) (a_eq : (p-1).primeCounting=a) (n_eq : y.primeCounting-a=n)
    (k_eq : X.sqrt.primeCounting-a=k) :
    sliceValues atPrime (fun q=>(phi (X/q) (p-1).factorial:ℤ)) (a+1) (n-1)=
      ((n-1+2*linearSum (primeHeight X a) 0 k-k^2-primeHeight X a 0:ℕ):ℤ) := by
  have nth : Nat.nth Nat.Prime a=p := by
    rw [←a_eq,Nat.primeCounting_sub_one];exact Nat.nth_count hp
  have pRank : p.primeCounting=a+1 := by
    rw [←a_eq,Nat.primeCounting_sub_one]
    exact (Nat.count_succ Nat.Prime p).trans (by rw [if_pos hp];rfl)
  have small : a<X.sqrt.primeCounting := (nth_le_primeCount a _).mpr (nth ▸ below)
  have within : a<y.primeCounting := (nth_le_primeCount a _).mpr (nth ▸ included)
  have hx:=prime_hyperbola (x:=X) (a:=a) (y:=y) (nth ▸ cover) small.le upper
  rw [n_eq,k_eq] at hx
  have nz : 1≤n := by omega
  have first : linearSum (primeHeight X a) 0 n =
      primeHeight X a 0+linearSum (primeHeight X a) 1 (n-1) := by
    have split:=linear_add (primeHeight X a) 0 1 (n-1)
    rw [show 1+(n-1)=n by omega] at split
    simpa [linearSum] using split
  have each (i : ℕ) (hi : i<n-1) :
      phi (X/atPrime (a+1+i)) (p-1).factorial=1+primeHeight X a (1+i) := by
    have fit : a+1+i<y.primeCounting:=by omega
    let q:=Nat.nth Nat.Prime (a+1+i)
    have qp : p≤q := by rw [←nth];exact (Nat.nth_le_nth Nat.infinite_setOfPred_prime).mpr (by omega)
    have qy : q≤y := (nth_le_primeCount _ _).mp fit
    have pos : 0<q := (Nat.prime_nth_prime _).pos
    have uq : 0<X/q := Nat.div_pos (qy.trans largeX) pos
    have ub : X/q<p*p := (Nat.div_le_div_left qp hp.pos).trans_lt terminal
    have easy:=easyPhi_spec (pc:=Nat.primeCounting) (a:=p-1) (u:=X/q) (limit:=X/q)
      (fun _ _=>rfl) le_rfl (by simpa only [Nat.sub_add_cancel hp.pos,pow_two] using ub)
    rw [checked_nth index fit]
    change phi (X/q) (p-1).factorial=_
    rw [←easy,easyPhi,if_neg (by omega : X/q≠0),a_eq]
    unfold primeHeight;rw [←Nat.add_assoc]
  have sums:=lin_equal (f:=fun i=>phi (X/atPrime i) (p-1).factorial)
    (g:=fun i=>1+primeHeight X a i) (a+1) 1 (n-1) each
  rw [linear_slice,sums,lin_one];congr 1;omega

end FiroozCount
#print axioms FiroozCount.hyperbola_slice
