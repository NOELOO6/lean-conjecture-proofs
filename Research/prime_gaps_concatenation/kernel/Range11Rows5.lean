import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits160 : ℕ := eval% primeBits 8192 1310720 sieveRows flagsBase
def tab160 : ℕ := eval% bytePrefixes bits160 0 1024
theorem raw160 : primeBits 8192 1310720 sieveRows flagsBase=bits160 := by decide +kernel
theorem tabs160 : tab160=bytePrefixes bits160 0 1024 := by decide +kernel
def leaf160 : CountRange 1310720 1318912 100786 101361 := by
  apply makeRange (bytes:=1024) (mask:=bits160) (tab:=tab160) _ tabs160 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1310720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw160
def bits161 : ℕ := eval% primeBits 8192 1318912 sieveRows flagsBase
def tab161 : ℕ := eval% bytePrefixes bits161 0 1024
theorem raw161 : primeBits 8192 1318912 sieveRows flagsBase=bits161 := by decide +kernel
theorem tabs161 : tab161=bytePrefixes bits161 0 1024 := by decide +kernel
def leaf161 : CountRange 1318912 1327104 101361 101953 := by
  apply makeRange (bytes:=1024) (mask:=bits161) (tab:=tab161) _ tabs161 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1318912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw161
def bits162 : ℕ := eval% primeBits 8192 1327104 sieveRows flagsBase
def tab162 : ℕ := eval% bytePrefixes bits162 0 1024
theorem raw162 : primeBits 8192 1327104 sieveRows flagsBase=bits162 := by decide +kernel
theorem tabs162 : tab162=bytePrefixes bits162 0 1024 := by decide +kernel
def leaf162 : CountRange 1327104 1335296 101953 102512 := by
  apply makeRange (bytes:=1024) (mask:=bits162) (tab:=tab162) _ tabs162 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1327104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw162
def bits163 : ℕ := eval% primeBits 8192 1335296 sieveRows flagsBase
def tab163 : ℕ := eval% bytePrefixes bits163 0 1024
theorem raw163 : primeBits 8192 1335296 sieveRows flagsBase=bits163 := by decide +kernel
theorem tabs163 : tab163=bytePrefixes bits163 0 1024 := by decide +kernel
def leaf163 : CountRange 1335296 1343488 102512 103109 := by
  apply makeRange (bytes:=1024) (mask:=bits163) (tab:=tab163) _ tabs163 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1335296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw163
def bits164 : ℕ := eval% primeBits 8192 1343488 sieveRows flagsBase
def tab164 : ℕ := eval% bytePrefixes bits164 0 1024
theorem raw164 : primeBits 8192 1343488 sieveRows flagsBase=bits164 := by decide +kernel
theorem tabs164 : tab164=bytePrefixes bits164 0 1024 := by decide +kernel
def leaf164 : CountRange 1343488 1351680 103109 103670 := by
  apply makeRange (bytes:=1024) (mask:=bits164) (tab:=tab164) _ tabs164 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1343488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw164
def bits165 : ℕ := eval% primeBits 8192 1351680 sieveRows flagsBase
def tab165 : ℕ := eval% bytePrefixes bits165 0 1024
theorem raw165 : primeBits 8192 1351680 sieveRows flagsBase=bits165 := by decide +kernel
theorem tabs165 : tab165=bytePrefixes bits165 0 1024 := by decide +kernel
def leaf165 : CountRange 1351680 1359872 103670 104248 := by
  apply makeRange (bytes:=1024) (mask:=bits165) (tab:=tab165) _ tabs165 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1351680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw165
def bits166 : ℕ := eval% primeBits 8192 1359872 sieveRows flagsBase
def tab166 : ℕ := eval% bytePrefixes bits166 0 1024
theorem raw166 : primeBits 8192 1359872 sieveRows flagsBase=bits166 := by decide +kernel
theorem tabs166 : tab166=bytePrefixes bits166 0 1024 := by decide +kernel
def leaf166 : CountRange 1359872 1368064 104248 104826 := by
  apply makeRange (bytes:=1024) (mask:=bits166) (tab:=tab166) _ tabs166 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1359872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw166
def bits167 : ℕ := eval% primeBits 8192 1368064 sieveRows flagsBase
def tab167 : ℕ := eval% bytePrefixes bits167 0 1024
theorem raw167 : primeBits 8192 1368064 sieveRows flagsBase=bits167 := by decide +kernel
theorem tabs167 : tab167=bytePrefixes bits167 0 1024 := by decide +kernel
def leaf167 : CountRange 1368064 1376256 104826 105407 := by
  apply makeRange (bytes:=1024) (mask:=bits167) (tab:=tab167) _ tabs167 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1368064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw167
def bits168 : ℕ := eval% primeBits 8192 1376256 sieveRows flagsBase
def tab168 : ℕ := eval% bytePrefixes bits168 0 1024
theorem raw168 : primeBits 8192 1376256 sieveRows flagsBase=bits168 := by decide +kernel
theorem tabs168 : tab168=bytePrefixes bits168 0 1024 := by decide +kernel
def leaf168 : CountRange 1376256 1384448 105407 105991 := by
  apply makeRange (bytes:=1024) (mask:=bits168) (tab:=tab168) _ tabs168 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1376256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw168
def bits169 : ℕ := eval% primeBits 8192 1384448 sieveRows flagsBase
def tab169 : ℕ := eval% bytePrefixes bits169 0 1024
theorem raw169 : primeBits 8192 1384448 sieveRows flagsBase=bits169 := by decide +kernel
theorem tabs169 : tab169=bytePrefixes bits169 0 1024 := by decide +kernel
def leaf169 : CountRange 1384448 1392640 105991 106565 := by
  apply makeRange (bytes:=1024) (mask:=bits169) (tab:=tab169) _ tabs169 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1384448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw169
def bits170 : ℕ := eval% primeBits 8192 1392640 sieveRows flagsBase
def tab170 : ℕ := eval% bytePrefixes bits170 0 1024
theorem raw170 : primeBits 8192 1392640 sieveRows flagsBase=bits170 := by decide +kernel
theorem tabs170 : tab170=bytePrefixes bits170 0 1024 := by decide +kernel
def leaf170 : CountRange 1392640 1400832 106565 107179 := by
  apply makeRange (bytes:=1024) (mask:=bits170) (tab:=tab170) _ tabs170 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1392640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw170
def bits171 : ℕ := eval% primeBits 8192 1400832 sieveRows flagsBase
def tab171 : ℕ := eval% bytePrefixes bits171 0 1024
theorem raw171 : primeBits 8192 1400832 sieveRows flagsBase=bits171 := by decide +kernel
theorem tabs171 : tab171=bytePrefixes bits171 0 1024 := by decide +kernel
def leaf171 : CountRange 1400832 1409024 107179 107738 := by
  apply makeRange (bytes:=1024) (mask:=bits171) (tab:=tab171) _ tabs171 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1400832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw171
def bits172 : ℕ := eval% primeBits 8192 1409024 sieveRows flagsBase
def tab172 : ℕ := eval% bytePrefixes bits172 0 1024
theorem raw172 : primeBits 8192 1409024 sieveRows flagsBase=bits172 := by decide +kernel
theorem tabs172 : tab172=bytePrefixes bits172 0 1024 := by decide +kernel
def leaf172 : CountRange 1409024 1417216 107738 108293 := by
  apply makeRange (bytes:=1024) (mask:=bits172) (tab:=tab172) _ tabs172 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1409024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw172
def bits173 : ℕ := eval% primeBits 8192 1417216 sieveRows flagsBase
def tab173 : ℕ := eval% bytePrefixes bits173 0 1024
theorem raw173 : primeBits 8192 1417216 sieveRows flagsBase=bits173 := by decide +kernel
theorem tabs173 : tab173=bytePrefixes bits173 0 1024 := by decide +kernel
def leaf173 : CountRange 1417216 1425408 108293 108870 := by
  apply makeRange (bytes:=1024) (mask:=bits173) (tab:=tab173) _ tabs173 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1417216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw173
def bits174 : ℕ := eval% primeBits 8192 1425408 sieveRows flagsBase
def tab174 : ℕ := eval% bytePrefixes bits174 0 1024
theorem raw174 : primeBits 8192 1425408 sieveRows flagsBase=bits174 := by decide +kernel
theorem tabs174 : tab174=bytePrefixes bits174 0 1024 := by decide +kernel
def leaf174 : CountRange 1425408 1433600 108870 109464 := by
  apply makeRange (bytes:=1024) (mask:=bits174) (tab:=tab174) _ tabs174 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1425408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw174
def bits175 : ℕ := eval% primeBits 8192 1433600 sieveRows flagsBase
def tab175 : ℕ := eval% bytePrefixes bits175 0 1024
theorem raw175 : primeBits 8192 1433600 sieveRows flagsBase=bits175 := by decide +kernel
theorem tabs175 : tab175=bytePrefixes bits175 0 1024 := by decide +kernel
def leaf175 : CountRange 1433600 1441792 109464 110056 := by
  apply makeRange (bytes:=1024) (mask:=bits175) (tab:=tab175) _ tabs175 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1433600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw175
def bits176 : ℕ := eval% primeBits 8192 1441792 sieveRows flagsBase
def tab176 : ℕ := eval% bytePrefixes bits176 0 1024
theorem raw176 : primeBits 8192 1441792 sieveRows flagsBase=bits176 := by decide +kernel
theorem tabs176 : tab176=bytePrefixes bits176 0 1024 := by decide +kernel
def leaf176 : CountRange 1441792 1449984 110056 110630 := by
  apply makeRange (bytes:=1024) (mask:=bits176) (tab:=tab176) _ tabs176 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1441792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw176
def bits177 : ℕ := eval% primeBits 8192 1449984 sieveRows flagsBase
def tab177 : ℕ := eval% bytePrefixes bits177 0 1024
theorem raw177 : primeBits 8192 1449984 sieveRows flagsBase=bits177 := by decide +kernel
theorem tabs177 : tab177=bytePrefixes bits177 0 1024 := by decide +kernel
def leaf177 : CountRange 1449984 1458176 110630 111213 := by
  apply makeRange (bytes:=1024) (mask:=bits177) (tab:=tab177) _ tabs177 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1449984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw177
def bits178 : ℕ := eval% primeBits 8192 1458176 sieveRows flagsBase
def tab178 : ℕ := eval% bytePrefixes bits178 0 1024
theorem raw178 : primeBits 8192 1458176 sieveRows flagsBase=bits178 := by decide +kernel
theorem tabs178 : tab178=bytePrefixes bits178 0 1024 := by decide +kernel
def leaf178 : CountRange 1458176 1466368 111213 111800 := by
  apply makeRange (bytes:=1024) (mask:=bits178) (tab:=tab178) _ tabs178 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1458176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw178
def bits179 : ℕ := eval% primeBits 8192 1466368 sieveRows flagsBase
def tab179 : ℕ := eval% bytePrefixes bits179 0 1024
theorem raw179 : primeBits 8192 1466368 sieveRows flagsBase=bits179 := by decide +kernel
theorem tabs179 : tab179=bytePrefixes bits179 0 1024 := by decide +kernel
def leaf179 : CountRange 1466368 1474560 111800 112363 := by
  apply makeRange (bytes:=1024) (mask:=bits179) (tab:=tab179) _ tabs179 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1466368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw179
def bits180 : ℕ := eval% primeBits 8192 1474560 sieveRows flagsBase
def tab180 : ℕ := eval% bytePrefixes bits180 0 1024
theorem raw180 : primeBits 8192 1474560 sieveRows flagsBase=bits180 := by decide +kernel
theorem tabs180 : tab180=bytePrefixes bits180 0 1024 := by decide +kernel
def leaf180 : CountRange 1474560 1482752 112363 112944 := by
  apply makeRange (bytes:=1024) (mask:=bits180) (tab:=tab180) _ tabs180 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1474560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw180
def bits181 : ℕ := eval% primeBits 8192 1482752 sieveRows flagsBase
def tab181 : ℕ := eval% bytePrefixes bits181 0 1024
theorem raw181 : primeBits 8192 1482752 sieveRows flagsBase=bits181 := by decide +kernel
theorem tabs181 : tab181=bytePrefixes bits181 0 1024 := by decide +kernel
def leaf181 : CountRange 1482752 1490944 112944 113528 := by
  apply makeRange (bytes:=1024) (mask:=bits181) (tab:=tab181) _ tabs181 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1482752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw181
def bits182 : ℕ := eval% primeBits 8192 1490944 sieveRows flagsBase
def tab182 : ℕ := eval% bytePrefixes bits182 0 1024
theorem raw182 : primeBits 8192 1490944 sieveRows flagsBase=bits182 := by decide +kernel
theorem tabs182 : tab182=bytePrefixes bits182 0 1024 := by decide +kernel
def leaf182 : CountRange 1490944 1499136 113528 114100 := by
  apply makeRange (bytes:=1024) (mask:=bits182) (tab:=tab182) _ tabs182 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1490944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw182
def bits183 : ℕ := eval% primeBits 8192 1499136 sieveRows flagsBase
def tab183 : ℕ := eval% bytePrefixes bits183 0 1024
theorem raw183 : primeBits 8192 1499136 sieveRows flagsBase=bits183 := by decide +kernel
theorem tabs183 : tab183=bytePrefixes bits183 0 1024 := by decide +kernel
def leaf183 : CountRange 1499136 1507328 114100 114700 := by
  apply makeRange (bytes:=1024) (mask:=bits183) (tab:=tab183) _ tabs183 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1499136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw183
def bits184 : ℕ := eval% primeBits 8192 1507328 sieveRows flagsBase
def tab184 : ℕ := eval% bytePrefixes bits184 0 1024
theorem raw184 : primeBits 8192 1507328 sieveRows flagsBase=bits184 := by decide +kernel
theorem tabs184 : tab184=bytePrefixes bits184 0 1024 := by decide +kernel
def leaf184 : CountRange 1507328 1515520 114700 115273 := by
  apply makeRange (bytes:=1024) (mask:=bits184) (tab:=tab184) _ tabs184 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1507328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw184
def bits185 : ℕ := eval% primeBits 8192 1515520 sieveRows flagsBase
def tab185 : ℕ := eval% bytePrefixes bits185 0 1024
theorem raw185 : primeBits 8192 1515520 sieveRows flagsBase=bits185 := by decide +kernel
theorem tabs185 : tab185=bytePrefixes bits185 0 1024 := by decide +kernel
def leaf185 : CountRange 1515520 1523712 115273 115842 := by
  apply makeRange (bytes:=1024) (mask:=bits185) (tab:=tab185) _ tabs185 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1515520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw185
def bits186 : ℕ := eval% primeBits 8192 1523712 sieveRows flagsBase
def tab186 : ℕ := eval% bytePrefixes bits186 0 1024
theorem raw186 : primeBits 8192 1523712 sieveRows flagsBase=bits186 := by decide +kernel
theorem tabs186 : tab186=bytePrefixes bits186 0 1024 := by decide +kernel
def leaf186 : CountRange 1523712 1531904 115842 116400 := by
  apply makeRange (bytes:=1024) (mask:=bits186) (tab:=tab186) _ tabs186 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1523712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw186
def bits187 : ℕ := eval% primeBits 8192 1531904 sieveRows flagsBase
def tab187 : ℕ := eval% bytePrefixes bits187 0 1024
theorem raw187 : primeBits 8192 1531904 sieveRows flagsBase=bits187 := by decide +kernel
theorem tabs187 : tab187=bytePrefixes bits187 0 1024 := by decide +kernel
def leaf187 : CountRange 1531904 1540096 116400 116973 := by
  apply makeRange (bytes:=1024) (mask:=bits187) (tab:=tab187) _ tabs187 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1531904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw187
def bits188 : ℕ := eval% primeBits 8192 1540096 sieveRows flagsBase
def tab188 : ℕ := eval% bytePrefixes bits188 0 1024
theorem raw188 : primeBits 8192 1540096 sieveRows flagsBase=bits188 := by decide +kernel
theorem tabs188 : tab188=bytePrefixes bits188 0 1024 := by decide +kernel
def leaf188 : CountRange 1540096 1548288 116973 117542 := by
  apply makeRange (bytes:=1024) (mask:=bits188) (tab:=tab188) _ tabs188 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1540096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw188
def bits189 : ℕ := eval% primeBits 8192 1548288 sieveRows flagsBase
def tab189 : ℕ := eval% bytePrefixes bits189 0 1024
theorem raw189 : primeBits 8192 1548288 sieveRows flagsBase=bits189 := by decide +kernel
theorem tabs189 : tab189=bytePrefixes bits189 0 1024 := by decide +kernel
def leaf189 : CountRange 1548288 1556480 117542 118120 := by
  apply makeRange (bytes:=1024) (mask:=bits189) (tab:=tab189) _ tabs189 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1548288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw189
def bits190 : ℕ := eval% primeBits 8192 1556480 sieveRows flagsBase
def tab190 : ℕ := eval% bytePrefixes bits190 0 1024
theorem raw190 : primeBits 8192 1556480 sieveRows flagsBase=bits190 := by decide +kernel
theorem tabs190 : tab190=bytePrefixes bits190 0 1024 := by decide +kernel
def leaf190 : CountRange 1556480 1564672 118120 118688 := by
  apply makeRange (bytes:=1024) (mask:=bits190) (tab:=tab190) _ tabs190 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1556480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw190
def bits191 : ℕ := eval% primeBits 8192 1564672 sieveRows flagsBase
def tab191 : ℕ := eval% bytePrefixes bits191 0 1024
theorem raw191 : primeBits 8192 1564672 sieveRows flagsBase=bits191 := by decide +kernel
theorem tabs191 : tab191=bytePrefixes bits191 0 1024 := by decide +kernel
def leaf191 : CountRange 1564672 1572864 118688 119268 := by
  apply makeRange (bytes:=1024) (mask:=bits191) (tab:=tab191) _ tabs191 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=1564672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw191
def group5 : CountRange 1310720 1572864 100786 119268 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf160 leaf161) (joinRange leaf162 leaf163)) (joinRange (joinRange leaf164 leaf165) (joinRange leaf166 leaf167))) (joinRange (joinRange (joinRange leaf168 leaf169) (joinRange leaf170 leaf171)) (joinRange (joinRange leaf172 leaf173) (joinRange leaf174 leaf175)))) (joinRange (joinRange (joinRange (joinRange leaf176 leaf177) (joinRange leaf178 leaf179)) (joinRange (joinRange leaf180 leaf181) (joinRange leaf182 leaf183))) (joinRange (joinRange (joinRange leaf184 leaf185) (joinRange leaf186 leaf187)) (joinRange (joinRange leaf188 leaf189) (joinRange leaf190 leaf191)))))
end FiroozCount.R11
