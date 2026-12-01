import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits224 : ℕ := eval% primeBits 8192 1835008 sieveRows flagsBase
def tab224 : ℕ := eval% bytePrefixes bits224 0 1024
theorem raw224 : primeBits 8192 1835008 sieveRows flagsBase=bits224 := by decide +kernel
theorem tabs224 : tab224=bytePrefixes bits224 0 1024 := by decide +kernel
def leaf224 : CountRange 1835008 1843200 137524 138069 := by
  apply makeRange (bytes:=1024) (mask:=bits224) (tab:=tab224) _ tabs224 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1835008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw224
def bits225 : ℕ := eval% primeBits 8192 1843200 sieveRows flagsBase
def tab225 : ℕ := eval% bytePrefixes bits225 0 1024
theorem raw225 : primeBits 8192 1843200 sieveRows flagsBase=bits225 := by decide +kernel
theorem tabs225 : tab225=bytePrefixes bits225 0 1024 := by decide +kernel
def leaf225 : CountRange 1843200 1851392 138069 138630 := by
  apply makeRange (bytes:=1024) (mask:=bits225) (tab:=tab225) _ tabs225 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1843200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw225
def bits226 : ℕ := eval% primeBits 8192 1851392 sieveRows flagsBase
def tab226 : ℕ := eval% bytePrefixes bits226 0 1024
theorem raw226 : primeBits 8192 1851392 sieveRows flagsBase=bits226 := by decide +kernel
theorem tabs226 : tab226=bytePrefixes bits226 0 1024 := by decide +kernel
def leaf226 : CountRange 1851392 1859584 138630 139223 := by
  apply makeRange (bytes:=1024) (mask:=bits226) (tab:=tab226) _ tabs226 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1851392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw226
def bits227 : ℕ := eval% primeBits 8192 1859584 sieveRows flagsBase
def tab227 : ℕ := eval% bytePrefixes bits227 0 1024
theorem raw227 : primeBits 8192 1859584 sieveRows flagsBase=bits227 := by decide +kernel
theorem tabs227 : tab227=bytePrefixes bits227 0 1024 := by decide +kernel
def leaf227 : CountRange 1859584 1867776 139223 139802 := by
  apply makeRange (bytes:=1024) (mask:=bits227) (tab:=tab227) _ tabs227 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1859584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw227
def bits228 : ℕ := eval% primeBits 8192 1867776 sieveRows flagsBase
def tab228 : ℕ := eval% bytePrefixes bits228 0 1024
theorem raw228 : primeBits 8192 1867776 sieveRows flagsBase=bits228 := by decide +kernel
theorem tabs228 : tab228=bytePrefixes bits228 0 1024 := by decide +kernel
def leaf228 : CountRange 1867776 1875968 139802 140360 := by
  apply makeRange (bytes:=1024) (mask:=bits228) (tab:=tab228) _ tabs228 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1867776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw228
def bits229 : ℕ := eval% primeBits 8192 1875968 sieveRows flagsBase
def tab229 : ℕ := eval% bytePrefixes bits229 0 1024
theorem raw229 : primeBits 8192 1875968 sieveRows flagsBase=bits229 := by decide +kernel
theorem tabs229 : tab229=bytePrefixes bits229 0 1024 := by decide +kernel
def leaf229 : CountRange 1875968 1884160 140360 140930 := by
  apply makeRange (bytes:=1024) (mask:=bits229) (tab:=tab229) _ tabs229 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1875968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw229
def bits230 : ℕ := eval% primeBits 8192 1884160 sieveRows flagsBase
def tab230 : ℕ := eval% bytePrefixes bits230 0 1024
theorem raw230 : primeBits 8192 1884160 sieveRows flagsBase=bits230 := by decide +kernel
theorem tabs230 : tab230=bytePrefixes bits230 0 1024 := by decide +kernel
def leaf230 : CountRange 1884160 1892352 140930 141504 := by
  apply makeRange (bytes:=1024) (mask:=bits230) (tab:=tab230) _ tabs230 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1884160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw230
def bits231 : ℕ := eval% primeBits 8192 1892352 sieveRows flagsBase
def tab231 : ℕ := eval% bytePrefixes bits231 0 1024
theorem raw231 : primeBits 8192 1892352 sieveRows flagsBase=bits231 := by decide +kernel
theorem tabs231 : tab231=bytePrefixes bits231 0 1024 := by decide +kernel
def leaf231 : CountRange 1892352 1900544 141504 142071 := by
  apply makeRange (bytes:=1024) (mask:=bits231) (tab:=tab231) _ tabs231 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1892352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw231
def bits232 : ℕ := eval% primeBits 8192 1900544 sieveRows flagsBase
def tab232 : ℕ := eval% bytePrefixes bits232 0 1024
theorem raw232 : primeBits 8192 1900544 sieveRows flagsBase=bits232 := by decide +kernel
theorem tabs232 : tab232=bytePrefixes bits232 0 1024 := by decide +kernel
def leaf232 : CountRange 1900544 1908736 142071 142626 := by
  apply makeRange (bytes:=1024) (mask:=bits232) (tab:=tab232) _ tabs232 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1900544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw232
def bits233 : ℕ := eval% primeBits 8192 1908736 sieveRows flagsBase
def tab233 : ℕ := eval% bytePrefixes bits233 0 1024
theorem raw233 : primeBits 8192 1908736 sieveRows flagsBase=bits233 := by decide +kernel
theorem tabs233 : tab233=bytePrefixes bits233 0 1024 := by decide +kernel
def leaf233 : CountRange 1908736 1916928 142626 143210 := by
  apply makeRange (bytes:=1024) (mask:=bits233) (tab:=tab233) _ tabs233 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1908736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw233
def bits234 : ℕ := eval% primeBits 8192 1916928 sieveRows flagsBase
def tab234 : ℕ := eval% bytePrefixes bits234 0 1024
theorem raw234 : primeBits 8192 1916928 sieveRows flagsBase=bits234 := by decide +kernel
theorem tabs234 : tab234=bytePrefixes bits234 0 1024 := by decide +kernel
def leaf234 : CountRange 1916928 1925120 143210 143764 := by
  apply makeRange (bytes:=1024) (mask:=bits234) (tab:=tab234) _ tabs234 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1916928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw234
def bits235 : ℕ := eval% primeBits 8192 1925120 sieveRows flagsBase
def tab235 : ℕ := eval% bytePrefixes bits235 0 1024
theorem raw235 : primeBits 8192 1925120 sieveRows flagsBase=bits235 := by decide +kernel
theorem tabs235 : tab235=bytePrefixes bits235 0 1024 := by decide +kernel
def leaf235 : CountRange 1925120 1933312 143764 144348 := by
  apply makeRange (bytes:=1024) (mask:=bits235) (tab:=tab235) _ tabs235 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1925120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw235
def bits236 : ℕ := eval% primeBits 8192 1933312 sieveRows flagsBase
def tab236 : ℕ := eval% bytePrefixes bits236 0 1024
theorem raw236 : primeBits 8192 1933312 sieveRows flagsBase=bits236 := by decide +kernel
theorem tabs236 : tab236=bytePrefixes bits236 0 1024 := by decide +kernel
def leaf236 : CountRange 1933312 1941504 144348 144917 := by
  apply makeRange (bytes:=1024) (mask:=bits236) (tab:=tab236) _ tabs236 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1933312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw236
def bits237 : ℕ := eval% primeBits 8192 1941504 sieveRows flagsBase
def tab237 : ℕ := eval% bytePrefixes bits237 0 1024
theorem raw237 : primeBits 8192 1941504 sieveRows flagsBase=bits237 := by decide +kernel
theorem tabs237 : tab237=bytePrefixes bits237 0 1024 := by decide +kernel
def leaf237 : CountRange 1941504 1949696 144917 145481 := by
  apply makeRange (bytes:=1024) (mask:=bits237) (tab:=tab237) _ tabs237 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1941504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw237
def bits238 : ℕ := eval% primeBits 8192 1949696 sieveRows flagsBase
def tab238 : ℕ := eval% bytePrefixes bits238 0 1024
theorem raw238 : primeBits 8192 1949696 sieveRows flagsBase=bits238 := by decide +kernel
theorem tabs238 : tab238=bytePrefixes bits238 0 1024 := by decide +kernel
def leaf238 : CountRange 1949696 1957888 145481 146045 := by
  apply makeRange (bytes:=1024) (mask:=bits238) (tab:=tab238) _ tabs238 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1949696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw238
def bits239 : ℕ := eval% primeBits 8192 1957888 sieveRows flagsBase
def tab239 : ℕ := eval% bytePrefixes bits239 0 1024
theorem raw239 : primeBits 8192 1957888 sieveRows flagsBase=bits239 := by decide +kernel
theorem tabs239 : tab239=bytePrefixes bits239 0 1024 := by decide +kernel
def leaf239 : CountRange 1957888 1966080 146045 146605 := by
  apply makeRange (bytes:=1024) (mask:=bits239) (tab:=tab239) _ tabs239 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1957888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw239
def bits240 : ℕ := eval% primeBits 8192 1966080 sieveRows flagsBase
def tab240 : ℕ := eval% bytePrefixes bits240 0 1024
theorem raw240 : primeBits 8192 1966080 sieveRows flagsBase=bits240 := by decide +kernel
theorem tabs240 : tab240=bytePrefixes bits240 0 1024 := by decide +kernel
def leaf240 : CountRange 1966080 1974272 146605 147139 := by
  apply makeRange (bytes:=1024) (mask:=bits240) (tab:=tab240) _ tabs240 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1966080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw240
def bits241 : ℕ := eval% primeBits 8192 1974272 sieveRows flagsBase
def tab241 : ℕ := eval% bytePrefixes bits241 0 1024
theorem raw241 : primeBits 8192 1974272 sieveRows flagsBase=bits241 := by decide +kernel
theorem tabs241 : tab241=bytePrefixes bits241 0 1024 := by decide +kernel
def leaf241 : CountRange 1974272 1982464 147139 147705 := by
  apply makeRange (bytes:=1024) (mask:=bits241) (tab:=tab241) _ tabs241 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1974272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw241
def bits242 : ℕ := eval% primeBits 8192 1982464 sieveRows flagsBase
def tab242 : ℕ := eval% bytePrefixes bits242 0 1024
theorem raw242 : primeBits 8192 1982464 sieveRows flagsBase=bits242 := by decide +kernel
theorem tabs242 : tab242=bytePrefixes bits242 0 1024 := by decide +kernel
def leaf242 : CountRange 1982464 1990656 147705 148272 := by
  apply makeRange (bytes:=1024) (mask:=bits242) (tab:=tab242) _ tabs242 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1982464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw242
def bits243 : ℕ := eval% primeBits 8192 1990656 sieveRows flagsBase
def tab243 : ℕ := eval% bytePrefixes bits243 0 1024
theorem raw243 : primeBits 8192 1990656 sieveRows flagsBase=bits243 := by decide +kernel
theorem tabs243 : tab243=bytePrefixes bits243 0 1024 := by decide +kernel
def leaf243 : CountRange 1990656 1998848 148272 148858 := by
  apply makeRange (bytes:=1024) (mask:=bits243) (tab:=tab243) _ tabs243 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1990656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw243
def bits244 : ℕ := eval% primeBits 8192 1998848 sieveRows flagsBase
def tab244 : ℕ := eval% bytePrefixes bits244 0 1024
theorem raw244 : primeBits 8192 1998848 sieveRows flagsBase=bits244 := by decide +kernel
theorem tabs244 : tab244=bytePrefixes bits244 0 1024 := by decide +kernel
def leaf244 : CountRange 1998848 2007040 148858 149417 := by
  apply makeRange (bytes:=1024) (mask:=bits244) (tab:=tab244) _ tabs244 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1998848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw244
def bits245 : ℕ := eval% primeBits 8192 2007040 sieveRows flagsBase
def tab245 : ℕ := eval% bytePrefixes bits245 0 1024
theorem raw245 : primeBits 8192 2007040 sieveRows flagsBase=bits245 := by decide +kernel
theorem tabs245 : tab245=bytePrefixes bits245 0 1024 := by decide +kernel
def leaf245 : CountRange 2007040 2015232 149417 150005 := by
  apply makeRange (bytes:=1024) (mask:=bits245) (tab:=tab245) _ tabs245 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2007040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw245
def bits246 : ℕ := eval% primeBits 8192 2015232 sieveRows flagsBase
def tab246 : ℕ := eval% bytePrefixes bits246 0 1024
theorem raw246 : primeBits 8192 2015232 sieveRows flagsBase=bits246 := by decide +kernel
theorem tabs246 : tab246=bytePrefixes bits246 0 1024 := by decide +kernel
def leaf246 : CountRange 2015232 2023424 150005 150571 := by
  apply makeRange (bytes:=1024) (mask:=bits246) (tab:=tab246) _ tabs246 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2015232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw246
def bits247 : ℕ := eval% primeBits 8192 2023424 sieveRows flagsBase
def tab247 : ℕ := eval% bytePrefixes bits247 0 1024
theorem raw247 : primeBits 8192 2023424 sieveRows flagsBase=bits247 := by decide +kernel
theorem tabs247 : tab247=bytePrefixes bits247 0 1024 := by decide +kernel
def leaf247 : CountRange 2023424 2031616 150571 151128 := by
  apply makeRange (bytes:=1024) (mask:=bits247) (tab:=tab247) _ tabs247 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2023424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw247
def bits248 : ℕ := eval% primeBits 8192 2031616 sieveRows flagsBase
def tab248 : ℕ := eval% bytePrefixes bits248 0 1024
theorem raw248 : primeBits 8192 2031616 sieveRows flagsBase=bits248 := by decide +kernel
theorem tabs248 : tab248=bytePrefixes bits248 0 1024 := by decide +kernel
def leaf248 : CountRange 2031616 2039808 151128 151693 := by
  apply makeRange (bytes:=1024) (mask:=bits248) (tab:=tab248) _ tabs248 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2031616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw248
def bits249 : ℕ := eval% primeBits 8192 2039808 sieveRows flagsBase
def tab249 : ℕ := eval% bytePrefixes bits249 0 1024
theorem raw249 : primeBits 8192 2039808 sieveRows flagsBase=bits249 := by decide +kernel
theorem tabs249 : tab249=bytePrefixes bits249 0 1024 := by decide +kernel
def leaf249 : CountRange 2039808 2048000 151693 152252 := by
  apply makeRange (bytes:=1024) (mask:=bits249) (tab:=tab249) _ tabs249 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2039808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw249
def bits250 : ℕ := eval% primeBits 8192 2048000 sieveRows flagsBase
def tab250 : ℕ := eval% bytePrefixes bits250 0 1024
theorem raw250 : primeBits 8192 2048000 sieveRows flagsBase=bits250 := by decide +kernel
theorem tabs250 : tab250=bytePrefixes bits250 0 1024 := by decide +kernel
def leaf250 : CountRange 2048000 2056192 152252 152798 := by
  apply makeRange (bytes:=1024) (mask:=bits250) (tab:=tab250) _ tabs250 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2048000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw250
def bits251 : ℕ := eval% primeBits 8192 2056192 sieveRows flagsBase
def tab251 : ℕ := eval% bytePrefixes bits251 0 1024
theorem raw251 : primeBits 8192 2056192 sieveRows flagsBase=bits251 := by decide +kernel
theorem tabs251 : tab251=bytePrefixes bits251 0 1024 := by decide +kernel
def leaf251 : CountRange 2056192 2064384 152798 153384 := by
  apply makeRange (bytes:=1024) (mask:=bits251) (tab:=tab251) _ tabs251 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2056192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw251
def bits252 : ℕ := eval% primeBits 8192 2064384 sieveRows flagsBase
def tab252 : ℕ := eval% bytePrefixes bits252 0 1024
theorem raw252 : primeBits 8192 2064384 sieveRows flagsBase=bits252 := by decide +kernel
theorem tabs252 : tab252=bytePrefixes bits252 0 1024 := by decide +kernel
def leaf252 : CountRange 2064384 2072576 153384 153947 := by
  apply makeRange (bytes:=1024) (mask:=bits252) (tab:=tab252) _ tabs252 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2064384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw252
def bits253 : ℕ := eval% primeBits 8192 2072576 sieveRows flagsBase
def tab253 : ℕ := eval% bytePrefixes bits253 0 1024
theorem raw253 : primeBits 8192 2072576 sieveRows flagsBase=bits253 := by decide +kernel
theorem tabs253 : tab253=bytePrefixes bits253 0 1024 := by decide +kernel
def leaf253 : CountRange 2072576 2080768 153947 154499 := by
  apply makeRange (bytes:=1024) (mask:=bits253) (tab:=tab253) _ tabs253 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2072576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw253
def bits254 : ℕ := eval% primeBits 8192 2080768 sieveRows flagsBase
def tab254 : ℕ := eval% bytePrefixes bits254 0 1024
theorem raw254 : primeBits 8192 2080768 sieveRows flagsBase=bits254 := by decide +kernel
theorem tabs254 : tab254=bytePrefixes bits254 0 1024 := by decide +kernel
def leaf254 : CountRange 2080768 2088960 154499 155064 := by
  apply makeRange (bytes:=1024) (mask:=bits254) (tab:=tab254) _ tabs254 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2080768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw254
def bits255 : ℕ := eval% primeBits 8192 2088960 sieveRows flagsBase
def tab255 : ℕ := eval% bytePrefixes bits255 0 1024
theorem raw255 : primeBits 8192 2088960 sieveRows flagsBase=bits255 := by decide +kernel
theorem tabs255 : tab255=bytePrefixes bits255 0 1024 := by decide +kernel
def leaf255 : CountRange 2088960 2097152 155064 155611 := by
  apply makeRange (bytes:=1024) (mask:=bits255) (tab:=tab255) _ tabs255 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=2088960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw255
def group7 : CountRange 1835008 2097152 137524 155611 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf224 leaf225) (joinRange leaf226 leaf227)) (joinRange (joinRange leaf228 leaf229) (joinRange leaf230 leaf231))) (joinRange (joinRange (joinRange leaf232 leaf233) (joinRange leaf234 leaf235)) (joinRange (joinRange leaf236 leaf237) (joinRange leaf238 leaf239)))) (joinRange (joinRange (joinRange (joinRange leaf240 leaf241) (joinRange leaf242 leaf243)) (joinRange (joinRange leaf244 leaf245) (joinRange leaf246 leaf247))) (joinRange (joinRange (joinRange leaf248 leaf249) (joinRange leaf250 leaf251)) (joinRange (joinRange leaf252 leaf253) (joinRange leaf254 leaf255)))))
end FiroozCount.R11
