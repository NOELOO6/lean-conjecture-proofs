import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits1504 : ℕ := eval% primeBits 8192 12320768 sieveRows flagsBase
def tab1504 : ℕ := eval% bytePrefixes bits1504 0 1024
theorem raw1504 : primeBits 8192 12320768 sieveRows flagsBase=bits1504 := by decide +kernel
theorem tabs1504 : tab1504=bytePrefixes bits1504 0 1024 := by decide +kernel
def leaf1504 : CountRange 12320768 12328960 807738 808228 := by
  apply makeRange (bytes:=1024) (mask:=bits1504) (tab:=tab1504) _ tabs1504 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12320768) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1504
def bits1505 : ℕ := eval% primeBits 8192 12328960 sieveRows flagsBase
def tab1505 : ℕ := eval% bytePrefixes bits1505 0 1024
theorem raw1505 : primeBits 8192 12328960 sieveRows flagsBase=bits1505 := by decide +kernel
theorem tabs1505 : tab1505=bytePrefixes bits1505 0 1024 := by decide +kernel
def leaf1505 : CountRange 12328960 12337152 808228 808716 := by
  apply makeRange (bytes:=1024) (mask:=bits1505) (tab:=tab1505) _ tabs1505 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12328960) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1505
def bits1506 : ℕ := eval% primeBits 8192 12337152 sieveRows flagsBase
def tab1506 : ℕ := eval% bytePrefixes bits1506 0 1024
theorem raw1506 : primeBits 8192 12337152 sieveRows flagsBase=bits1506 := by decide +kernel
theorem tabs1506 : tab1506=bytePrefixes bits1506 0 1024 := by decide +kernel
def leaf1506 : CountRange 12337152 12345344 808716 809197 := by
  apply makeRange (bytes:=1024) (mask:=bits1506) (tab:=tab1506) _ tabs1506 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12337152) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1506
def bits1507 : ℕ := eval% primeBits 8192 12345344 sieveRows flagsBase
def tab1507 : ℕ := eval% bytePrefixes bits1507 0 1024
theorem raw1507 : primeBits 8192 12345344 sieveRows flagsBase=bits1507 := by decide +kernel
theorem tabs1507 : tab1507=bytePrefixes bits1507 0 1024 := by decide +kernel
def leaf1507 : CountRange 12345344 12353536 809197 809705 := by
  apply makeRange (bytes:=1024) (mask:=bits1507) (tab:=tab1507) _ tabs1507 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12345344) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1507
def bits1508 : ℕ := eval% primeBits 8192 12353536 sieveRows flagsBase
def tab1508 : ℕ := eval% bytePrefixes bits1508 0 1024
theorem raw1508 : primeBits 8192 12353536 sieveRows flagsBase=bits1508 := by decide +kernel
theorem tabs1508 : tab1508=bytePrefixes bits1508 0 1024 := by decide +kernel
def leaf1508 : CountRange 12353536 12361728 809705 810212 := by
  apply makeRange (bytes:=1024) (mask:=bits1508) (tab:=tab1508) _ tabs1508 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12353536) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1508
def bits1509 : ℕ := eval% primeBits 8192 12361728 sieveRows flagsBase
def tab1509 : ℕ := eval% bytePrefixes bits1509 0 1024
theorem raw1509 : primeBits 8192 12361728 sieveRows flagsBase=bits1509 := by decide +kernel
theorem tabs1509 : tab1509=bytePrefixes bits1509 0 1024 := by decide +kernel
def leaf1509 : CountRange 12361728 12369920 810212 810773 := by
  apply makeRange (bytes:=1024) (mask:=bits1509) (tab:=tab1509) _ tabs1509 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12361728) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1509
def bits1510 : ℕ := eval% primeBits 8192 12369920 sieveRows flagsBase
def tab1510 : ℕ := eval% bytePrefixes bits1510 0 1024
theorem raw1510 : primeBits 8192 12369920 sieveRows flagsBase=bits1510 := by decide +kernel
theorem tabs1510 : tab1510=bytePrefixes bits1510 0 1024 := by decide +kernel
def leaf1510 : CountRange 12369920 12378112 810773 811257 := by
  apply makeRange (bytes:=1024) (mask:=bits1510) (tab:=tab1510) _ tabs1510 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12369920) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1510
def bits1511 : ℕ := eval% primeBits 8192 12378112 sieveRows flagsBase
def tab1511 : ℕ := eval% bytePrefixes bits1511 0 1024
theorem raw1511 : primeBits 8192 12378112 sieveRows flagsBase=bits1511 := by decide +kernel
theorem tabs1511 : tab1511=bytePrefixes bits1511 0 1024 := by decide +kernel
def leaf1511 : CountRange 12378112 12386304 811257 811762 := by
  apply makeRange (bytes:=1024) (mask:=bits1511) (tab:=tab1511) _ tabs1511 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12378112) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1511
def bits1512 : ℕ := eval% primeBits 8192 12386304 sieveRows flagsBase
def tab1512 : ℕ := eval% bytePrefixes bits1512 0 1024
theorem raw1512 : primeBits 8192 12386304 sieveRows flagsBase=bits1512 := by decide +kernel
theorem tabs1512 : tab1512=bytePrefixes bits1512 0 1024 := by decide +kernel
def leaf1512 : CountRange 12386304 12394496 811762 812264 := by
  apply makeRange (bytes:=1024) (mask:=bits1512) (tab:=tab1512) _ tabs1512 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12386304) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1512
def bits1513 : ℕ := eval% primeBits 8192 12394496 sieveRows flagsBase
def tab1513 : ℕ := eval% bytePrefixes bits1513 0 1024
theorem raw1513 : primeBits 8192 12394496 sieveRows flagsBase=bits1513 := by decide +kernel
theorem tabs1513 : tab1513=bytePrefixes bits1513 0 1024 := by decide +kernel
def leaf1513 : CountRange 12394496 12402688 812264 812763 := by
  apply makeRange (bytes:=1024) (mask:=bits1513) (tab:=tab1513) _ tabs1513 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12394496) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1513
def bits1514 : ℕ := eval% primeBits 8192 12402688 sieveRows flagsBase
def tab1514 : ℕ := eval% bytePrefixes bits1514 0 1024
theorem raw1514 : primeBits 8192 12402688 sieveRows flagsBase=bits1514 := by decide +kernel
theorem tabs1514 : tab1514=bytePrefixes bits1514 0 1024 := by decide +kernel
def leaf1514 : CountRange 12402688 12410880 812763 813279 := by
  apply makeRange (bytes:=1024) (mask:=bits1514) (tab:=tab1514) _ tabs1514 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12402688) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1514
def bits1515 : ℕ := eval% primeBits 8192 12410880 sieveRows flagsBase
def tab1515 : ℕ := eval% bytePrefixes bits1515 0 1024
theorem raw1515 : primeBits 8192 12410880 sieveRows flagsBase=bits1515 := by decide +kernel
theorem tabs1515 : tab1515=bytePrefixes bits1515 0 1024 := by decide +kernel
def leaf1515 : CountRange 12410880 12419072 813279 813783 := by
  apply makeRange (bytes:=1024) (mask:=bits1515) (tab:=tab1515) _ tabs1515 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12410880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1515
def bits1516 : ℕ := eval% primeBits 8192 12419072 sieveRows flagsBase
def tab1516 : ℕ := eval% bytePrefixes bits1516 0 1024
theorem raw1516 : primeBits 8192 12419072 sieveRows flagsBase=bits1516 := by decide +kernel
theorem tabs1516 : tab1516=bytePrefixes bits1516 0 1024 := by decide +kernel
def leaf1516 : CountRange 12419072 12427264 813783 814296 := by
  apply makeRange (bytes:=1024) (mask:=bits1516) (tab:=tab1516) _ tabs1516 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12419072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1516
def bits1517 : ℕ := eval% primeBits 8192 12427264 sieveRows flagsBase
def tab1517 : ℕ := eval% bytePrefixes bits1517 0 1024
theorem raw1517 : primeBits 8192 12427264 sieveRows flagsBase=bits1517 := by decide +kernel
theorem tabs1517 : tab1517=bytePrefixes bits1517 0 1024 := by decide +kernel
def leaf1517 : CountRange 12427264 12435456 814296 814786 := by
  apply makeRange (bytes:=1024) (mask:=bits1517) (tab:=tab1517) _ tabs1517 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12427264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1517
def bits1518 : ℕ := eval% primeBits 8192 12435456 sieveRows flagsBase
def tab1518 : ℕ := eval% bytePrefixes bits1518 0 1024
theorem raw1518 : primeBits 8192 12435456 sieveRows flagsBase=bits1518 := by decide +kernel
theorem tabs1518 : tab1518=bytePrefixes bits1518 0 1024 := by decide +kernel
def leaf1518 : CountRange 12435456 12443648 814786 815285 := by
  apply makeRange (bytes:=1024) (mask:=bits1518) (tab:=tab1518) _ tabs1518 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12435456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1518
def bits1519 : ℕ := eval% primeBits 8192 12443648 sieveRows flagsBase
def tab1519 : ℕ := eval% bytePrefixes bits1519 0 1024
theorem raw1519 : primeBits 8192 12443648 sieveRows flagsBase=bits1519 := by decide +kernel
theorem tabs1519 : tab1519=bytePrefixes bits1519 0 1024 := by decide +kernel
def leaf1519 : CountRange 12443648 12451840 815285 815780 := by
  apply makeRange (bytes:=1024) (mask:=bits1519) (tab:=tab1519) _ tabs1519 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12443648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1519
def bits1520 : ℕ := eval% primeBits 8192 12451840 sieveRows flagsBase
def tab1520 : ℕ := eval% bytePrefixes bits1520 0 1024
theorem raw1520 : primeBits 8192 12451840 sieveRows flagsBase=bits1520 := by decide +kernel
theorem tabs1520 : tab1520=bytePrefixes bits1520 0 1024 := by decide +kernel
def leaf1520 : CountRange 12451840 12460032 815780 816288 := by
  apply makeRange (bytes:=1024) (mask:=bits1520) (tab:=tab1520) _ tabs1520 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12451840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1520
def bits1521 : ℕ := eval% primeBits 8192 12460032 sieveRows flagsBase
def tab1521 : ℕ := eval% bytePrefixes bits1521 0 1024
theorem raw1521 : primeBits 8192 12460032 sieveRows flagsBase=bits1521 := by decide +kernel
theorem tabs1521 : tab1521=bytePrefixes bits1521 0 1024 := by decide +kernel
def leaf1521 : CountRange 12460032 12468224 816288 816777 := by
  apply makeRange (bytes:=1024) (mask:=bits1521) (tab:=tab1521) _ tabs1521 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12460032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1521
def bits1522 : ℕ := eval% primeBits 8192 12468224 sieveRows flagsBase
def tab1522 : ℕ := eval% bytePrefixes bits1522 0 1024
theorem raw1522 : primeBits 8192 12468224 sieveRows flagsBase=bits1522 := by decide +kernel
theorem tabs1522 : tab1522=bytePrefixes bits1522 0 1024 := by decide +kernel
def leaf1522 : CountRange 12468224 12476416 816777 817278 := by
  apply makeRange (bytes:=1024) (mask:=bits1522) (tab:=tab1522) _ tabs1522 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12468224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1522
def bits1523 : ℕ := eval% primeBits 8192 12476416 sieveRows flagsBase
def tab1523 : ℕ := eval% bytePrefixes bits1523 0 1024
theorem raw1523 : primeBits 8192 12476416 sieveRows flagsBase=bits1523 := by decide +kernel
theorem tabs1523 : tab1523=bytePrefixes bits1523 0 1024 := by decide +kernel
def leaf1523 : CountRange 12476416 12484608 817278 817804 := by
  apply makeRange (bytes:=1024) (mask:=bits1523) (tab:=tab1523) _ tabs1523 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12476416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1523
def bits1524 : ℕ := eval% primeBits 8192 12484608 sieveRows flagsBase
def tab1524 : ℕ := eval% bytePrefixes bits1524 0 1024
theorem raw1524 : primeBits 8192 12484608 sieveRows flagsBase=bits1524 := by decide +kernel
theorem tabs1524 : tab1524=bytePrefixes bits1524 0 1024 := by decide +kernel
def leaf1524 : CountRange 12484608 12492800 817804 818292 := by
  apply makeRange (bytes:=1024) (mask:=bits1524) (tab:=tab1524) _ tabs1524 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12484608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1524
def bits1525 : ℕ := eval% primeBits 8192 12492800 sieveRows flagsBase
def tab1525 : ℕ := eval% bytePrefixes bits1525 0 1024
theorem raw1525 : primeBits 8192 12492800 sieveRows flagsBase=bits1525 := by decide +kernel
theorem tabs1525 : tab1525=bytePrefixes bits1525 0 1024 := by decide +kernel
def leaf1525 : CountRange 12492800 12500992 818292 818756 := by
  apply makeRange (bytes:=1024) (mask:=bits1525) (tab:=tab1525) _ tabs1525 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12492800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1525
def bits1526 : ℕ := eval% primeBits 8192 12500992 sieveRows flagsBase
def tab1526 : ℕ := eval% bytePrefixes bits1526 0 1024
theorem raw1526 : primeBits 8192 12500992 sieveRows flagsBase=bits1526 := by decide +kernel
theorem tabs1526 : tab1526=bytePrefixes bits1526 0 1024 := by decide +kernel
def leaf1526 : CountRange 12500992 12509184 818756 819252 := by
  apply makeRange (bytes:=1024) (mask:=bits1526) (tab:=tab1526) _ tabs1526 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12500992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1526
def bits1527 : ℕ := eval% primeBits 8192 12509184 sieveRows flagsBase
def tab1527 : ℕ := eval% bytePrefixes bits1527 0 1024
theorem raw1527 : primeBits 8192 12509184 sieveRows flagsBase=bits1527 := by decide +kernel
theorem tabs1527 : tab1527=bytePrefixes bits1527 0 1024 := by decide +kernel
def leaf1527 : CountRange 12509184 12517376 819252 819768 := by
  apply makeRange (bytes:=1024) (mask:=bits1527) (tab:=tab1527) _ tabs1527 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12509184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1527
def bits1528 : ℕ := eval% primeBits 8192 12517376 sieveRows flagsBase
def tab1528 : ℕ := eval% bytePrefixes bits1528 0 1024
theorem raw1528 : primeBits 8192 12517376 sieveRows flagsBase=bits1528 := by decide +kernel
theorem tabs1528 : tab1528=bytePrefixes bits1528 0 1024 := by decide +kernel
def leaf1528 : CountRange 12517376 12525568 819768 820286 := by
  apply makeRange (bytes:=1024) (mask:=bits1528) (tab:=tab1528) _ tabs1528 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12517376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1528
def bits1529 : ℕ := eval% primeBits 8192 12525568 sieveRows flagsBase
def tab1529 : ℕ := eval% bytePrefixes bits1529 0 1024
theorem raw1529 : primeBits 8192 12525568 sieveRows flagsBase=bits1529 := by decide +kernel
theorem tabs1529 : tab1529=bytePrefixes bits1529 0 1024 := by decide +kernel
def leaf1529 : CountRange 12525568 12533760 820286 820783 := by
  apply makeRange (bytes:=1024) (mask:=bits1529) (tab:=tab1529) _ tabs1529 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12525568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1529
def bits1530 : ℕ := eval% primeBits 8192 12533760 sieveRows flagsBase
def tab1530 : ℕ := eval% bytePrefixes bits1530 0 1024
theorem raw1530 : primeBits 8192 12533760 sieveRows flagsBase=bits1530 := by decide +kernel
theorem tabs1530 : tab1530=bytePrefixes bits1530 0 1024 := by decide +kernel
def leaf1530 : CountRange 12533760 12541952 820783 821256 := by
  apply makeRange (bytes:=1024) (mask:=bits1530) (tab:=tab1530) _ tabs1530 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12533760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1530
def bits1531 : ℕ := eval% primeBits 8192 12541952 sieveRows flagsBase
def tab1531 : ℕ := eval% bytePrefixes bits1531 0 1024
theorem raw1531 : primeBits 8192 12541952 sieveRows flagsBase=bits1531 := by decide +kernel
theorem tabs1531 : tab1531=bytePrefixes bits1531 0 1024 := by decide +kernel
def leaf1531 : CountRange 12541952 12550144 821256 821758 := by
  apply makeRange (bytes:=1024) (mask:=bits1531) (tab:=tab1531) _ tabs1531 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12541952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1531
def bits1532 : ℕ := eval% primeBits 8192 12550144 sieveRows flagsBase
def tab1532 : ℕ := eval% bytePrefixes bits1532 0 1024
theorem raw1532 : primeBits 8192 12550144 sieveRows flagsBase=bits1532 := by decide +kernel
theorem tabs1532 : tab1532=bytePrefixes bits1532 0 1024 := by decide +kernel
def leaf1532 : CountRange 12550144 12558336 821758 822264 := by
  apply makeRange (bytes:=1024) (mask:=bits1532) (tab:=tab1532) _ tabs1532 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12550144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1532
def bits1533 : ℕ := eval% primeBits 8192 12558336 sieveRows flagsBase
def tab1533 : ℕ := eval% bytePrefixes bits1533 0 1024
theorem raw1533 : primeBits 8192 12558336 sieveRows flagsBase=bits1533 := by decide +kernel
theorem tabs1533 : tab1533=bytePrefixes bits1533 0 1024 := by decide +kernel
def leaf1533 : CountRange 12558336 12566528 822264 822738 := by
  apply makeRange (bytes:=1024) (mask:=bits1533) (tab:=tab1533) _ tabs1533 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12558336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1533
def bits1534 : ℕ := eval% primeBits 8192 12566528 sieveRows flagsBase
def tab1534 : ℕ := eval% bytePrefixes bits1534 0 1024
theorem raw1534 : primeBits 8192 12566528 sieveRows flagsBase=bits1534 := by decide +kernel
theorem tabs1534 : tab1534=bytePrefixes bits1534 0 1024 := by decide +kernel
def leaf1534 : CountRange 12566528 12574720 822738 823246 := by
  apply makeRange (bytes:=1024) (mask:=bits1534) (tab:=tab1534) _ tabs1534 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12566528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1534
def bits1535 : ℕ := eval% primeBits 8192 12574720 sieveRows flagsBase
def tab1535 : ℕ := eval% bytePrefixes bits1535 0 1024
theorem raw1535 : primeBits 8192 12574720 sieveRows flagsBase=bits1535 := by decide +kernel
theorem tabs1535 : tab1535=bytePrefixes bits1535 0 1024 := by decide +kernel
def leaf1535 : CountRange 12574720 12582912 823246 823749 := by
  apply makeRange (bytes:=1024) (mask:=bits1535) (tab:=tab1535) _ tabs1535 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=12574720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw1535
def group47 : CountRange 12320768 12582912 807738 823749 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf1504 leaf1505) (joinRange leaf1506 leaf1507)) (joinRange (joinRange leaf1508 leaf1509) (joinRange leaf1510 leaf1511))) (joinRange (joinRange (joinRange leaf1512 leaf1513) (joinRange leaf1514 leaf1515)) (joinRange (joinRange leaf1516 leaf1517) (joinRange leaf1518 leaf1519)))) (joinRange (joinRange (joinRange (joinRange leaf1520 leaf1521) (joinRange leaf1522 leaf1523)) (joinRange (joinRange leaf1524 leaf1525) (joinRange leaf1526 leaf1527))) (joinRange (joinRange (joinRange leaf1528 leaf1529) (joinRange leaf1530 leaf1531)) (joinRange (joinRange leaf1532 leaf1533) (joinRange leaf1534 leaf1535)))))
end FiroozCount.R11
