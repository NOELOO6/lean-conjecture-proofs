import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b80 : ℕ := eval% primeBits 8192 655360 sieveRows smallFlags
theorem mask80 : primeBits 8192 655360 sieveRows smallFlags = b80 := by decide +kernel
def t80 : ℕ := eval% bytePrefixes b80 0 1024
theorem tab80 : t80=bytePrefixes b80 0 1024 := by decide +kernel
def b81 : ℕ := eval% primeBits 8192 663552 sieveRows smallFlags
theorem mask81 : primeBits 8192 663552 sieveRows smallFlags = b81 := by decide +kernel
def t81 : ℕ := eval% bytePrefixes b81 0 1024
theorem tab81 : t81=bytePrefixes b81 0 1024 := by decide +kernel
def b82 : ℕ := eval% primeBits 8192 671744 sieveRows smallFlags
theorem mask82 : primeBits 8192 671744 sieveRows smallFlags = b82 := by decide +kernel
def t82 : ℕ := eval% bytePrefixes b82 0 1024
theorem tab82 : t82=bytePrefixes b82 0 1024 := by decide +kernel
def b83 : ℕ := eval% primeBits 8192 679936 sieveRows smallFlags
theorem mask83 : primeBits 8192 679936 sieveRows smallFlags = b83 := by decide +kernel
def t83 : ℕ := eval% bytePrefixes b83 0 1024
theorem tab83 : t83=bytePrefixes b83 0 1024 := by decide +kernel
def b84 : ℕ := eval% primeBits 8192 688128 sieveRows smallFlags
theorem mask84 : primeBits 8192 688128 sieveRows smallFlags = b84 := by decide +kernel
def t84 : ℕ := eval% bytePrefixes b84 0 1024
theorem tab84 : t84=bytePrefixes b84 0 1024 := by decide +kernel
def b85 : ℕ := eval% primeBits 8192 696320 sieveRows smallFlags
theorem mask85 : primeBits 8192 696320 sieveRows smallFlags = b85 := by decide +kernel
def t85 : ℕ := eval% bytePrefixes b85 0 1024
theorem tab85 : t85=bytePrefixes b85 0 1024 := by decide +kernel
def b86 : ℕ := eval% primeBits 8192 704512 sieveRows smallFlags
theorem mask86 : primeBits 8192 704512 sieveRows smallFlags = b86 := by decide +kernel
def t86 : ℕ := eval% bytePrefixes b86 0 1024
theorem tab86 : t86=bytePrefixes b86 0 1024 := by decide +kernel
def b87 : ℕ := eval% primeBits 8192 712704 sieveRows smallFlags
theorem mask87 : primeBits 8192 712704 sieveRows smallFlags = b87 := by decide +kernel
def t87 : ℕ := eval% bytePrefixes b87 0 1024
theorem tab87 : t87=bytePrefixes b87 0 1024 := by decide +kernel
def b88 : ℕ := eval% primeBits 8192 720896 sieveRows smallFlags
theorem mask88 : primeBits 8192 720896 sieveRows smallFlags = b88 := by decide +kernel
def t88 : ℕ := eval% bytePrefixes b88 0 1024
theorem tab88 : t88=bytePrefixes b88 0 1024 := by decide +kernel
def b89 : ℕ := eval% primeBits 8192 729088 sieveRows smallFlags
theorem mask89 : primeBits 8192 729088 sieveRows smallFlags = b89 := by decide +kernel
def t89 : ℕ := eval% bytePrefixes b89 0 1024
theorem tab89 : t89=bytePrefixes b89 0 1024 := by decide +kernel
def b90 : ℕ := eval% primeBits 8192 737280 sieveRows smallFlags
theorem mask90 : primeBits 8192 737280 sieveRows smallFlags = b90 := by decide +kernel
def t90 : ℕ := eval% bytePrefixes b90 0 1024
theorem tab90 : t90=bytePrefixes b90 0 1024 := by decide +kernel
def b91 : ℕ := eval% primeBits 8192 745472 sieveRows smallFlags
theorem mask91 : primeBits 8192 745472 sieveRows smallFlags = b91 := by decide +kernel
def t91 : ℕ := eval% bytePrefixes b91 0 1024
theorem tab91 : t91=bytePrefixes b91 0 1024 := by decide +kernel
def b92 : ℕ := eval% primeBits 8192 753664 sieveRows smallFlags
theorem mask92 : primeBits 8192 753664 sieveRows smallFlags = b92 := by decide +kernel
def t92 : ℕ := eval% bytePrefixes b92 0 1024
theorem tab92 : t92=bytePrefixes b92 0 1024 := by decide +kernel
def b93 : ℕ := eval% primeBits 8192 761856 sieveRows smallFlags
theorem mask93 : primeBits 8192 761856 sieveRows smallFlags = b93 := by decide +kernel
def t93 : ℕ := eval% bytePrefixes b93 0 1024
theorem tab93 : t93=bytePrefixes b93 0 1024 := by decide +kernel
def b94 : ℕ := eval% primeBits 8192 770048 sieveRows smallFlags
theorem mask94 : primeBits 8192 770048 sieveRows smallFlags = b94 := by decide +kernel
def t94 : ℕ := eval% bytePrefixes b94 0 1024
theorem tab94 : t94=bytePrefixes b94 0 1024 := by decide +kernel
def b95 : ℕ := eval% primeBits 8192 778240 sieveRows smallFlags
theorem mask95 : primeBits 8192 778240 sieveRows smallFlags = b95 := by decide +kernel
def t95 : ℕ := eval% bytePrefixes b95 0 1024
theorem tab95 : t95=bytePrefixes b95 0 1024 := by decide +kernel
end FiroozCount.Flat10
