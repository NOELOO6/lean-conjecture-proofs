import HighPairs
namespace FiroozCount

theorem phi_monotone (w : ℕ) {a b : ℕ} (h : a≤b) : phi a w≤phi b w :=
  Finset.card_le_card (fun i hi => by
    obtain ⟨hl,hu,c⟩:=mem_rough.mp hi;exact mem_rough.mpr ⟨hl,hu.trans h,c⟩)

def easyPhi (pc : ℕ→ℕ) (k u : ℕ) := if u=0 then 0 else 1+(pc u-k)

theorem easyPhi_spec {pc : ℕ→ℕ} {a u limit : ℕ} (oracle : ∀ t≤limit,pc t=t.primeCounting)
    (bound : u≤limit) (square : u<(a+1)^2) :
    easyPhi pc a.primeCounting u=phi u a.factorial := by
  by_cases z : u=0
  · simp [z,easyPhi,phi_zero]
  rw [easyPhi,if_neg z,oracle _ bound]
  by_cases l : u≤a
  · have mono : u.primeCounting≤a.primeCounting := Nat.count_monotone _ (Nat.succ_le_succ l)
    rw [phi_small (by omega) l];omega
  · have h:=full_sieve (by omega : 1≤u) (by omega : a≤u) square
    have mono : a.primeCounting≤u.primeCounting := Nat.count_monotone _ (by omega : a+1≤u+1)
    omega

theorem list_range (sel : ℕ→Bool) (lo len : ℕ) {n : ℕ} (h : n∈desc sel lo len) :
    lo≤n ∧ n<lo+len := by
  induction len with
  | zero => simp [desc] at h
  | succ len ih =>
    rw [desc] at h;split at h
    · obtain first|tail:=List.mem_cons.mp h
      · omega
      · have := ih tail;omega
    · have := ih h;omega

theorem length_range {sel : ℕ→Bool} (lo len : ℕ)
    (valid : ∀ i<len, sel (lo+i)=decide (lo+i).Prime) :
    (desc sel lo len).length+Nat.count Nat.Prime lo=Nat.count Nat.Prime (lo+len) := by
  induction len with
  | zero => simp [desc]
  | succ len ih =>
    have step := ih (fun i hi => valid i (by omega))
    rw [desc,valid _ (by omega),show lo+(len+1)=lo+len+1 by omega,Nat.count_succ]
    by_cases h : (lo+len).Prime <;> simp only [h,decide_true,decide_false,if_true,
      if_false,Bool.false_eq_true,List.length_cons] <;> omega

theorem intSum_const {f : ℕ→ℤ} {qs : List ℕ} {v : ℤ} (h : ∀ q∈qs,f q=v) :
    intSum f qs = qs.length*v := by
  induction qs with
  | nil => simp [intSum]
  | cons p ps ih =>
    rw [intSum,h p List.mem_cons_self,ih (fun q hq=>h q (List.mem_cons_of_mem _ hq))]
    simp;ring

/-- All primes in this contiguous range contribute equally whenever the two
endpoint sieve values agree. This checks an entire group by its two ends. -/
theorem equal_band {sel : ℕ→Bool} {lo len a x v : ℕ} (pos : 0<lo)
    (left : phi (x/lo) a.factorial=v)
    (right : phi (x/(lo+len-1)) a.factorial=v) :
    intSum (fun q => (phi (x/q) a.factorial:ℤ)) (desc sel lo len) =
      (desc sel lo len).length*(v:ℤ) := by
  apply intSum_const
  intro q hq
  have limits:=list_range sel lo len hq
  have lower:=phi_monotone a.factorial
    (Nat.div_le_div_left (by omega : q≤lo+len-1) (by omega : 0<q) : x/(lo+len-1)≤x/q)
  have upper:=phi_monotone a.factorial (Nat.div_le_div_left limits.1 pos : x/q≤x/lo)
  exact congrArg (fun z : ℕ => (z:ℤ)) (by omega)

end FiroozCount
#print axioms FiroozCount.equal_band
