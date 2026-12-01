import PrimeWeightBlocks
import Mathlib.Data.ZMod.Basic

namespace FiroozCount.PrimeWeights.Pilot
open Finset
open scoped BigOperators

def weight (t : ℕ) : ZMod 11 := (((0x10100000100010100010000010000010200000000110100000100010000000000000101110100010101010000000100000110010000010100010100011100000100100010010800050000070000000900000000000000000000000 : ℕ) >>> (4*t)) % 16 : ℕ)
def primeMask (t : ℕ) := (0x28208820a00a08800228a20208828828208a20a08a28ac : ℕ).testBit t

theorem mask_correct : ∀ i : Fin 182, primeMask i.val = decide i.val.Prime := by decide +kernel

theorem block0 : checkBlock weight primeMask 0 32 = ⟨5,0,4⟩ := by decide +kernel
theorem block32 : checkBlock weight primeMask 32 32 = ⟨9,7,0⟩ := by decide +kernel
theorem block64 : checkBlock weight primeMask 64 32 = ⟨8,6,3⟩ := by decide +kernel
theorem block96 : checkBlock weight primeMask 96 32 = ⟨10,7,6⟩ := by decide +kernel
theorem block128 : checkBlock weight primeMask 128 32 = ⟨8,6,6⟩ := by decide +kernel
theorem block160 : checkBlock weight primeMask 160 22 = ⟨6,5,6⟩ := by decide +kernel

theorem full : checkBlock weight primeMask 0 182 = ⟨2,9,10⟩ := by
  rw [checkBlock_append (a:=160) (b:=22), block160]
  rw [checkBlock_append (a:=128) (b:=32), block128]
  rw [checkBlock_append (a:=96) (b:=32), block96]
  rw [checkBlock_append (a:=64) (b:=32), block64]
  rw [checkBlock_append (a:=32) (b:=32), block32]
  rw [block0]
  decide +kernel

/-- The original weighted square and cubic losses contribute 8 modulo eleven. -/
theorem rank_residue : (9 : ZMod 11) + (∑ i ∈ range 182, weight i * (i.primeCounting : ZMod 11)) = 8 := by
  have h := (checkBlock_sound weight primeMask 0 182 (fun i hi => by simpa using mask_correct ⟨i,hi⟩)).2
  rw [full] at h
  simp only [Nat.zero_add] at h
  rw [← h]
  decide +kernel

end FiroozCount.PrimeWeights.Pilot
#print axioms FiroozCount.PrimeWeights.Pilot.rank_residue
