import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b32 : ℕ := eval% primeBits 8192 262144 sieveRows smallFlags
theorem mask32 : primeBits 8192 262144 sieveRows smallFlags = b32 := by decide +kernel
def t32 : ℕ := eval% bytePrefixes b32 0 1024
theorem tab32 : t32=bytePrefixes b32 0 1024 := by decide +kernel
def b33 : ℕ := eval% primeBits 8192 270336 sieveRows smallFlags
theorem mask33 : primeBits 8192 270336 sieveRows smallFlags = b33 := by decide +kernel
def t33 : ℕ := eval% bytePrefixes b33 0 1024
theorem tab33 : t33=bytePrefixes b33 0 1024 := by decide +kernel
def b34 : ℕ := eval% primeBits 8192 278528 sieveRows smallFlags
theorem mask34 : primeBits 8192 278528 sieveRows smallFlags = b34 := by decide +kernel
def t34 : ℕ := eval% bytePrefixes b34 0 1024
theorem tab34 : t34=bytePrefixes b34 0 1024 := by decide +kernel
def b35 : ℕ := eval% primeBits 8192 286720 sieveRows smallFlags
theorem mask35 : primeBits 8192 286720 sieveRows smallFlags = b35 := by decide +kernel
def t35 : ℕ := eval% bytePrefixes b35 0 1024
theorem tab35 : t35=bytePrefixes b35 0 1024 := by decide +kernel
def b36 : ℕ := eval% primeBits 8192 294912 sieveRows smallFlags
theorem mask36 : primeBits 8192 294912 sieveRows smallFlags = b36 := by decide +kernel
def t36 : ℕ := eval% bytePrefixes b36 0 1024
theorem tab36 : t36=bytePrefixes b36 0 1024 := by decide +kernel
def b37 : ℕ := eval% primeBits 8192 303104 sieveRows smallFlags
theorem mask37 : primeBits 8192 303104 sieveRows smallFlags = b37 := by decide +kernel
def t37 : ℕ := eval% bytePrefixes b37 0 1024
theorem tab37 : t37=bytePrefixes b37 0 1024 := by decide +kernel
def b38 : ℕ := eval% primeBits 8192 311296 sieveRows smallFlags
theorem mask38 : primeBits 8192 311296 sieveRows smallFlags = b38 := by decide +kernel
def t38 : ℕ := eval% bytePrefixes b38 0 1024
theorem tab38 : t38=bytePrefixes b38 0 1024 := by decide +kernel
def b39 : ℕ := eval% primeBits 8192 319488 sieveRows smallFlags
theorem mask39 : primeBits 8192 319488 sieveRows smallFlags = b39 := by decide +kernel
def t39 : ℕ := eval% bytePrefixes b39 0 1024
theorem tab39 : t39=bytePrefixes b39 0 1024 := by decide +kernel
def b40 : ℕ := eval% primeBits 8192 327680 sieveRows smallFlags
theorem mask40 : primeBits 8192 327680 sieveRows smallFlags = b40 := by decide +kernel
def t40 : ℕ := eval% bytePrefixes b40 0 1024
theorem tab40 : t40=bytePrefixes b40 0 1024 := by decide +kernel
def b41 : ℕ := eval% primeBits 8192 335872 sieveRows smallFlags
theorem mask41 : primeBits 8192 335872 sieveRows smallFlags = b41 := by decide +kernel
def t41 : ℕ := eval% bytePrefixes b41 0 1024
theorem tab41 : t41=bytePrefixes b41 0 1024 := by decide +kernel
def b42 : ℕ := eval% primeBits 8192 344064 sieveRows smallFlags
theorem mask42 : primeBits 8192 344064 sieveRows smallFlags = b42 := by decide +kernel
def t42 : ℕ := eval% bytePrefixes b42 0 1024
theorem tab42 : t42=bytePrefixes b42 0 1024 := by decide +kernel
def b43 : ℕ := eval% primeBits 8192 352256 sieveRows smallFlags
theorem mask43 : primeBits 8192 352256 sieveRows smallFlags = b43 := by decide +kernel
def t43 : ℕ := eval% bytePrefixes b43 0 1024
theorem tab43 : t43=bytePrefixes b43 0 1024 := by decide +kernel
def b44 : ℕ := eval% primeBits 8192 360448 sieveRows smallFlags
theorem mask44 : primeBits 8192 360448 sieveRows smallFlags = b44 := by decide +kernel
def t44 : ℕ := eval% bytePrefixes b44 0 1024
theorem tab44 : t44=bytePrefixes b44 0 1024 := by decide +kernel
def b45 : ℕ := eval% primeBits 8192 368640 sieveRows smallFlags
theorem mask45 : primeBits 8192 368640 sieveRows smallFlags = b45 := by decide +kernel
def t45 : ℕ := eval% bytePrefixes b45 0 1024
theorem tab45 : t45=bytePrefixes b45 0 1024 := by decide +kernel
def b46 : ℕ := eval% primeBits 8192 376832 sieveRows smallFlags
theorem mask46 : primeBits 8192 376832 sieveRows smallFlags = b46 := by decide +kernel
def t46 : ℕ := eval% bytePrefixes b46 0 1024
theorem tab46 : t46=bytePrefixes b46 0 1024 := by decide +kernel
def b47 : ℕ := eval% primeBits 8192 385024 sieveRows smallFlags
theorem mask47 : primeBits 8192 385024 sieveRows smallFlags = b47 := by decide +kernel
def t47 : ℕ := eval% bytePrefixes b47 0 1024
theorem tab47 : t47=bytePrefixes b47 0 1024 := by decide +kernel
end FiroozCount.Flat10
