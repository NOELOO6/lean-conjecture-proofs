import DecadeTable
namespace Firoozbakht

/-- Only residues influence the transformations of separator coefficients. -/
def ResidueInputs :=
  (∀ e : ℕ, 2≤e → e≤16 → below e % 22 = tabulated e % 22) ∧
  below 16 % 3 = tabulated 16 % 3

theorem gapRun_mod {n m : ℕ} (same : n%22=m%22) (w e : ℕ) (s : R) :
    gapRun w e s n=gapRun w e s m := by
  have cast : (n : R)=(m : R) := (ZMod.natCast_eq_natCast_iff' n m 11).mpr (by omega)
  have parity : Even n ↔ Even m := by rw [Nat.even_iff,Nat.even_iff];omega
  simp only [gapRun,cast,parity]

theorem below_mod_all (h : ResidueInputs) (e : ℕ) (hi : e≤16) :
    below e%22 = tabulated e%22 := by
  match e with
  | 0 => decide +kernel
  | 1 => rw [below_one];rfl
  | e+2 => exact h.1 _ (by omega) hi

theorem tab_mono {e : ℕ} (hi : e+1≤16) : tabulated e≤tabulated (e+1) := by
  have limit : e≤15 := by omega
  interval_cases e <;> decide

theorem tab_pos {e : ℕ} (lo : 1≤e) (hi : e≤16) : 1≤tabulated e := by
  interval_cases e <;> decide

theorem residue_slopes (inputs : ResidueInputs) (w : ℕ) {e : ℕ} (lo : 1≤e) (hi : e≤16) :
    (initial (below e) w).gap=tabSlope w e := by
  induction e with
  | zero => omega
  | succ e ih =>
    cases e with
    | zero =>
      rw [below_one]
      have h := initial_add 1 3 w (by decide)
      rw [show 1+3=4 by decide] at h
      rw [h,scan_gap_run (e:=1) (block_width (e:=0) (by decide +kernel : below 0≤1)
        (by rw [show 0+1=1 by decide,below_one])),block_length]
      rfl
    | succ e =>
      have lower : 1≤e+1 := by omega
      have prior : e+1≤16 := by omega
      have a := below_mod_all inputs (e+1) prior
      have b := below_mod_all inputs (e+1+1) hi
      have ab : below (e+1)≤below (e+1+1) :=
        Nat.count_monotone _ (Nat.pow_le_pow_right (by decide) (by omega))
      have mono := tab_mono hi
      have rel : (below (e+1+1)-below (e+1))%22 =
        (tabulated (e+1+1)-tabulated (e+1))%22 := by omega
      rw [boundary_transition (e+1) w (below_pos lower),ih lower prior,
        gapRun_mod rel]
      conv_rhs => rw [tabSlope,max_eq_right (tab_pos lower prior)]

end Firoozbakht

#print axioms Firoozbakht.residue_slopes
