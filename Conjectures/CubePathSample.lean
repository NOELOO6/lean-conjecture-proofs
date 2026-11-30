import Conjectures.CubePathSearch
namespace Conjectures.CubePath
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def sample0 : Configuration := ⟨⟨⟨1,1,0⟩,⟨0,-1,-1⟩,⟨0,0,1⟩⟩,⟨⟨0,0,-1⟩,⟨-1,-1,0⟩,⟨1,0,0⟩⟩,⟨⟨0,⟨0,0,1⟩⟩,⟨1,⟨0,1,0⟩⟩,⟨0,⟨-1,-1,0⟩⟩⟩⟩
set_option diagnostics false in
theorem sampleTest0 : Certified sample0 :=
  checkBox_sound 0 .x initial (by decide +kernel)
def sample1 : Configuration := ⟨⟨⟨1,0,-1⟩,⟨0,-1,-1⟩,⟨0,0,1⟩⟩,⟨⟨1,1,1⟩,⟨-1,-1,0⟩,⟨0,1,1⟩⟩,⟨⟨-1,⟨1,0,-2⟩⟩,⟨2,⟨-1,1,3⟩⟩,⟨-2,⟨1,-1,-2⟩⟩⟩⟩
set_option diagnostics false in
theorem sampleTest1 : Certified sample1 :=
  checkBox_sound 17 .x initial (by decide +kernel)
def sample2 : Configuration := ⟨⟨⟨1,0,-1⟩,⟨1,1,0⟩,⟨0,-1,0⟩⟩,⟨⟨1,0,-1⟩,⟨-1,-1,0⟩,⟨0,-1,0⟩⟩,⟨⟨1,⟨-1,-2,0⟩⟩,⟨0,⟨0,1,0⟩⟩,⟨1,⟨-2,-2,1⟩⟩⟩⟩
set_option diagnostics false in
theorem sampleTest2 : Certified sample2 :=
  checkBox_sound 29 .x initial (by decide +kernel)
def sample3 : Configuration := ⟨⟨⟨1,0,-1⟩,⟨0,-1,0⟩,⟨0,0,1⟩⟩,⟨⟨1,0,-1⟩,⟨0,1,0⟩,⟨1,0,0⟩⟩,⟨⟨0,⟨0,0,1⟩⟩,⟨1,⟨0,-1,0⟩⟩,⟨0,⟨-1,0,2⟩⟩⟩⟩
end Conjectures.CubePath
