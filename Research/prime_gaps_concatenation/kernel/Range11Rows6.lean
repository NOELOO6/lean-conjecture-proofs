import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits192 : ℕ := eval% primeBits 8192 1572864 sieveRows flagsBase
def tab192 : ℕ := eval% bytePrefixes bits192 0 1024
theorem raw192 : primeBits 8192 1572864 sieveRows flagsBase=bits192 := by decide +kernel
theorem tabs192 : tab192=bytePrefixes bits192 0 1024 := by decide +kernel
def leaf192 : CountRange 1572864 1581056 119268 119833 := by
  apply makeRange (bytes:=1024) (mask:=bits192) (tab:=tab192) _ tabs192 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1572864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw192
def bits193 : ℕ := eval% primeBits 8192 1581056 sieveRows flagsBase
def tab193 : ℕ := eval% bytePrefixes bits193 0 1024
theorem raw193 : primeBits 8192 1581056 sieveRows flagsBase=bits193 := by decide +kernel
theorem tabs193 : tab193=bytePrefixes bits193 0 1024 := by decide +kernel
def leaf193 : CountRange 1581056 1589248 119833 120390 := by
  apply makeRange (bytes:=1024) (mask:=bits193) (tab:=tab193) _ tabs193 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1581056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw193
def bits194 : ℕ := eval% primeBits 8192 1589248 sieveRows flagsBase
def tab194 : ℕ := eval% bytePrefixes bits194 0 1024
theorem raw194 : primeBits 8192 1589248 sieveRows flagsBase=bits194 := by decide +kernel
theorem tabs194 : tab194=bytePrefixes bits194 0 1024 := by decide +kernel
def leaf194 : CountRange 1589248 1597440 120390 120955 := by
  apply makeRange (bytes:=1024) (mask:=bits194) (tab:=tab194) _ tabs194 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1589248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw194
def bits195 : ℕ := eval% primeBits 8192 1597440 sieveRows flagsBase
def tab195 : ℕ := eval% bytePrefixes bits195 0 1024
theorem raw195 : primeBits 8192 1597440 sieveRows flagsBase=bits195 := by decide +kernel
theorem tabs195 : tab195=bytePrefixes bits195 0 1024 := by decide +kernel
def leaf195 : CountRange 1597440 1605632 120955 121550 := by
  apply makeRange (bytes:=1024) (mask:=bits195) (tab:=tab195) _ tabs195 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1597440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw195
def bits196 : ℕ := eval% primeBits 8192 1605632 sieveRows flagsBase
def tab196 : ℕ := eval% bytePrefixes bits196 0 1024
theorem raw196 : primeBits 8192 1605632 sieveRows flagsBase=bits196 := by decide +kernel
theorem tabs196 : tab196=bytePrefixes bits196 0 1024 := by decide +kernel
def leaf196 : CountRange 1605632 1613824 121550 122106 := by
  apply makeRange (bytes:=1024) (mask:=bits196) (tab:=tab196) _ tabs196 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1605632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw196
def bits197 : ℕ := eval% primeBits 8192 1613824 sieveRows flagsBase
def tab197 : ℕ := eval% bytePrefixes bits197 0 1024
theorem raw197 : primeBits 8192 1613824 sieveRows flagsBase=bits197 := by decide +kernel
theorem tabs197 : tab197=bytePrefixes bits197 0 1024 := by decide +kernel
def leaf197 : CountRange 1613824 1622016 122106 122682 := by
  apply makeRange (bytes:=1024) (mask:=bits197) (tab:=tab197) _ tabs197 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1613824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw197
def bits198 : ℕ := eval% primeBits 8192 1622016 sieveRows flagsBase
def tab198 : ℕ := eval% bytePrefixes bits198 0 1024
theorem raw198 : primeBits 8192 1622016 sieveRows flagsBase=bits198 := by decide +kernel
theorem tabs198 : tab198=bytePrefixes bits198 0 1024 := by decide +kernel
def leaf198 : CountRange 1622016 1630208 122682 123265 := by
  apply makeRange (bytes:=1024) (mask:=bits198) (tab:=tab198) _ tabs198 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1622016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw198
def bits199 : ℕ := eval% primeBits 8192 1630208 sieveRows flagsBase
def tab199 : ℕ := eval% bytePrefixes bits199 0 1024
theorem raw199 : primeBits 8192 1630208 sieveRows flagsBase=bits199 := by decide +kernel
theorem tabs199 : tab199=bytePrefixes bits199 0 1024 := by decide +kernel
def leaf199 : CountRange 1630208 1638400 123265 123841 := by
  apply makeRange (bytes:=1024) (mask:=bits199) (tab:=tab199) _ tabs199 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1630208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw199
def bits200 : ℕ := eval% primeBits 8192 1638400 sieveRows flagsBase
def tab200 : ℕ := eval% bytePrefixes bits200 0 1024
theorem raw200 : primeBits 8192 1638400 sieveRows flagsBase=bits200 := by decide +kernel
theorem tabs200 : tab200=bytePrefixes bits200 0 1024 := by decide +kernel
def leaf200 : CountRange 1638400 1646592 123841 124403 := by
  apply makeRange (bytes:=1024) (mask:=bits200) (tab:=tab200) _ tabs200 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1638400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw200
def bits201 : ℕ := eval% primeBits 8192 1646592 sieveRows flagsBase
def tab201 : ℕ := eval% bytePrefixes bits201 0 1024
theorem raw201 : primeBits 8192 1646592 sieveRows flagsBase=bits201 := by decide +kernel
theorem tabs201 : tab201=bytePrefixes bits201 0 1024 := by decide +kernel
def leaf201 : CountRange 1646592 1654784 124403 124972 := by
  apply makeRange (bytes:=1024) (mask:=bits201) (tab:=tab201) _ tabs201 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1646592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw201
def bits202 : ℕ := eval% primeBits 8192 1654784 sieveRows flagsBase
def tab202 : ℕ := eval% bytePrefixes bits202 0 1024
theorem raw202 : primeBits 8192 1654784 sieveRows flagsBase=bits202 := by decide +kernel
theorem tabs202 : tab202=bytePrefixes bits202 0 1024 := by decide +kernel
def leaf202 : CountRange 1654784 1662976 124972 125545 := by
  apply makeRange (bytes:=1024) (mask:=bits202) (tab:=tab202) _ tabs202 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1654784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw202
def bits203 : ℕ := eval% primeBits 8192 1662976 sieveRows flagsBase
def tab203 : ℕ := eval% bytePrefixes bits203 0 1024
theorem raw203 : primeBits 8192 1662976 sieveRows flagsBase=bits203 := by decide +kernel
theorem tabs203 : tab203=bytePrefixes bits203 0 1024 := by decide +kernel
def leaf203 : CountRange 1662976 1671168 125545 126129 := by
  apply makeRange (bytes:=1024) (mask:=bits203) (tab:=tab203) _ tabs203 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1662976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw203
def bits204 : ℕ := eval% primeBits 8192 1671168 sieveRows flagsBase
def tab204 : ℕ := eval% bytePrefixes bits204 0 1024
theorem raw204 : primeBits 8192 1671168 sieveRows flagsBase=bits204 := by decide +kernel
theorem tabs204 : tab204=bytePrefixes bits204 0 1024 := by decide +kernel
def leaf204 : CountRange 1671168 1679360 126129 126711 := by
  apply makeRange (bytes:=1024) (mask:=bits204) (tab:=tab204) _ tabs204 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1671168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw204
def bits205 : ℕ := eval% primeBits 8192 1679360 sieveRows flagsBase
def tab205 : ℕ := eval% bytePrefixes bits205 0 1024
theorem raw205 : primeBits 8192 1679360 sieveRows flagsBase=bits205 := by decide +kernel
theorem tabs205 : tab205=bytePrefixes bits205 0 1024 := by decide +kernel
def leaf205 : CountRange 1679360 1687552 126711 127265 := by
  apply makeRange (bytes:=1024) (mask:=bits205) (tab:=tab205) _ tabs205 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1679360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw205
def bits206 : ℕ := eval% primeBits 8192 1687552 sieveRows flagsBase
def tab206 : ℕ := eval% bytePrefixes bits206 0 1024
theorem raw206 : primeBits 8192 1687552 sieveRows flagsBase=bits206 := by decide +kernel
theorem tabs206 : tab206=bytePrefixes bits206 0 1024 := by decide +kernel
def leaf206 : CountRange 1687552 1695744 127265 127829 := by
  apply makeRange (bytes:=1024) (mask:=bits206) (tab:=tab206) _ tabs206 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1687552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw206
def bits207 : ℕ := eval% primeBits 8192 1695744 sieveRows flagsBase
def tab207 : ℕ := eval% bytePrefixes bits207 0 1024
theorem raw207 : primeBits 8192 1695744 sieveRows flagsBase=bits207 := by decide +kernel
theorem tabs207 : tab207=bytePrefixes bits207 0 1024 := by decide +kernel
def leaf207 : CountRange 1695744 1703936 127829 128413 := by
  apply makeRange (bytes:=1024) (mask:=bits207) (tab:=tab207) _ tabs207 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1695744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw207
def bits208 : ℕ := eval% primeBits 8192 1703936 sieveRows flagsBase
def tab208 : ℕ := eval% bytePrefixes bits208 0 1024
theorem raw208 : primeBits 8192 1703936 sieveRows flagsBase=bits208 := by decide +kernel
theorem tabs208 : tab208=bytePrefixes bits208 0 1024 := by decide +kernel
def leaf208 : CountRange 1703936 1712128 128413 128981 := by
  apply makeRange (bytes:=1024) (mask:=bits208) (tab:=tab208) _ tabs208 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1703936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw208
def bits209 : ℕ := eval% primeBits 8192 1712128 sieveRows flagsBase
def tab209 : ℕ := eval% bytePrefixes bits209 0 1024
theorem raw209 : primeBits 8192 1712128 sieveRows flagsBase=bits209 := by decide +kernel
theorem tabs209 : tab209=bytePrefixes bits209 0 1024 := by decide +kernel
def leaf209 : CountRange 1712128 1720320 128981 129549 := by
  apply makeRange (bytes:=1024) (mask:=bits209) (tab:=tab209) _ tabs209 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1712128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw209
def bits210 : ℕ := eval% primeBits 8192 1720320 sieveRows flagsBase
def tab210 : ℕ := eval% bytePrefixes bits210 0 1024
theorem raw210 : primeBits 8192 1720320 sieveRows flagsBase=bits210 := by decide +kernel
theorem tabs210 : tab210=bytePrefixes bits210 0 1024 := by decide +kernel
def leaf210 : CountRange 1720320 1728512 129549 130109 := by
  apply makeRange (bytes:=1024) (mask:=bits210) (tab:=tab210) _ tabs210 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1720320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw210
def bits211 : ℕ := eval% primeBits 8192 1728512 sieveRows flagsBase
def tab211 : ℕ := eval% bytePrefixes bits211 0 1024
theorem raw211 : primeBits 8192 1728512 sieveRows flagsBase=bits211 := by decide +kernel
theorem tabs211 : tab211=bytePrefixes bits211 0 1024 := by decide +kernel
def leaf211 : CountRange 1728512 1736704 130109 130666 := by
  apply makeRange (bytes:=1024) (mask:=bits211) (tab:=tab211) _ tabs211 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1728512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw211
def bits212 : ℕ := eval% primeBits 8192 1736704 sieveRows flagsBase
def tab212 : ℕ := eval% bytePrefixes bits212 0 1024
theorem raw212 : primeBits 8192 1736704 sieveRows flagsBase=bits212 := by decide +kernel
theorem tabs212 : tab212=bytePrefixes bits212 0 1024 := by decide +kernel
def leaf212 : CountRange 1736704 1744896 130666 131235 := by
  apply makeRange (bytes:=1024) (mask:=bits212) (tab:=tab212) _ tabs212 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1736704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw212
def bits213 : ℕ := eval% primeBits 8192 1744896 sieveRows flagsBase
def tab213 : ℕ := eval% bytePrefixes bits213 0 1024
theorem raw213 : primeBits 8192 1744896 sieveRows flagsBase=bits213 := by decide +kernel
theorem tabs213 : tab213=bytePrefixes bits213 0 1024 := by decide +kernel
def leaf213 : CountRange 1744896 1753088 131235 131836 := by
  apply makeRange (bytes:=1024) (mask:=bits213) (tab:=tab213) _ tabs213 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1744896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw213
def bits214 : ℕ := eval% primeBits 8192 1753088 sieveRows flagsBase
def tab214 : ℕ := eval% bytePrefixes bits214 0 1024
theorem raw214 : primeBits 8192 1753088 sieveRows flagsBase=bits214 := by decide +kernel
theorem tabs214 : tab214=bytePrefixes bits214 0 1024 := by decide +kernel
def leaf214 : CountRange 1753088 1761280 131836 132369 := by
  apply makeRange (bytes:=1024) (mask:=bits214) (tab:=tab214) _ tabs214 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1753088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw214
def bits215 : ℕ := eval% primeBits 8192 1761280 sieveRows flagsBase
def tab215 : ℕ := eval% bytePrefixes bits215 0 1024
theorem raw215 : primeBits 8192 1761280 sieveRows flagsBase=bits215 := by decide +kernel
theorem tabs215 : tab215=bytePrefixes bits215 0 1024 := by decide +kernel
def leaf215 : CountRange 1761280 1769472 132369 132937 := by
  apply makeRange (bytes:=1024) (mask:=bits215) (tab:=tab215) _ tabs215 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1761280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw215
def bits216 : ℕ := eval% primeBits 8192 1769472 sieveRows flagsBase
def tab216 : ℕ := eval% bytePrefixes bits216 0 1024
theorem raw216 : primeBits 8192 1769472 sieveRows flagsBase=bits216 := by decide +kernel
theorem tabs216 : tab216=bytePrefixes bits216 0 1024 := by decide +kernel
def leaf216 : CountRange 1769472 1777664 132937 133500 := by
  apply makeRange (bytes:=1024) (mask:=bits216) (tab:=tab216) _ tabs216 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1769472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw216
def bits217 : ℕ := eval% primeBits 8192 1777664 sieveRows flagsBase
def tab217 : ℕ := eval% bytePrefixes bits217 0 1024
theorem raw217 : primeBits 8192 1777664 sieveRows flagsBase=bits217 := by decide +kernel
theorem tabs217 : tab217=bytePrefixes bits217 0 1024 := by decide +kernel
def leaf217 : CountRange 1777664 1785856 133500 134085 := by
  apply makeRange (bytes:=1024) (mask:=bits217) (tab:=tab217) _ tabs217 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1777664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw217
def bits218 : ℕ := eval% primeBits 8192 1785856 sieveRows flagsBase
def tab218 : ℕ := eval% bytePrefixes bits218 0 1024
theorem raw218 : primeBits 8192 1785856 sieveRows flagsBase=bits218 := by decide +kernel
theorem tabs218 : tab218=bytePrefixes bits218 0 1024 := by decide +kernel
def leaf218 : CountRange 1785856 1794048 134085 134650 := by
  apply makeRange (bytes:=1024) (mask:=bits218) (tab:=tab218) _ tabs218 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1785856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw218
def bits219 : ℕ := eval% primeBits 8192 1794048 sieveRows flagsBase
def tab219 : ℕ := eval% bytePrefixes bits219 0 1024
theorem raw219 : primeBits 8192 1794048 sieveRows flagsBase=bits219 := by decide +kernel
theorem tabs219 : tab219=bytePrefixes bits219 0 1024 := by decide +kernel
def leaf219 : CountRange 1794048 1802240 134650 135227 := by
  apply makeRange (bytes:=1024) (mask:=bits219) (tab:=tab219) _ tabs219 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1794048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw219
def bits220 : ℕ := eval% primeBits 8192 1802240 sieveRows flagsBase
def tab220 : ℕ := eval% bytePrefixes bits220 0 1024
theorem raw220 : primeBits 8192 1802240 sieveRows flagsBase=bits220 := by decide +kernel
theorem tabs220 : tab220=bytePrefixes bits220 0 1024 := by decide +kernel
def leaf220 : CountRange 1802240 1810432 135227 135805 := by
  apply makeRange (bytes:=1024) (mask:=bits220) (tab:=tab220) _ tabs220 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1802240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw220
def bits221 : ℕ := eval% primeBits 8192 1810432 sieveRows flagsBase
def tab221 : ℕ := eval% bytePrefixes bits221 0 1024
theorem raw221 : primeBits 8192 1810432 sieveRows flagsBase=bits221 := by decide +kernel
theorem tabs221 : tab221=bytePrefixes bits221 0 1024 := by decide +kernel
def leaf221 : CountRange 1810432 1818624 135805 136361 := by
  apply makeRange (bytes:=1024) (mask:=bits221) (tab:=tab221) _ tabs221 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1810432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw221
def bits222 : ℕ := eval% primeBits 8192 1818624 sieveRows flagsBase
def tab222 : ℕ := eval% bytePrefixes bits222 0 1024
theorem raw222 : primeBits 8192 1818624 sieveRows flagsBase=bits222 := by decide +kernel
theorem tabs222 : tab222=bytePrefixes bits222 0 1024 := by decide +kernel
def leaf222 : CountRange 1818624 1826816 136361 136942 := by
  apply makeRange (bytes:=1024) (mask:=bits222) (tab:=tab222) _ tabs222 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1818624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw222
def bits223 : ℕ := eval% primeBits 8192 1826816 sieveRows flagsBase
def tab223 : ℕ := eval% bytePrefixes bits223 0 1024
theorem raw223 : primeBits 8192 1826816 sieveRows flagsBase=bits223 := by decide +kernel
theorem tabs223 : tab223=bytePrefixes bits223 0 1024 := by decide +kernel
def leaf223 : CountRange 1826816 1835008 136942 137524 := by
  apply makeRange (bytes:=1024) (mask:=bits223) (tab:=tab223) _ tabs223 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1826816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw223
def group6 : CountRange 1572864 1835008 119268 137524 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf192 leaf193) (joinRange leaf194 leaf195)) (joinRange (joinRange leaf196 leaf197) (joinRange leaf198 leaf199))) (joinRange (joinRange (joinRange leaf200 leaf201) (joinRange leaf202 leaf203)) (joinRange (joinRange leaf204 leaf205) (joinRange leaf206 leaf207)))) (joinRange (joinRange (joinRange (joinRange leaf208 leaf209) (joinRange leaf210 leaf211)) (joinRange (joinRange leaf212 leaf213) (joinRange leaf214 leaf215))) (joinRange (joinRange (joinRange leaf216 leaf217) (joinRange leaf218 leaf219)) (joinRange (joinRange leaf220 leaf221) (joinRange leaf222 leaf223)))))
end FiroozCount.R11
