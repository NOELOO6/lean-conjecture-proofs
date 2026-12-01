import ThreeChecks
namespace Firoozbakht

private theorem next_difference (f t d : ℕ→ℕ) (step : ∀ i,d (i+1)=f (i+1)-f i)
    {i m r : ℕ} (a : f i=t i) (b : f (i+1)=t (i+1))
    (small : (t (i+1)-t i)%m=r) : d (i+1)%m=r := by
  rw [step,a,b];exact small

theorem decade_residue {i m r : ℕ} (a : below i=tabulated i)
    (b : below (i+1)=tabulated (i+1)) (h : (tabulated (i+1)-tabulated i)%m=r) :
    decadeSize (i+1)%m=r :=
  next_difference below tabulated decadeSize (fun i=>by simp only [decadeSize,Nat.add_sub_cancel]) a b h

private theorem combine (a b c d e : ℕ)
    (aR : a%11=2) (bR : b%2=1) (cR : c%11=0) (dR : d%2=1) (eR : e%11=7) :
    (b+d)%2=0 ∧ c%11=0 ∧ (a+e)%11=9 := by omega

private theorem final_blocks (f t d : ℕ→ℕ) (step : ∀ i,d (i+1)=f (i+1)-f i)
    (c11 : f 11=t 11) (c12 : f 12=t 12) (c13 : f 13=t 13)
    (c14 : f 14=t 14) (c15 : f 15=t 15) (c16 : f 16=t 16)
    (h12 : (t 12-t 11)%11=2) (h13 : (t 13-t 12)%2=1)
    (h14 : (t 14-t 13)%11=0) (h15 : (t 15-t 14)%2=1)
    (h16 : (t 16-t 15)%11=7) :
    (d 13+d 15)%2=0 ∧ d 14%11=0 ∧ (d 12+d 16)%11=9 := by
  apply combine (d 12) (d 13) (d 14) (d 15) (d 16)
  · rw [step 11,c12,c11];exact h12
  · rw [step 12,c13,c12];exact h13
  · rw [step 13,c14,c13];exact h14
  · rw [step 14,c15,c14];exact h15
  · rw [step 15,c16,c15];exact h16

theorem high_endpoints (c11 : below 11=tabulated 11) (c12 : below 12=tabulated 12)
    (c13 : below 13=tabulated 13) (c14 : below 14=tabulated 14)
    (c15 : below 15=tabulated 15) (c16 : below 16=tabulated 16) : ThreeRemaining :=
  final_blocks below tabulated decadeSize (fun i=>by simp only [decadeSize,Nat.add_sub_cancel])
    c11 c12 c13 c14 c15 c16 (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

theorem final_checks (c8 : below 8=tabulated 8) (c9 : below 9=tabulated 9)
    (c10 : below 10=tabulated 10) (c11 : below 11=tabulated 11)
    (c12 : below 12=tabulated 12) (c13 : below 13=tabulated 13)
    (c14 : below 14=tabulated 14) (c15 : below 15=tabulated 15)
    (c16 : below 16=tabulated 16) : ResidueChecks :=
  close_second c8 c9 c10 c11 (high_endpoints c11 c12 c13 c14 c15 c16)
end Firoozbakht
#print axioms Firoozbakht.final_checks
