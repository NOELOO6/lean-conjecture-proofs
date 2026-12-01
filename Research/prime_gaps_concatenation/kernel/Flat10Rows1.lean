import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b16 : ℕ := eval% primeBits 8192 131072 sieveRows smallFlags
theorem mask16 : primeBits 8192 131072 sieveRows smallFlags = b16 := by decide +kernel
def t16 : ℕ := eval% bytePrefixes b16 0 1024
theorem tab16 : t16=bytePrefixes b16 0 1024 := by decide +kernel
def b17 : ℕ := eval% primeBits 8192 139264 sieveRows smallFlags
theorem mask17 : primeBits 8192 139264 sieveRows smallFlags = b17 := by decide +kernel
def t17 : ℕ := eval% bytePrefixes b17 0 1024
theorem tab17 : t17=bytePrefixes b17 0 1024 := by decide +kernel
def b18 : ℕ := eval% primeBits 8192 147456 sieveRows smallFlags
theorem mask18 : primeBits 8192 147456 sieveRows smallFlags = b18 := by decide +kernel
def t18 : ℕ := eval% bytePrefixes b18 0 1024
theorem tab18 : t18=bytePrefixes b18 0 1024 := by decide +kernel
def b19 : ℕ := eval% primeBits 8192 155648 sieveRows smallFlags
theorem mask19 : primeBits 8192 155648 sieveRows smallFlags = b19 := by decide +kernel
def t19 : ℕ := eval% bytePrefixes b19 0 1024
theorem tab19 : t19=bytePrefixes b19 0 1024 := by decide +kernel
def b20 : ℕ := eval% primeBits 8192 163840 sieveRows smallFlags
theorem mask20 : primeBits 8192 163840 sieveRows smallFlags = b20 := by decide +kernel
def t20 : ℕ := eval% bytePrefixes b20 0 1024
theorem tab20 : t20=bytePrefixes b20 0 1024 := by decide +kernel
def b21 : ℕ := eval% primeBits 8192 172032 sieveRows smallFlags
theorem mask21 : primeBits 8192 172032 sieveRows smallFlags = b21 := by decide +kernel
def t21 : ℕ := eval% bytePrefixes b21 0 1024
theorem tab21 : t21=bytePrefixes b21 0 1024 := by decide +kernel
def b22 : ℕ := eval% primeBits 8192 180224 sieveRows smallFlags
theorem mask22 : primeBits 8192 180224 sieveRows smallFlags = b22 := by decide +kernel
def t22 : ℕ := eval% bytePrefixes b22 0 1024
theorem tab22 : t22=bytePrefixes b22 0 1024 := by decide +kernel
def b23 : ℕ := eval% primeBits 8192 188416 sieveRows smallFlags
theorem mask23 : primeBits 8192 188416 sieveRows smallFlags = b23 := by decide +kernel
def t23 : ℕ := eval% bytePrefixes b23 0 1024
theorem tab23 : t23=bytePrefixes b23 0 1024 := by decide +kernel
def b24 : ℕ := eval% primeBits 8192 196608 sieveRows smallFlags
theorem mask24 : primeBits 8192 196608 sieveRows smallFlags = b24 := by decide +kernel
def t24 : ℕ := eval% bytePrefixes b24 0 1024
theorem tab24 : t24=bytePrefixes b24 0 1024 := by decide +kernel
def b25 : ℕ := eval% primeBits 8192 204800 sieveRows smallFlags
theorem mask25 : primeBits 8192 204800 sieveRows smallFlags = b25 := by decide +kernel
def t25 : ℕ := eval% bytePrefixes b25 0 1024
theorem tab25 : t25=bytePrefixes b25 0 1024 := by decide +kernel
def b26 : ℕ := eval% primeBits 8192 212992 sieveRows smallFlags
theorem mask26 : primeBits 8192 212992 sieveRows smallFlags = b26 := by decide +kernel
def t26 : ℕ := eval% bytePrefixes b26 0 1024
theorem tab26 : t26=bytePrefixes b26 0 1024 := by decide +kernel
def b27 : ℕ := eval% primeBits 8192 221184 sieveRows smallFlags
theorem mask27 : primeBits 8192 221184 sieveRows smallFlags = b27 := by decide +kernel
def t27 : ℕ := eval% bytePrefixes b27 0 1024
theorem tab27 : t27=bytePrefixes b27 0 1024 := by decide +kernel
def b28 : ℕ := eval% primeBits 8192 229376 sieveRows smallFlags
theorem mask28 : primeBits 8192 229376 sieveRows smallFlags = b28 := by decide +kernel
def t28 : ℕ := eval% bytePrefixes b28 0 1024
theorem tab28 : t28=bytePrefixes b28 0 1024 := by decide +kernel
def b29 : ℕ := eval% primeBits 8192 237568 sieveRows smallFlags
theorem mask29 : primeBits 8192 237568 sieveRows smallFlags = b29 := by decide +kernel
def t29 : ℕ := eval% bytePrefixes b29 0 1024
theorem tab29 : t29=bytePrefixes b29 0 1024 := by decide +kernel
def b30 : ℕ := eval% primeBits 8192 245760 sieveRows smallFlags
theorem mask30 : primeBits 8192 245760 sieveRows smallFlags = b30 := by decide +kernel
def t30 : ℕ := eval% bytePrefixes b30 0 1024
theorem tab30 : t30=bytePrefixes b30 0 1024 := by decide +kernel
def b31 : ℕ := eval% primeBits 8192 253952 sieveRows smallFlags
theorem mask31 : primeBits 8192 253952 sieveRows smallFlags = b31 := by decide +kernel
def t31 : ℕ := eval% bytePrefixes b31 0 1024
theorem tab31 : t31=bytePrefixes b31 0 1024 := by decide +kernel
end FiroozCount.Flat10
