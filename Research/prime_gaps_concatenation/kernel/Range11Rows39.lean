import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1248 : ℕ := eval% primeBits 8192 10223616 sieveRows flagsBase
def tab1248 : ℕ := eval% bytePrefixes bits1248 0 1024
theorem raw1248 : primeBits 8192 10223616 sieveRows flagsBase=bits1248 := by decide +kernel
theorem tabs1248 : tab1248=bytePrefixes bits1248 0 1024 := by decide +kernel
def leaf1248 : CountRange 10223616 10231808 678426 678952 := by
  apply makeRange (bytes:=1024) (mask:=bits1248) (tab:=tab1248) _ tabs1248 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10223616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1248
def bits1249 : ℕ := eval% primeBits 8192 10231808 sieveRows flagsBase
def tab1249 : ℕ := eval% bytePrefixes bits1249 0 1024
theorem raw1249 : primeBits 8192 10231808 sieveRows flagsBase=bits1249 := by decide +kernel
theorem tabs1249 : tab1249=bytePrefixes bits1249 0 1024 := by decide +kernel
def leaf1249 : CountRange 10231808 10240000 678952 679461 := by
  apply makeRange (bytes:=1024) (mask:=bits1249) (tab:=tab1249) _ tabs1249 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10231808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1249
def bits1250 : ℕ := eval% primeBits 8192 10240000 sieveRows flagsBase
def tab1250 : ℕ := eval% bytePrefixes bits1250 0 1024
theorem raw1250 : primeBits 8192 10240000 sieveRows flagsBase=bits1250 := by decide +kernel
theorem tabs1250 : tab1250=bytePrefixes bits1250 0 1024 := by decide +kernel
def leaf1250 : CountRange 10240000 10248192 679461 679957 := by
  apply makeRange (bytes:=1024) (mask:=bits1250) (tab:=tab1250) _ tabs1250 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10240000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1250
def bits1251 : ℕ := eval% primeBits 8192 10248192 sieveRows flagsBase
def tab1251 : ℕ := eval% bytePrefixes bits1251 0 1024
theorem raw1251 : primeBits 8192 10248192 sieveRows flagsBase=bits1251 := by decide +kernel
theorem tabs1251 : tab1251=bytePrefixes bits1251 0 1024 := by decide +kernel
def leaf1251 : CountRange 10248192 10256384 679957 680470 := by
  apply makeRange (bytes:=1024) (mask:=bits1251) (tab:=tab1251) _ tabs1251 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10248192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1251
def bits1252 : ℕ := eval% primeBits 8192 10256384 sieveRows flagsBase
def tab1252 : ℕ := eval% bytePrefixes bits1252 0 1024
theorem raw1252 : primeBits 8192 10256384 sieveRows flagsBase=bits1252 := by decide +kernel
theorem tabs1252 : tab1252=bytePrefixes bits1252 0 1024 := by decide +kernel
def leaf1252 : CountRange 10256384 10264576 680470 680992 := by
  apply makeRange (bytes:=1024) (mask:=bits1252) (tab:=tab1252) _ tabs1252 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10256384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1252
def bits1253 : ℕ := eval% primeBits 8192 10264576 sieveRows flagsBase
def tab1253 : ℕ := eval% bytePrefixes bits1253 0 1024
theorem raw1253 : primeBits 8192 10264576 sieveRows flagsBase=bits1253 := by decide +kernel
theorem tabs1253 : tab1253=bytePrefixes bits1253 0 1024 := by decide +kernel
def leaf1253 : CountRange 10264576 10272768 680992 681498 := by
  apply makeRange (bytes:=1024) (mask:=bits1253) (tab:=tab1253) _ tabs1253 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10264576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1253
def bits1254 : ℕ := eval% primeBits 8192 10272768 sieveRows flagsBase
def tab1254 : ℕ := eval% bytePrefixes bits1254 0 1024
theorem raw1254 : primeBits 8192 10272768 sieveRows flagsBase=bits1254 := by decide +kernel
theorem tabs1254 : tab1254=bytePrefixes bits1254 0 1024 := by decide +kernel
def leaf1254 : CountRange 10272768 10280960 681498 682010 := by
  apply makeRange (bytes:=1024) (mask:=bits1254) (tab:=tab1254) _ tabs1254 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10272768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1254
def bits1255 : ℕ := eval% primeBits 8192 10280960 sieveRows flagsBase
def tab1255 : ℕ := eval% bytePrefixes bits1255 0 1024
theorem raw1255 : primeBits 8192 10280960 sieveRows flagsBase=bits1255 := by decide +kernel
theorem tabs1255 : tab1255=bytePrefixes bits1255 0 1024 := by decide +kernel
def leaf1255 : CountRange 10280960 10289152 682010 682513 := by
  apply makeRange (bytes:=1024) (mask:=bits1255) (tab:=tab1255) _ tabs1255 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10280960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1255
def bits1256 : ℕ := eval% primeBits 8192 10289152 sieveRows flagsBase
def tab1256 : ℕ := eval% bytePrefixes bits1256 0 1024
theorem raw1256 : primeBits 8192 10289152 sieveRows flagsBase=bits1256 := by decide +kernel
theorem tabs1256 : tab1256=bytePrefixes bits1256 0 1024 := by decide +kernel
def leaf1256 : CountRange 10289152 10297344 682513 683017 := by
  apply makeRange (bytes:=1024) (mask:=bits1256) (tab:=tab1256) _ tabs1256 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10289152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1256
def bits1257 : ℕ := eval% primeBits 8192 10297344 sieveRows flagsBase
def tab1257 : ℕ := eval% bytePrefixes bits1257 0 1024
theorem raw1257 : primeBits 8192 10297344 sieveRows flagsBase=bits1257 := by decide +kernel
theorem tabs1257 : tab1257=bytePrefixes bits1257 0 1024 := by decide +kernel
def leaf1257 : CountRange 10297344 10305536 683017 683511 := by
  apply makeRange (bytes:=1024) (mask:=bits1257) (tab:=tab1257) _ tabs1257 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10297344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1257
def bits1258 : ℕ := eval% primeBits 8192 10305536 sieveRows flagsBase
def tab1258 : ℕ := eval% bytePrefixes bits1258 0 1024
theorem raw1258 : primeBits 8192 10305536 sieveRows flagsBase=bits1258 := by decide +kernel
theorem tabs1258 : tab1258=bytePrefixes bits1258 0 1024 := by decide +kernel
def leaf1258 : CountRange 10305536 10313728 683511 684001 := by
  apply makeRange (bytes:=1024) (mask:=bits1258) (tab:=tab1258) _ tabs1258 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10305536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1258
def bits1259 : ℕ := eval% primeBits 8192 10313728 sieveRows flagsBase
def tab1259 : ℕ := eval% bytePrefixes bits1259 0 1024
theorem raw1259 : primeBits 8192 10313728 sieveRows flagsBase=bits1259 := by decide +kernel
theorem tabs1259 : tab1259=bytePrefixes bits1259 0 1024 := by decide +kernel
def leaf1259 : CountRange 10313728 10321920 684001 684518 := by
  apply makeRange (bytes:=1024) (mask:=bits1259) (tab:=tab1259) _ tabs1259 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10313728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1259
def bits1260 : ℕ := eval% primeBits 8192 10321920 sieveRows flagsBase
def tab1260 : ℕ := eval% bytePrefixes bits1260 0 1024
theorem raw1260 : primeBits 8192 10321920 sieveRows flagsBase=bits1260 := by decide +kernel
theorem tabs1260 : tab1260=bytePrefixes bits1260 0 1024 := by decide +kernel
def leaf1260 : CountRange 10321920 10330112 684518 685041 := by
  apply makeRange (bytes:=1024) (mask:=bits1260) (tab:=tab1260) _ tabs1260 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10321920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1260
def bits1261 : ℕ := eval% primeBits 8192 10330112 sieveRows flagsBase
def tab1261 : ℕ := eval% bytePrefixes bits1261 0 1024
theorem raw1261 : primeBits 8192 10330112 sieveRows flagsBase=bits1261 := by decide +kernel
theorem tabs1261 : tab1261=bytePrefixes bits1261 0 1024 := by decide +kernel
def leaf1261 : CountRange 10330112 10338304 685041 685553 := by
  apply makeRange (bytes:=1024) (mask:=bits1261) (tab:=tab1261) _ tabs1261 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10330112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1261
def bits1262 : ℕ := eval% primeBits 8192 10338304 sieveRows flagsBase
def tab1262 : ℕ := eval% bytePrefixes bits1262 0 1024
theorem raw1262 : primeBits 8192 10338304 sieveRows flagsBase=bits1262 := by decide +kernel
theorem tabs1262 : tab1262=bytePrefixes bits1262 0 1024 := by decide +kernel
def leaf1262 : CountRange 10338304 10346496 685553 686043 := by
  apply makeRange (bytes:=1024) (mask:=bits1262) (tab:=tab1262) _ tabs1262 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10338304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1262
def bits1263 : ℕ := eval% primeBits 8192 10346496 sieveRows flagsBase
def tab1263 : ℕ := eval% bytePrefixes bits1263 0 1024
theorem raw1263 : primeBits 8192 10346496 sieveRows flagsBase=bits1263 := by decide +kernel
theorem tabs1263 : tab1263=bytePrefixes bits1263 0 1024 := by decide +kernel
def leaf1263 : CountRange 10346496 10354688 686043 686547 := by
  apply makeRange (bytes:=1024) (mask:=bits1263) (tab:=tab1263) _ tabs1263 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10346496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1263
def bits1264 : ℕ := eval% primeBits 8192 10354688 sieveRows flagsBase
def tab1264 : ℕ := eval% bytePrefixes bits1264 0 1024
theorem raw1264 : primeBits 8192 10354688 sieveRows flagsBase=bits1264 := by decide +kernel
theorem tabs1264 : tab1264=bytePrefixes bits1264 0 1024 := by decide +kernel
def leaf1264 : CountRange 10354688 10362880 686547 687063 := by
  apply makeRange (bytes:=1024) (mask:=bits1264) (tab:=tab1264) _ tabs1264 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10354688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1264
def bits1265 : ℕ := eval% primeBits 8192 10362880 sieveRows flagsBase
def tab1265 : ℕ := eval% bytePrefixes bits1265 0 1024
theorem raw1265 : primeBits 8192 10362880 sieveRows flagsBase=bits1265 := by decide +kernel
theorem tabs1265 : tab1265=bytePrefixes bits1265 0 1024 := by decide +kernel
def leaf1265 : CountRange 10362880 10371072 687063 687583 := by
  apply makeRange (bytes:=1024) (mask:=bits1265) (tab:=tab1265) _ tabs1265 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10362880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1265
def bits1266 : ℕ := eval% primeBits 8192 10371072 sieveRows flagsBase
def tab1266 : ℕ := eval% bytePrefixes bits1266 0 1024
theorem raw1266 : primeBits 8192 10371072 sieveRows flagsBase=bits1266 := by decide +kernel
theorem tabs1266 : tab1266=bytePrefixes bits1266 0 1024 := by decide +kernel
def leaf1266 : CountRange 10371072 10379264 687583 688070 := by
  apply makeRange (bytes:=1024) (mask:=bits1266) (tab:=tab1266) _ tabs1266 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10371072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1266
def bits1267 : ℕ := eval% primeBits 8192 10379264 sieveRows flagsBase
def tab1267 : ℕ := eval% bytePrefixes bits1267 0 1024
theorem raw1267 : primeBits 8192 10379264 sieveRows flagsBase=bits1267 := by decide +kernel
theorem tabs1267 : tab1267=bytePrefixes bits1267 0 1024 := by decide +kernel
def leaf1267 : CountRange 10379264 10387456 688070 688588 := by
  apply makeRange (bytes:=1024) (mask:=bits1267) (tab:=tab1267) _ tabs1267 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10379264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1267
def bits1268 : ℕ := eval% primeBits 8192 10387456 sieveRows flagsBase
def tab1268 : ℕ := eval% bytePrefixes bits1268 0 1024
theorem raw1268 : primeBits 8192 10387456 sieveRows flagsBase=bits1268 := by decide +kernel
theorem tabs1268 : tab1268=bytePrefixes bits1268 0 1024 := by decide +kernel
def leaf1268 : CountRange 10387456 10395648 688588 689104 := by
  apply makeRange (bytes:=1024) (mask:=bits1268) (tab:=tab1268) _ tabs1268 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10387456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1268
def bits1269 : ℕ := eval% primeBits 8192 10395648 sieveRows flagsBase
def tab1269 : ℕ := eval% bytePrefixes bits1269 0 1024
theorem raw1269 : primeBits 8192 10395648 sieveRows flagsBase=bits1269 := by decide +kernel
theorem tabs1269 : tab1269=bytePrefixes bits1269 0 1024 := by decide +kernel
def leaf1269 : CountRange 10395648 10403840 689104 689632 := by
  apply makeRange (bytes:=1024) (mask:=bits1269) (tab:=tab1269) _ tabs1269 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10395648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1269
def bits1270 : ℕ := eval% primeBits 8192 10403840 sieveRows flagsBase
def tab1270 : ℕ := eval% bytePrefixes bits1270 0 1024
theorem raw1270 : primeBits 8192 10403840 sieveRows flagsBase=bits1270 := by decide +kernel
theorem tabs1270 : tab1270=bytePrefixes bits1270 0 1024 := by decide +kernel
def leaf1270 : CountRange 10403840 10412032 689632 690123 := by
  apply makeRange (bytes:=1024) (mask:=bits1270) (tab:=tab1270) _ tabs1270 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10403840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1270
def bits1271 : ℕ := eval% primeBits 8192 10412032 sieveRows flagsBase
def tab1271 : ℕ := eval% bytePrefixes bits1271 0 1024
theorem raw1271 : primeBits 8192 10412032 sieveRows flagsBase=bits1271 := by decide +kernel
theorem tabs1271 : tab1271=bytePrefixes bits1271 0 1024 := by decide +kernel
def leaf1271 : CountRange 10412032 10420224 690123 690646 := by
  apply makeRange (bytes:=1024) (mask:=bits1271) (tab:=tab1271) _ tabs1271 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10412032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1271
def bits1272 : ℕ := eval% primeBits 8192 10420224 sieveRows flagsBase
def tab1272 : ℕ := eval% bytePrefixes bits1272 0 1024
theorem raw1272 : primeBits 8192 10420224 sieveRows flagsBase=bits1272 := by decide +kernel
theorem tabs1272 : tab1272=bytePrefixes bits1272 0 1024 := by decide +kernel
def leaf1272 : CountRange 10420224 10428416 690646 691148 := by
  apply makeRange (bytes:=1024) (mask:=bits1272) (tab:=tab1272) _ tabs1272 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10420224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1272
def bits1273 : ℕ := eval% primeBits 8192 10428416 sieveRows flagsBase
def tab1273 : ℕ := eval% bytePrefixes bits1273 0 1024
theorem raw1273 : primeBits 8192 10428416 sieveRows flagsBase=bits1273 := by decide +kernel
theorem tabs1273 : tab1273=bytePrefixes bits1273 0 1024 := by decide +kernel
def leaf1273 : CountRange 10428416 10436608 691148 691663 := by
  apply makeRange (bytes:=1024) (mask:=bits1273) (tab:=tab1273) _ tabs1273 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10428416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1273
def bits1274 : ℕ := eval% primeBits 8192 10436608 sieveRows flagsBase
def tab1274 : ℕ := eval% bytePrefixes bits1274 0 1024
theorem raw1274 : primeBits 8192 10436608 sieveRows flagsBase=bits1274 := by decide +kernel
theorem tabs1274 : tab1274=bytePrefixes bits1274 0 1024 := by decide +kernel
def leaf1274 : CountRange 10436608 10444800 691663 692159 := by
  apply makeRange (bytes:=1024) (mask:=bits1274) (tab:=tab1274) _ tabs1274 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10436608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1274
def bits1275 : ℕ := eval% primeBits 8192 10444800 sieveRows flagsBase
def tab1275 : ℕ := eval% bytePrefixes bits1275 0 1024
theorem raw1275 : primeBits 8192 10444800 sieveRows flagsBase=bits1275 := by decide +kernel
theorem tabs1275 : tab1275=bytePrefixes bits1275 0 1024 := by decide +kernel
def leaf1275 : CountRange 10444800 10452992 692159 692668 := by
  apply makeRange (bytes:=1024) (mask:=bits1275) (tab:=tab1275) _ tabs1275 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10444800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1275
def bits1276 : ℕ := eval% primeBits 8192 10452992 sieveRows flagsBase
def tab1276 : ℕ := eval% bytePrefixes bits1276 0 1024
theorem raw1276 : primeBits 8192 10452992 sieveRows flagsBase=bits1276 := by decide +kernel
theorem tabs1276 : tab1276=bytePrefixes bits1276 0 1024 := by decide +kernel
def leaf1276 : CountRange 10452992 10461184 692668 693176 := by
  apply makeRange (bytes:=1024) (mask:=bits1276) (tab:=tab1276) _ tabs1276 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10452992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1276
def bits1277 : ℕ := eval% primeBits 8192 10461184 sieveRows flagsBase
def tab1277 : ℕ := eval% bytePrefixes bits1277 0 1024
theorem raw1277 : primeBits 8192 10461184 sieveRows flagsBase=bits1277 := by decide +kernel
theorem tabs1277 : tab1277=bytePrefixes bits1277 0 1024 := by decide +kernel
def leaf1277 : CountRange 10461184 10469376 693176 693707 := by
  apply makeRange (bytes:=1024) (mask:=bits1277) (tab:=tab1277) _ tabs1277 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10461184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1277
def bits1278 : ℕ := eval% primeBits 8192 10469376 sieveRows flagsBase
def tab1278 : ℕ := eval% bytePrefixes bits1278 0 1024
theorem raw1278 : primeBits 8192 10469376 sieveRows flagsBase=bits1278 := by decide +kernel
theorem tabs1278 : tab1278=bytePrefixes bits1278 0 1024 := by decide +kernel
def leaf1278 : CountRange 10469376 10477568 693707 694217 := by
  apply makeRange (bytes:=1024) (mask:=bits1278) (tab:=tab1278) _ tabs1278 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10469376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1278
def bits1279 : ℕ := eval% primeBits 8192 10477568 sieveRows flagsBase
def tab1279 : ℕ := eval% bytePrefixes bits1279 0 1024
theorem raw1279 : primeBits 8192 10477568 sieveRows flagsBase=bits1279 := by decide +kernel
theorem tabs1279 : tab1279=bytePrefixes bits1279 0 1024 := by decide +kernel
def leaf1279 : CountRange 10477568 10485760 694217 694716 := by
  apply makeRange (bytes:=1024) (mask:=bits1279) (tab:=tab1279) _ tabs1279 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10477568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1279
def group39 : CountRange 10223616 10485760 678426 694716 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1248 leaf1249) (joinRange leaf1250 leaf1251)) (joinRange (joinRange leaf1252 leaf1253) (joinRange leaf1254 leaf1255))) (joinRange (joinRange (joinRange leaf1256 leaf1257) (joinRange leaf1258 leaf1259)) (joinRange (joinRange leaf1260 leaf1261) (joinRange leaf1262 leaf1263)))) (joinRange (joinRange (joinRange (joinRange leaf1264 leaf1265) (joinRange leaf1266 leaf1267)) (joinRange (joinRange leaf1268 leaf1269) (joinRange leaf1270 leaf1271))) (joinRange (joinRange (joinRange leaf1272 leaf1273) (joinRange leaf1274 leaf1275)) (joinRange (joinRange leaf1276 leaf1277) (joinRange leaf1278 leaf1279)))))
end FiroozCount.R11
