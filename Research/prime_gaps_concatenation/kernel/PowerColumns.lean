import PrimeParityPowers
namespace FiroozCount.PrimeParity
open Finset Nat
private theorem column_range (f : ℕ→ℕ) (n : ℕ) :
    (∑ i∈Ioc 1 (n+1),f i)=linearSum f 2 n := by
  induction n with
  | zero => simp [linearSum]
  | succ n ih =>
    rw [sum_Ioc_succ_top (show 1 ≤ n+1 by omega),ih,linearSum]
    congr 2; omega

private theorem column_values (f g : ℕ→ℕ) (n : ℕ) (eq : ∀ i < n,f (2+i)=g (2+i)) :
    linearSum f 2 n=linearSum g 2 n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [linearSum,linearSum,ih (fun i h=>eq i (by omega)),eq n (by omega)]

theorem higher_certificate {x n limit total : ℕ} (r pc : ℕ→ℕ)
    (oracle : ∀ y ≤ limit,pc y=y.primeCounting)
    (one : r 1=x) (last : x < 2^(n+2))
    (bounds : ∀ i : Fin (n+1),let k:=i.val+1; (r k)^k ≤ x ∧ x < (r k+1)^k)
    (fit : ∀ i : Fin n,r (2+i.val) ≤ limit)
    (value : linearSum (fun k=>pc (r k)) 2 n=total) :
    primePowers x=x.primeCounting+total := by
  rw [prime_and_higher (cap:=n+1) r (by omega) one last (by
    intro k pos high
    have e:=bounds ⟨k-1,by omega⟩
    simpa [Nat.sub_add_cancel (by omega : 1≤k)] using e),column_range,
    column_values _ (fun k=>pc (r k)) n (fun i h=>(oracle _ (fit ⟨i,h⟩)).symm),value]

end FiroozCount.PrimeParity
#print axioms FiroozCount.PrimeParity.higher_certificate
