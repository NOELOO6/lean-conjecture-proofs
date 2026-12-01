import Flat10Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.Flat10
def b128 : ℕ := eval% primeBits 8192 1048576 sieveRows smallFlags
theorem mask128 : primeBits 8192 1048576 sieveRows smallFlags = b128 := by decide +kernel
def t128 : ℕ := eval% bytePrefixes b128 0 1024
theorem tab128 : t128=bytePrefixes b128 0 1024 := by decide +kernel
def b129 : ℕ := eval% primeBits 8192 1056768 sieveRows smallFlags
theorem mask129 : primeBits 8192 1056768 sieveRows smallFlags = b129 := by decide +kernel
def t129 : ℕ := eval% bytePrefixes b129 0 1024
theorem tab129 : t129=bytePrefixes b129 0 1024 := by decide +kernel
def b130 : ℕ := eval% primeBits 8192 1064960 sieveRows smallFlags
theorem mask130 : primeBits 8192 1064960 sieveRows smallFlags = b130 := by decide +kernel
def t130 : ℕ := eval% bytePrefixes b130 0 1024
theorem tab130 : t130=bytePrefixes b130 0 1024 := by decide +kernel
def b131 : ℕ := eval% primeBits 8192 1073152 sieveRows smallFlags
theorem mask131 : primeBits 8192 1073152 sieveRows smallFlags = b131 := by decide +kernel
def t131 : ℕ := eval% bytePrefixes b131 0 1024
theorem tab131 : t131=bytePrefixes b131 0 1024 := by decide +kernel
def b132 : ℕ := eval% primeBits 8192 1081344 sieveRows smallFlags
theorem mask132 : primeBits 8192 1081344 sieveRows smallFlags = b132 := by decide +kernel
def t132 : ℕ := eval% bytePrefixes b132 0 1024
theorem tab132 : t132=bytePrefixes b132 0 1024 := by decide +kernel
def b133 : ℕ := eval% primeBits 8192 1089536 sieveRows smallFlags
theorem mask133 : primeBits 8192 1089536 sieveRows smallFlags = b133 := by decide +kernel
def t133 : ℕ := eval% bytePrefixes b133 0 1024
theorem tab133 : t133=bytePrefixes b133 0 1024 := by decide +kernel
def b134 : ℕ := eval% primeBits 8192 1097728 sieveRows smallFlags
theorem mask134 : primeBits 8192 1097728 sieveRows smallFlags = b134 := by decide +kernel
def t134 : ℕ := eval% bytePrefixes b134 0 1024
theorem tab134 : t134=bytePrefixes b134 0 1024 := by decide +kernel
def b135 : ℕ := eval% primeBits 8192 1105920 sieveRows smallFlags
theorem mask135 : primeBits 8192 1105920 sieveRows smallFlags = b135 := by decide +kernel
def t135 : ℕ := eval% bytePrefixes b135 0 1024
theorem tab135 : t135=bytePrefixes b135 0 1024 := by decide +kernel
def b136 : ℕ := eval% primeBits 8192 1114112 sieveRows smallFlags
theorem mask136 : primeBits 8192 1114112 sieveRows smallFlags = b136 := by decide +kernel
def t136 : ℕ := eval% bytePrefixes b136 0 1024
theorem tab136 : t136=bytePrefixes b136 0 1024 := by decide +kernel
def b137 : ℕ := eval% primeBits 8192 1122304 sieveRows smallFlags
theorem mask137 : primeBits 8192 1122304 sieveRows smallFlags = b137 := by decide +kernel
def t137 : ℕ := eval% bytePrefixes b137 0 1024
theorem tab137 : t137=bytePrefixes b137 0 1024 := by decide +kernel
def b138 : ℕ := eval% primeBits 8192 1130496 sieveRows smallFlags
theorem mask138 : primeBits 8192 1130496 sieveRows smallFlags = b138 := by decide +kernel
def t138 : ℕ := eval% bytePrefixes b138 0 1024
theorem tab138 : t138=bytePrefixes b138 0 1024 := by decide +kernel
def b139 : ℕ := eval% primeBits 8192 1138688 sieveRows smallFlags
theorem mask139 : primeBits 8192 1138688 sieveRows smallFlags = b139 := by decide +kernel
def t139 : ℕ := eval% bytePrefixes b139 0 1024
theorem tab139 : t139=bytePrefixes b139 0 1024 := by decide +kernel
def b140 : ℕ := eval% primeBits 8192 1146880 sieveRows smallFlags
theorem mask140 : primeBits 8192 1146880 sieveRows smallFlags = b140 := by decide +kernel
def t140 : ℕ := eval% bytePrefixes b140 0 1024
theorem tab140 : t140=bytePrefixes b140 0 1024 := by decide +kernel
def b141 : ℕ := eval% primeBits 8192 1155072 sieveRows smallFlags
theorem mask141 : primeBits 8192 1155072 sieveRows smallFlags = b141 := by decide +kernel
def t141 : ℕ := eval% bytePrefixes b141 0 1024
theorem tab141 : t141=bytePrefixes b141 0 1024 := by decide +kernel
def b142 : ℕ := eval% primeBits 8192 1163264 sieveRows smallFlags
theorem mask142 : primeBits 8192 1163264 sieveRows smallFlags = b142 := by decide +kernel
def t142 : ℕ := eval% bytePrefixes b142 0 1024
theorem tab142 : t142=bytePrefixes b142 0 1024 := by decide +kernel
def b143 : ℕ := eval% primeBits 8192 1171456 sieveRows smallFlags
theorem mask143 : primeBits 8192 1171456 sieveRows smallFlags = b143 := by decide +kernel
def t143 : ℕ := eval% bytePrefixes b143 0 1024
theorem tab143 : t143=bytePrefixes b143 0 1024 := by decide +kernel
end FiroozCount.Flat10
