import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1376 : ℕ := eval% primeBits 8192 11272192 sieveRows flagsBase
def tab1376 : ℕ := eval% bytePrefixes bits1376 0 1024
theorem raw1376 : primeBits 8192 11272192 sieveRows flagsBase=bits1376 := by decide +kernel
theorem tabs1376 : tab1376=bytePrefixes bits1376 0 1024 := by decide +kernel
def leaf1376 : CountRange 11272192 11280384 743287 743778 := by
  apply makeRange (bytes:=1024) (mask:=bits1376) (tab:=tab1376) _ tabs1376 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11272192) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1376
def bits1377 : ℕ := eval% primeBits 8192 11280384 sieveRows flagsBase
def tab1377 : ℕ := eval% bytePrefixes bits1377 0 1024
theorem raw1377 : primeBits 8192 11280384 sieveRows flagsBase=bits1377 := by decide +kernel
theorem tabs1377 : tab1377=bytePrefixes bits1377 0 1024 := by decide +kernel
def leaf1377 : CountRange 11280384 11288576 743778 744299 := by
  apply makeRange (bytes:=1024) (mask:=bits1377) (tab:=tab1377) _ tabs1377 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11280384) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1377
def bits1378 : ℕ := eval% primeBits 8192 11288576 sieveRows flagsBase
def tab1378 : ℕ := eval% bytePrefixes bits1378 0 1024
theorem raw1378 : primeBits 8192 11288576 sieveRows flagsBase=bits1378 := by decide +kernel
theorem tabs1378 : tab1378=bytePrefixes bits1378 0 1024 := by decide +kernel
def leaf1378 : CountRange 11288576 11296768 744299 744813 := by
  apply makeRange (bytes:=1024) (mask:=bits1378) (tab:=tab1378) _ tabs1378 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11288576) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1378
def bits1379 : ℕ := eval% primeBits 8192 11296768 sieveRows flagsBase
def tab1379 : ℕ := eval% bytePrefixes bits1379 0 1024
theorem raw1379 : primeBits 8192 11296768 sieveRows flagsBase=bits1379 := by decide +kernel
theorem tabs1379 : tab1379=bytePrefixes bits1379 0 1024 := by decide +kernel
def leaf1379 : CountRange 11296768 11304960 744813 745299 := by
  apply makeRange (bytes:=1024) (mask:=bits1379) (tab:=tab1379) _ tabs1379 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11296768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1379
def bits1380 : ℕ := eval% primeBits 8192 11304960 sieveRows flagsBase
def tab1380 : ℕ := eval% bytePrefixes bits1380 0 1024
theorem raw1380 : primeBits 8192 11304960 sieveRows flagsBase=bits1380 := by decide +kernel
theorem tabs1380 : tab1380=bytePrefixes bits1380 0 1024 := by decide +kernel
def leaf1380 : CountRange 11304960 11313152 745299 745806 := by
  apply makeRange (bytes:=1024) (mask:=bits1380) (tab:=tab1380) _ tabs1380 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11304960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1380
def bits1381 : ℕ := eval% primeBits 8192 11313152 sieveRows flagsBase
def tab1381 : ℕ := eval% bytePrefixes bits1381 0 1024
theorem raw1381 : primeBits 8192 11313152 sieveRows flagsBase=bits1381 := by decide +kernel
theorem tabs1381 : tab1381=bytePrefixes bits1381 0 1024 := by decide +kernel
def leaf1381 : CountRange 11313152 11321344 745806 746316 := by
  apply makeRange (bytes:=1024) (mask:=bits1381) (tab:=tab1381) _ tabs1381 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11313152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1381
def bits1382 : ℕ := eval% primeBits 8192 11321344 sieveRows flagsBase
def tab1382 : ℕ := eval% bytePrefixes bits1382 0 1024
theorem raw1382 : primeBits 8192 11321344 sieveRows flagsBase=bits1382 := by decide +kernel
theorem tabs1382 : tab1382=bytePrefixes bits1382 0 1024 := by decide +kernel
def leaf1382 : CountRange 11321344 11329536 746316 746828 := by
  apply makeRange (bytes:=1024) (mask:=bits1382) (tab:=tab1382) _ tabs1382 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11321344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1382
def bits1383 : ℕ := eval% primeBits 8192 11329536 sieveRows flagsBase
def tab1383 : ℕ := eval% bytePrefixes bits1383 0 1024
theorem raw1383 : primeBits 8192 11329536 sieveRows flagsBase=bits1383 := by decide +kernel
theorem tabs1383 : tab1383=bytePrefixes bits1383 0 1024 := by decide +kernel
def leaf1383 : CountRange 11329536 11337728 746828 747323 := by
  apply makeRange (bytes:=1024) (mask:=bits1383) (tab:=tab1383) _ tabs1383 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11329536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1383
def bits1384 : ℕ := eval% primeBits 8192 11337728 sieveRows flagsBase
def tab1384 : ℕ := eval% bytePrefixes bits1384 0 1024
theorem raw1384 : primeBits 8192 11337728 sieveRows flagsBase=bits1384 := by decide +kernel
theorem tabs1384 : tab1384=bytePrefixes bits1384 0 1024 := by decide +kernel
def leaf1384 : CountRange 11337728 11345920 747323 747812 := by
  apply makeRange (bytes:=1024) (mask:=bits1384) (tab:=tab1384) _ tabs1384 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11337728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1384
def bits1385 : ℕ := eval% primeBits 8192 11345920 sieveRows flagsBase
def tab1385 : ℕ := eval% bytePrefixes bits1385 0 1024
theorem raw1385 : primeBits 8192 11345920 sieveRows flagsBase=bits1385 := by decide +kernel
theorem tabs1385 : tab1385=bytePrefixes bits1385 0 1024 := by decide +kernel
def leaf1385 : CountRange 11345920 11354112 747812 748329 := by
  apply makeRange (bytes:=1024) (mask:=bits1385) (tab:=tab1385) _ tabs1385 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11345920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1385
def bits1386 : ℕ := eval% primeBits 8192 11354112 sieveRows flagsBase
def tab1386 : ℕ := eval% bytePrefixes bits1386 0 1024
theorem raw1386 : primeBits 8192 11354112 sieveRows flagsBase=bits1386 := by decide +kernel
theorem tabs1386 : tab1386=bytePrefixes bits1386 0 1024 := by decide +kernel
def leaf1386 : CountRange 11354112 11362304 748329 748825 := by
  apply makeRange (bytes:=1024) (mask:=bits1386) (tab:=tab1386) _ tabs1386 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11354112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1386
def bits1387 : ℕ := eval% primeBits 8192 11362304 sieveRows flagsBase
def tab1387 : ℕ := eval% bytePrefixes bits1387 0 1024
theorem raw1387 : primeBits 8192 11362304 sieveRows flagsBase=bits1387 := by decide +kernel
theorem tabs1387 : tab1387=bytePrefixes bits1387 0 1024 := by decide +kernel
def leaf1387 : CountRange 11362304 11370496 748825 749316 := by
  apply makeRange (bytes:=1024) (mask:=bits1387) (tab:=tab1387) _ tabs1387 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11362304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1387
def bits1388 : ℕ := eval% primeBits 8192 11370496 sieveRows flagsBase
def tab1388 : ℕ := eval% bytePrefixes bits1388 0 1024
theorem raw1388 : primeBits 8192 11370496 sieveRows flagsBase=bits1388 := by decide +kernel
theorem tabs1388 : tab1388=bytePrefixes bits1388 0 1024 := by decide +kernel
def leaf1388 : CountRange 11370496 11378688 749316 749817 := by
  apply makeRange (bytes:=1024) (mask:=bits1388) (tab:=tab1388) _ tabs1388 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11370496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1388
def bits1389 : ℕ := eval% primeBits 8192 11378688 sieveRows flagsBase
def tab1389 : ℕ := eval% bytePrefixes bits1389 0 1024
theorem raw1389 : primeBits 8192 11378688 sieveRows flagsBase=bits1389 := by decide +kernel
theorem tabs1389 : tab1389=bytePrefixes bits1389 0 1024 := by decide +kernel
def leaf1389 : CountRange 11378688 11386880 749817 750331 := by
  apply makeRange (bytes:=1024) (mask:=bits1389) (tab:=tab1389) _ tabs1389 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11378688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1389
def bits1390 : ℕ := eval% primeBits 8192 11386880 sieveRows flagsBase
def tab1390 : ℕ := eval% bytePrefixes bits1390 0 1024
theorem raw1390 : primeBits 8192 11386880 sieveRows flagsBase=bits1390 := by decide +kernel
theorem tabs1390 : tab1390=bytePrefixes bits1390 0 1024 := by decide +kernel
def leaf1390 : CountRange 11386880 11395072 750331 750825 := by
  apply makeRange (bytes:=1024) (mask:=bits1390) (tab:=tab1390) _ tabs1390 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11386880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1390
def bits1391 : ℕ := eval% primeBits 8192 11395072 sieveRows flagsBase
def tab1391 : ℕ := eval% bytePrefixes bits1391 0 1024
theorem raw1391 : primeBits 8192 11395072 sieveRows flagsBase=bits1391 := by decide +kernel
theorem tabs1391 : tab1391=bytePrefixes bits1391 0 1024 := by decide +kernel
def leaf1391 : CountRange 11395072 11403264 750825 751333 := by
  apply makeRange (bytes:=1024) (mask:=bits1391) (tab:=tab1391) _ tabs1391 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11395072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1391
def bits1392 : ℕ := eval% primeBits 8192 11403264 sieveRows flagsBase
def tab1392 : ℕ := eval% bytePrefixes bits1392 0 1024
theorem raw1392 : primeBits 8192 11403264 sieveRows flagsBase=bits1392 := by decide +kernel
theorem tabs1392 : tab1392=bytePrefixes bits1392 0 1024 := by decide +kernel
def leaf1392 : CountRange 11403264 11411456 751333 751836 := by
  apply makeRange (bytes:=1024) (mask:=bits1392) (tab:=tab1392) _ tabs1392 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11403264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1392
def bits1393 : ℕ := eval% primeBits 8192 11411456 sieveRows flagsBase
def tab1393 : ℕ := eval% bytePrefixes bits1393 0 1024
theorem raw1393 : primeBits 8192 11411456 sieveRows flagsBase=bits1393 := by decide +kernel
theorem tabs1393 : tab1393=bytePrefixes bits1393 0 1024 := by decide +kernel
def leaf1393 : CountRange 11411456 11419648 751836 752342 := by
  apply makeRange (bytes:=1024) (mask:=bits1393) (tab:=tab1393) _ tabs1393 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11411456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1393
def bits1394 : ℕ := eval% primeBits 8192 11419648 sieveRows flagsBase
def tab1394 : ℕ := eval% bytePrefixes bits1394 0 1024
theorem raw1394 : primeBits 8192 11419648 sieveRows flagsBase=bits1394 := by decide +kernel
theorem tabs1394 : tab1394=bytePrefixes bits1394 0 1024 := by decide +kernel
def leaf1394 : CountRange 11419648 11427840 752342 752850 := by
  apply makeRange (bytes:=1024) (mask:=bits1394) (tab:=tab1394) _ tabs1394 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11419648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1394
def bits1395 : ℕ := eval% primeBits 8192 11427840 sieveRows flagsBase
def tab1395 : ℕ := eval% bytePrefixes bits1395 0 1024
theorem raw1395 : primeBits 8192 11427840 sieveRows flagsBase=bits1395 := by decide +kernel
theorem tabs1395 : tab1395=bytePrefixes bits1395 0 1024 := by decide +kernel
def leaf1395 : CountRange 11427840 11436032 752850 753327 := by
  apply makeRange (bytes:=1024) (mask:=bits1395) (tab:=tab1395) _ tabs1395 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11427840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1395
def bits1396 : ℕ := eval% primeBits 8192 11436032 sieveRows flagsBase
def tab1396 : ℕ := eval% bytePrefixes bits1396 0 1024
theorem raw1396 : primeBits 8192 11436032 sieveRows flagsBase=bits1396 := by decide +kernel
theorem tabs1396 : tab1396=bytePrefixes bits1396 0 1024 := by decide +kernel
def leaf1396 : CountRange 11436032 11444224 753327 753843 := by
  apply makeRange (bytes:=1024) (mask:=bits1396) (tab:=tab1396) _ tabs1396 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11436032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1396
def bits1397 : ℕ := eval% primeBits 8192 11444224 sieveRows flagsBase
def tab1397 : ℕ := eval% bytePrefixes bits1397 0 1024
theorem raw1397 : primeBits 8192 11444224 sieveRows flagsBase=bits1397 := by decide +kernel
theorem tabs1397 : tab1397=bytePrefixes bits1397 0 1024 := by decide +kernel
def leaf1397 : CountRange 11444224 11452416 753843 754335 := by
  apply makeRange (bytes:=1024) (mask:=bits1397) (tab:=tab1397) _ tabs1397 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11444224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1397
def bits1398 : ℕ := eval% primeBits 8192 11452416 sieveRows flagsBase
def tab1398 : ℕ := eval% bytePrefixes bits1398 0 1024
theorem raw1398 : primeBits 8192 11452416 sieveRows flagsBase=bits1398 := by decide +kernel
theorem tabs1398 : tab1398=bytePrefixes bits1398 0 1024 := by decide +kernel
def leaf1398 : CountRange 11452416 11460608 754335 754866 := by
  apply makeRange (bytes:=1024) (mask:=bits1398) (tab:=tab1398) _ tabs1398 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11452416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1398
def bits1399 : ℕ := eval% primeBits 8192 11460608 sieveRows flagsBase
def tab1399 : ℕ := eval% bytePrefixes bits1399 0 1024
theorem raw1399 : primeBits 8192 11460608 sieveRows flagsBase=bits1399 := by decide +kernel
theorem tabs1399 : tab1399=bytePrefixes bits1399 0 1024 := by decide +kernel
def leaf1399 : CountRange 11460608 11468800 754866 755375 := by
  apply makeRange (bytes:=1024) (mask:=bits1399) (tab:=tab1399) _ tabs1399 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11460608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1399
def bits1400 : ℕ := eval% primeBits 8192 11468800 sieveRows flagsBase
def tab1400 : ℕ := eval% bytePrefixes bits1400 0 1024
theorem raw1400 : primeBits 8192 11468800 sieveRows flagsBase=bits1400 := by decide +kernel
theorem tabs1400 : tab1400=bytePrefixes bits1400 0 1024 := by decide +kernel
def leaf1400 : CountRange 11468800 11476992 755375 755886 := by
  apply makeRange (bytes:=1024) (mask:=bits1400) (tab:=tab1400) _ tabs1400 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11468800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1400
def bits1401 : ℕ := eval% primeBits 8192 11476992 sieveRows flagsBase
def tab1401 : ℕ := eval% bytePrefixes bits1401 0 1024
theorem raw1401 : primeBits 8192 11476992 sieveRows flagsBase=bits1401 := by decide +kernel
theorem tabs1401 : tab1401=bytePrefixes bits1401 0 1024 := by decide +kernel
def leaf1401 : CountRange 11476992 11485184 755886 756375 := by
  apply makeRange (bytes:=1024) (mask:=bits1401) (tab:=tab1401) _ tabs1401 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11476992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1401
def bits1402 : ℕ := eval% primeBits 8192 11485184 sieveRows flagsBase
def tab1402 : ℕ := eval% bytePrefixes bits1402 0 1024
theorem raw1402 : primeBits 8192 11485184 sieveRows flagsBase=bits1402 := by decide +kernel
theorem tabs1402 : tab1402=bytePrefixes bits1402 0 1024 := by decide +kernel
def leaf1402 : CountRange 11485184 11493376 756375 756871 := by
  apply makeRange (bytes:=1024) (mask:=bits1402) (tab:=tab1402) _ tabs1402 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11485184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1402
def bits1403 : ℕ := eval% primeBits 8192 11493376 sieveRows flagsBase
def tab1403 : ℕ := eval% bytePrefixes bits1403 0 1024
theorem raw1403 : primeBits 8192 11493376 sieveRows flagsBase=bits1403 := by decide +kernel
theorem tabs1403 : tab1403=bytePrefixes bits1403 0 1024 := by decide +kernel
def leaf1403 : CountRange 11493376 11501568 756871 757391 := by
  apply makeRange (bytes:=1024) (mask:=bits1403) (tab:=tab1403) _ tabs1403 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11493376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1403
def bits1404 : ℕ := eval% primeBits 8192 11501568 sieveRows flagsBase
def tab1404 : ℕ := eval% bytePrefixes bits1404 0 1024
theorem raw1404 : primeBits 8192 11501568 sieveRows flagsBase=bits1404 := by decide +kernel
theorem tabs1404 : tab1404=bytePrefixes bits1404 0 1024 := by decide +kernel
def leaf1404 : CountRange 11501568 11509760 757391 757878 := by
  apply makeRange (bytes:=1024) (mask:=bits1404) (tab:=tab1404) _ tabs1404 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11501568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1404
def bits1405 : ℕ := eval% primeBits 8192 11509760 sieveRows flagsBase
def tab1405 : ℕ := eval% bytePrefixes bits1405 0 1024
theorem raw1405 : primeBits 8192 11509760 sieveRows flagsBase=bits1405 := by decide +kernel
theorem tabs1405 : tab1405=bytePrefixes bits1405 0 1024 := by decide +kernel
def leaf1405 : CountRange 11509760 11517952 757878 758371 := by
  apply makeRange (bytes:=1024) (mask:=bits1405) (tab:=tab1405) _ tabs1405 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11509760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1405
def bits1406 : ℕ := eval% primeBits 8192 11517952 sieveRows flagsBase
def tab1406 : ℕ := eval% bytePrefixes bits1406 0 1024
theorem raw1406 : primeBits 8192 11517952 sieveRows flagsBase=bits1406 := by decide +kernel
theorem tabs1406 : tab1406=bytePrefixes bits1406 0 1024 := by decide +kernel
def leaf1406 : CountRange 11517952 11526144 758371 758891 := by
  apply makeRange (bytes:=1024) (mask:=bits1406) (tab:=tab1406) _ tabs1406 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11517952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1406
def bits1407 : ℕ := eval% primeBits 8192 11526144 sieveRows flagsBase
def tab1407 : ℕ := eval% bytePrefixes bits1407 0 1024
theorem raw1407 : primeBits 8192 11526144 sieveRows flagsBase=bits1407 := by decide +kernel
theorem tabs1407 : tab1407=bytePrefixes bits1407 0 1024 := by decide +kernel
def leaf1407 : CountRange 11526144 11534336 758891 759401 := by
  apply makeRange (bytes:=1024) (mask:=bits1407) (tab:=tab1407) _ tabs1407 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11526144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1407
def group43 : CountRange 11272192 11534336 743287 759401 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1376 leaf1377) (joinRange leaf1378 leaf1379)) (joinRange (joinRange leaf1380 leaf1381) (joinRange leaf1382 leaf1383))) (joinRange (joinRange (joinRange leaf1384 leaf1385) (joinRange leaf1386 leaf1387)) (joinRange (joinRange leaf1388 leaf1389) (joinRange leaf1390 leaf1391)))) (joinRange (joinRange (joinRange (joinRange leaf1392 leaf1393) (joinRange leaf1394 leaf1395)) (joinRange (joinRange leaf1396 leaf1397) (joinRange leaf1398 leaf1399))) (joinRange (joinRange (joinRange leaf1400 leaf1401) (joinRange leaf1402 leaf1403)) (joinRange (joinRange leaf1404 leaf1405) (joinRange leaf1406 leaf1407)))))
end FiroozCount.R11
