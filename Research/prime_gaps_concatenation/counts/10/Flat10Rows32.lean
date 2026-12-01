import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b512 : ℕ := eval% primeBits 8192 4194304 sieveRows smallFlags
theorem mask512 : primeBits 8192 4194304 sieveRows smallFlags = b512 := by decide +kernel
def t512 : ℕ := eval% bytePrefixes b512 0 1024
theorem tab512 : t512=bytePrefixes b512 0 1024 := by decide +kernel
def b513 : ℕ := eval% primeBits 8192 4202496 sieveRows smallFlags
theorem mask513 : primeBits 8192 4202496 sieveRows smallFlags = b513 := by decide +kernel
def t513 : ℕ := eval% bytePrefixes b513 0 1024
theorem tab513 : t513=bytePrefixes b513 0 1024 := by decide +kernel
def b514 : ℕ := eval% primeBits 8192 4210688 sieveRows smallFlags
theorem mask514 : primeBits 8192 4210688 sieveRows smallFlags = b514 := by decide +kernel
def t514 : ℕ := eval% bytePrefixes b514 0 1024
theorem tab514 : t514=bytePrefixes b514 0 1024 := by decide +kernel
def b515 : ℕ := eval% primeBits 8192 4218880 sieveRows smallFlags
theorem mask515 : primeBits 8192 4218880 sieveRows smallFlags = b515 := by decide +kernel
def t515 : ℕ := eval% bytePrefixes b515 0 1024
theorem tab515 : t515=bytePrefixes b515 0 1024 := by decide +kernel
def b516 : ℕ := eval% primeBits 8192 4227072 sieveRows smallFlags
theorem mask516 : primeBits 8192 4227072 sieveRows smallFlags = b516 := by decide +kernel
def t516 : ℕ := eval% bytePrefixes b516 0 1024
theorem tab516 : t516=bytePrefixes b516 0 1024 := by decide +kernel
def b517 : ℕ := eval% primeBits 8192 4235264 sieveRows smallFlags
theorem mask517 : primeBits 8192 4235264 sieveRows smallFlags = b517 := by decide +kernel
def t517 : ℕ := eval% bytePrefixes b517 0 1024
theorem tab517 : t517=bytePrefixes b517 0 1024 := by decide +kernel
def b518 : ℕ := eval% primeBits 8192 4243456 sieveRows smallFlags
theorem mask518 : primeBits 8192 4243456 sieveRows smallFlags = b518 := by decide +kernel
def t518 : ℕ := eval% bytePrefixes b518 0 1024
theorem tab518 : t518=bytePrefixes b518 0 1024 := by decide +kernel
def b519 : ℕ := eval% primeBits 8192 4251648 sieveRows smallFlags
theorem mask519 : primeBits 8192 4251648 sieveRows smallFlags = b519 := by decide +kernel
def t519 : ℕ := eval% bytePrefixes b519 0 1024
theorem tab519 : t519=bytePrefixes b519 0 1024 := by decide +kernel
def b520 : ℕ := eval% primeBits 8192 4259840 sieveRows smallFlags
theorem mask520 : primeBits 8192 4259840 sieveRows smallFlags = b520 := by decide +kernel
def t520 : ℕ := eval% bytePrefixes b520 0 1024
theorem tab520 : t520=bytePrefixes b520 0 1024 := by decide +kernel
def b521 : ℕ := eval% primeBits 8192 4268032 sieveRows smallFlags
theorem mask521 : primeBits 8192 4268032 sieveRows smallFlags = b521 := by decide +kernel
def t521 : ℕ := eval% bytePrefixes b521 0 1024
theorem tab521 : t521=bytePrefixes b521 0 1024 := by decide +kernel
def b522 : ℕ := eval% primeBits 8192 4276224 sieveRows smallFlags
theorem mask522 : primeBits 8192 4276224 sieveRows smallFlags = b522 := by decide +kernel
def t522 : ℕ := eval% bytePrefixes b522 0 1024
theorem tab522 : t522=bytePrefixes b522 0 1024 := by decide +kernel
def b523 : ℕ := eval% primeBits 8192 4284416 sieveRows smallFlags
theorem mask523 : primeBits 8192 4284416 sieveRows smallFlags = b523 := by decide +kernel
def t523 : ℕ := eval% bytePrefixes b523 0 1024
theorem tab523 : t523=bytePrefixes b523 0 1024 := by decide +kernel
def b524 : ℕ := eval% primeBits 8192 4292608 sieveRows smallFlags
theorem mask524 : primeBits 8192 4292608 sieveRows smallFlags = b524 := by decide +kernel
def t524 : ℕ := eval% bytePrefixes b524 0 1024
theorem tab524 : t524=bytePrefixes b524 0 1024 := by decide +kernel
def b525 : ℕ := eval% primeBits 8192 4300800 sieveRows smallFlags
theorem mask525 : primeBits 8192 4300800 sieveRows smallFlags = b525 := by decide +kernel
def t525 : ℕ := eval% bytePrefixes b525 0 1024
theorem tab525 : t525=bytePrefixes b525 0 1024 := by decide +kernel
def b526 : ℕ := eval% primeBits 8192 4308992 sieveRows smallFlags
theorem mask526 : primeBits 8192 4308992 sieveRows smallFlags = b526 := by decide +kernel
def t526 : ℕ := eval% bytePrefixes b526 0 1024
theorem tab526 : t526=bytePrefixes b526 0 1024 := by decide +kernel
def b527 : ℕ := eval% primeBits 8192 4317184 sieveRows smallFlags
theorem mask527 : primeBits 8192 4317184 sieveRows smallFlags = b527 := by decide +kernel
def t527 : ℕ := eval% bytePrefixes b527 0 1024
theorem tab527 : t527=bytePrefixes b527 0 1024 := by decide +kernel
end FiroozCount.Flat10
