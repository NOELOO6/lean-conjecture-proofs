import GridBlocksRows0
namespace FiroozCount.GridBlocks
open Wheel30
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def primeWord (j : ℕ) : ℕ := 0x2b00290025001f001d001700130011000d000b00070005
def level (i : ℕ) := readField (primeWord (i/16)) (16*(i%16)) 16
def row (i : ℕ) := (row0[i-0]?.getD (.dense 1 0))
def familyTest (i : ℕ) := decide (level i<level (i+1) ∧ fastPrime (level (i+1))=true ∧ 5<level (i+1) ∧ emptyGap (level i) (level (i+1))=true ∧ row i=sweepRow 256 (level (i+1)))
def counts (packed i : ℕ) := readField packed (32*i) 32
end FiroozCount.GridBlocks
