import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1280 : ℕ := eval% primeBits 8192 10485760 sieveRows flagsBase
def tab1280 : ℕ := eval% bytePrefixes bits1280 0 1024
theorem raw1280 : primeBits 8192 10485760 sieveRows flagsBase=bits1280 := by decide +kernel
theorem tabs1280 : tab1280=bytePrefixes bits1280 0 1024 := by decide +kernel
def leaf1280 : CountRange 10485760 10493952 694716 695238 := by
  apply makeRange (bytes:=1024) (mask:=bits1280) (tab:=tab1280) _ tabs1280 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10485760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1280
def bits1281 : ℕ := eval% primeBits 8192 10493952 sieveRows flagsBase
def tab1281 : ℕ := eval% bytePrefixes bits1281 0 1024
theorem raw1281 : primeBits 8192 10493952 sieveRows flagsBase=bits1281 := by decide +kernel
theorem tabs1281 : tab1281=bytePrefixes bits1281 0 1024 := by decide +kernel
def leaf1281 : CountRange 10493952 10502144 695238 695742 := by
  apply makeRange (bytes:=1024) (mask:=bits1281) (tab:=tab1281) _ tabs1281 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10493952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1281
def bits1282 : ℕ := eval% primeBits 8192 10502144 sieveRows flagsBase
def tab1282 : ℕ := eval% bytePrefixes bits1282 0 1024
theorem raw1282 : primeBits 8192 10502144 sieveRows flagsBase=bits1282 := by decide +kernel
theorem tabs1282 : tab1282=bytePrefixes bits1282 0 1024 := by decide +kernel
def leaf1282 : CountRange 10502144 10510336 695742 696256 := by
  apply makeRange (bytes:=1024) (mask:=bits1282) (tab:=tab1282) _ tabs1282 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10502144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1282
def bits1283 : ℕ := eval% primeBits 8192 10510336 sieveRows flagsBase
def tab1283 : ℕ := eval% bytePrefixes bits1283 0 1024
theorem raw1283 : primeBits 8192 10510336 sieveRows flagsBase=bits1283 := by decide +kernel
theorem tabs1283 : tab1283=bytePrefixes bits1283 0 1024 := by decide +kernel
def leaf1283 : CountRange 10510336 10518528 696256 696756 := by
  apply makeRange (bytes:=1024) (mask:=bits1283) (tab:=tab1283) _ tabs1283 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10510336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1283
def bits1284 : ℕ := eval% primeBits 8192 10518528 sieveRows flagsBase
def tab1284 : ℕ := eval% bytePrefixes bits1284 0 1024
theorem raw1284 : primeBits 8192 10518528 sieveRows flagsBase=bits1284 := by decide +kernel
theorem tabs1284 : tab1284=bytePrefixes bits1284 0 1024 := by decide +kernel
def leaf1284 : CountRange 10518528 10526720 696756 697262 := by
  apply makeRange (bytes:=1024) (mask:=bits1284) (tab:=tab1284) _ tabs1284 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10518528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1284
def bits1285 : ℕ := eval% primeBits 8192 10526720 sieveRows flagsBase
def tab1285 : ℕ := eval% bytePrefixes bits1285 0 1024
theorem raw1285 : primeBits 8192 10526720 sieveRows flagsBase=bits1285 := by decide +kernel
theorem tabs1285 : tab1285=bytePrefixes bits1285 0 1024 := by decide +kernel
def leaf1285 : CountRange 10526720 10534912 697262 697748 := by
  apply makeRange (bytes:=1024) (mask:=bits1285) (tab:=tab1285) _ tabs1285 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10526720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1285
def bits1286 : ℕ := eval% primeBits 8192 10534912 sieveRows flagsBase
def tab1286 : ℕ := eval% bytePrefixes bits1286 0 1024
theorem raw1286 : primeBits 8192 10534912 sieveRows flagsBase=bits1286 := by decide +kernel
theorem tabs1286 : tab1286=bytePrefixes bits1286 0 1024 := by decide +kernel
def leaf1286 : CountRange 10534912 10543104 697748 698254 := by
  apply makeRange (bytes:=1024) (mask:=bits1286) (tab:=tab1286) _ tabs1286 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10534912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1286
def bits1287 : ℕ := eval% primeBits 8192 10543104 sieveRows flagsBase
def tab1287 : ℕ := eval% bytePrefixes bits1287 0 1024
theorem raw1287 : primeBits 8192 10543104 sieveRows flagsBase=bits1287 := by decide +kernel
theorem tabs1287 : tab1287=bytePrefixes bits1287 0 1024 := by decide +kernel
def leaf1287 : CountRange 10543104 10551296 698254 698782 := by
  apply makeRange (bytes:=1024) (mask:=bits1287) (tab:=tab1287) _ tabs1287 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10543104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1287
def bits1288 : ℕ := eval% primeBits 8192 10551296 sieveRows flagsBase
def tab1288 : ℕ := eval% bytePrefixes bits1288 0 1024
theorem raw1288 : primeBits 8192 10551296 sieveRows flagsBase=bits1288 := by decide +kernel
theorem tabs1288 : tab1288=bytePrefixes bits1288 0 1024 := by decide +kernel
def leaf1288 : CountRange 10551296 10559488 698782 699289 := by
  apply makeRange (bytes:=1024) (mask:=bits1288) (tab:=tab1288) _ tabs1288 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10551296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1288
def bits1289 : ℕ := eval% primeBits 8192 10559488 sieveRows flagsBase
def tab1289 : ℕ := eval% bytePrefixes bits1289 0 1024
theorem raw1289 : primeBits 8192 10559488 sieveRows flagsBase=bits1289 := by decide +kernel
theorem tabs1289 : tab1289=bytePrefixes bits1289 0 1024 := by decide +kernel
def leaf1289 : CountRange 10559488 10567680 699289 699810 := by
  apply makeRange (bytes:=1024) (mask:=bits1289) (tab:=tab1289) _ tabs1289 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10559488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1289
def bits1290 : ℕ := eval% primeBits 8192 10567680 sieveRows flagsBase
def tab1290 : ℕ := eval% bytePrefixes bits1290 0 1024
theorem raw1290 : primeBits 8192 10567680 sieveRows flagsBase=bits1290 := by decide +kernel
theorem tabs1290 : tab1290=bytePrefixes bits1290 0 1024 := by decide +kernel
def leaf1290 : CountRange 10567680 10575872 699810 700302 := by
  apply makeRange (bytes:=1024) (mask:=bits1290) (tab:=tab1290) _ tabs1290 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10567680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1290
def bits1291 : ℕ := eval% primeBits 8192 10575872 sieveRows flagsBase
def tab1291 : ℕ := eval% bytePrefixes bits1291 0 1024
theorem raw1291 : primeBits 8192 10575872 sieveRows flagsBase=bits1291 := by decide +kernel
theorem tabs1291 : tab1291=bytePrefixes bits1291 0 1024 := by decide +kernel
def leaf1291 : CountRange 10575872 10584064 700302 700802 := by
  apply makeRange (bytes:=1024) (mask:=bits1291) (tab:=tab1291) _ tabs1291 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10575872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1291
def bits1292 : ℕ := eval% primeBits 8192 10584064 sieveRows flagsBase
def tab1292 : ℕ := eval% bytePrefixes bits1292 0 1024
theorem raw1292 : primeBits 8192 10584064 sieveRows flagsBase=bits1292 := by decide +kernel
theorem tabs1292 : tab1292=bytePrefixes bits1292 0 1024 := by decide +kernel
def leaf1292 : CountRange 10584064 10592256 700802 701305 := by
  apply makeRange (bytes:=1024) (mask:=bits1292) (tab:=tab1292) _ tabs1292 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10584064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1292
def bits1293 : ℕ := eval% primeBits 8192 10592256 sieveRows flagsBase
def tab1293 : ℕ := eval% bytePrefixes bits1293 0 1024
theorem raw1293 : primeBits 8192 10592256 sieveRows flagsBase=bits1293 := by decide +kernel
theorem tabs1293 : tab1293=bytePrefixes bits1293 0 1024 := by decide +kernel
def leaf1293 : CountRange 10592256 10600448 701305 701815 := by
  apply makeRange (bytes:=1024) (mask:=bits1293) (tab:=tab1293) _ tabs1293 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10592256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1293
def bits1294 : ℕ := eval% primeBits 8192 10600448 sieveRows flagsBase
def tab1294 : ℕ := eval% bytePrefixes bits1294 0 1024
theorem raw1294 : primeBits 8192 10600448 sieveRows flagsBase=bits1294 := by decide +kernel
theorem tabs1294 : tab1294=bytePrefixes bits1294 0 1024 := by decide +kernel
def leaf1294 : CountRange 10600448 10608640 701815 702320 := by
  apply makeRange (bytes:=1024) (mask:=bits1294) (tab:=tab1294) _ tabs1294 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10600448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1294
def bits1295 : ℕ := eval% primeBits 8192 10608640 sieveRows flagsBase
def tab1295 : ℕ := eval% bytePrefixes bits1295 0 1024
theorem raw1295 : primeBits 8192 10608640 sieveRows flagsBase=bits1295 := by decide +kernel
theorem tabs1295 : tab1295=bytePrefixes bits1295 0 1024 := by decide +kernel
def leaf1295 : CountRange 10608640 10616832 702320 702826 := by
  apply makeRange (bytes:=1024) (mask:=bits1295) (tab:=tab1295) _ tabs1295 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10608640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1295
def bits1296 : ℕ := eval% primeBits 8192 10616832 sieveRows flagsBase
def tab1296 : ℕ := eval% bytePrefixes bits1296 0 1024
theorem raw1296 : primeBits 8192 10616832 sieveRows flagsBase=bits1296 := by decide +kernel
theorem tabs1296 : tab1296=bytePrefixes bits1296 0 1024 := by decide +kernel
def leaf1296 : CountRange 10616832 10625024 702826 703329 := by
  apply makeRange (bytes:=1024) (mask:=bits1296) (tab:=tab1296) _ tabs1296 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10616832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1296
def bits1297 : ℕ := eval% primeBits 8192 10625024 sieveRows flagsBase
def tab1297 : ℕ := eval% bytePrefixes bits1297 0 1024
theorem raw1297 : primeBits 8192 10625024 sieveRows flagsBase=bits1297 := by decide +kernel
theorem tabs1297 : tab1297=bytePrefixes bits1297 0 1024 := by decide +kernel
def leaf1297 : CountRange 10625024 10633216 703329 703836 := by
  apply makeRange (bytes:=1024) (mask:=bits1297) (tab:=tab1297) _ tabs1297 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10625024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1297
def bits1298 : ℕ := eval% primeBits 8192 10633216 sieveRows flagsBase
def tab1298 : ℕ := eval% bytePrefixes bits1298 0 1024
theorem raw1298 : primeBits 8192 10633216 sieveRows flagsBase=bits1298 := by decide +kernel
theorem tabs1298 : tab1298=bytePrefixes bits1298 0 1024 := by decide +kernel
def leaf1298 : CountRange 10633216 10641408 703836 704344 := by
  apply makeRange (bytes:=1024) (mask:=bits1298) (tab:=tab1298) _ tabs1298 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10633216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1298
def bits1299 : ℕ := eval% primeBits 8192 10641408 sieveRows flagsBase
def tab1299 : ℕ := eval% bytePrefixes bits1299 0 1024
theorem raw1299 : primeBits 8192 10641408 sieveRows flagsBase=bits1299 := by decide +kernel
theorem tabs1299 : tab1299=bytePrefixes bits1299 0 1024 := by decide +kernel
def leaf1299 : CountRange 10641408 10649600 704344 704869 := by
  apply makeRange (bytes:=1024) (mask:=bits1299) (tab:=tab1299) _ tabs1299 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10641408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1299
def bits1300 : ℕ := eval% primeBits 8192 10649600 sieveRows flagsBase
def tab1300 : ℕ := eval% bytePrefixes bits1300 0 1024
theorem raw1300 : primeBits 8192 10649600 sieveRows flagsBase=bits1300 := by decide +kernel
theorem tabs1300 : tab1300=bytePrefixes bits1300 0 1024 := by decide +kernel
def leaf1300 : CountRange 10649600 10657792 704869 705360 := by
  apply makeRange (bytes:=1024) (mask:=bits1300) (tab:=tab1300) _ tabs1300 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10649600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1300
def bits1301 : ℕ := eval% primeBits 8192 10657792 sieveRows flagsBase
def tab1301 : ℕ := eval% bytePrefixes bits1301 0 1024
theorem raw1301 : primeBits 8192 10657792 sieveRows flagsBase=bits1301 := by decide +kernel
theorem tabs1301 : tab1301=bytePrefixes bits1301 0 1024 := by decide +kernel
def leaf1301 : CountRange 10657792 10665984 705360 705868 := by
  apply makeRange (bytes:=1024) (mask:=bits1301) (tab:=tab1301) _ tabs1301 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10657792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1301
def bits1302 : ℕ := eval% primeBits 8192 10665984 sieveRows flagsBase
def tab1302 : ℕ := eval% bytePrefixes bits1302 0 1024
theorem raw1302 : primeBits 8192 10665984 sieveRows flagsBase=bits1302 := by decide +kernel
theorem tabs1302 : tab1302=bytePrefixes bits1302 0 1024 := by decide +kernel
def leaf1302 : CountRange 10665984 10674176 705868 706401 := by
  apply makeRange (bytes:=1024) (mask:=bits1302) (tab:=tab1302) _ tabs1302 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10665984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1302
def bits1303 : ℕ := eval% primeBits 8192 10674176 sieveRows flagsBase
def tab1303 : ℕ := eval% bytePrefixes bits1303 0 1024
theorem raw1303 : primeBits 8192 10674176 sieveRows flagsBase=bits1303 := by decide +kernel
theorem tabs1303 : tab1303=bytePrefixes bits1303 0 1024 := by decide +kernel
def leaf1303 : CountRange 10674176 10682368 706401 706919 := by
  apply makeRange (bytes:=1024) (mask:=bits1303) (tab:=tab1303) _ tabs1303 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10674176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1303
def bits1304 : ℕ := eval% primeBits 8192 10682368 sieveRows flagsBase
def tab1304 : ℕ := eval% bytePrefixes bits1304 0 1024
theorem raw1304 : primeBits 8192 10682368 sieveRows flagsBase=bits1304 := by decide +kernel
theorem tabs1304 : tab1304=bytePrefixes bits1304 0 1024 := by decide +kernel
def leaf1304 : CountRange 10682368 10690560 706919 707428 := by
  apply makeRange (bytes:=1024) (mask:=bits1304) (tab:=tab1304) _ tabs1304 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10682368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1304
def bits1305 : ℕ := eval% primeBits 8192 10690560 sieveRows flagsBase
def tab1305 : ℕ := eval% bytePrefixes bits1305 0 1024
theorem raw1305 : primeBits 8192 10690560 sieveRows flagsBase=bits1305 := by decide +kernel
theorem tabs1305 : tab1305=bytePrefixes bits1305 0 1024 := by decide +kernel
def leaf1305 : CountRange 10690560 10698752 707428 707937 := by
  apply makeRange (bytes:=1024) (mask:=bits1305) (tab:=tab1305) _ tabs1305 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10690560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1305
def bits1306 : ℕ := eval% primeBits 8192 10698752 sieveRows flagsBase
def tab1306 : ℕ := eval% bytePrefixes bits1306 0 1024
theorem raw1306 : primeBits 8192 10698752 sieveRows flagsBase=bits1306 := by decide +kernel
theorem tabs1306 : tab1306=bytePrefixes bits1306 0 1024 := by decide +kernel
def leaf1306 : CountRange 10698752 10706944 707937 708445 := by
  apply makeRange (bytes:=1024) (mask:=bits1306) (tab:=tab1306) _ tabs1306 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10698752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1306
def bits1307 : ℕ := eval% primeBits 8192 10706944 sieveRows flagsBase
def tab1307 : ℕ := eval% bytePrefixes bits1307 0 1024
theorem raw1307 : primeBits 8192 10706944 sieveRows flagsBase=bits1307 := by decide +kernel
theorem tabs1307 : tab1307=bytePrefixes bits1307 0 1024 := by decide +kernel
def leaf1307 : CountRange 10706944 10715136 708445 708964 := by
  apply makeRange (bytes:=1024) (mask:=bits1307) (tab:=tab1307) _ tabs1307 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10706944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1307
def bits1308 : ℕ := eval% primeBits 8192 10715136 sieveRows flagsBase
def tab1308 : ℕ := eval% bytePrefixes bits1308 0 1024
theorem raw1308 : primeBits 8192 10715136 sieveRows flagsBase=bits1308 := by decide +kernel
theorem tabs1308 : tab1308=bytePrefixes bits1308 0 1024 := by decide +kernel
def leaf1308 : CountRange 10715136 10723328 708964 709478 := by
  apply makeRange (bytes:=1024) (mask:=bits1308) (tab:=tab1308) _ tabs1308 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10715136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1308
def bits1309 : ℕ := eval% primeBits 8192 10723328 sieveRows flagsBase
def tab1309 : ℕ := eval% bytePrefixes bits1309 0 1024
theorem raw1309 : primeBits 8192 10723328 sieveRows flagsBase=bits1309 := by decide +kernel
theorem tabs1309 : tab1309=bytePrefixes bits1309 0 1024 := by decide +kernel
def leaf1309 : CountRange 10723328 10731520 709478 709967 := by
  apply makeRange (bytes:=1024) (mask:=bits1309) (tab:=tab1309) _ tabs1309 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10723328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1309
def bits1310 : ℕ := eval% primeBits 8192 10731520 sieveRows flagsBase
def tab1310 : ℕ := eval% bytePrefixes bits1310 0 1024
theorem raw1310 : primeBits 8192 10731520 sieveRows flagsBase=bits1310 := by decide +kernel
theorem tabs1310 : tab1310=bytePrefixes bits1310 0 1024 := by decide +kernel
def leaf1310 : CountRange 10731520 10739712 709967 710472 := by
  apply makeRange (bytes:=1024) (mask:=bits1310) (tab:=tab1310) _ tabs1310 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10731520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1310
def bits1311 : ℕ := eval% primeBits 8192 10739712 sieveRows flagsBase
def tab1311 : ℕ := eval% bytePrefixes bits1311 0 1024
theorem raw1311 : primeBits 8192 10739712 sieveRows flagsBase=bits1311 := by decide +kernel
theorem tabs1311 : tab1311=bytePrefixes bits1311 0 1024 := by decide +kernel
def leaf1311 : CountRange 10739712 10747904 710472 710976 := by
  apply makeRange (bytes:=1024) (mask:=bits1311) (tab:=tab1311) _ tabs1311 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=10739712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1311
def group40 : CountRange 10485760 10747904 694716 710976 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1280 leaf1281) (joinRange leaf1282 leaf1283)) (joinRange (joinRange leaf1284 leaf1285) (joinRange leaf1286 leaf1287))) (joinRange (joinRange (joinRange leaf1288 leaf1289) (joinRange leaf1290 leaf1291)) (joinRange (joinRange leaf1292 leaf1293) (joinRange leaf1294 leaf1295)))) (joinRange (joinRange (joinRange (joinRange leaf1296 leaf1297) (joinRange leaf1298 leaf1299)) (joinRange (joinRange leaf1300 leaf1301) (joinRange leaf1302 leaf1303))) (joinRange (joinRange (joinRange leaf1304 leaf1305) (joinRange leaf1306 leaf1307)) (joinRange (joinRange leaf1308 leaf1309) (joinRange leaf1310 leaf1311)))))
end FiroozCount.R11
