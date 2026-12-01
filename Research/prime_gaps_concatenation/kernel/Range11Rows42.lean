import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1344 : ℕ := eval% primeBits 8192 11010048 sieveRows flagsBase
def tab1344 : ℕ := eval% bytePrefixes bits1344 0 1024
theorem raw1344 : primeBits 8192 11010048 sieveRows flagsBase=bits1344 := by decide +kernel
theorem tabs1344 : tab1344=bytePrefixes bits1344 0 1024 := by decide +kernel
def leaf1344 : CountRange 11010048 11018240 727128 727616 := by
  apply makeRange (bytes:=1024) (mask:=bits1344) (tab:=tab1344) _ tabs1344 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11010048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1344
def bits1345 : ℕ := eval% primeBits 8192 11018240 sieveRows flagsBase
def tab1345 : ℕ := eval% bytePrefixes bits1345 0 1024
theorem raw1345 : primeBits 8192 11018240 sieveRows flagsBase=bits1345 := by decide +kernel
theorem tabs1345 : tab1345=bytePrefixes bits1345 0 1024 := by decide +kernel
def leaf1345 : CountRange 11018240 11026432 727616 728126 := by
  apply makeRange (bytes:=1024) (mask:=bits1345) (tab:=tab1345) _ tabs1345 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11018240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1345
def bits1346 : ℕ := eval% primeBits 8192 11026432 sieveRows flagsBase
def tab1346 : ℕ := eval% bytePrefixes bits1346 0 1024
theorem raw1346 : primeBits 8192 11026432 sieveRows flagsBase=bits1346 := by decide +kernel
theorem tabs1346 : tab1346=bytePrefixes bits1346 0 1024 := by decide +kernel
def leaf1346 : CountRange 11026432 11034624 728126 728626 := by
  apply makeRange (bytes:=1024) (mask:=bits1346) (tab:=tab1346) _ tabs1346 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11026432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1346
def bits1347 : ℕ := eval% primeBits 8192 11034624 sieveRows flagsBase
def tab1347 : ℕ := eval% bytePrefixes bits1347 0 1024
theorem raw1347 : primeBits 8192 11034624 sieveRows flagsBase=bits1347 := by decide +kernel
theorem tabs1347 : tab1347=bytePrefixes bits1347 0 1024 := by decide +kernel
def leaf1347 : CountRange 11034624 11042816 728626 729131 := by
  apply makeRange (bytes:=1024) (mask:=bits1347) (tab:=tab1347) _ tabs1347 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11034624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1347
def bits1348 : ℕ := eval% primeBits 8192 11042816 sieveRows flagsBase
def tab1348 : ℕ := eval% bytePrefixes bits1348 0 1024
theorem raw1348 : primeBits 8192 11042816 sieveRows flagsBase=bits1348 := by decide +kernel
theorem tabs1348 : tab1348=bytePrefixes bits1348 0 1024 := by decide +kernel
def leaf1348 : CountRange 11042816 11051008 729131 729644 := by
  apply makeRange (bytes:=1024) (mask:=bits1348) (tab:=tab1348) _ tabs1348 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11042816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1348
def bits1349 : ℕ := eval% primeBits 8192 11051008 sieveRows flagsBase
def tab1349 : ℕ := eval% bytePrefixes bits1349 0 1024
theorem raw1349 : primeBits 8192 11051008 sieveRows flagsBase=bits1349 := by decide +kernel
theorem tabs1349 : tab1349=bytePrefixes bits1349 0 1024 := by decide +kernel
def leaf1349 : CountRange 11051008 11059200 729644 730170 := by
  apply makeRange (bytes:=1024) (mask:=bits1349) (tab:=tab1349) _ tabs1349 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11051008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1349
def bits1350 : ℕ := eval% primeBits 8192 11059200 sieveRows flagsBase
def tab1350 : ℕ := eval% bytePrefixes bits1350 0 1024
theorem raw1350 : primeBits 8192 11059200 sieveRows flagsBase=bits1350 := by decide +kernel
theorem tabs1350 : tab1350=bytePrefixes bits1350 0 1024 := by decide +kernel
def leaf1350 : CountRange 11059200 11067392 730170 730676 := by
  apply makeRange (bytes:=1024) (mask:=bits1350) (tab:=tab1350) _ tabs1350 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11059200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1350
def bits1351 : ℕ := eval% primeBits 8192 11067392 sieveRows flagsBase
def tab1351 : ℕ := eval% bytePrefixes bits1351 0 1024
theorem raw1351 : primeBits 8192 11067392 sieveRows flagsBase=bits1351 := by decide +kernel
theorem tabs1351 : tab1351=bytePrefixes bits1351 0 1024 := by decide +kernel
def leaf1351 : CountRange 11067392 11075584 730676 731186 := by
  apply makeRange (bytes:=1024) (mask:=bits1351) (tab:=tab1351) _ tabs1351 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11067392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1351
def bits1352 : ℕ := eval% primeBits 8192 11075584 sieveRows flagsBase
def tab1352 : ℕ := eval% bytePrefixes bits1352 0 1024
theorem raw1352 : primeBits 8192 11075584 sieveRows flagsBase=bits1352 := by decide +kernel
theorem tabs1352 : tab1352=bytePrefixes bits1352 0 1024 := by decide +kernel
def leaf1352 : CountRange 11075584 11083776 731186 731699 := by
  apply makeRange (bytes:=1024) (mask:=bits1352) (tab:=tab1352) _ tabs1352 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11075584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1352
def bits1353 : ℕ := eval% primeBits 8192 11083776 sieveRows flagsBase
def tab1353 : ℕ := eval% bytePrefixes bits1353 0 1024
theorem raw1353 : primeBits 8192 11083776 sieveRows flagsBase=bits1353 := by decide +kernel
theorem tabs1353 : tab1353=bytePrefixes bits1353 0 1024 := by decide +kernel
def leaf1353 : CountRange 11083776 11091968 731699 732205 := by
  apply makeRange (bytes:=1024) (mask:=bits1353) (tab:=tab1353) _ tabs1353 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11083776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1353
def bits1354 : ℕ := eval% primeBits 8192 11091968 sieveRows flagsBase
def tab1354 : ℕ := eval% bytePrefixes bits1354 0 1024
theorem raw1354 : primeBits 8192 11091968 sieveRows flagsBase=bits1354 := by decide +kernel
theorem tabs1354 : tab1354=bytePrefixes bits1354 0 1024 := by decide +kernel
def leaf1354 : CountRange 11091968 11100160 732205 732722 := by
  apply makeRange (bytes:=1024) (mask:=bits1354) (tab:=tab1354) _ tabs1354 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11091968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1354
def bits1355 : ℕ := eval% primeBits 8192 11100160 sieveRows flagsBase
def tab1355 : ℕ := eval% bytePrefixes bits1355 0 1024
theorem raw1355 : primeBits 8192 11100160 sieveRows flagsBase=bits1355 := by decide +kernel
theorem tabs1355 : tab1355=bytePrefixes bits1355 0 1024 := by decide +kernel
def leaf1355 : CountRange 11100160 11108352 732722 733217 := by
  apply makeRange (bytes:=1024) (mask:=bits1355) (tab:=tab1355) _ tabs1355 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11100160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1355
def bits1356 : ℕ := eval% primeBits 8192 11108352 sieveRows flagsBase
def tab1356 : ℕ := eval% bytePrefixes bits1356 0 1024
theorem raw1356 : primeBits 8192 11108352 sieveRows flagsBase=bits1356 := by decide +kernel
theorem tabs1356 : tab1356=bytePrefixes bits1356 0 1024 := by decide +kernel
def leaf1356 : CountRange 11108352 11116544 733217 733741 := by
  apply makeRange (bytes:=1024) (mask:=bits1356) (tab:=tab1356) _ tabs1356 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11108352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1356
def bits1357 : ℕ := eval% primeBits 8192 11116544 sieveRows flagsBase
def tab1357 : ℕ := eval% bytePrefixes bits1357 0 1024
theorem raw1357 : primeBits 8192 11116544 sieveRows flagsBase=bits1357 := by decide +kernel
theorem tabs1357 : tab1357=bytePrefixes bits1357 0 1024 := by decide +kernel
def leaf1357 : CountRange 11116544 11124736 733741 734214 := by
  apply makeRange (bytes:=1024) (mask:=bits1357) (tab:=tab1357) _ tabs1357 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11116544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1357
def bits1358 : ℕ := eval% primeBits 8192 11124736 sieveRows flagsBase
def tab1358 : ℕ := eval% bytePrefixes bits1358 0 1024
theorem raw1358 : primeBits 8192 11124736 sieveRows flagsBase=bits1358 := by decide +kernel
theorem tabs1358 : tab1358=bytePrefixes bits1358 0 1024 := by decide +kernel
def leaf1358 : CountRange 11124736 11132928 734214 734708 := by
  apply makeRange (bytes:=1024) (mask:=bits1358) (tab:=tab1358) _ tabs1358 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11124736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1358
def bits1359 : ℕ := eval% primeBits 8192 11132928 sieveRows flagsBase
def tab1359 : ℕ := eval% bytePrefixes bits1359 0 1024
theorem raw1359 : primeBits 8192 11132928 sieveRows flagsBase=bits1359 := by decide +kernel
theorem tabs1359 : tab1359=bytePrefixes bits1359 0 1024 := by decide +kernel
def leaf1359 : CountRange 11132928 11141120 734708 735203 := by
  apply makeRange (bytes:=1024) (mask:=bits1359) (tab:=tab1359) _ tabs1359 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11132928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1359
def bits1360 : ℕ := eval% primeBits 8192 11141120 sieveRows flagsBase
def tab1360 : ℕ := eval% bytePrefixes bits1360 0 1024
theorem raw1360 : primeBits 8192 11141120 sieveRows flagsBase=bits1360 := by decide +kernel
theorem tabs1360 : tab1360=bytePrefixes bits1360 0 1024 := by decide +kernel
def leaf1360 : CountRange 11141120 11149312 735203 735723 := by
  apply makeRange (bytes:=1024) (mask:=bits1360) (tab:=tab1360) _ tabs1360 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11141120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1360
def bits1361 : ℕ := eval% primeBits 8192 11149312 sieveRows flagsBase
def tab1361 : ℕ := eval% bytePrefixes bits1361 0 1024
theorem raw1361 : primeBits 8192 11149312 sieveRows flagsBase=bits1361 := by decide +kernel
theorem tabs1361 : tab1361=bytePrefixes bits1361 0 1024 := by decide +kernel
def leaf1361 : CountRange 11149312 11157504 735723 736235 := by
  apply makeRange (bytes:=1024) (mask:=bits1361) (tab:=tab1361) _ tabs1361 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11149312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1361
def bits1362 : ℕ := eval% primeBits 8192 11157504 sieveRows flagsBase
def tab1362 : ℕ := eval% bytePrefixes bits1362 0 1024
theorem raw1362 : primeBits 8192 11157504 sieveRows flagsBase=bits1362 := by decide +kernel
theorem tabs1362 : tab1362=bytePrefixes bits1362 0 1024 := by decide +kernel
def leaf1362 : CountRange 11157504 11165696 736235 736748 := by
  apply makeRange (bytes:=1024) (mask:=bits1362) (tab:=tab1362) _ tabs1362 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11157504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1362
def bits1363 : ℕ := eval% primeBits 8192 11165696 sieveRows flagsBase
def tab1363 : ℕ := eval% bytePrefixes bits1363 0 1024
theorem raw1363 : primeBits 8192 11165696 sieveRows flagsBase=bits1363 := by decide +kernel
theorem tabs1363 : tab1363=bytePrefixes bits1363 0 1024 := by decide +kernel
def leaf1363 : CountRange 11165696 11173888 736748 737255 := by
  apply makeRange (bytes:=1024) (mask:=bits1363) (tab:=tab1363) _ tabs1363 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11165696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1363
def bits1364 : ℕ := eval% primeBits 8192 11173888 sieveRows flagsBase
def tab1364 : ℕ := eval% bytePrefixes bits1364 0 1024
theorem raw1364 : primeBits 8192 11173888 sieveRows flagsBase=bits1364 := by decide +kernel
theorem tabs1364 : tab1364=bytePrefixes bits1364 0 1024 := by decide +kernel
def leaf1364 : CountRange 11173888 11182080 737255 737768 := by
  apply makeRange (bytes:=1024) (mask:=bits1364) (tab:=tab1364) _ tabs1364 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11173888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1364
def bits1365 : ℕ := eval% primeBits 8192 11182080 sieveRows flagsBase
def tab1365 : ℕ := eval% bytePrefixes bits1365 0 1024
theorem raw1365 : primeBits 8192 11182080 sieveRows flagsBase=bits1365 := by decide +kernel
theorem tabs1365 : tab1365=bytePrefixes bits1365 0 1024 := by decide +kernel
def leaf1365 : CountRange 11182080 11190272 737768 738275 := by
  apply makeRange (bytes:=1024) (mask:=bits1365) (tab:=tab1365) _ tabs1365 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11182080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1365
def bits1366 : ℕ := eval% primeBits 8192 11190272 sieveRows flagsBase
def tab1366 : ℕ := eval% bytePrefixes bits1366 0 1024
theorem raw1366 : primeBits 8192 11190272 sieveRows flagsBase=bits1366 := by decide +kernel
theorem tabs1366 : tab1366=bytePrefixes bits1366 0 1024 := by decide +kernel
def leaf1366 : CountRange 11190272 11198464 738275 738781 := by
  apply makeRange (bytes:=1024) (mask:=bits1366) (tab:=tab1366) _ tabs1366 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11190272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1366
def bits1367 : ℕ := eval% primeBits 8192 11198464 sieveRows flagsBase
def tab1367 : ℕ := eval% bytePrefixes bits1367 0 1024
theorem raw1367 : primeBits 8192 11198464 sieveRows flagsBase=bits1367 := by decide +kernel
theorem tabs1367 : tab1367=bytePrefixes bits1367 0 1024 := by decide +kernel
def leaf1367 : CountRange 11198464 11206656 738781 739284 := by
  apply makeRange (bytes:=1024) (mask:=bits1367) (tab:=tab1367) _ tabs1367 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11198464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1367
def bits1368 : ℕ := eval% primeBits 8192 11206656 sieveRows flagsBase
def tab1368 : ℕ := eval% bytePrefixes bits1368 0 1024
theorem raw1368 : primeBits 8192 11206656 sieveRows flagsBase=bits1368 := by decide +kernel
theorem tabs1368 : tab1368=bytePrefixes bits1368 0 1024 := by decide +kernel
def leaf1368 : CountRange 11206656 11214848 739284 739782 := by
  apply makeRange (bytes:=1024) (mask:=bits1368) (tab:=tab1368) _ tabs1368 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11206656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1368
def bits1369 : ℕ := eval% primeBits 8192 11214848 sieveRows flagsBase
def tab1369 : ℕ := eval% bytePrefixes bits1369 0 1024
theorem raw1369 : primeBits 8192 11214848 sieveRows flagsBase=bits1369 := by decide +kernel
theorem tabs1369 : tab1369=bytePrefixes bits1369 0 1024 := by decide +kernel
def leaf1369 : CountRange 11214848 11223040 739782 740277 := by
  apply makeRange (bytes:=1024) (mask:=bits1369) (tab:=tab1369) _ tabs1369 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11214848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1369
def bits1370 : ℕ := eval% primeBits 8192 11223040 sieveRows flagsBase
def tab1370 : ℕ := eval% bytePrefixes bits1370 0 1024
theorem raw1370 : primeBits 8192 11223040 sieveRows flagsBase=bits1370 := by decide +kernel
theorem tabs1370 : tab1370=bytePrefixes bits1370 0 1024 := by decide +kernel
def leaf1370 : CountRange 11223040 11231232 740277 740769 := by
  apply makeRange (bytes:=1024) (mask:=bits1370) (tab:=tab1370) _ tabs1370 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11223040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1370
def bits1371 : ℕ := eval% primeBits 8192 11231232 sieveRows flagsBase
def tab1371 : ℕ := eval% bytePrefixes bits1371 0 1024
theorem raw1371 : primeBits 8192 11231232 sieveRows flagsBase=bits1371 := by decide +kernel
theorem tabs1371 : tab1371=bytePrefixes bits1371 0 1024 := by decide +kernel
def leaf1371 : CountRange 11231232 11239424 740769 741275 := by
  apply makeRange (bytes:=1024) (mask:=bits1371) (tab:=tab1371) _ tabs1371 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11231232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1371
def bits1372 : ℕ := eval% primeBits 8192 11239424 sieveRows flagsBase
def tab1372 : ℕ := eval% bytePrefixes bits1372 0 1024
theorem raw1372 : primeBits 8192 11239424 sieveRows flagsBase=bits1372 := by decide +kernel
theorem tabs1372 : tab1372=bytePrefixes bits1372 0 1024 := by decide +kernel
def leaf1372 : CountRange 11239424 11247616 741275 741786 := by
  apply makeRange (bytes:=1024) (mask:=bits1372) (tab:=tab1372) _ tabs1372 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11239424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1372
def bits1373 : ℕ := eval% primeBits 8192 11247616 sieveRows flagsBase
def tab1373 : ℕ := eval% bytePrefixes bits1373 0 1024
theorem raw1373 : primeBits 8192 11247616 sieveRows flagsBase=bits1373 := by decide +kernel
theorem tabs1373 : tab1373=bytePrefixes bits1373 0 1024 := by decide +kernel
def leaf1373 : CountRange 11247616 11255808 741786 742309 := by
  apply makeRange (bytes:=1024) (mask:=bits1373) (tab:=tab1373) _ tabs1373 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11247616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1373
def bits1374 : ℕ := eval% primeBits 8192 11255808 sieveRows flagsBase
def tab1374 : ℕ := eval% bytePrefixes bits1374 0 1024
theorem raw1374 : primeBits 8192 11255808 sieveRows flagsBase=bits1374 := by decide +kernel
theorem tabs1374 : tab1374=bytePrefixes bits1374 0 1024 := by decide +kernel
def leaf1374 : CountRange 11255808 11264000 742309 742813 := by
  apply makeRange (bytes:=1024) (mask:=bits1374) (tab:=tab1374) _ tabs1374 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11255808) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1374
def bits1375 : ℕ := eval% primeBits 8192 11264000 sieveRows flagsBase
def tab1375 : ℕ := eval% bytePrefixes bits1375 0 1024
theorem raw1375 : primeBits 8192 11264000 sieveRows flagsBase=bits1375 := by decide +kernel
theorem tabs1375 : tab1375=bytePrefixes bits1375 0 1024 := by decide +kernel
def leaf1375 : CountRange 11264000 11272192 742813 743287 := by
  apply makeRange (bytes:=1024) (mask:=bits1375) (tab:=tab1375) _ tabs1375 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11264000) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1375
def group42 : CountRange 11010048 11272192 727128 743287 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1344 leaf1345) (joinRange leaf1346 leaf1347)) (joinRange (joinRange leaf1348 leaf1349) (joinRange leaf1350 leaf1351))) (joinRange (joinRange (joinRange leaf1352 leaf1353) (joinRange leaf1354 leaf1355)) (joinRange (joinRange leaf1356 leaf1357) (joinRange leaf1358 leaf1359)))) (joinRange (joinRange (joinRange (joinRange leaf1360 leaf1361) (joinRange leaf1362 leaf1363)) (joinRange (joinRange leaf1364 leaf1365) (joinRange leaf1366 leaf1367))) (joinRange (joinRange (joinRange leaf1368 leaf1369) (joinRange leaf1370 leaf1371)) (joinRange (joinRange leaf1372 leaf1373) (joinRange leaf1374 leaf1375)))))
end FiroozCount.R11
