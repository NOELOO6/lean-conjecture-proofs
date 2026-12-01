import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1216 : ℕ := eval% primeBits 8192 9961472 sieveRows flagsBase
def tab1216 : ℕ := eval% bytePrefixes bits1216 0 1024
theorem raw1216 : primeBits 8192 9961472 sieveRows flagsBase=bits1216 := by decide +kernel
theorem tabs1216 : tab1216=bytePrefixes bits1216 0 1024 := by decide +kernel
def leaf1216 : CountRange 9961472 9969664 662226 662738 := by
  apply makeRange (bytes:=1024) (mask:=bits1216) (tab:=tab1216) _ tabs1216 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9961472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1216
def bits1217 : ℕ := eval% primeBits 8192 9969664 sieveRows flagsBase
def tab1217 : ℕ := eval% bytePrefixes bits1217 0 1024
theorem raw1217 : primeBits 8192 9969664 sieveRows flagsBase=bits1217 := by decide +kernel
theorem tabs1217 : tab1217=bytePrefixes bits1217 0 1024 := by decide +kernel
def leaf1217 : CountRange 9969664 9977856 662738 663239 := by
  apply makeRange (bytes:=1024) (mask:=bits1217) (tab:=tab1217) _ tabs1217 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9969664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1217
def bits1218 : ℕ := eval% primeBits 8192 9977856 sieveRows flagsBase
def tab1218 : ℕ := eval% bytePrefixes bits1218 0 1024
theorem raw1218 : primeBits 8192 9977856 sieveRows flagsBase=bits1218 := by decide +kernel
theorem tabs1218 : tab1218=bytePrefixes bits1218 0 1024 := by decide +kernel
def leaf1218 : CountRange 9977856 9986048 663239 663736 := by
  apply makeRange (bytes:=1024) (mask:=bits1218) (tab:=tab1218) _ tabs1218 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9977856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1218
def bits1219 : ℕ := eval% primeBits 8192 9986048 sieveRows flagsBase
def tab1219 : ℕ := eval% bytePrefixes bits1219 0 1024
theorem raw1219 : primeBits 8192 9986048 sieveRows flagsBase=bits1219 := by decide +kernel
theorem tabs1219 : tab1219=bytePrefixes bits1219 0 1024 := by decide +kernel
def leaf1219 : CountRange 9986048 9994240 663736 664228 := by
  apply makeRange (bytes:=1024) (mask:=bits1219) (tab:=tab1219) _ tabs1219 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9986048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1219
def bits1220 : ℕ := eval% primeBits 8192 9994240 sieveRows flagsBase
def tab1220 : ℕ := eval% bytePrefixes bits1220 0 1024
theorem raw1220 : primeBits 8192 9994240 sieveRows flagsBase=bits1220 := by decide +kernel
theorem tabs1220 : tab1220=bytePrefixes bits1220 0 1024 := by decide +kernel
def leaf1220 : CountRange 9994240 10002432 664228 664729 := by
  apply makeRange (bytes:=1024) (mask:=bits1220) (tab:=tab1220) _ tabs1220 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=9994240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1220
def bits1221 : ℕ := eval% primeBits 8192 10002432 sieveRows flagsBase
def tab1221 : ℕ := eval% bytePrefixes bits1221 0 1024
theorem raw1221 : primeBits 8192 10002432 sieveRows flagsBase=bits1221 := by decide +kernel
theorem tabs1221 : tab1221=bytePrefixes bits1221 0 1024 := by decide +kernel
def leaf1221 : CountRange 10002432 10010624 664729 665236 := by
  apply makeRange (bytes:=1024) (mask:=bits1221) (tab:=tab1221) _ tabs1221 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10002432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1221
def bits1222 : ℕ := eval% primeBits 8192 10010624 sieveRows flagsBase
def tab1222 : ℕ := eval% bytePrefixes bits1222 0 1024
theorem raw1222 : primeBits 8192 10010624 sieveRows flagsBase=bits1222 := by decide +kernel
theorem tabs1222 : tab1222=bytePrefixes bits1222 0 1024 := by decide +kernel
def leaf1222 : CountRange 10010624 10018816 665236 665743 := by
  apply makeRange (bytes:=1024) (mask:=bits1222) (tab:=tab1222) _ tabs1222 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10010624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1222
def bits1223 : ℕ := eval% primeBits 8192 10018816 sieveRows flagsBase
def tab1223 : ℕ := eval% bytePrefixes bits1223 0 1024
theorem raw1223 : primeBits 8192 10018816 sieveRows flagsBase=bits1223 := by decide +kernel
theorem tabs1223 : tab1223=bytePrefixes bits1223 0 1024 := by decide +kernel
def leaf1223 : CountRange 10018816 10027008 665743 666269 := by
  apply makeRange (bytes:=1024) (mask:=bits1223) (tab:=tab1223) _ tabs1223 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10018816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1223
def bits1224 : ℕ := eval% primeBits 8192 10027008 sieveRows flagsBase
def tab1224 : ℕ := eval% bytePrefixes bits1224 0 1024
theorem raw1224 : primeBits 8192 10027008 sieveRows flagsBase=bits1224 := by decide +kernel
theorem tabs1224 : tab1224=bytePrefixes bits1224 0 1024 := by decide +kernel
def leaf1224 : CountRange 10027008 10035200 666269 666779 := by
  apply makeRange (bytes:=1024) (mask:=bits1224) (tab:=tab1224) _ tabs1224 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10027008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1224
def bits1225 : ℕ := eval% primeBits 8192 10035200 sieveRows flagsBase
def tab1225 : ℕ := eval% bytePrefixes bits1225 0 1024
theorem raw1225 : primeBits 8192 10035200 sieveRows flagsBase=bits1225 := by decide +kernel
theorem tabs1225 : tab1225=bytePrefixes bits1225 0 1024 := by decide +kernel
def leaf1225 : CountRange 10035200 10043392 666779 667292 := by
  apply makeRange (bytes:=1024) (mask:=bits1225) (tab:=tab1225) _ tabs1225 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10035200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1225
def bits1226 : ℕ := eval% primeBits 8192 10043392 sieveRows flagsBase
def tab1226 : ℕ := eval% bytePrefixes bits1226 0 1024
theorem raw1226 : primeBits 8192 10043392 sieveRows flagsBase=bits1226 := by decide +kernel
theorem tabs1226 : tab1226=bytePrefixes bits1226 0 1024 := by decide +kernel
def leaf1226 : CountRange 10043392 10051584 667292 667813 := by
  apply makeRange (bytes:=1024) (mask:=bits1226) (tab:=tab1226) _ tabs1226 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10043392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1226
def bits1227 : ℕ := eval% primeBits 8192 10051584 sieveRows flagsBase
def tab1227 : ℕ := eval% bytePrefixes bits1227 0 1024
theorem raw1227 : primeBits 8192 10051584 sieveRows flagsBase=bits1227 := by decide +kernel
theorem tabs1227 : tab1227=bytePrefixes bits1227 0 1024 := by decide +kernel
def leaf1227 : CountRange 10051584 10059776 667813 668323 := by
  apply makeRange (bytes:=1024) (mask:=bits1227) (tab:=tab1227) _ tabs1227 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10051584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1227
def bits1228 : ℕ := eval% primeBits 8192 10059776 sieveRows flagsBase
def tab1228 : ℕ := eval% bytePrefixes bits1228 0 1024
theorem raw1228 : primeBits 8192 10059776 sieveRows flagsBase=bits1228 := by decide +kernel
theorem tabs1228 : tab1228=bytePrefixes bits1228 0 1024 := by decide +kernel
def leaf1228 : CountRange 10059776 10067968 668323 668829 := by
  apply makeRange (bytes:=1024) (mask:=bits1228) (tab:=tab1228) _ tabs1228 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10059776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1228
def bits1229 : ℕ := eval% primeBits 8192 10067968 sieveRows flagsBase
def tab1229 : ℕ := eval% bytePrefixes bits1229 0 1024
theorem raw1229 : primeBits 8192 10067968 sieveRows flagsBase=bits1229 := by decide +kernel
theorem tabs1229 : tab1229=bytePrefixes bits1229 0 1024 := by decide +kernel
def leaf1229 : CountRange 10067968 10076160 668829 669331 := by
  apply makeRange (bytes:=1024) (mask:=bits1229) (tab:=tab1229) _ tabs1229 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10067968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1229
def bits1230 : ℕ := eval% primeBits 8192 10076160 sieveRows flagsBase
def tab1230 : ℕ := eval% bytePrefixes bits1230 0 1024
theorem raw1230 : primeBits 8192 10076160 sieveRows flagsBase=bits1230 := by decide +kernel
theorem tabs1230 : tab1230=bytePrefixes bits1230 0 1024 := by decide +kernel
def leaf1230 : CountRange 10076160 10084352 669331 669851 := by
  apply makeRange (bytes:=1024) (mask:=bits1230) (tab:=tab1230) _ tabs1230 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10076160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1230
def bits1231 : ℕ := eval% primeBits 8192 10084352 sieveRows flagsBase
def tab1231 : ℕ := eval% bytePrefixes bits1231 0 1024
theorem raw1231 : primeBits 8192 10084352 sieveRows flagsBase=bits1231 := by decide +kernel
theorem tabs1231 : tab1231=bytePrefixes bits1231 0 1024 := by decide +kernel
def leaf1231 : CountRange 10084352 10092544 669851 670352 := by
  apply makeRange (bytes:=1024) (mask:=bits1231) (tab:=tab1231) _ tabs1231 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10084352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1231
def bits1232 : ℕ := eval% primeBits 8192 10092544 sieveRows flagsBase
def tab1232 : ℕ := eval% bytePrefixes bits1232 0 1024
theorem raw1232 : primeBits 8192 10092544 sieveRows flagsBase=bits1232 := by decide +kernel
theorem tabs1232 : tab1232=bytePrefixes bits1232 0 1024 := by decide +kernel
def leaf1232 : CountRange 10092544 10100736 670352 670871 := by
  apply makeRange (bytes:=1024) (mask:=bits1232) (tab:=tab1232) _ tabs1232 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10092544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1232
def bits1233 : ℕ := eval% primeBits 8192 10100736 sieveRows flagsBase
def tab1233 : ℕ := eval% bytePrefixes bits1233 0 1024
theorem raw1233 : primeBits 8192 10100736 sieveRows flagsBase=bits1233 := by decide +kernel
theorem tabs1233 : tab1233=bytePrefixes bits1233 0 1024 := by decide +kernel
def leaf1233 : CountRange 10100736 10108928 670871 671367 := by
  apply makeRange (bytes:=1024) (mask:=bits1233) (tab:=tab1233) _ tabs1233 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10100736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1233
def bits1234 : ℕ := eval% primeBits 8192 10108928 sieveRows flagsBase
def tab1234 : ℕ := eval% bytePrefixes bits1234 0 1024
theorem raw1234 : primeBits 8192 10108928 sieveRows flagsBase=bits1234 := by decide +kernel
theorem tabs1234 : tab1234=bytePrefixes bits1234 0 1024 := by decide +kernel
def leaf1234 : CountRange 10108928 10117120 671367 671872 := by
  apply makeRange (bytes:=1024) (mask:=bits1234) (tab:=tab1234) _ tabs1234 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10108928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1234
def bits1235 : ℕ := eval% primeBits 8192 10117120 sieveRows flagsBase
def tab1235 : ℕ := eval% bytePrefixes bits1235 0 1024
theorem raw1235 : primeBits 8192 10117120 sieveRows flagsBase=bits1235 := by decide +kernel
theorem tabs1235 : tab1235=bytePrefixes bits1235 0 1024 := by decide +kernel
def leaf1235 : CountRange 10117120 10125312 671872 672389 := by
  apply makeRange (bytes:=1024) (mask:=bits1235) (tab:=tab1235) _ tabs1235 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10117120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1235
def bits1236 : ℕ := eval% primeBits 8192 10125312 sieveRows flagsBase
def tab1236 : ℕ := eval% bytePrefixes bits1236 0 1024
theorem raw1236 : primeBits 8192 10125312 sieveRows flagsBase=bits1236 := by decide +kernel
theorem tabs1236 : tab1236=bytePrefixes bits1236 0 1024 := by decide +kernel
def leaf1236 : CountRange 10125312 10133504 672389 672881 := by
  apply makeRange (bytes:=1024) (mask:=bits1236) (tab:=tab1236) _ tabs1236 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10125312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1236
def bits1237 : ℕ := eval% primeBits 8192 10133504 sieveRows flagsBase
def tab1237 : ℕ := eval% bytePrefixes bits1237 0 1024
theorem raw1237 : primeBits 8192 10133504 sieveRows flagsBase=bits1237 := by decide +kernel
theorem tabs1237 : tab1237=bytePrefixes bits1237 0 1024 := by decide +kernel
def leaf1237 : CountRange 10133504 10141696 672881 673402 := by
  apply makeRange (bytes:=1024) (mask:=bits1237) (tab:=tab1237) _ tabs1237 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10133504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1237
def bits1238 : ℕ := eval% primeBits 8192 10141696 sieveRows flagsBase
def tab1238 : ℕ := eval% bytePrefixes bits1238 0 1024
theorem raw1238 : primeBits 8192 10141696 sieveRows flagsBase=bits1238 := by decide +kernel
theorem tabs1238 : tab1238=bytePrefixes bits1238 0 1024 := by decide +kernel
def leaf1238 : CountRange 10141696 10149888 673402 673921 := by
  apply makeRange (bytes:=1024) (mask:=bits1238) (tab:=tab1238) _ tabs1238 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10141696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1238
def bits1239 : ℕ := eval% primeBits 8192 10149888 sieveRows flagsBase
def tab1239 : ℕ := eval% bytePrefixes bits1239 0 1024
theorem raw1239 : primeBits 8192 10149888 sieveRows flagsBase=bits1239 := by decide +kernel
theorem tabs1239 : tab1239=bytePrefixes bits1239 0 1024 := by decide +kernel
def leaf1239 : CountRange 10149888 10158080 673921 674425 := by
  apply makeRange (bytes:=1024) (mask:=bits1239) (tab:=tab1239) _ tabs1239 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10149888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1239
def bits1240 : ℕ := eval% primeBits 8192 10158080 sieveRows flagsBase
def tab1240 : ℕ := eval% bytePrefixes bits1240 0 1024
theorem raw1240 : primeBits 8192 10158080 sieveRows flagsBase=bits1240 := by decide +kernel
theorem tabs1240 : tab1240=bytePrefixes bits1240 0 1024 := by decide +kernel
def leaf1240 : CountRange 10158080 10166272 674425 674922 := by
  apply makeRange (bytes:=1024) (mask:=bits1240) (tab:=tab1240) _ tabs1240 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10158080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1240
def bits1241 : ℕ := eval% primeBits 8192 10166272 sieveRows flagsBase
def tab1241 : ℕ := eval% bytePrefixes bits1241 0 1024
theorem raw1241 : primeBits 8192 10166272 sieveRows flagsBase=bits1241 := by decide +kernel
theorem tabs1241 : tab1241=bytePrefixes bits1241 0 1024 := by decide +kernel
def leaf1241 : CountRange 10166272 10174464 674922 675424 := by
  apply makeRange (bytes:=1024) (mask:=bits1241) (tab:=tab1241) _ tabs1241 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10166272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1241
def bits1242 : ℕ := eval% primeBits 8192 10174464 sieveRows flagsBase
def tab1242 : ℕ := eval% bytePrefixes bits1242 0 1024
theorem raw1242 : primeBits 8192 10174464 sieveRows flagsBase=bits1242 := by decide +kernel
theorem tabs1242 : tab1242=bytePrefixes bits1242 0 1024 := by decide +kernel
def leaf1242 : CountRange 10174464 10182656 675424 675931 := by
  apply makeRange (bytes:=1024) (mask:=bits1242) (tab:=tab1242) _ tabs1242 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10174464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1242
def bits1243 : ℕ := eval% primeBits 8192 10182656 sieveRows flagsBase
def tab1243 : ℕ := eval% bytePrefixes bits1243 0 1024
theorem raw1243 : primeBits 8192 10182656 sieveRows flagsBase=bits1243 := by decide +kernel
theorem tabs1243 : tab1243=bytePrefixes bits1243 0 1024 := by decide +kernel
def leaf1243 : CountRange 10182656 10190848 675931 676427 := by
  apply makeRange (bytes:=1024) (mask:=bits1243) (tab:=tab1243) _ tabs1243 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10182656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1243
def bits1244 : ℕ := eval% primeBits 8192 10190848 sieveRows flagsBase
def tab1244 : ℕ := eval% bytePrefixes bits1244 0 1024
theorem raw1244 : primeBits 8192 10190848 sieveRows flagsBase=bits1244 := by decide +kernel
theorem tabs1244 : tab1244=bytePrefixes bits1244 0 1024 := by decide +kernel
def leaf1244 : CountRange 10190848 10199040 676427 676916 := by
  apply makeRange (bytes:=1024) (mask:=bits1244) (tab:=tab1244) _ tabs1244 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10190848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1244
def bits1245 : ℕ := eval% primeBits 8192 10199040 sieveRows flagsBase
def tab1245 : ℕ := eval% bytePrefixes bits1245 0 1024
theorem raw1245 : primeBits 8192 10199040 sieveRows flagsBase=bits1245 := by decide +kernel
theorem tabs1245 : tab1245=bytePrefixes bits1245 0 1024 := by decide +kernel
def leaf1245 : CountRange 10199040 10207232 676916 677426 := by
  apply makeRange (bytes:=1024) (mask:=bits1245) (tab:=tab1245) _ tabs1245 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10199040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1245
def bits1246 : ℕ := eval% primeBits 8192 10207232 sieveRows flagsBase
def tab1246 : ℕ := eval% bytePrefixes bits1246 0 1024
theorem raw1246 : primeBits 8192 10207232 sieveRows flagsBase=bits1246 := by decide +kernel
theorem tabs1246 : tab1246=bytePrefixes bits1246 0 1024 := by decide +kernel
def leaf1246 : CountRange 10207232 10215424 677426 677921 := by
  apply makeRange (bytes:=1024) (mask:=bits1246) (tab:=tab1246) _ tabs1246 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10207232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1246
def bits1247 : ℕ := eval% primeBits 8192 10215424 sieveRows flagsBase
def tab1247 : ℕ := eval% bytePrefixes bits1247 0 1024
theorem raw1247 : primeBits 8192 10215424 sieveRows flagsBase=bits1247 := by decide +kernel
theorem tabs1247 : tab1247=bytePrefixes bits1247 0 1024 := by decide +kernel
def leaf1247 : CountRange 10215424 10223616 677921 678426 := by
  apply makeRange (bytes:=1024) (mask:=bits1247) (tab:=tab1247) _ tabs1247 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10215424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1247
def group38 : CountRange 9961472 10223616 662226 678426 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1216 leaf1217) (joinRange leaf1218 leaf1219)) (joinRange (joinRange leaf1220 leaf1221) (joinRange leaf1222 leaf1223))) (joinRange (joinRange (joinRange leaf1224 leaf1225) (joinRange leaf1226 leaf1227)) (joinRange (joinRange leaf1228 leaf1229) (joinRange leaf1230 leaf1231)))) (joinRange (joinRange (joinRange (joinRange leaf1232 leaf1233) (joinRange leaf1234 leaf1235)) (joinRange (joinRange leaf1236 leaf1237) (joinRange leaf1238 leaf1239))) (joinRange (joinRange (joinRange leaf1240 leaf1241) (joinRange leaf1242 leaf1243)) (joinRange (joinRange leaf1244 leaf1245) (joinRange leaf1246 leaf1247)))))
end FiroozCount.R11
