import UpperChecks
namespace Firoozbakht

private theorem join_odd (d : ℕ → ℕ) (u : d (12+1) % 2 = 1) (v : d 15 % 2 = 1) :
    (d 13 + d 15) % 2 = 0 := by
  change d 13 % 2 = 1 at u
  rw [Nat.add_mod,u,v]

/-- After the ten-trillion boundary the obstruction needs three individual decade residues. -/
theorem after_ten_trillion (c12 : below 12 = tabulated 12)
    (c13 : below 13 = tabulated 13)
    (d14 : decadeSize 14 % 11 = 0) (d15 : decadeSize 15 % 2 = 1)
    (d16 : decadeSize 16 % 11 = 7) : UpperThree :=
  ⟨join_odd decadeSize (decade_residue (i:=12) c12 c13 (by decide +kernel)) d15, d14, d16⟩
end Firoozbakht
#print axioms Firoozbakht.after_ten_trillion
