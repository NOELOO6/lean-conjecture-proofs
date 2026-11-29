import SuffixBounds
import NonSquare
namespace Conjectures.LucasOdd
open OMA.S_oeis_a399306

theorem caveney {n : ℕ} (h : InA399306 n) : ¬IsSquare (M n) := by
  obtain ⟨d,hd,hp,hl,hu⟩:=suffix_test h
  exact nonsquare_test hd hp hl hu
end Conjectures.LucasOdd
