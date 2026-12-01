import EndpointResidues
namespace Firoozbakht

private theorem difference_value (f t d : ℕ→ℕ) (step : ∀ i,d (i+1)=f (i+1)-f i)
    {i v : ℕ} (a : f i=t i) (b : f (i+1)=t (i+1)) (h : t (i+1)-t i=v) :
    d (i+1)=v := by rw [step,a,b];exact h

/-- The measured twelfth decade leaves a single residue to check in the sixteenth. -/
theorem twelfth_decade (c11 : below 11=tabulated 11) (c12 : below 12=tabulated 12) :
    decadeSize 12=33489857205 :=
  difference_value below tabulated decadeSize (fun i=>by simp only [decadeSize,Nat.add_sub_cancel])
    (i:=11) c11 c12 (by decide +kernel)

def UpperThree := (decadeSize 13+decadeSize 15)%2=0 ∧ decadeSize 14%11=0 ∧ decadeSize 16%11=7

theorem after_trillion (c11 : below 11=tabulated 11) (c12 : below 12=tabulated 12)
    (rest : UpperThree) : ThreeRemaining := by
  obtain ⟨parity,middle,last⟩:=rest
  refine ⟨parity,middle,?_⟩
  rw [twelfth_decade c11 c12];omega
end Firoozbakht
#print axioms Firoozbakht.after_trillion
