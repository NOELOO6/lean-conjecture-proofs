import CubicSurvivors
import TraceAccess
import NumericLayers
namespace FiroozCount

/-- Supply a mathematical total field while evaluating only queries answered by the checked oracle. -/
noncomputable def exactField (lookup : ℕ→Option ℕ) (p t : ℕ) :=
  match lookup t with
  | some v => v
  | none => phi t p.factorial

theorem exact_field_ok {lookup : ℕ→Option ℕ} {p : ℕ}
    (good : ∀ t v,lookup t=some v → v=phi t p.factorial) (t : ℕ) :
    exactField lookup p t=phi t p.factorial := by
  unfold exactField
  split
  · rename_i v h;exact good _ _ h
  · rfl

theorem gap_field_ok {lookup : ℕ→Option ℕ} {p q : ℕ}
    (good : ∀ t v,lookup t=some v → v=phi t q.factorial)
    (low : q≤p-1) (flat : q.primeCounting=(p-1).primeCounting) (t : ℕ) :
    exactField lookup q t=phi t (p-1).factorial :=
  (exact_field_ok good t).trans (phi_flat low flat t)

/-- Certified prime rows can use a trace, a finite table, or a numerical two-factor formula. -/
theorem oracle_mu_row {x y p q : ℕ} {v : ℤ} (table : FactorLookup)
    (good : ∀ m≤y,table.least m=m.minFac ∧ table.sign m=factorSign m)
    {lookup : ℕ→Option ℕ} (sound : ∀ t v,lookup t=some v → v=phi t q.factorial)
    (low : q≤p-1) (flat : q.primeCounting=(p-1).primeCounting)
    (total : weightedBand table.least table.sign
      (fun m=>(exactField lookup q (x/(p*m)):ℤ)) p (y/p) (y-y/p)=v) : crossed x y p=v :=
  numerical_mu_row table good _ (gap_field_ok sound low flat) total

end FiroozCount
#print axioms FiroozCount.oracle_mu_row
