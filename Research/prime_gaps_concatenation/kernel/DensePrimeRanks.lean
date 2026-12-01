import IndexWalk
namespace FiroozCount

/-- Check the successive values of an inclusive prime-counting table on one interval. -/
def rankWalk (bit : ℕ→Bool) (rank : ℕ→ℕ) (finish : ℕ) : ℕ→ℕ→ℕ→Bool
  | _,0,start => decide (start=finish)
  | lo,k+1,start =>
    let next:=start+(bit lo).toNat
    decide (rank lo=next) && rankWalk bit rank finish (lo+1) k next

structure DenseSegment (rank : ℕ→ℕ) (lo hi start finish : ℕ) : Prop where
  end_count : Nat.count Nat.Prime lo=start → Nat.count Nat.Prime hi=finish
  values : Nat.count Nat.Prime lo=start → ∀ t,lo≤t → t<hi → rank t=t.primeCounting

theorem dense_segment {bit : ℕ→Bool} {rank : ℕ→ℕ} (lo len start finish : ℕ)
    (bits : ∀ t,lo≤t → t<lo+len → bit t=decide t.Prime)
    (ok : rankWalk bit rank finish lo len start=true) : DenseSegment rank lo (lo+len) start finish := by
  induction len generalizing lo start with
  | zero =>
    have eq : start=finish:=by simpa [rankWalk] using ok
    exact ⟨fun h=>by simpa [←eq] using h,fun _ t a b=>by omega⟩
  | succ k ih =>
    simp only [rankWalk,Bool.and_eq_true,decide_eq_true_eq] at ok
    let next:=start+(bit lo).toNat
    have step (h : Nat.count Nat.Prime lo=start) : Nat.count Nat.Prime (lo+1)=next := by
      rw [Nat.count_succ,h];unfold next
      rw [bits lo (by omega) (by omega)]
      by_cases prime : lo.Prime <;> simp [prime]
    have tail:=ih (lo+1) next (fun t l r=>bits t (by omega) (by omega)) ok.2
    refine ⟨fun h=>by rw [show lo+(k+1)=lo+1+k by omega];exact tail.end_count (step h),?_⟩
    intro h t low high
    by_cases atStart : t=lo
    · subst t;exact ok.1.trans (step h).symm
    · exact tail.values (step h) _ (by omega) (by omega)

theorem dense_join {rank : ℕ→ℕ} {lo mid hi a b c : ℕ}
    (l : DenseSegment rank lo mid a b) (r : DenseSegment rank mid hi b c) :
    DenseSegment rank lo hi a c where
  end_count h := r.end_count (l.end_count h)
  values h t low high := by
    by_cases left : t<mid
    · exact l.values h t low left
    · exact r.values (l.end_count h) t (by omega) high

def preferDense (small other : ℕ→ℕ) (cut n : ℕ) := if n≤cut then small n else other n

theorem preferDense_ok {small other : ℕ→ℕ} {cut limit : ℕ}
    (fine : ∀ n≤cut,small n=n.primeCounting) (coarse : ∀ n≤limit,other n=n.primeCounting) :
    ∀ n≤limit,preferDense small other cut n=n.primeCounting := by
  intro n fit;unfold preferDense;split
  · exact fine n (by assumption)
  · exact coarse n fit

end FiroozCount
#print axioms FiroozCount.preferDense_ok
