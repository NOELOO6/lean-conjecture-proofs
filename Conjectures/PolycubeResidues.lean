module

public import Conjectures.PolycubeSeeds
public import Conjectures.PolycubeMinima

/-! # The 48 small seed certificates

Each certificate computes a short list of orbit representatives.
The geometric and counting interpretation of every checked field is
proved in PolycubeSeeds.
-/

@[expose] public section
namespace Conjectures.Polycube
set_option maxRecDepth 8000 in
private theorem residue0 : good 0 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue1 : good 1 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue2 : good 2 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue3 : good 3 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue4 : good 4 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue5 : good 5 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue6 : good 6 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue7 : good 7 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue8 : good 8 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue9 : good 9 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue10 : good 10 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue11 : good 11 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue12 : good 12 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue13 : good 13 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue14 : good 14 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue15 : good 15 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue16 : good 16 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue17 : good 17 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue18 : good 18 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue19 : good 19 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue20 : good 20 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue21 : good 21 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue22 : good 22 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue23 : good 23 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue24 : good 24 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue25 : good 25 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue26 : good 26 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue27 : good 27 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue28 : good 28 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue29 : good 29 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue30 : good 30 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue31 : good 31 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue32 : good 32 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue33 : good 33 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue34 : good 34 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue35 : good 35 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue36 : good 36 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue37 : good 37 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue38 : good 38 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue39 : good 39 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue40 : good 40 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue41 : good 41 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue42 : good 42 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue43 : good 43 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue44 : good 44 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue45 : good 45 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue46 : good 46 := by unfold good; decide +kernel
set_option maxRecDepth 8000 in
private theorem residue47 : good 47 := by unfold good; decide +kernel

theorem certified_residue (r : ℕ) (hr : r<48) : good r := by
  interval_cases r
  · exact residue0
  · exact residue1
  · exact residue2
  · exact residue3
  · exact residue4
  · exact residue5
  · exact residue6
  · exact residue7
  · exact residue8
  · exact residue9
  · exact residue10
  · exact residue11
  · exact residue12
  · exact residue13
  · exact residue14
  · exact residue15
  · exact residue16
  · exact residue17
  · exact residue18
  · exact residue19
  · exact residue20
  · exact residue21
  · exact residue22
  · exact residue23
  · exact residue24
  · exact residue25
  · exact residue26
  · exact residue27
  · exact residue28
  · exact residue29
  · exact residue30
  · exact residue31
  · exact residue32
  · exact residue33
  · exact residue34
  · exact residue35
  · exact residue36
  · exact residue37
  · exact residue38
  · exact residue39
  · exact residue40
  · exact residue41
  · exact residue42
  · exact residue43
  · exact residue44
  · exact residue45
  · exact residue46
  · exact residue47

theorem seed_classes (r : Fin 48) : ∃ m,m%48=r.val ∧ FreeSeed m := by
  obtain ⟨c,e,x,hx,full⟩:=seed_of_good r (certified_residue r r.isLt)
  exact ⟨(seed r).card,e,seed r,c,rfl,x,hx,full⟩

end Conjectures.Polycube
