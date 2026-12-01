import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits2592 : ℕ := eval% primeBits 8192 21233664 sieveRows flagsBase
def tab2592 : ℕ := eval% bytePrefixes bits2592 0 1024
theorem raw2592 : primeBits 8192 21233664 sieveRows flagsBase=bits2592 := by decide +kernel
theorem tabs2592 : tab2592=bytePrefixes bits2592 0 1024 := by decide +kernel
def leaf2592 : CountRange 21233664 21241856 1343756 1344235 := by
  apply makeRange (bytes:=1024) (mask:=bits2592) (tab:=tab2592) _ tabs2592 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21233664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2592
def bits2593 : ℕ := eval% primeBits 8192 21241856 sieveRows flagsBase
def tab2593 : ℕ := eval% bytePrefixes bits2593 0 1024
theorem raw2593 : primeBits 8192 21241856 sieveRows flagsBase=bits2593 := by decide +kernel
theorem tabs2593 : tab2593=bytePrefixes bits2593 0 1024 := by decide +kernel
def leaf2593 : CountRange 21241856 21250048 1344235 1344719 := by
  apply makeRange (bytes:=1024) (mask:=bits2593) (tab:=tab2593) _ tabs2593 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21241856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2593
def bits2594 : ℕ := eval% primeBits 8192 21250048 sieveRows flagsBase
def tab2594 : ℕ := eval% bytePrefixes bits2594 0 1024
theorem raw2594 : primeBits 8192 21250048 sieveRows flagsBase=bits2594 := by decide +kernel
theorem tabs2594 : tab2594=bytePrefixes bits2594 0 1024 := by decide +kernel
def leaf2594 : CountRange 21250048 21258240 1344719 1345207 := by
  apply makeRange (bytes:=1024) (mask:=bits2594) (tab:=tab2594) _ tabs2594 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21250048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2594
def bits2595 : ℕ := eval% primeBits 8192 21258240 sieveRows flagsBase
def tab2595 : ℕ := eval% bytePrefixes bits2595 0 1024
theorem raw2595 : primeBits 8192 21258240 sieveRows flagsBase=bits2595 := by decide +kernel
theorem tabs2595 : tab2595=bytePrefixes bits2595 0 1024 := by decide +kernel
def leaf2595 : CountRange 21258240 21266432 1345207 1345711 := by
  apply makeRange (bytes:=1024) (mask:=bits2595) (tab:=tab2595) _ tabs2595 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21258240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2595
def bits2596 : ℕ := eval% primeBits 8192 21266432 sieveRows flagsBase
def tab2596 : ℕ := eval% bytePrefixes bits2596 0 1024
theorem raw2596 : primeBits 8192 21266432 sieveRows flagsBase=bits2596 := by decide +kernel
theorem tabs2596 : tab2596=bytePrefixes bits2596 0 1024 := by decide +kernel
def leaf2596 : CountRange 21266432 21274624 1345711 1346212 := by
  apply makeRange (bytes:=1024) (mask:=bits2596) (tab:=tab2596) _ tabs2596 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21266432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2596
def bits2597 : ℕ := eval% primeBits 8192 21274624 sieveRows flagsBase
def tab2597 : ℕ := eval% bytePrefixes bits2597 0 1024
theorem raw2597 : primeBits 8192 21274624 sieveRows flagsBase=bits2597 := by decide +kernel
theorem tabs2597 : tab2597=bytePrefixes bits2597 0 1024 := by decide +kernel
def leaf2597 : CountRange 21274624 21282816 1346212 1346717 := by
  apply makeRange (bytes:=1024) (mask:=bits2597) (tab:=tab2597) _ tabs2597 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21274624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2597
def bits2598 : ℕ := eval% primeBits 8192 21282816 sieveRows flagsBase
def tab2598 : ℕ := eval% bytePrefixes bits2598 0 1024
theorem raw2598 : primeBits 8192 21282816 sieveRows flagsBase=bits2598 := by decide +kernel
theorem tabs2598 : tab2598=bytePrefixes bits2598 0 1024 := by decide +kernel
def leaf2598 : CountRange 21282816 21291008 1346717 1347209 := by
  apply makeRange (bytes:=1024) (mask:=bits2598) (tab:=tab2598) _ tabs2598 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21282816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2598
def bits2599 : ℕ := eval% primeBits 8192 21291008 sieveRows flagsBase
def tab2599 : ℕ := eval% bytePrefixes bits2599 0 1024
theorem raw2599 : primeBits 8192 21291008 sieveRows flagsBase=bits2599 := by decide +kernel
theorem tabs2599 : tab2599=bytePrefixes bits2599 0 1024 := by decide +kernel
def leaf2599 : CountRange 21291008 21299200 1347209 1347701 := by
  apply makeRange (bytes:=1024) (mask:=bits2599) (tab:=tab2599) _ tabs2599 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21291008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2599
def bits2600 : ℕ := eval% primeBits 8192 21299200 sieveRows flagsBase
def tab2600 : ℕ := eval% bytePrefixes bits2600 0 1024
theorem raw2600 : primeBits 8192 21299200 sieveRows flagsBase=bits2600 := by decide +kernel
theorem tabs2600 : tab2600=bytePrefixes bits2600 0 1024 := by decide +kernel
def leaf2600 : CountRange 21299200 21307392 1347701 1348174 := by
  apply makeRange (bytes:=1024) (mask:=bits2600) (tab:=tab2600) _ tabs2600 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21299200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2600
def bits2601 : ℕ := eval% primeBits 8192 21307392 sieveRows flagsBase
def tab2601 : ℕ := eval% bytePrefixes bits2601 0 1024
theorem raw2601 : primeBits 8192 21307392 sieveRows flagsBase=bits2601 := by decide +kernel
theorem tabs2601 : tab2601=bytePrefixes bits2601 0 1024 := by decide +kernel
def leaf2601 : CountRange 21307392 21315584 1348174 1348667 := by
  apply makeRange (bytes:=1024) (mask:=bits2601) (tab:=tab2601) _ tabs2601 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21307392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2601
def bits2602 : ℕ := eval% primeBits 8192 21315584 sieveRows flagsBase
def tab2602 : ℕ := eval% bytePrefixes bits2602 0 1024
theorem raw2602 : primeBits 8192 21315584 sieveRows flagsBase=bits2602 := by decide +kernel
theorem tabs2602 : tab2602=bytePrefixes bits2602 0 1024 := by decide +kernel
def leaf2602 : CountRange 21315584 21323776 1348667 1349141 := by
  apply makeRange (bytes:=1024) (mask:=bits2602) (tab:=tab2602) _ tabs2602 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21315584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2602
def bits2603 : ℕ := eval% primeBits 8192 21323776 sieveRows flagsBase
def tab2603 : ℕ := eval% bytePrefixes bits2603 0 1024
theorem raw2603 : primeBits 8192 21323776 sieveRows flagsBase=bits2603 := by decide +kernel
theorem tabs2603 : tab2603=bytePrefixes bits2603 0 1024 := by decide +kernel
def leaf2603 : CountRange 21323776 21331968 1349141 1349628 := by
  apply makeRange (bytes:=1024) (mask:=bits2603) (tab:=tab2603) _ tabs2603 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21323776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2603
def bits2604 : ℕ := eval% primeBits 8192 21331968 sieveRows flagsBase
def tab2604 : ℕ := eval% bytePrefixes bits2604 0 1024
theorem raw2604 : primeBits 8192 21331968 sieveRows flagsBase=bits2604 := by decide +kernel
theorem tabs2604 : tab2604=bytePrefixes bits2604 0 1024 := by decide +kernel
def leaf2604 : CountRange 21331968 21340160 1349628 1350105 := by
  apply makeRange (bytes:=1024) (mask:=bits2604) (tab:=tab2604) _ tabs2604 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21331968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2604
def bits2605 : ℕ := eval% primeBits 8192 21340160 sieveRows flagsBase
def tab2605 : ℕ := eval% bytePrefixes bits2605 0 1024
theorem raw2605 : primeBits 8192 21340160 sieveRows flagsBase=bits2605 := by decide +kernel
theorem tabs2605 : tab2605=bytePrefixes bits2605 0 1024 := by decide +kernel
def leaf2605 : CountRange 21340160 21348352 1350105 1350594 := by
  apply makeRange (bytes:=1024) (mask:=bits2605) (tab:=tab2605) _ tabs2605 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21340160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2605
def bits2606 : ℕ := eval% primeBits 8192 21348352 sieveRows flagsBase
def tab2606 : ℕ := eval% bytePrefixes bits2606 0 1024
theorem raw2606 : primeBits 8192 21348352 sieveRows flagsBase=bits2606 := by decide +kernel
theorem tabs2606 : tab2606=bytePrefixes bits2606 0 1024 := by decide +kernel
def leaf2606 : CountRange 21348352 21356544 1350594 1351065 := by
  apply makeRange (bytes:=1024) (mask:=bits2606) (tab:=tab2606) _ tabs2606 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21348352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2606
def bits2607 : ℕ := eval% primeBits 8192 21356544 sieveRows flagsBase
def tab2607 : ℕ := eval% bytePrefixes bits2607 0 1024
theorem raw2607 : primeBits 8192 21356544 sieveRows flagsBase=bits2607 := by decide +kernel
theorem tabs2607 : tab2607=bytePrefixes bits2607 0 1024 := by decide +kernel
def leaf2607 : CountRange 21356544 21364736 1351065 1351557 := by
  apply makeRange (bytes:=1024) (mask:=bits2607) (tab:=tab2607) _ tabs2607 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21356544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2607
def bits2608 : ℕ := eval% primeBits 8192 21364736 sieveRows flagsBase
def tab2608 : ℕ := eval% bytePrefixes bits2608 0 1024
theorem raw2608 : primeBits 8192 21364736 sieveRows flagsBase=bits2608 := by decide +kernel
theorem tabs2608 : tab2608=bytePrefixes bits2608 0 1024 := by decide +kernel
def leaf2608 : CountRange 21364736 21372928 1351557 1352043 := by
  apply makeRange (bytes:=1024) (mask:=bits2608) (tab:=tab2608) _ tabs2608 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21364736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2608
def bits2609 : ℕ := eval% primeBits 8192 21372928 sieveRows flagsBase
def tab2609 : ℕ := eval% bytePrefixes bits2609 0 1024
theorem raw2609 : primeBits 8192 21372928 sieveRows flagsBase=bits2609 := by decide +kernel
theorem tabs2609 : tab2609=bytePrefixes bits2609 0 1024 := by decide +kernel
def leaf2609 : CountRange 21372928 21381120 1352043 1352536 := by
  apply makeRange (bytes:=1024) (mask:=bits2609) (tab:=tab2609) _ tabs2609 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21372928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2609
def bits2610 : ℕ := eval% primeBits 8192 21381120 sieveRows flagsBase
def tab2610 : ℕ := eval% bytePrefixes bits2610 0 1024
theorem raw2610 : primeBits 8192 21381120 sieveRows flagsBase=bits2610 := by decide +kernel
theorem tabs2610 : tab2610=bytePrefixes bits2610 0 1024 := by decide +kernel
def leaf2610 : CountRange 21381120 21389312 1352536 1353019 := by
  apply makeRange (bytes:=1024) (mask:=bits2610) (tab:=tab2610) _ tabs2610 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21381120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2610
def bits2611 : ℕ := eval% primeBits 8192 21389312 sieveRows flagsBase
def tab2611 : ℕ := eval% bytePrefixes bits2611 0 1024
theorem raw2611 : primeBits 8192 21389312 sieveRows flagsBase=bits2611 := by decide +kernel
theorem tabs2611 : tab2611=bytePrefixes bits2611 0 1024 := by decide +kernel
def leaf2611 : CountRange 21389312 21397504 1353019 1353505 := by
  apply makeRange (bytes:=1024) (mask:=bits2611) (tab:=tab2611) _ tabs2611 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21389312) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2611
def bits2612 : ℕ := eval% primeBits 8192 21397504 sieveRows flagsBase
def tab2612 : ℕ := eval% bytePrefixes bits2612 0 1024
theorem raw2612 : primeBits 8192 21397504 sieveRows flagsBase=bits2612 := by decide +kernel
theorem tabs2612 : tab2612=bytePrefixes bits2612 0 1024 := by decide +kernel
def leaf2612 : CountRange 21397504 21405696 1353505 1353978 := by
  apply makeRange (bytes:=1024) (mask:=bits2612) (tab:=tab2612) _ tabs2612 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21397504) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2612
def bits2613 : ℕ := eval% primeBits 8192 21405696 sieveRows flagsBase
def tab2613 : ℕ := eval% bytePrefixes bits2613 0 1024
theorem raw2613 : primeBits 8192 21405696 sieveRows flagsBase=bits2613 := by decide +kernel
theorem tabs2613 : tab2613=bytePrefixes bits2613 0 1024 := by decide +kernel
def leaf2613 : CountRange 21405696 21413888 1353978 1354480 := by
  apply makeRange (bytes:=1024) (mask:=bits2613) (tab:=tab2613) _ tabs2613 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21405696) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2613
def bits2614 : ℕ := eval% primeBits 8192 21413888 sieveRows flagsBase
def tab2614 : ℕ := eval% bytePrefixes bits2614 0 1024
theorem raw2614 : primeBits 8192 21413888 sieveRows flagsBase=bits2614 := by decide +kernel
theorem tabs2614 : tab2614=bytePrefixes bits2614 0 1024 := by decide +kernel
def leaf2614 : CountRange 21413888 21422080 1354480 1354949 := by
  apply makeRange (bytes:=1024) (mask:=bits2614) (tab:=tab2614) _ tabs2614 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21413888) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2614
def bits2615 : ℕ := eval% primeBits 8192 21422080 sieveRows flagsBase
def tab2615 : ℕ := eval% bytePrefixes bits2615 0 1024
theorem raw2615 : primeBits 8192 21422080 sieveRows flagsBase=bits2615 := by decide +kernel
theorem tabs2615 : tab2615=bytePrefixes bits2615 0 1024 := by decide +kernel
def leaf2615 : CountRange 21422080 21430272 1354949 1355437 := by
  apply makeRange (bytes:=1024) (mask:=bits2615) (tab:=tab2615) _ tabs2615 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21422080) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2615
def bits2616 : ℕ := eval% primeBits 8192 21430272 sieveRows flagsBase
def tab2616 : ℕ := eval% bytePrefixes bits2616 0 1024
theorem raw2616 : primeBits 8192 21430272 sieveRows flagsBase=bits2616 := by decide +kernel
theorem tabs2616 : tab2616=bytePrefixes bits2616 0 1024 := by decide +kernel
def leaf2616 : CountRange 21430272 21438464 1355437 1355917 := by
  apply makeRange (bytes:=1024) (mask:=bits2616) (tab:=tab2616) _ tabs2616 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21430272) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2616
def bits2617 : ℕ := eval% primeBits 8192 21438464 sieveRows flagsBase
def tab2617 : ℕ := eval% bytePrefixes bits2617 0 1024
theorem raw2617 : primeBits 8192 21438464 sieveRows flagsBase=bits2617 := by decide +kernel
theorem tabs2617 : tab2617=bytePrefixes bits2617 0 1024 := by decide +kernel
def leaf2617 : CountRange 21438464 21446656 1355917 1356418 := by
  apply makeRange (bytes:=1024) (mask:=bits2617) (tab:=tab2617) _ tabs2617 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21438464) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2617
def bits2618 : ℕ := eval% primeBits 8192 21446656 sieveRows flagsBase
def tab2618 : ℕ := eval% bytePrefixes bits2618 0 1024
theorem raw2618 : primeBits 8192 21446656 sieveRows flagsBase=bits2618 := by decide +kernel
theorem tabs2618 : tab2618=bytePrefixes bits2618 0 1024 := by decide +kernel
def leaf2618 : CountRange 21446656 21454848 1356418 1356913 := by
  apply makeRange (bytes:=1024) (mask:=bits2618) (tab:=tab2618) _ tabs2618 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21446656) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2618
def bits2619 : ℕ := eval% primeBits 8192 21454848 sieveRows flagsBase
def tab2619 : ℕ := eval% bytePrefixes bits2619 0 1024
theorem raw2619 : primeBits 8192 21454848 sieveRows flagsBase=bits2619 := by decide +kernel
theorem tabs2619 : tab2619=bytePrefixes bits2619 0 1024 := by decide +kernel
def leaf2619 : CountRange 21454848 21463040 1356913 1357415 := by
  apply makeRange (bytes:=1024) (mask:=bits2619) (tab:=tab2619) _ tabs2619 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21454848) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2619
def bits2620 : ℕ := eval% primeBits 8192 21463040 sieveRows flagsBase
def tab2620 : ℕ := eval% bytePrefixes bits2620 0 1024
theorem raw2620 : primeBits 8192 21463040 sieveRows flagsBase=bits2620 := by decide +kernel
theorem tabs2620 : tab2620=bytePrefixes bits2620 0 1024 := by decide +kernel
def leaf2620 : CountRange 21463040 21471232 1357415 1357908 := by
  apply makeRange (bytes:=1024) (mask:=bits2620) (tab:=tab2620) _ tabs2620 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21463040) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2620
def bits2621 : ℕ := eval% primeBits 8192 21471232 sieveRows flagsBase
def tab2621 : ℕ := eval% bytePrefixes bits2621 0 1024
theorem raw2621 : primeBits 8192 21471232 sieveRows flagsBase=bits2621 := by decide +kernel
theorem tabs2621 : tab2621=bytePrefixes bits2621 0 1024 := by decide +kernel
def leaf2621 : CountRange 21471232 21479424 1357908 1358410 := by
  apply makeRange (bytes:=1024) (mask:=bits2621) (tab:=tab2621) _ tabs2621 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21471232) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2621
def bits2622 : ℕ := eval% primeBits 8192 21479424 sieveRows flagsBase
def tab2622 : ℕ := eval% bytePrefixes bits2622 0 1024
theorem raw2622 : primeBits 8192 21479424 sieveRows flagsBase=bits2622 := by decide +kernel
theorem tabs2622 : tab2622=bytePrefixes bits2622 0 1024 := by decide +kernel
def leaf2622 : CountRange 21479424 21487616 1358410 1358903 := by
  apply makeRange (bytes:=1024) (mask:=bits2622) (tab:=tab2622) _ tabs2622 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21479424) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2622
def bits2623 : ℕ := eval% primeBits 8192 21487616 sieveRows flagsBase
def tab2623 : ℕ := eval% bytePrefixes bits2623 0 1024
theorem raw2623 : primeBits 8192 21487616 sieveRows flagsBase=bits2623 := by decide +kernel
theorem tabs2623 : tab2623=bytePrefixes bits2623 0 1024 := by decide +kernel
def leaf2623 : CountRange 21487616 21495808 1358903 1359382 := by
  apply makeRange (bytes:=1024) (mask:=bits2623) (tab:=tab2623) _ tabs2623 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=21487616) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw2623
def group81 : CountRange 21233664 21495808 1343756 1359382 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf2592 leaf2593) (joinRange leaf2594 leaf2595)) (joinRange (joinRange leaf2596 leaf2597) (joinRange leaf2598 leaf2599))) (joinRange (joinRange (joinRange leaf2600 leaf2601) (joinRange leaf2602 leaf2603)) (joinRange (joinRange leaf2604 leaf2605) (joinRange leaf2606 leaf2607)))) (joinRange (joinRange (joinRange (joinRange leaf2608 leaf2609) (joinRange leaf2610 leaf2611)) (joinRange (joinRange leaf2612 leaf2613) (joinRange leaf2614 leaf2615))) (joinRange (joinRange (joinRange leaf2616 leaf2617) (joinRange leaf2618 leaf2619)) (joinRange (joinRange leaf2620 leaf2621) (joinRange leaf2622 leaf2623)))))
end FiroozCount.R11
