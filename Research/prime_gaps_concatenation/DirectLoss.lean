import PrimeLoss
namespace FiroozCount

/-- Each deletion is indexed by the least prime factor. This supplies the complete
partial-sieve count directly from a single fixed wheel and its prime-indexed losses. -/
theorem direct_sieve_losses {x a y : ℕ} (above : a≤y) {atPrime : ℕ→ℕ}
    (index : ∀ t≤y,t.Prime → atPrime (t.primeCounting-1)=t) :
    (phi x y.factorial:ℤ)=(phi x a.factorial:ℤ)-
      (linearSum (fun i=>primeLoss x y (atPrime i)) a.primeCounting
        (y.primeCounting-a.primeCounting):ℤ) := by
  let f (q : ℕ) := primeLoss x y q
  have eqv : intSum (fun q=>(phi (x/q) (q-1).factorial:ℤ)) (desc fastPrime (a+1) (y-a))=
      intSum (fun q=>(f q:ℤ)) (desc fastPrime (a+1) (y-a)) := by
    apply intSum_congr
    intro q h
    have r:=list_range fastPrime (a+1) (y-a) h
    simp [f,primeLoss,Nat.min_eq_right (by omega : q-1≤y)]
  have list:=primeSlice_desc (p:=a) (k:=y-a) (sel:=fastPrime) (atPrime:=atPrime)
    (fun i _=>Bool.eq_iff_iff.mpr (by simp [fastPrime_spec])) (fun t _ b h=>index t (by omega) h)
  rw [Nat.add_sub_of_le above] at list
  have total:=linear_slice atPrime f a.primeCounting (y.primeCounting-a.primeCounting)
  unfold sliceValues at total
  have loss:=first_factor_losses x a (y-a)
  rw [Nat.add_sub_of_le above,eqv,list,total] at loss
  exact loss

/-- A direct table gate also covers primes beyond the separately tabulated predecessor interval. -/
def tableGap (pc : ℕ→ℕ) (flag : ℕ→Bool) (bound p b : ℕ) :=
  decide (p≤bound ∧ b<p) && flag p && decide (pc b=pc (p-1))

theorem table_gap_ok {pc : ℕ→ℕ} {flag : ℕ→Bool} {bound : ℕ}
    (ranks : ∀ t≤bound,pc t=t.primeCounting) (bits : ∀ t≤bound,flag t=decide t.Prime) :
    GapSound (tableGap pc flag bound) := by
  intro p b h
  simp only [tableGap,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨⟨⟨hp,hb⟩,flagged⟩,eqv⟩:=h
  rw [bits _ hp] at flagged
  exact ⟨of_decide_eq_true flagged,hb,by rwa [ranks _ (by omega),ranks _ (by omega)] at eqv⟩

end FiroozCount
#print axioms FiroozCount.direct_sieve_losses
#print axioms FiroozCount.table_gap_ok
