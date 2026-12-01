import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b0 : ℕ := eval% primeBits 8192 0 sieveRows smallFlags
theorem mask0 : primeBits 8192 0 sieveRows smallFlags = b0 := by decide +kernel
def t0 : ℕ := eval% bytePrefixes b0 0 1024
theorem tab0 : t0=bytePrefixes b0 0 1024 := by decide +kernel
def b1 : ℕ := eval% primeBits 8192 8192 sieveRows smallFlags
theorem mask1 : primeBits 8192 8192 sieveRows smallFlags = b1 := by decide +kernel
def t1 : ℕ := eval% bytePrefixes b1 0 1024
theorem tab1 : t1=bytePrefixes b1 0 1024 := by decide +kernel
def b2 : ℕ := eval% primeBits 8192 16384 sieveRows smallFlags
theorem mask2 : primeBits 8192 16384 sieveRows smallFlags = b2 := by decide +kernel
def t2 : ℕ := eval% bytePrefixes b2 0 1024
theorem tab2 : t2=bytePrefixes b2 0 1024 := by decide +kernel
def b3 : ℕ := eval% primeBits 8192 24576 sieveRows smallFlags
theorem mask3 : primeBits 8192 24576 sieveRows smallFlags = b3 := by decide +kernel
def t3 : ℕ := eval% bytePrefixes b3 0 1024
theorem tab3 : t3=bytePrefixes b3 0 1024 := by decide +kernel
def b4 : ℕ := eval% primeBits 8192 32768 sieveRows smallFlags
theorem mask4 : primeBits 8192 32768 sieveRows smallFlags = b4 := by decide +kernel
def t4 : ℕ := eval% bytePrefixes b4 0 1024
theorem tab4 : t4=bytePrefixes b4 0 1024 := by decide +kernel
def b5 : ℕ := eval% primeBits 8192 40960 sieveRows smallFlags
theorem mask5 : primeBits 8192 40960 sieveRows smallFlags = b5 := by decide +kernel
def t5 : ℕ := eval% bytePrefixes b5 0 1024
theorem tab5 : t5=bytePrefixes b5 0 1024 := by decide +kernel
def b6 : ℕ := eval% primeBits 8192 49152 sieveRows smallFlags
theorem mask6 : primeBits 8192 49152 sieveRows smallFlags = b6 := by decide +kernel
def t6 : ℕ := eval% bytePrefixes b6 0 1024
theorem tab6 : t6=bytePrefixes b6 0 1024 := by decide +kernel
def b7 : ℕ := eval% primeBits 8192 57344 sieveRows smallFlags
theorem mask7 : primeBits 8192 57344 sieveRows smallFlags = b7 := by decide +kernel
def t7 : ℕ := eval% bytePrefixes b7 0 1024
theorem tab7 : t7=bytePrefixes b7 0 1024 := by decide +kernel
def b8 : ℕ := eval% primeBits 8192 65536 sieveRows smallFlags
theorem mask8 : primeBits 8192 65536 sieveRows smallFlags = b8 := by decide +kernel
def t8 : ℕ := eval% bytePrefixes b8 0 1024
theorem tab8 : t8=bytePrefixes b8 0 1024 := by decide +kernel
def b9 : ℕ := eval% primeBits 8192 73728 sieveRows smallFlags
theorem mask9 : primeBits 8192 73728 sieveRows smallFlags = b9 := by decide +kernel
def t9 : ℕ := eval% bytePrefixes b9 0 1024
theorem tab9 : t9=bytePrefixes b9 0 1024 := by decide +kernel
def b10 : ℕ := eval% primeBits 8192 81920 sieveRows smallFlags
theorem mask10 : primeBits 8192 81920 sieveRows smallFlags = b10 := by decide +kernel
def t10 : ℕ := eval% bytePrefixes b10 0 1024
theorem tab10 : t10=bytePrefixes b10 0 1024 := by decide +kernel
def b11 : ℕ := eval% primeBits 8192 90112 sieveRows smallFlags
theorem mask11 : primeBits 8192 90112 sieveRows smallFlags = b11 := by decide +kernel
def t11 : ℕ := eval% bytePrefixes b11 0 1024
theorem tab11 : t11=bytePrefixes b11 0 1024 := by decide +kernel
def b12 : ℕ := eval% primeBits 8192 98304 sieveRows smallFlags
theorem mask12 : primeBits 8192 98304 sieveRows smallFlags = b12 := by decide +kernel
def t12 : ℕ := eval% bytePrefixes b12 0 1024
theorem tab12 : t12=bytePrefixes b12 0 1024 := by decide +kernel
def b13 : ℕ := eval% primeBits 8192 106496 sieveRows smallFlags
theorem mask13 : primeBits 8192 106496 sieveRows smallFlags = b13 := by decide +kernel
def t13 : ℕ := eval% bytePrefixes b13 0 1024
theorem tab13 : t13=bytePrefixes b13 0 1024 := by decide +kernel
def b14 : ℕ := eval% primeBits 8192 114688 sieveRows smallFlags
theorem mask14 : primeBits 8192 114688 sieveRows smallFlags = b14 := by decide +kernel
def t14 : ℕ := eval% bytePrefixes b14 0 1024
theorem tab14 : t14=bytePrefixes b14 0 1024 := by decide +kernel
def b15 : ℕ := eval% primeBits 8192 122880 sieveRows smallFlags
theorem mask15 : primeBits 8192 122880 sieveRows smallFlags = b15 := by decide +kernel
def t15 : ℕ := eval% bytePrefixes b15 0 1024
theorem tab15 : t15=bytePrefixes b15 0 1024 := by decide +kernel
end FiroozCount.Flat10
