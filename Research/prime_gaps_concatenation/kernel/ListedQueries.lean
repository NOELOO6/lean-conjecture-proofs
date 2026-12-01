import PairSuffix
namespace FiroozCount

theorem mem_desc_iff (sel : ℕ→Bool) (lo len q : ℕ) :
    q∈desc sel lo len ↔ lo≤q ∧ q<lo+len ∧ sel q=true := by
  induction len with
  | zero => simp [desc];omega
  | succ k ih =>
    rw [desc]
    by_cases h : sel (lo+k)=true
    · simp only [h,if_true,List.mem_cons,ih]
      constructor
      · rintro (rfl|⟨a,b,c⟩) <;> exact ⟨by omega,by omega,by assumption⟩
      · rintro ⟨a,b,c⟩;by_cases eq : q=lo+k
        · exact Or.inl eq
        · exact Or.inr ⟨a,by omega,c⟩
    · simp only [h,Bool.false_eq_true,if_false,ih]
      constructor
      · rintro ⟨a,b,c⟩;exact ⟨a,by omega,c⟩
      · rintro ⟨a,b,c⟩
        have ne : q≠lo+k:=by rintro rfl;exact h c
        exact ⟨a,by omega,c⟩

def decodeOffsets (base code : ℕ) : ℕ→List ℕ
  | 0 => []
  | k+1 => (base+(code%4096))::decodeOffsets base (code/4096) k

def increasingPrimes (sel : ℕ→Bool) (hi : ℕ) : ℕ→List ℕ→Bool
  | _,[] => true
  | prev,p::rest => decide (prev<p ∧ p≤hi) && sel p && increasingPrimes sel hi p rest

theorem increasing_spec {sel : ℕ→Bool} {lo hi : ℕ} (qs : List ℕ)
    (check : increasingPrimes sel hi lo qs=true) :
    qs.Nodup ∧ ∀ p∈qs,lo<p ∧ p≤hi ∧ sel p=true := by
  induction qs generalizing lo with
  | nil => simp
  | cons p tail ih =>
    simp only [increasingPrimes,Bool.and_eq_true,decide_eq_true_eq] at check
    obtain ⟨⟨⟨lp,ph⟩,good⟩,rest⟩:=check
    obtain ⟨nd,range⟩:=ih rest
    refine ⟨List.nodup_cons.mpr ⟨fun mem=>(Nat.lt_irrefl _ (range p mem).1),nd⟩,?_⟩
    intro q hq;rcases List.mem_cons.mp hq with rfl|mem
    · exact ⟨lp,ph,good⟩
    · have h:=range q mem;exact ⟨lp.trans h.1,h.2⟩

theorem sumValues_as_list (f : ℕ→ℕ) (ps : List ℕ) : sumValues f ps=(ps.map f).sum := by
  induction ps with
  | nil => rfl
  | cons p ps ih => simp only [sumValues,List.map_cons,List.sum_cons,ih]

theorem certified_queries {pc : ℕ→ℕ} {sel : ℕ→Bool} {limit lo hi count : ℕ} (f : ℕ→ℕ)
    (oracle : ∀ t≤limit,pc t=t.primeCounting) (bits : ∀ t≤limit,sel t=decide t.Prime)
    (low : lo≤hi) (fit : hi≤limit) (qs : List ℕ)
    (checked : increasingPrimes sel hi lo qs=true)
    (size : pc hi-pc lo=qs.length) (total : sumValues f qs=count) :
    querySum sel f (lo+1) (hi-lo)=count := by
  obtain ⟨nd,range⟩:=increasing_spec qs checked
  have within : qs ⊆ desc sel (lo+1) (hi-lo) := by
    intro p hp
    obtain ⟨l,u,b⟩:=range p hp
    exact (mem_desc_iff _ _ _ _).mpr ⟨by omega,by omega,b⟩
  have exactLen:=length_range (sel:=sel) (lo+1) (hi-lo) (fun i h=>bits _ (by omega))
  rw [show lo+1+(hi-lo)=hi+1 by omega] at exactLen
  change _+lo.primeCounting=hi.primeCounting at exactLen
  rw [oracle hi fit,oracle lo (low.trans fit)] at size
  have perm:= (List.subperm_of_subset nd within).perm_of_length_le (by omega)
  rw [querySum,←total,sumValues_as_list,sumValues_as_list]
  exact (perm.map f).sum_eq.symm

end FiroozCount
#print axioms FiroozCount.certified_queries
