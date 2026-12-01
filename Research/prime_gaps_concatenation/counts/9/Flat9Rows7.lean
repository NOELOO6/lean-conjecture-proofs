import Flat9Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat9
def b112 : ℕ := eval% primeBits 8192 917504 sieveRows smallFlags
theorem mask112 : primeBits 8192 917504 sieveRows smallFlags = b112 := by decide +kernel
def t112 : ℕ := eval% bytePrefixes b112 0 1024
theorem tab112 : t112=bytePrefixes b112 0 1024 := by decide +kernel
def b113 : ℕ := eval% primeBits 8192 925696 sieveRows smallFlags
theorem mask113 : primeBits 8192 925696 sieveRows smallFlags = b113 := by decide +kernel
def t113 : ℕ := eval% bytePrefixes b113 0 1024
theorem tab113 : t113=bytePrefixes b113 0 1024 := by decide +kernel
def b114 : ℕ := eval% primeBits 8192 933888 sieveRows smallFlags
theorem mask114 : primeBits 8192 933888 sieveRows smallFlags = b114 := by decide +kernel
def t114 : ℕ := eval% bytePrefixes b114 0 1024
theorem tab114 : t114=bytePrefixes b114 0 1024 := by decide +kernel
def b115 : ℕ := eval% primeBits 8192 942080 sieveRows smallFlags
theorem mask115 : primeBits 8192 942080 sieveRows smallFlags = b115 := by decide +kernel
def t115 : ℕ := eval% bytePrefixes b115 0 1024
theorem tab115 : t115=bytePrefixes b115 0 1024 := by decide +kernel
def b116 : ℕ := eval% primeBits 8192 950272 sieveRows smallFlags
theorem mask116 : primeBits 8192 950272 sieveRows smallFlags = b116 := by decide +kernel
def t116 : ℕ := eval% bytePrefixes b116 0 1024
theorem tab116 : t116=bytePrefixes b116 0 1024 := by decide +kernel
def b117 : ℕ := eval% primeBits 8192 958464 sieveRows smallFlags
theorem mask117 : primeBits 8192 958464 sieveRows smallFlags = b117 := by decide +kernel
def t117 : ℕ := eval% bytePrefixes b117 0 1024
theorem tab117 : t117=bytePrefixes b117 0 1024 := by decide +kernel
def b118 : ℕ := eval% primeBits 8192 966656 sieveRows smallFlags
theorem mask118 : primeBits 8192 966656 sieveRows smallFlags = b118 := by decide +kernel
def t118 : ℕ := eval% bytePrefixes b118 0 1024
theorem tab118 : t118=bytePrefixes b118 0 1024 := by decide +kernel
def b119 : ℕ := eval% primeBits 8192 974848 sieveRows smallFlags
theorem mask119 : primeBits 8192 974848 sieveRows smallFlags = b119 := by decide +kernel
def t119 : ℕ := eval% bytePrefixes b119 0 1024
theorem tab119 : t119=bytePrefixes b119 0 1024 := by decide +kernel
def b120 : ℕ := eval% primeBits 8192 983040 sieveRows smallFlags
theorem mask120 : primeBits 8192 983040 sieveRows smallFlags = b120 := by decide +kernel
def t120 : ℕ := eval% bytePrefixes b120 0 1024
theorem tab120 : t120=bytePrefixes b120 0 1024 := by decide +kernel
def b121 : ℕ := eval% primeBits 8192 991232 sieveRows smallFlags
theorem mask121 : primeBits 8192 991232 sieveRows smallFlags = b121 := by decide +kernel
def t121 : ℕ := eval% bytePrefixes b121 0 1024
theorem tab121 : t121=bytePrefixes b121 0 1024 := by decide +kernel
end FiroozCount.Flat9
