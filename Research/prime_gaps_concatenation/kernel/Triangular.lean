import PrimeLists
namespace FiroozCount

def triangle : ℕ→ℕ
  | 0 => 0
  | n+1 => triangle n + n

theorem twice_triangle (n : ℕ) : 2*triangle n=n*(n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [triangle,Nat.mul_add,ih,Nat.add_sub_cancel]
    cases n <;> simp <;> ring

theorem sum_sub_add (f g : ℕ→ℕ) (ps : List ℕ) (ord : ∀ p∈ps,g p≤f p) :
    sumValues (fun p => f p-g p) ps + sumValues g ps = sumValues f ps := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    have head := ord p List.mem_cons_self
    have tail := ih (fun q h => ord q (List.mem_cons_of_mem _ h))
    simp only [sumValues] at *
    omega

theorem counted_triangle (n : ℕ) :
    sumValues (fun p => (p-1).primeCounting) (desc (fun p => decide p.Prime) 0 (n+1)) =
      triangle n.primeCounting := by
  induction n with
  | zero => decide +kernel
  | succ n ih =>
    have step : (n+1).primeCounting = n.primeCounting + if (n+1).Prime then 1 else 0 :=
      Nat.count_succ Nat.Prime (n+1)
    rw [desc,step,Nat.zero_add]
    by_cases h : (n+1).Prime
    · simp only [h,decide_true,if_true,sumValues,Nat.add_sub_cancel,ih,triangle];omega
    · simp only [h,decide_false,if_false,Bool.false_eq_true,Nat.add_zero,ih]

theorem outer_triangle {x y : ℕ} (hs : 7≤x.sqrt) (hy : y≤x.sqrt) :
    sumValues (fun p => (p-1).primeCounting) (outerList x y) + triangle y.primeCounting =
      triangle x.sqrt.primeCounting := by
  have split := counted_triangle x.sqrt
  rw [show x.sqrt+1=(y+1)+(x.sqrt-y) by omega,desc_append,Nat.zero_add,
    sumValues_append,counted_triangle] at split
  have qs : (outerList x y)=desc (fun p => decide p.Prime) (y+1) (x.sqrt-y) := by
    unfold outerList
    rw [←fastList_spec,←desc_prime hs,show x.sqrt+1=(y+1)+(x.sqrt-y) by omega,desc_append,
      List.filter_append,Nat.zero_add,desc_filter (y+1) (x.sqrt-y) y (by omega),
      desc_filter_empty 0 (y+1) y (by omega),List.append_nil]
  rw [qs];exact split

theorem semiprime_triangle {x y : ℕ} (sev : 7≤x.sqrt) (hy : y≤x.sqrt) :
    semiprimeSum Nat.primeCounting x y + triangle x.sqrt.primeCounting =
      sumValues (fun p => (x/p).primeCounting) (outerList x y) + triangle y.primeCounting := by
  have ord (p : ℕ) (h : p∈outerList x y) : (p-1).primeCounting≤(x/p).primeCounting := by
    have mem : p∈outer x y := by rw [←outerList_spec sev, List.mem_toFinset];exact h
    obtain ⟨hp,_,sq⟩ := mem_outer.mp mem
    have le : p≤x/p := (Nat.le_div_iff_mul_le hp.pos).mpr (by simpa only [pow_two] using sq)
    exact Nat.count_monotone Nat.Prime (show p-1+1≤x/p+1 by omega)
  have f := sum_sub_add (fun p => (x/p).primeCounting) (fun p => (p-1).primeCounting) (outerList x y) ord
  have g := outer_triangle (x:=x) sev hy
  unfold semiprimeSum
  omega

end FiroozCount
#print axioms FiroozCount.semiprime_triangle
