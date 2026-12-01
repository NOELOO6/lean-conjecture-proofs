import FactorBits
namespace FiroozCount

def indexWalk (flag : ℕ→Bool) (atPrime : ℕ→ℕ) (finish : ℕ) : ℕ→ℕ→ℕ→Bool
  | _,0,rank => decide (rank=finish)
  | lo,k+1,rank =>
    if flag lo then decide (atPrime rank=lo) && indexWalk flag atPrime finish (lo+1) k (rank+1)
    else indexWalk flag atPrime finish (lo+1) k rank

structure IndexSegment (atPrime : ℕ→ℕ) (lo hi start finish : ℕ) : Prop where
  endRank : Nat.count Nat.Prime lo=start → Nat.count Nat.Prime hi=finish
  inverse : Nat.count Nat.Prime lo=start →
    ∀ q,lo≤q → q<hi → q.Prime → atPrime (q.primeCounting-1)=q

theorem walk_segment {flag : ℕ→Bool} {atPrime : ℕ→ℕ} (lo len start finish : ℕ)
    (bits : ∀ q,lo≤q → q<lo+len → flag q=decide q.Prime)
    (checked : indexWalk flag atPrime finish lo len start=true) : IndexSegment atPrime lo (lo+len) start finish := by
  induction len generalizing lo start with
  | zero =>
    have eq : start=finish:=by simpa [indexWalk] using checked
    exact ⟨fun h=>by simpa only [Nat.add_zero,←eq] using h,fun _ q l u=>by omega⟩
  | succ k ih =>
    have bit:=bits lo (by omega) (by omega)
    rw [indexWalk,bit] at checked
    have step:=Nat.count_succ Nat.Prime lo
    by_cases prime : lo.Prime
    · simp only [prime,decide_true,if_true,Bool.and_eq_true,decide_eq_true_eq] at checked
      rw [if_pos prime] at step
      have tail:=ih (lo+1) (start+1) (fun q l u=>bits q (by omega) (by omega)) checked.2
      have advance (h : Nat.count Nat.Prime lo=start) : Nat.count Nat.Prime (lo+1)=start+1:=step.trans (by rw [h])
      refine ⟨fun h=>by rw [show lo+(k+1)=lo+1+k by omega];exact tail.endRank (advance h),?_⟩
      intro h q low high hp
      by_cases eq : q=lo
      · subst q;change atPrime (Nat.count Nat.Prime (lo+1)-1)=lo
        rw [advance h,Nat.add_sub_cancel];exact checked.1
      · exact tail.inverse (advance h) q (by omega) (by omega) hp
    · simp only [prime,decide_false,Bool.false_eq_true,if_false] at checked
      rw [if_neg prime,Nat.add_zero] at step
      have tail:=ih (lo+1) start (fun q l u=>bits q (by omega) (by omega)) checked
      refine ⟨fun h=>by rw [show lo+(k+1)=lo+1+k by omega];exact tail.endRank (step.trans h),?_⟩
      intro h q low high hp
      have ne : q≠lo:=by rintro rfl;exact prime hp
      exact tail.inverse (step.trans h) q (by omega) (by omega) hp

theorem index_join {atPrime : ℕ→ℕ} {lo mid hi a b c : ℕ}
    (l : IndexSegment atPrime lo mid a b) (r : IndexSegment atPrime mid hi b c) :
    IndexSegment atPrime lo hi a c where
  endRank h := r.endRank (l.endRank h)
  inverse h q low high prime := by
    by_cases isLeft : q<mid
    · exact l.inverse h q low isLeft prime
    · exact r.inverse (l.endRank h) q (by omega) high prime

end FiroozCount
#print axioms FiroozCount.walk_segment
