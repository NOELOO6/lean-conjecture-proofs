import FiveChecks
namespace Firoozbakht

def FourRemaining :=
  decadeSize 11%2=0 ∧ (decadeSize 13+decadeSize 15)%2=0 ∧
  decadeSize 14%11=0 ∧ (decadeSize 12+decadeSize 16)%11=9

private theorem early_values (f t d : ℕ→ℕ) (step : ∀ i,d (i+1)=f (i+1)-f i)
    (eight : f 8=t 8) (nine : f 9=t 9) (ten : f 10=t 10)
    (n1 : (t 9-t 8)%2=1) (n2 : (t 10-t 9)%11=0) :
    d 9%2=1 ∧ d 10%11=0 := by
  rw [step 8,step 9,eight,nine,ten];exact ⟨n1,n2⟩

theorem small_checks (c8 : below 8=tabulated 8) (c9 : below 9=tabulated 9)
    (c10 : below 10=tabulated 10) : decadeSize 9%2=1 ∧ decadeSize 10%11=0 :=
  early_values below tabulated decadeSize (fun i=>by simp only [decadeSize,Nat.add_sub_cancel])
    c8 c9 c10 (by decide +kernel) (by decide +kernel)

theorem close_first (known : decadeSize 9%2=1 ∧ decadeSize 10%11=0)
    (four : FourRemaining) : ResidueChecks := by
  refine ⟨?_,known.2,four.2.1,four.2.2.1,four.2.2.2⟩
  have a:=known.1;have b:=four.1;omega

end Firoozbakht
#print axioms Firoozbakht.close_first
