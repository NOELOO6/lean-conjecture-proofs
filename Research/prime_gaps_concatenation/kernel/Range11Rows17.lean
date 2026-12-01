import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits544 : ℕ := eval% primeBits 8192 4456448 sieveRows flagsBase
def tab544 : ℕ := eval% bytePrefixes bits544 0 1024
theorem raw544 : primeBits 8192 4456448 sieveRows flagsBase=bits544 := by decide +kernel
theorem tabs544 : tab544=bytePrefixes bits544 0 1024 := by decide +kernel
def leaf544 : CountRange 4456448 4464640 313085 313619 := by
  apply makeRange (bytes:=1024) (mask:=bits544) (tab:=tab544) _ tabs544 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4456448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw544
def bits545 : ℕ := eval% primeBits 8192 4464640 sieveRows flagsBase
def tab545 : ℕ := eval% bytePrefixes bits545 0 1024
theorem raw545 : primeBits 8192 4464640 sieveRows flagsBase=bits545 := by decide +kernel
theorem tabs545 : tab545=bytePrefixes bits545 0 1024 := by decide +kernel
def leaf545 : CountRange 4464640 4472832 313619 314161 := by
  apply makeRange (bytes:=1024) (mask:=bits545) (tab:=tab545) _ tabs545 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4464640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw545
def bits546 : ℕ := eval% primeBits 8192 4472832 sieveRows flagsBase
def tab546 : ℕ := eval% bytePrefixes bits546 0 1024
theorem raw546 : primeBits 8192 4472832 sieveRows flagsBase=bits546 := by decide +kernel
theorem tabs546 : tab546=bytePrefixes bits546 0 1024 := by decide +kernel
def leaf546 : CountRange 4472832 4481024 314161 314695 := by
  apply makeRange (bytes:=1024) (mask:=bits546) (tab:=tab546) _ tabs546 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4472832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw546
def bits547 : ℕ := eval% primeBits 8192 4481024 sieveRows flagsBase
def tab547 : ℕ := eval% bytePrefixes bits547 0 1024
theorem raw547 : primeBits 8192 4481024 sieveRows flagsBase=bits547 := by decide +kernel
theorem tabs547 : tab547=bytePrefixes bits547 0 1024 := by decide +kernel
def leaf547 : CountRange 4481024 4489216 314695 315260 := by
  apply makeRange (bytes:=1024) (mask:=bits547) (tab:=tab547) _ tabs547 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4481024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw547
def bits548 : ℕ := eval% primeBits 8192 4489216 sieveRows flagsBase
def tab548 : ℕ := eval% bytePrefixes bits548 0 1024
theorem raw548 : primeBits 8192 4489216 sieveRows flagsBase=bits548 := by decide +kernel
theorem tabs548 : tab548=bytePrefixes bits548 0 1024 := by decide +kernel
def leaf548 : CountRange 4489216 4497408 315260 315786 := by
  apply makeRange (bytes:=1024) (mask:=bits548) (tab:=tab548) _ tabs548 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4489216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw548
def bits549 : ℕ := eval% primeBits 8192 4497408 sieveRows flagsBase
def tab549 : ℕ := eval% bytePrefixes bits549 0 1024
theorem raw549 : primeBits 8192 4497408 sieveRows flagsBase=bits549 := by decide +kernel
theorem tabs549 : tab549=bytePrefixes bits549 0 1024 := by decide +kernel
def leaf549 : CountRange 4497408 4505600 315786 316324 := by
  apply makeRange (bytes:=1024) (mask:=bits549) (tab:=tab549) _ tabs549 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4497408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw549
def bits550 : ℕ := eval% primeBits 8192 4505600 sieveRows flagsBase
def tab550 : ℕ := eval% bytePrefixes bits550 0 1024
theorem raw550 : primeBits 8192 4505600 sieveRows flagsBase=bits550 := by decide +kernel
theorem tabs550 : tab550=bytePrefixes bits550 0 1024 := by decide +kernel
def leaf550 : CountRange 4505600 4513792 316324 316837 := by
  apply makeRange (bytes:=1024) (mask:=bits550) (tab:=tab550) _ tabs550 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4505600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw550
def bits551 : ℕ := eval% primeBits 8192 4513792 sieveRows flagsBase
def tab551 : ℕ := eval% bytePrefixes bits551 0 1024
theorem raw551 : primeBits 8192 4513792 sieveRows flagsBase=bits551 := by decide +kernel
theorem tabs551 : tab551=bytePrefixes bits551 0 1024 := by decide +kernel
def leaf551 : CountRange 4513792 4521984 316837 317368 := by
  apply makeRange (bytes:=1024) (mask:=bits551) (tab:=tab551) _ tabs551 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4513792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw551
def bits552 : ℕ := eval% primeBits 8192 4521984 sieveRows flagsBase
def tab552 : ℕ := eval% bytePrefixes bits552 0 1024
theorem raw552 : primeBits 8192 4521984 sieveRows flagsBase=bits552 := by decide +kernel
theorem tabs552 : tab552=bytePrefixes bits552 0 1024 := by decide +kernel
def leaf552 : CountRange 4521984 4530176 317368 317893 := by
  apply makeRange (bytes:=1024) (mask:=bits552) (tab:=tab552) _ tabs552 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4521984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw552
def bits553 : ℕ := eval% primeBits 8192 4530176 sieveRows flagsBase
def tab553 : ℕ := eval% bytePrefixes bits553 0 1024
theorem raw553 : primeBits 8192 4530176 sieveRows flagsBase=bits553 := by decide +kernel
theorem tabs553 : tab553=bytePrefixes bits553 0 1024 := by decide +kernel
def leaf553 : CountRange 4530176 4538368 317893 318408 := by
  apply makeRange (bytes:=1024) (mask:=bits553) (tab:=tab553) _ tabs553 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4530176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw553
def bits554 : ℕ := eval% primeBits 8192 4538368 sieveRows flagsBase
def tab554 : ℕ := eval% bytePrefixes bits554 0 1024
theorem raw554 : primeBits 8192 4538368 sieveRows flagsBase=bits554 := by decide +kernel
theorem tabs554 : tab554=bytePrefixes bits554 0 1024 := by decide +kernel
def leaf554 : CountRange 4538368 4546560 318408 318951 := by
  apply makeRange (bytes:=1024) (mask:=bits554) (tab:=tab554) _ tabs554 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4538368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw554
def bits555 : ℕ := eval% primeBits 8192 4546560 sieveRows flagsBase
def tab555 : ℕ := eval% bytePrefixes bits555 0 1024
theorem raw555 : primeBits 8192 4546560 sieveRows flagsBase=bits555 := by decide +kernel
theorem tabs555 : tab555=bytePrefixes bits555 0 1024 := by decide +kernel
def leaf555 : CountRange 4546560 4554752 318951 319493 := by
  apply makeRange (bytes:=1024) (mask:=bits555) (tab:=tab555) _ tabs555 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4546560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw555
def bits556 : ℕ := eval% primeBits 8192 4554752 sieveRows flagsBase
def tab556 : ℕ := eval% bytePrefixes bits556 0 1024
theorem raw556 : primeBits 8192 4554752 sieveRows flagsBase=bits556 := by decide +kernel
theorem tabs556 : tab556=bytePrefixes bits556 0 1024 := by decide +kernel
def leaf556 : CountRange 4554752 4562944 319493 320021 := by
  apply makeRange (bytes:=1024) (mask:=bits556) (tab:=tab556) _ tabs556 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4554752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw556
def bits557 : ℕ := eval% primeBits 8192 4562944 sieveRows flagsBase
def tab557 : ℕ := eval% bytePrefixes bits557 0 1024
theorem raw557 : primeBits 8192 4562944 sieveRows flagsBase=bits557 := by decide +kernel
theorem tabs557 : tab557=bytePrefixes bits557 0 1024 := by decide +kernel
def leaf557 : CountRange 4562944 4571136 320021 320569 := by
  apply makeRange (bytes:=1024) (mask:=bits557) (tab:=tab557) _ tabs557 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4562944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw557
def bits558 : ℕ := eval% primeBits 8192 4571136 sieveRows flagsBase
def tab558 : ℕ := eval% bytePrefixes bits558 0 1024
theorem raw558 : primeBits 8192 4571136 sieveRows flagsBase=bits558 := by decide +kernel
theorem tabs558 : tab558=bytePrefixes bits558 0 1024 := by decide +kernel
def leaf558 : CountRange 4571136 4579328 320569 321097 := by
  apply makeRange (bytes:=1024) (mask:=bits558) (tab:=tab558) _ tabs558 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4571136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw558
def bits559 : ℕ := eval% primeBits 8192 4579328 sieveRows flagsBase
def tab559 : ℕ := eval% bytePrefixes bits559 0 1024
theorem raw559 : primeBits 8192 4579328 sieveRows flagsBase=bits559 := by decide +kernel
theorem tabs559 : tab559=bytePrefixes bits559 0 1024 := by decide +kernel
def leaf559 : CountRange 4579328 4587520 321097 321634 := by
  apply makeRange (bytes:=1024) (mask:=bits559) (tab:=tab559) _ tabs559 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4579328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw559
def bits560 : ℕ := eval% primeBits 8192 4587520 sieveRows flagsBase
def tab560 : ℕ := eval% bytePrefixes bits560 0 1024
theorem raw560 : primeBits 8192 4587520 sieveRows flagsBase=bits560 := by decide +kernel
theorem tabs560 : tab560=bytePrefixes bits560 0 1024 := by decide +kernel
def leaf560 : CountRange 4587520 4595712 321634 322168 := by
  apply makeRange (bytes:=1024) (mask:=bits560) (tab:=tab560) _ tabs560 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4587520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw560
def bits561 : ℕ := eval% primeBits 8192 4595712 sieveRows flagsBase
def tab561 : ℕ := eval% bytePrefixes bits561 0 1024
theorem raw561 : primeBits 8192 4595712 sieveRows flagsBase=bits561 := by decide +kernel
theorem tabs561 : tab561=bytePrefixes bits561 0 1024 := by decide +kernel
def leaf561 : CountRange 4595712 4603904 322168 322699 := by
  apply makeRange (bytes:=1024) (mask:=bits561) (tab:=tab561) _ tabs561 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4595712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw561
def bits562 : ℕ := eval% primeBits 8192 4603904 sieveRows flagsBase
def tab562 : ℕ := eval% bytePrefixes bits562 0 1024
theorem raw562 : primeBits 8192 4603904 sieveRows flagsBase=bits562 := by decide +kernel
theorem tabs562 : tab562=bytePrefixes bits562 0 1024 := by decide +kernel
def leaf562 : CountRange 4603904 4612096 322699 323243 := by
  apply makeRange (bytes:=1024) (mask:=bits562) (tab:=tab562) _ tabs562 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4603904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw562
def bits563 : ℕ := eval% primeBits 8192 4612096 sieveRows flagsBase
def tab563 : ℕ := eval% bytePrefixes bits563 0 1024
theorem raw563 : primeBits 8192 4612096 sieveRows flagsBase=bits563 := by decide +kernel
theorem tabs563 : tab563=bytePrefixes bits563 0 1024 := by decide +kernel
def leaf563 : CountRange 4612096 4620288 323243 323777 := by
  apply makeRange (bytes:=1024) (mask:=bits563) (tab:=tab563) _ tabs563 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4612096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw563
def bits564 : ℕ := eval% primeBits 8192 4620288 sieveRows flagsBase
def tab564 : ℕ := eval% bytePrefixes bits564 0 1024
theorem raw564 : primeBits 8192 4620288 sieveRows flagsBase=bits564 := by decide +kernel
theorem tabs564 : tab564=bytePrefixes bits564 0 1024 := by decide +kernel
def leaf564 : CountRange 4620288 4628480 323777 324300 := by
  apply makeRange (bytes:=1024) (mask:=bits564) (tab:=tab564) _ tabs564 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4620288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw564
def bits565 : ℕ := eval% primeBits 8192 4628480 sieveRows flagsBase
def tab565 : ℕ := eval% bytePrefixes bits565 0 1024
theorem raw565 : primeBits 8192 4628480 sieveRows flagsBase=bits565 := by decide +kernel
theorem tabs565 : tab565=bytePrefixes bits565 0 1024 := by decide +kernel
def leaf565 : CountRange 4628480 4636672 324300 324836 := by
  apply makeRange (bytes:=1024) (mask:=bits565) (tab:=tab565) _ tabs565 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4628480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw565
def bits566 : ℕ := eval% primeBits 8192 4636672 sieveRows flagsBase
def tab566 : ℕ := eval% bytePrefixes bits566 0 1024
theorem raw566 : primeBits 8192 4636672 sieveRows flagsBase=bits566 := by decide +kernel
theorem tabs566 : tab566=bytePrefixes bits566 0 1024 := by decide +kernel
def leaf566 : CountRange 4636672 4644864 324836 325359 := by
  apply makeRange (bytes:=1024) (mask:=bits566) (tab:=tab566) _ tabs566 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4636672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw566
def bits567 : ℕ := eval% primeBits 8192 4644864 sieveRows flagsBase
def tab567 : ℕ := eval% bytePrefixes bits567 0 1024
theorem raw567 : primeBits 8192 4644864 sieveRows flagsBase=bits567 := by decide +kernel
theorem tabs567 : tab567=bytePrefixes bits567 0 1024 := by decide +kernel
def leaf567 : CountRange 4644864 4653056 325359 325892 := by
  apply makeRange (bytes:=1024) (mask:=bits567) (tab:=tab567) _ tabs567 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4644864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw567
def bits568 : ℕ := eval% primeBits 8192 4653056 sieveRows flagsBase
def tab568 : ℕ := eval% bytePrefixes bits568 0 1024
theorem raw568 : primeBits 8192 4653056 sieveRows flagsBase=bits568 := by decide +kernel
theorem tabs568 : tab568=bytePrefixes bits568 0 1024 := by decide +kernel
def leaf568 : CountRange 4653056 4661248 325892 326408 := by
  apply makeRange (bytes:=1024) (mask:=bits568) (tab:=tab568) _ tabs568 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4653056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw568
def bits569 : ℕ := eval% primeBits 8192 4661248 sieveRows flagsBase
def tab569 : ℕ := eval% bytePrefixes bits569 0 1024
theorem raw569 : primeBits 8192 4661248 sieveRows flagsBase=bits569 := by decide +kernel
theorem tabs569 : tab569=bytePrefixes bits569 0 1024 := by decide +kernel
def leaf569 : CountRange 4661248 4669440 326408 326952 := by
  apply makeRange (bytes:=1024) (mask:=bits569) (tab:=tab569) _ tabs569 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4661248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw569
def bits570 : ℕ := eval% primeBits 8192 4669440 sieveRows flagsBase
def tab570 : ℕ := eval% bytePrefixes bits570 0 1024
theorem raw570 : primeBits 8192 4669440 sieveRows flagsBase=bits570 := by decide +kernel
theorem tabs570 : tab570=bytePrefixes bits570 0 1024 := by decide +kernel
def leaf570 : CountRange 4669440 4677632 326952 327492 := by
  apply makeRange (bytes:=1024) (mask:=bits570) (tab:=tab570) _ tabs570 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4669440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw570
def bits571 : ℕ := eval% primeBits 8192 4677632 sieveRows flagsBase
def tab571 : ℕ := eval% bytePrefixes bits571 0 1024
theorem raw571 : primeBits 8192 4677632 sieveRows flagsBase=bits571 := by decide +kernel
theorem tabs571 : tab571=bytePrefixes bits571 0 1024 := by decide +kernel
def leaf571 : CountRange 4677632 4685824 327492 328041 := by
  apply makeRange (bytes:=1024) (mask:=bits571) (tab:=tab571) _ tabs571 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4677632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw571
def bits572 : ℕ := eval% primeBits 8192 4685824 sieveRows flagsBase
def tab572 : ℕ := eval% bytePrefixes bits572 0 1024
theorem raw572 : primeBits 8192 4685824 sieveRows flagsBase=bits572 := by decide +kernel
theorem tabs572 : tab572=bytePrefixes bits572 0 1024 := by decide +kernel
def leaf572 : CountRange 4685824 4694016 328041 328569 := by
  apply makeRange (bytes:=1024) (mask:=bits572) (tab:=tab572) _ tabs572 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4685824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw572
def bits573 : ℕ := eval% primeBits 8192 4694016 sieveRows flagsBase
def tab573 : ℕ := eval% bytePrefixes bits573 0 1024
theorem raw573 : primeBits 8192 4694016 sieveRows flagsBase=bits573 := by decide +kernel
theorem tabs573 : tab573=bytePrefixes bits573 0 1024 := by decide +kernel
def leaf573 : CountRange 4694016 4702208 328569 329116 := by
  apply makeRange (bytes:=1024) (mask:=bits573) (tab:=tab573) _ tabs573 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4694016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw573
def bits574 : ℕ := eval% primeBits 8192 4702208 sieveRows flagsBase
def tab574 : ℕ := eval% bytePrefixes bits574 0 1024
theorem raw574 : primeBits 8192 4702208 sieveRows flagsBase=bits574 := by decide +kernel
theorem tabs574 : tab574=bytePrefixes bits574 0 1024 := by decide +kernel
def leaf574 : CountRange 4702208 4710400 329116 329641 := by
  apply makeRange (bytes:=1024) (mask:=bits574) (tab:=tab574) _ tabs574 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4702208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw574
def bits575 : ℕ := eval% primeBits 8192 4710400 sieveRows flagsBase
def tab575 : ℕ := eval% bytePrefixes bits575 0 1024
theorem raw575 : primeBits 8192 4710400 sieveRows flagsBase=bits575 := by decide +kernel
theorem tabs575 : tab575=bytePrefixes bits575 0 1024 := by decide +kernel
def leaf575 : CountRange 4710400 4718592 329641 330177 := by
  apply makeRange (bytes:=1024) (mask:=bits575) (tab:=tab575) _ tabs575 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4710400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw575
def group17 : CountRange 4456448 4718592 313085 330177 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf544 leaf545) (joinRange leaf546 leaf547)) (joinRange (joinRange leaf548 leaf549) (joinRange leaf550 leaf551))) (joinRange (joinRange (joinRange leaf552 leaf553) (joinRange leaf554 leaf555)) (joinRange (joinRange leaf556 leaf557) (joinRange leaf558 leaf559)))) (joinRange (joinRange (joinRange (joinRange leaf560 leaf561) (joinRange leaf562 leaf563)) (joinRange (joinRange leaf564 leaf565) (joinRange leaf566 leaf567))) (joinRange (joinRange (joinRange leaf568 leaf569) (joinRange leaf570 leaf571)) (joinRange (joinRange leaf572 leaf573) (joinRange leaf574 leaf575)))))
end FiroozCount.R11
