import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b64 : ℕ := eval% primeBits 8192 524288 sieveRows smallFlags
theorem mask64 : primeBits 8192 524288 sieveRows smallFlags = b64 := by decide +kernel
def t64 : ℕ := eval% bytePrefixes b64 0 1024
theorem tab64 : t64=bytePrefixes b64 0 1024 := by decide +kernel
def b65 : ℕ := eval% primeBits 8192 532480 sieveRows smallFlags
theorem mask65 : primeBits 8192 532480 sieveRows smallFlags = b65 := by decide +kernel
def t65 : ℕ := eval% bytePrefixes b65 0 1024
theorem tab65 : t65=bytePrefixes b65 0 1024 := by decide +kernel
def b66 : ℕ := eval% primeBits 8192 540672 sieveRows smallFlags
theorem mask66 : primeBits 8192 540672 sieveRows smallFlags = b66 := by decide +kernel
def t66 : ℕ := eval% bytePrefixes b66 0 1024
theorem tab66 : t66=bytePrefixes b66 0 1024 := by decide +kernel
def b67 : ℕ := eval% primeBits 8192 548864 sieveRows smallFlags
theorem mask67 : primeBits 8192 548864 sieveRows smallFlags = b67 := by decide +kernel
def t67 : ℕ := eval% bytePrefixes b67 0 1024
theorem tab67 : t67=bytePrefixes b67 0 1024 := by decide +kernel
def b68 : ℕ := eval% primeBits 8192 557056 sieveRows smallFlags
theorem mask68 : primeBits 8192 557056 sieveRows smallFlags = b68 := by decide +kernel
def t68 : ℕ := eval% bytePrefixes b68 0 1024
theorem tab68 : t68=bytePrefixes b68 0 1024 := by decide +kernel
def b69 : ℕ := eval% primeBits 8192 565248 sieveRows smallFlags
theorem mask69 : primeBits 8192 565248 sieveRows smallFlags = b69 := by decide +kernel
def t69 : ℕ := eval% bytePrefixes b69 0 1024
theorem tab69 : t69=bytePrefixes b69 0 1024 := by decide +kernel
def b70 : ℕ := eval% primeBits 8192 573440 sieveRows smallFlags
theorem mask70 : primeBits 8192 573440 sieveRows smallFlags = b70 := by decide +kernel
def t70 : ℕ := eval% bytePrefixes b70 0 1024
theorem tab70 : t70=bytePrefixes b70 0 1024 := by decide +kernel
def b71 : ℕ := eval% primeBits 8192 581632 sieveRows smallFlags
theorem mask71 : primeBits 8192 581632 sieveRows smallFlags = b71 := by decide +kernel
def t71 : ℕ := eval% bytePrefixes b71 0 1024
theorem tab71 : t71=bytePrefixes b71 0 1024 := by decide +kernel
def b72 : ℕ := eval% primeBits 8192 589824 sieveRows smallFlags
theorem mask72 : primeBits 8192 589824 sieveRows smallFlags = b72 := by decide +kernel
def t72 : ℕ := eval% bytePrefixes b72 0 1024
theorem tab72 : t72=bytePrefixes b72 0 1024 := by decide +kernel
def b73 : ℕ := eval% primeBits 8192 598016 sieveRows smallFlags
theorem mask73 : primeBits 8192 598016 sieveRows smallFlags = b73 := by decide +kernel
def t73 : ℕ := eval% bytePrefixes b73 0 1024
theorem tab73 : t73=bytePrefixes b73 0 1024 := by decide +kernel
def b74 : ℕ := eval% primeBits 8192 606208 sieveRows smallFlags
theorem mask74 : primeBits 8192 606208 sieveRows smallFlags = b74 := by decide +kernel
def t74 : ℕ := eval% bytePrefixes b74 0 1024
theorem tab74 : t74=bytePrefixes b74 0 1024 := by decide +kernel
def b75 : ℕ := eval% primeBits 8192 614400 sieveRows smallFlags
theorem mask75 : primeBits 8192 614400 sieveRows smallFlags = b75 := by decide +kernel
def t75 : ℕ := eval% bytePrefixes b75 0 1024
theorem tab75 : t75=bytePrefixes b75 0 1024 := by decide +kernel
def b76 : ℕ := eval% primeBits 8192 622592 sieveRows smallFlags
theorem mask76 : primeBits 8192 622592 sieveRows smallFlags = b76 := by decide +kernel
def t76 : ℕ := eval% bytePrefixes b76 0 1024
theorem tab76 : t76=bytePrefixes b76 0 1024 := by decide +kernel
def b77 : ℕ := eval% primeBits 8192 630784 sieveRows smallFlags
theorem mask77 : primeBits 8192 630784 sieveRows smallFlags = b77 := by decide +kernel
def t77 : ℕ := eval% bytePrefixes b77 0 1024
theorem tab77 : t77=bytePrefixes b77 0 1024 := by decide +kernel
def b78 : ℕ := eval% primeBits 8192 638976 sieveRows smallFlags
theorem mask78 : primeBits 8192 638976 sieveRows smallFlags = b78 := by decide +kernel
def t78 : ℕ := eval% bytePrefixes b78 0 1024
theorem tab78 : t78=bytePrefixes b78 0 1024 := by decide +kernel
def b79 : ℕ := eval% primeBits 8192 647168 sieveRows smallFlags
theorem mask79 : primeBits 8192 647168 sieveRows smallFlags = b79 := by decide +kernel
def t79 : ℕ := eval% bytePrefixes b79 0 1024
theorem tab79 : t79=bytePrefixes b79 0 1024 := by decide +kernel
end FiroozCount.Flat10
