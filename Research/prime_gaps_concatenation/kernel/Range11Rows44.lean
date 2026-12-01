import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1408 : ℕ := eval% primeBits 8192 11534336 sieveRows flagsBase
def tab1408 : ℕ := eval% bytePrefixes bits1408 0 1024
theorem raw1408 : primeBits 8192 11534336 sieveRows flagsBase=bits1408 := by decide +kernel
theorem tabs1408 : tab1408=bytePrefixes bits1408 0 1024 := by decide +kernel
def leaf1408 : CountRange 11534336 11542528 759401 759937 := by
  apply makeRange (bytes:=1024) (mask:=bits1408) (tab:=tab1408) _ tabs1408 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11534336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1408
def bits1409 : ℕ := eval% primeBits 8192 11542528 sieveRows flagsBase
def tab1409 : ℕ := eval% bytePrefixes bits1409 0 1024
theorem raw1409 : primeBits 8192 11542528 sieveRows flagsBase=bits1409 := by decide +kernel
theorem tabs1409 : tab1409=bytePrefixes bits1409 0 1024 := by decide +kernel
def leaf1409 : CountRange 11542528 11550720 759937 760435 := by
  apply makeRange (bytes:=1024) (mask:=bits1409) (tab:=tab1409) _ tabs1409 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11542528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1409
def bits1410 : ℕ := eval% primeBits 8192 11550720 sieveRows flagsBase
def tab1410 : ℕ := eval% bytePrefixes bits1410 0 1024
theorem raw1410 : primeBits 8192 11550720 sieveRows flagsBase=bits1410 := by decide +kernel
theorem tabs1410 : tab1410=bytePrefixes bits1410 0 1024 := by decide +kernel
def leaf1410 : CountRange 11550720 11558912 760435 760931 := by
  apply makeRange (bytes:=1024) (mask:=bits1410) (tab:=tab1410) _ tabs1410 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11550720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1410
def bits1411 : ℕ := eval% primeBits 8192 11558912 sieveRows flagsBase
def tab1411 : ℕ := eval% bytePrefixes bits1411 0 1024
theorem raw1411 : primeBits 8192 11558912 sieveRows flagsBase=bits1411 := by decide +kernel
theorem tabs1411 : tab1411=bytePrefixes bits1411 0 1024 := by decide +kernel
def leaf1411 : CountRange 11558912 11567104 760931 761445 := by
  apply makeRange (bytes:=1024) (mask:=bits1411) (tab:=tab1411) _ tabs1411 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11558912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1411
def bits1412 : ℕ := eval% primeBits 8192 11567104 sieveRows flagsBase
def tab1412 : ℕ := eval% bytePrefixes bits1412 0 1024
theorem raw1412 : primeBits 8192 11567104 sieveRows flagsBase=bits1412 := by decide +kernel
theorem tabs1412 : tab1412=bytePrefixes bits1412 0 1024 := by decide +kernel
def leaf1412 : CountRange 11567104 11575296 761445 761939 := by
  apply makeRange (bytes:=1024) (mask:=bits1412) (tab:=tab1412) _ tabs1412 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11567104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1412
def bits1413 : ℕ := eval% primeBits 8192 11575296 sieveRows flagsBase
def tab1413 : ℕ := eval% bytePrefixes bits1413 0 1024
theorem raw1413 : primeBits 8192 11575296 sieveRows flagsBase=bits1413 := by decide +kernel
theorem tabs1413 : tab1413=bytePrefixes bits1413 0 1024 := by decide +kernel
def leaf1413 : CountRange 11575296 11583488 761939 762447 := by
  apply makeRange (bytes:=1024) (mask:=bits1413) (tab:=tab1413) _ tabs1413 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11575296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1413
def bits1414 : ℕ := eval% primeBits 8192 11583488 sieveRows flagsBase
def tab1414 : ℕ := eval% bytePrefixes bits1414 0 1024
theorem raw1414 : primeBits 8192 11583488 sieveRows flagsBase=bits1414 := by decide +kernel
theorem tabs1414 : tab1414=bytePrefixes bits1414 0 1024 := by decide +kernel
def leaf1414 : CountRange 11583488 11591680 762447 762961 := by
  apply makeRange (bytes:=1024) (mask:=bits1414) (tab:=tab1414) _ tabs1414 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11583488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1414
def bits1415 : ℕ := eval% primeBits 8192 11591680 sieveRows flagsBase
def tab1415 : ℕ := eval% bytePrefixes bits1415 0 1024
theorem raw1415 : primeBits 8192 11591680 sieveRows flagsBase=bits1415 := by decide +kernel
theorem tabs1415 : tab1415=bytePrefixes bits1415 0 1024 := by decide +kernel
def leaf1415 : CountRange 11591680 11599872 762961 763448 := by
  apply makeRange (bytes:=1024) (mask:=bits1415) (tab:=tab1415) _ tabs1415 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11591680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1415
def bits1416 : ℕ := eval% primeBits 8192 11599872 sieveRows flagsBase
def tab1416 : ℕ := eval% bytePrefixes bits1416 0 1024
theorem raw1416 : primeBits 8192 11599872 sieveRows flagsBase=bits1416 := by decide +kernel
theorem tabs1416 : tab1416=bytePrefixes bits1416 0 1024 := by decide +kernel
def leaf1416 : CountRange 11599872 11608064 763448 763967 := by
  apply makeRange (bytes:=1024) (mask:=bits1416) (tab:=tab1416) _ tabs1416 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11599872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1416
def bits1417 : ℕ := eval% primeBits 8192 11608064 sieveRows flagsBase
def tab1417 : ℕ := eval% bytePrefixes bits1417 0 1024
theorem raw1417 : primeBits 8192 11608064 sieveRows flagsBase=bits1417 := by decide +kernel
theorem tabs1417 : tab1417=bytePrefixes bits1417 0 1024 := by decide +kernel
def leaf1417 : CountRange 11608064 11616256 763967 764503 := by
  apply makeRange (bytes:=1024) (mask:=bits1417) (tab:=tab1417) _ tabs1417 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11608064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1417
def bits1418 : ℕ := eval% primeBits 8192 11616256 sieveRows flagsBase
def tab1418 : ℕ := eval% bytePrefixes bits1418 0 1024
theorem raw1418 : primeBits 8192 11616256 sieveRows flagsBase=bits1418 := by decide +kernel
theorem tabs1418 : tab1418=bytePrefixes bits1418 0 1024 := by decide +kernel
def leaf1418 : CountRange 11616256 11624448 764503 765035 := by
  apply makeRange (bytes:=1024) (mask:=bits1418) (tab:=tab1418) _ tabs1418 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11616256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1418
def bits1419 : ℕ := eval% primeBits 8192 11624448 sieveRows flagsBase
def tab1419 : ℕ := eval% bytePrefixes bits1419 0 1024
theorem raw1419 : primeBits 8192 11624448 sieveRows flagsBase=bits1419 := by decide +kernel
theorem tabs1419 : tab1419=bytePrefixes bits1419 0 1024 := by decide +kernel
def leaf1419 : CountRange 11624448 11632640 765035 765518 := by
  apply makeRange (bytes:=1024) (mask:=bits1419) (tab:=tab1419) _ tabs1419 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11624448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1419
def bits1420 : ℕ := eval% primeBits 8192 11632640 sieveRows flagsBase
def tab1420 : ℕ := eval% bytePrefixes bits1420 0 1024
theorem raw1420 : primeBits 8192 11632640 sieveRows flagsBase=bits1420 := by decide +kernel
theorem tabs1420 : tab1420=bytePrefixes bits1420 0 1024 := by decide +kernel
def leaf1420 : CountRange 11632640 11640832 765518 765983 := by
  apply makeRange (bytes:=1024) (mask:=bits1420) (tab:=tab1420) _ tabs1420 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11632640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1420
def bits1421 : ℕ := eval% primeBits 8192 11640832 sieveRows flagsBase
def tab1421 : ℕ := eval% bytePrefixes bits1421 0 1024
theorem raw1421 : primeBits 8192 11640832 sieveRows flagsBase=bits1421 := by decide +kernel
theorem tabs1421 : tab1421=bytePrefixes bits1421 0 1024 := by decide +kernel
def leaf1421 : CountRange 11640832 11649024 765983 766491 := by
  apply makeRange (bytes:=1024) (mask:=bits1421) (tab:=tab1421) _ tabs1421 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11640832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1421
def bits1422 : ℕ := eval% primeBits 8192 11649024 sieveRows flagsBase
def tab1422 : ℕ := eval% bytePrefixes bits1422 0 1024
theorem raw1422 : primeBits 8192 11649024 sieveRows flagsBase=bits1422 := by decide +kernel
theorem tabs1422 : tab1422=bytePrefixes bits1422 0 1024 := by decide +kernel
def leaf1422 : CountRange 11649024 11657216 766491 767015 := by
  apply makeRange (bytes:=1024) (mask:=bits1422) (tab:=tab1422) _ tabs1422 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11649024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1422
def bits1423 : ℕ := eval% primeBits 8192 11657216 sieveRows flagsBase
def tab1423 : ℕ := eval% bytePrefixes bits1423 0 1024
theorem raw1423 : primeBits 8192 11657216 sieveRows flagsBase=bits1423 := by decide +kernel
theorem tabs1423 : tab1423=bytePrefixes bits1423 0 1024 := by decide +kernel
def leaf1423 : CountRange 11657216 11665408 767015 767514 := by
  apply makeRange (bytes:=1024) (mask:=bits1423) (tab:=tab1423) _ tabs1423 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11657216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1423
def bits1424 : ℕ := eval% primeBits 8192 11665408 sieveRows flagsBase
def tab1424 : ℕ := eval% bytePrefixes bits1424 0 1024
theorem raw1424 : primeBits 8192 11665408 sieveRows flagsBase=bits1424 := by decide +kernel
theorem tabs1424 : tab1424=bytePrefixes bits1424 0 1024 := by decide +kernel
def leaf1424 : CountRange 11665408 11673600 767514 768020 := by
  apply makeRange (bytes:=1024) (mask:=bits1424) (tab:=tab1424) _ tabs1424 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11665408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1424
def bits1425 : ℕ := eval% primeBits 8192 11673600 sieveRows flagsBase
def tab1425 : ℕ := eval% bytePrefixes bits1425 0 1024
theorem raw1425 : primeBits 8192 11673600 sieveRows flagsBase=bits1425 := by decide +kernel
theorem tabs1425 : tab1425=bytePrefixes bits1425 0 1024 := by decide +kernel
def leaf1425 : CountRange 11673600 11681792 768020 768489 := by
  apply makeRange (bytes:=1024) (mask:=bits1425) (tab:=tab1425) _ tabs1425 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11673600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1425
def bits1426 : ℕ := eval% primeBits 8192 11681792 sieveRows flagsBase
def tab1426 : ℕ := eval% bytePrefixes bits1426 0 1024
theorem raw1426 : primeBits 8192 11681792 sieveRows flagsBase=bits1426 := by decide +kernel
theorem tabs1426 : tab1426=bytePrefixes bits1426 0 1024 := by decide +kernel
def leaf1426 : CountRange 11681792 11689984 768489 769011 := by
  apply makeRange (bytes:=1024) (mask:=bits1426) (tab:=tab1426) _ tabs1426 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11681792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1426
def bits1427 : ℕ := eval% primeBits 8192 11689984 sieveRows flagsBase
def tab1427 : ℕ := eval% bytePrefixes bits1427 0 1024
theorem raw1427 : primeBits 8192 11689984 sieveRows flagsBase=bits1427 := by decide +kernel
theorem tabs1427 : tab1427=bytePrefixes bits1427 0 1024 := by decide +kernel
def leaf1427 : CountRange 11689984 11698176 769011 769517 := by
  apply makeRange (bytes:=1024) (mask:=bits1427) (tab:=tab1427) _ tabs1427 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11689984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1427
def bits1428 : ℕ := eval% primeBits 8192 11698176 sieveRows flagsBase
def tab1428 : ℕ := eval% bytePrefixes bits1428 0 1024
theorem raw1428 : primeBits 8192 11698176 sieveRows flagsBase=bits1428 := by decide +kernel
theorem tabs1428 : tab1428=bytePrefixes bits1428 0 1024 := by decide +kernel
def leaf1428 : CountRange 11698176 11706368 769517 770027 := by
  apply makeRange (bytes:=1024) (mask:=bits1428) (tab:=tab1428) _ tabs1428 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11698176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1428
def bits1429 : ℕ := eval% primeBits 8192 11706368 sieveRows flagsBase
def tab1429 : ℕ := eval% bytePrefixes bits1429 0 1024
theorem raw1429 : primeBits 8192 11706368 sieveRows flagsBase=bits1429 := by decide +kernel
theorem tabs1429 : tab1429=bytePrefixes bits1429 0 1024 := by decide +kernel
def leaf1429 : CountRange 11706368 11714560 770027 770519 := by
  apply makeRange (bytes:=1024) (mask:=bits1429) (tab:=tab1429) _ tabs1429 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11706368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1429
def bits1430 : ℕ := eval% primeBits 8192 11714560 sieveRows flagsBase
def tab1430 : ℕ := eval% bytePrefixes bits1430 0 1024
theorem raw1430 : primeBits 8192 11714560 sieveRows flagsBase=bits1430 := by decide +kernel
theorem tabs1430 : tab1430=bytePrefixes bits1430 0 1024 := by decide +kernel
def leaf1430 : CountRange 11714560 11722752 770519 771028 := by
  apply makeRange (bytes:=1024) (mask:=bits1430) (tab:=tab1430) _ tabs1430 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11714560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1430
def bits1431 : ℕ := eval% primeBits 8192 11722752 sieveRows flagsBase
def tab1431 : ℕ := eval% bytePrefixes bits1431 0 1024
theorem raw1431 : primeBits 8192 11722752 sieveRows flagsBase=bits1431 := by decide +kernel
theorem tabs1431 : tab1431=bytePrefixes bits1431 0 1024 := by decide +kernel
def leaf1431 : CountRange 11722752 11730944 771028 771517 := by
  apply makeRange (bytes:=1024) (mask:=bits1431) (tab:=tab1431) _ tabs1431 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11722752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1431
def bits1432 : ℕ := eval% primeBits 8192 11730944 sieveRows flagsBase
def tab1432 : ℕ := eval% bytePrefixes bits1432 0 1024
theorem raw1432 : primeBits 8192 11730944 sieveRows flagsBase=bits1432 := by decide +kernel
theorem tabs1432 : tab1432=bytePrefixes bits1432 0 1024 := by decide +kernel
def leaf1432 : CountRange 11730944 11739136 771517 772027 := by
  apply makeRange (bytes:=1024) (mask:=bits1432) (tab:=tab1432) _ tabs1432 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11730944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1432
def bits1433 : ℕ := eval% primeBits 8192 11739136 sieveRows flagsBase
def tab1433 : ℕ := eval% bytePrefixes bits1433 0 1024
theorem raw1433 : primeBits 8192 11739136 sieveRows flagsBase=bits1433 := by decide +kernel
theorem tabs1433 : tab1433=bytePrefixes bits1433 0 1024 := by decide +kernel
def leaf1433 : CountRange 11739136 11747328 772027 772530 := by
  apply makeRange (bytes:=1024) (mask:=bits1433) (tab:=tab1433) _ tabs1433 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11739136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1433
def bits1434 : ℕ := eval% primeBits 8192 11747328 sieveRows flagsBase
def tab1434 : ℕ := eval% bytePrefixes bits1434 0 1024
theorem raw1434 : primeBits 8192 11747328 sieveRows flagsBase=bits1434 := by decide +kernel
theorem tabs1434 : tab1434=bytePrefixes bits1434 0 1024 := by decide +kernel
def leaf1434 : CountRange 11747328 11755520 772530 773034 := by
  apply makeRange (bytes:=1024) (mask:=bits1434) (tab:=tab1434) _ tabs1434 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11747328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1434
def bits1435 : ℕ := eval% primeBits 8192 11755520 sieveRows flagsBase
def tab1435 : ℕ := eval% bytePrefixes bits1435 0 1024
theorem raw1435 : primeBits 8192 11755520 sieveRows flagsBase=bits1435 := by decide +kernel
theorem tabs1435 : tab1435=bytePrefixes bits1435 0 1024 := by decide +kernel
def leaf1435 : CountRange 11755520 11763712 773034 773528 := by
  apply makeRange (bytes:=1024) (mask:=bits1435) (tab:=tab1435) _ tabs1435 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11755520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1435
def bits1436 : ℕ := eval% primeBits 8192 11763712 sieveRows flagsBase
def tab1436 : ℕ := eval% bytePrefixes bits1436 0 1024
theorem raw1436 : primeBits 8192 11763712 sieveRows flagsBase=bits1436 := by decide +kernel
theorem tabs1436 : tab1436=bytePrefixes bits1436 0 1024 := by decide +kernel
def leaf1436 : CountRange 11763712 11771904 773528 774030 := by
  apply makeRange (bytes:=1024) (mask:=bits1436) (tab:=tab1436) _ tabs1436 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11763712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1436
def bits1437 : ℕ := eval% primeBits 8192 11771904 sieveRows flagsBase
def tab1437 : ℕ := eval% bytePrefixes bits1437 0 1024
theorem raw1437 : primeBits 8192 11771904 sieveRows flagsBase=bits1437 := by decide +kernel
theorem tabs1437 : tab1437=bytePrefixes bits1437 0 1024 := by decide +kernel
def leaf1437 : CountRange 11771904 11780096 774030 774522 := by
  apply makeRange (bytes:=1024) (mask:=bits1437) (tab:=tab1437) _ tabs1437 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11771904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1437
def bits1438 : ℕ := eval% primeBits 8192 11780096 sieveRows flagsBase
def tab1438 : ℕ := eval% bytePrefixes bits1438 0 1024
theorem raw1438 : primeBits 8192 11780096 sieveRows flagsBase=bits1438 := by decide +kernel
theorem tabs1438 : tab1438=bytePrefixes bits1438 0 1024 := by decide +kernel
def leaf1438 : CountRange 11780096 11788288 774522 775058 := by
  apply makeRange (bytes:=1024) (mask:=bits1438) (tab:=tab1438) _ tabs1438 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11780096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1438
def bits1439 : ℕ := eval% primeBits 8192 11788288 sieveRows flagsBase
def tab1439 : ℕ := eval% bytePrefixes bits1439 0 1024
theorem raw1439 : primeBits 8192 11788288 sieveRows flagsBase=bits1439 := by decide +kernel
theorem tabs1439 : tab1439=bytePrefixes bits1439 0 1024 := by decide +kernel
def leaf1439 : CountRange 11788288 11796480 775058 775549 := by
  apply makeRange (bytes:=1024) (mask:=bits1439) (tab:=tab1439) _ tabs1439 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=11788288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1439
def group44 : CountRange 11534336 11796480 759401 775549 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1408 leaf1409) (joinRange leaf1410 leaf1411)) (joinRange (joinRange leaf1412 leaf1413) (joinRange leaf1414 leaf1415))) (joinRange (joinRange (joinRange leaf1416 leaf1417) (joinRange leaf1418 leaf1419)) (joinRange (joinRange leaf1420 leaf1421) (joinRange leaf1422 leaf1423)))) (joinRange (joinRange (joinRange (joinRange leaf1424 leaf1425) (joinRange leaf1426 leaf1427)) (joinRange (joinRange leaf1428 leaf1429) (joinRange leaf1430 leaf1431))) (joinRange (joinRange (joinRange leaf1432 leaf1433) (joinRange leaf1434 leaf1435)) (joinRange (joinRange leaf1436 leaf1437) (joinRange leaf1438 leaf1439)))))
end FiroozCount.R11
