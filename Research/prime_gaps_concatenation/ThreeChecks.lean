import FourChecks
namespace Firoozbakht

def ThreeRemaining :=
  (decadeSize 13+decadeSize 15)%2=0 ∧ decadeSize 14%11=0 ∧
  (decadeSize 12+decadeSize 16)%11=9

private theorem fixed_difference (f t d : ℕ→ℕ) (step : ∀ i,d (i+1)=f (i+1)-f i)
    (b : f 10=t 10) (a : f 11=t 11)
    (even : (t 11-t 10)%2=0) : d 11%2=0 := by
  rw [step 10,a,b];exact even

theorem hundred_billion_parity (c10 : below 10=tabulated 10) (c11 : below 11=tabulated 11) :
    decadeSize 11%2=0 :=
  fixed_difference below tabulated decadeSize (fun i=>by simp only [decadeSize,Nat.add_sub_cancel])
    c10 c11 (by decide +kernel)

theorem close_second (c8 : below 8=tabulated 8) (c9 : below 9=tabulated 9)
    (c10 : below 10=tabulated 10) (c11 : below 11=tabulated 11) (three : ThreeRemaining) :
    ResidueChecks :=
  close_first (small_checks c8 c9 c10) ⟨hundred_billion_parity c10 c11,three⟩

end Firoozbakht
#print axioms Firoozbakht.close_second
