import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b560 : ℕ := eval% primeBits 8192 4587520 sieveRows smallFlags
theorem mask560 : primeBits 8192 4587520 sieveRows smallFlags = b560 := by decide +kernel
def t560 : ℕ := eval% bytePrefixes b560 0 1024
theorem tab560 : t560=bytePrefixes b560 0 1024 := by decide +kernel
def b561 : ℕ := eval% primeBits 8192 4595712 sieveRows smallFlags
theorem mask561 : primeBits 8192 4595712 sieveRows smallFlags = b561 := by decide +kernel
def t561 : ℕ := eval% bytePrefixes b561 0 1024
theorem tab561 : t561=bytePrefixes b561 0 1024 := by decide +kernel
def b562 : ℕ := eval% primeBits 8192 4603904 sieveRows smallFlags
theorem mask562 : primeBits 8192 4603904 sieveRows smallFlags = b562 := by decide +kernel
def t562 : ℕ := eval% bytePrefixes b562 0 1024
theorem tab562 : t562=bytePrefixes b562 0 1024 := by decide +kernel
def b563 : ℕ := eval% primeBits 8192 4612096 sieveRows smallFlags
theorem mask563 : primeBits 8192 4612096 sieveRows smallFlags = b563 := by decide +kernel
def t563 : ℕ := eval% bytePrefixes b563 0 1024
theorem tab563 : t563=bytePrefixes b563 0 1024 := by decide +kernel
def b564 : ℕ := eval% primeBits 8192 4620288 sieveRows smallFlags
theorem mask564 : primeBits 8192 4620288 sieveRows smallFlags = b564 := by decide +kernel
def t564 : ℕ := eval% bytePrefixes b564 0 1024
theorem tab564 : t564=bytePrefixes b564 0 1024 := by decide +kernel
def b565 : ℕ := eval% primeBits 8192 4628480 sieveRows smallFlags
theorem mask565 : primeBits 8192 4628480 sieveRows smallFlags = b565 := by decide +kernel
def t565 : ℕ := eval% bytePrefixes b565 0 1024
theorem tab565 : t565=bytePrefixes b565 0 1024 := by decide +kernel
def b566 : ℕ := eval% primeBits 8192 4636672 sieveRows smallFlags
theorem mask566 : primeBits 8192 4636672 sieveRows smallFlags = b566 := by decide +kernel
def t566 : ℕ := eval% bytePrefixes b566 0 1024
theorem tab566 : t566=bytePrefixes b566 0 1024 := by decide +kernel
end FiroozCount.Flat10
