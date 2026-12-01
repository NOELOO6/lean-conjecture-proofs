import SieveLedger5StepDone
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.SieveLedger5
theorem rough_of_lookups (pc atPrime : ℕ→ℕ) (gaps : GapSound gate)
    (ranks : ∀ q≤316,pc q=q.primeCounting) (index : ∀ q≤184,q.Prime → atPrime (q.primeCounting-1)=q)
    (term_ok : ∀ j<31,(terms j).val=phi (terms j).x (terms j).p.factorial)
    (jumps : ∀ j<57,revealedJump pc atPrime terms rows 31 j=true)
    (flat : pc 181=pc 184) : phi 99999 (184:ℕ).factorial=10163 := by
  have h:=revealed_sound term_ok gaps ranks index allStep jumps 56 (by decide)
  have coords : (rows 56).x=99999 ∧ (rows 56).p=181 ∧ (rows 56).val=10163 := by decide +kernel
  rw [coords.1,coords.2.1,coords.2.2] at h
  rw [ranks 181 (by decide),ranks 184 (by decide)] at flat
  exact (phi_flat (by decide : 181≤184) flat _).symm.trans h.symm
end FiroozCount.SieveLedger5
#print axioms FiroozCount.SieveLedger5.rough_of_lookups
