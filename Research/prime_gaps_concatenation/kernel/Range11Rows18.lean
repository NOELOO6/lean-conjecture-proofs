import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits576 : ℕ := eval% primeBits 8192 4718592 sieveRows flagsBase
def tab576 : ℕ := eval% bytePrefixes bits576 0 1024
theorem raw576 : primeBits 8192 4718592 sieveRows flagsBase=bits576 := by decide +kernel
theorem tabs576 : tab576=bytePrefixes bits576 0 1024 := by decide +kernel
def leaf576 : CountRange 4718592 4726784 330177 330706 := by
  apply makeRange (bytes:=1024) (mask:=bits576) (tab:=tab576) _ tabs576 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4718592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw576
def bits577 : ℕ := eval% primeBits 8192 4726784 sieveRows flagsBase
def tab577 : ℕ := eval% bytePrefixes bits577 0 1024
theorem raw577 : primeBits 8192 4726784 sieveRows flagsBase=bits577 := by decide +kernel
theorem tabs577 : tab577=bytePrefixes bits577 0 1024 := by decide +kernel
def leaf577 : CountRange 4726784 4734976 330706 331257 := by
  apply makeRange (bytes:=1024) (mask:=bits577) (tab:=tab577) _ tabs577 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4726784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw577
def bits578 : ℕ := eval% primeBits 8192 4734976 sieveRows flagsBase
def tab578 : ℕ := eval% bytePrefixes bits578 0 1024
theorem raw578 : primeBits 8192 4734976 sieveRows flagsBase=bits578 := by decide +kernel
theorem tabs578 : tab578=bytePrefixes bits578 0 1024 := by decide +kernel
def leaf578 : CountRange 4734976 4743168 331257 331790 := by
  apply makeRange (bytes:=1024) (mask:=bits578) (tab:=tab578) _ tabs578 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4734976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw578
def bits579 : ℕ := eval% primeBits 8192 4743168 sieveRows flagsBase
def tab579 : ℕ := eval% bytePrefixes bits579 0 1024
theorem raw579 : primeBits 8192 4743168 sieveRows flagsBase=bits579 := by decide +kernel
theorem tabs579 : tab579=bytePrefixes bits579 0 1024 := by decide +kernel
def leaf579 : CountRange 4743168 4751360 331790 332309 := by
  apply makeRange (bytes:=1024) (mask:=bits579) (tab:=tab579) _ tabs579 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4743168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw579
def bits580 : ℕ := eval% primeBits 8192 4751360 sieveRows flagsBase
def tab580 : ℕ := eval% bytePrefixes bits580 0 1024
theorem raw580 : primeBits 8192 4751360 sieveRows flagsBase=bits580 := by decide +kernel
theorem tabs580 : tab580=bytePrefixes bits580 0 1024 := by decide +kernel
def leaf580 : CountRange 4751360 4759552 332309 332830 := by
  apply makeRange (bytes:=1024) (mask:=bits580) (tab:=tab580) _ tabs580 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4751360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw580
def bits581 : ℕ := eval% primeBits 8192 4759552 sieveRows flagsBase
def tab581 : ℕ := eval% bytePrefixes bits581 0 1024
theorem raw581 : primeBits 8192 4759552 sieveRows flagsBase=bits581 := by decide +kernel
theorem tabs581 : tab581=bytePrefixes bits581 0 1024 := by decide +kernel
def leaf581 : CountRange 4759552 4767744 332830 333368 := by
  apply makeRange (bytes:=1024) (mask:=bits581) (tab:=tab581) _ tabs581 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4759552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw581
def bits582 : ℕ := eval% primeBits 8192 4767744 sieveRows flagsBase
def tab582 : ℕ := eval% bytePrefixes bits582 0 1024
theorem raw582 : primeBits 8192 4767744 sieveRows flagsBase=bits582 := by decide +kernel
theorem tabs582 : tab582=bytePrefixes bits582 0 1024 := by decide +kernel
def leaf582 : CountRange 4767744 4775936 333368 333895 := by
  apply makeRange (bytes:=1024) (mask:=bits582) (tab:=tab582) _ tabs582 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4767744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw582
def bits583 : ℕ := eval% primeBits 8192 4775936 sieveRows flagsBase
def tab583 : ℕ := eval% bytePrefixes bits583 0 1024
theorem raw583 : primeBits 8192 4775936 sieveRows flagsBase=bits583 := by decide +kernel
theorem tabs583 : tab583=bytePrefixes bits583 0 1024 := by decide +kernel
def leaf583 : CountRange 4775936 4784128 333895 334421 := by
  apply makeRange (bytes:=1024) (mask:=bits583) (tab:=tab583) _ tabs583 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4775936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw583
def bits584 : ℕ := eval% primeBits 8192 4784128 sieveRows flagsBase
def tab584 : ℕ := eval% bytePrefixes bits584 0 1024
theorem raw584 : primeBits 8192 4784128 sieveRows flagsBase=bits584 := by decide +kernel
theorem tabs584 : tab584=bytePrefixes bits584 0 1024 := by decide +kernel
def leaf584 : CountRange 4784128 4792320 334421 334938 := by
  apply makeRange (bytes:=1024) (mask:=bits584) (tab:=tab584) _ tabs584 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4784128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw584
def bits585 : ℕ := eval% primeBits 8192 4792320 sieveRows flagsBase
def tab585 : ℕ := eval% bytePrefixes bits585 0 1024
theorem raw585 : primeBits 8192 4792320 sieveRows flagsBase=bits585 := by decide +kernel
theorem tabs585 : tab585=bytePrefixes bits585 0 1024 := by decide +kernel
def leaf585 : CountRange 4792320 4800512 334938 335471 := by
  apply makeRange (bytes:=1024) (mask:=bits585) (tab:=tab585) _ tabs585 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4792320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw585
def bits586 : ℕ := eval% primeBits 8192 4800512 sieveRows flagsBase
def tab586 : ℕ := eval% bytePrefixes bits586 0 1024
theorem raw586 : primeBits 8192 4800512 sieveRows flagsBase=bits586 := by decide +kernel
theorem tabs586 : tab586=bytePrefixes bits586 0 1024 := by decide +kernel
def leaf586 : CountRange 4800512 4808704 335471 336020 := by
  apply makeRange (bytes:=1024) (mask:=bits586) (tab:=tab586) _ tabs586 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4800512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw586
def bits587 : ℕ := eval% primeBits 8192 4808704 sieveRows flagsBase
def tab587 : ℕ := eval% bytePrefixes bits587 0 1024
theorem raw587 : primeBits 8192 4808704 sieveRows flagsBase=bits587 := by decide +kernel
theorem tabs587 : tab587=bytePrefixes bits587 0 1024 := by decide +kernel
def leaf587 : CountRange 4808704 4816896 336020 336536 := by
  apply makeRange (bytes:=1024) (mask:=bits587) (tab:=tab587) _ tabs587 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4808704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw587
def bits588 : ℕ := eval% primeBits 8192 4816896 sieveRows flagsBase
def tab588 : ℕ := eval% bytePrefixes bits588 0 1024
theorem raw588 : primeBits 8192 4816896 sieveRows flagsBase=bits588 := by decide +kernel
theorem tabs588 : tab588=bytePrefixes bits588 0 1024 := by decide +kernel
def leaf588 : CountRange 4816896 4825088 336536 337080 := by
  apply makeRange (bytes:=1024) (mask:=bits588) (tab:=tab588) _ tabs588 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4816896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw588
def bits589 : ℕ := eval% primeBits 8192 4825088 sieveRows flagsBase
def tab589 : ℕ := eval% bytePrefixes bits589 0 1024
theorem raw589 : primeBits 8192 4825088 sieveRows flagsBase=bits589 := by decide +kernel
theorem tabs589 : tab589=bytePrefixes bits589 0 1024 := by decide +kernel
def leaf589 : CountRange 4825088 4833280 337080 337600 := by
  apply makeRange (bytes:=1024) (mask:=bits589) (tab:=tab589) _ tabs589 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4825088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw589
def bits590 : ℕ := eval% primeBits 8192 4833280 sieveRows flagsBase
def tab590 : ℕ := eval% bytePrefixes bits590 0 1024
theorem raw590 : primeBits 8192 4833280 sieveRows flagsBase=bits590 := by decide +kernel
theorem tabs590 : tab590=bytePrefixes bits590 0 1024 := by decide +kernel
def leaf590 : CountRange 4833280 4841472 337600 338150 := by
  apply makeRange (bytes:=1024) (mask:=bits590) (tab:=tab590) _ tabs590 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4833280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw590
def bits591 : ℕ := eval% primeBits 8192 4841472 sieveRows flagsBase
def tab591 : ℕ := eval% bytePrefixes bits591 0 1024
theorem raw591 : primeBits 8192 4841472 sieveRows flagsBase=bits591 := by decide +kernel
theorem tabs591 : tab591=bytePrefixes bits591 0 1024 := by decide +kernel
def leaf591 : CountRange 4841472 4849664 338150 338677 := by
  apply makeRange (bytes:=1024) (mask:=bits591) (tab:=tab591) _ tabs591 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4841472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw591
def bits592 : ℕ := eval% primeBits 8192 4849664 sieveRows flagsBase
def tab592 : ℕ := eval% bytePrefixes bits592 0 1024
theorem raw592 : primeBits 8192 4849664 sieveRows flagsBase=bits592 := by decide +kernel
theorem tabs592 : tab592=bytePrefixes bits592 0 1024 := by decide +kernel
def leaf592 : CountRange 4849664 4857856 338677 339200 := by
  apply makeRange (bytes:=1024) (mask:=bits592) (tab:=tab592) _ tabs592 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4849664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw592
def bits593 : ℕ := eval% primeBits 8192 4857856 sieveRows flagsBase
def tab593 : ℕ := eval% bytePrefixes bits593 0 1024
theorem raw593 : primeBits 8192 4857856 sieveRows flagsBase=bits593 := by decide +kernel
theorem tabs593 : tab593=bytePrefixes bits593 0 1024 := by decide +kernel
def leaf593 : CountRange 4857856 4866048 339200 339741 := by
  apply makeRange (bytes:=1024) (mask:=bits593) (tab:=tab593) _ tabs593 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4857856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw593
def bits594 : ℕ := eval% primeBits 8192 4866048 sieveRows flagsBase
def tab594 : ℕ := eval% bytePrefixes bits594 0 1024
theorem raw594 : primeBits 8192 4866048 sieveRows flagsBase=bits594 := by decide +kernel
theorem tabs594 : tab594=bytePrefixes bits594 0 1024 := by decide +kernel
def leaf594 : CountRange 4866048 4874240 339741 340282 := by
  apply makeRange (bytes:=1024) (mask:=bits594) (tab:=tab594) _ tabs594 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4866048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw594
def bits595 : ℕ := eval% primeBits 8192 4874240 sieveRows flagsBase
def tab595 : ℕ := eval% bytePrefixes bits595 0 1024
theorem raw595 : primeBits 8192 4874240 sieveRows flagsBase=bits595 := by decide +kernel
theorem tabs595 : tab595=bytePrefixes bits595 0 1024 := by decide +kernel
def leaf595 : CountRange 4874240 4882432 340282 340814 := by
  apply makeRange (bytes:=1024) (mask:=bits595) (tab:=tab595) _ tabs595 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4874240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw595
def bits596 : ℕ := eval% primeBits 8192 4882432 sieveRows flagsBase
def tab596 : ℕ := eval% bytePrefixes bits596 0 1024
theorem raw596 : primeBits 8192 4882432 sieveRows flagsBase=bits596 := by decide +kernel
theorem tabs596 : tab596=bytePrefixes bits596 0 1024 := by decide +kernel
def leaf596 : CountRange 4882432 4890624 340814 341359 := by
  apply makeRange (bytes:=1024) (mask:=bits596) (tab:=tab596) _ tabs596 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4882432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw596
def bits597 : ℕ := eval% primeBits 8192 4890624 sieveRows flagsBase
def tab597 : ℕ := eval% bytePrefixes bits597 0 1024
theorem raw597 : primeBits 8192 4890624 sieveRows flagsBase=bits597 := by decide +kernel
theorem tabs597 : tab597=bytePrefixes bits597 0 1024 := by decide +kernel
def leaf597 : CountRange 4890624 4898816 341359 341911 := by
  apply makeRange (bytes:=1024) (mask:=bits597) (tab:=tab597) _ tabs597 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4890624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw597
def bits598 : ℕ := eval% primeBits 8192 4898816 sieveRows flagsBase
def tab598 : ℕ := eval% bytePrefixes bits598 0 1024
theorem raw598 : primeBits 8192 4898816 sieveRows flagsBase=bits598 := by decide +kernel
theorem tabs598 : tab598=bytePrefixes bits598 0 1024 := by decide +kernel
def leaf598 : CountRange 4898816 4907008 341911 342448 := by
  apply makeRange (bytes:=1024) (mask:=bits598) (tab:=tab598) _ tabs598 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4898816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw598
def bits599 : ℕ := eval% primeBits 8192 4907008 sieveRows flagsBase
def tab599 : ℕ := eval% bytePrefixes bits599 0 1024
theorem raw599 : primeBits 8192 4907008 sieveRows flagsBase=bits599 := by decide +kernel
theorem tabs599 : tab599=bytePrefixes bits599 0 1024 := by decide +kernel
def leaf599 : CountRange 4907008 4915200 342448 342978 := by
  apply makeRange (bytes:=1024) (mask:=bits599) (tab:=tab599) _ tabs599 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4907008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw599
def bits600 : ℕ := eval% primeBits 8192 4915200 sieveRows flagsBase
def tab600 : ℕ := eval% bytePrefixes bits600 0 1024
theorem raw600 : primeBits 8192 4915200 sieveRows flagsBase=bits600 := by decide +kernel
theorem tabs600 : tab600=bytePrefixes bits600 0 1024 := by decide +kernel
def leaf600 : CountRange 4915200 4923392 342978 343503 := by
  apply makeRange (bytes:=1024) (mask:=bits600) (tab:=tab600) _ tabs600 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4915200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw600
def bits601 : ℕ := eval% primeBits 8192 4923392 sieveRows flagsBase
def tab601 : ℕ := eval% bytePrefixes bits601 0 1024
theorem raw601 : primeBits 8192 4923392 sieveRows flagsBase=bits601 := by decide +kernel
theorem tabs601 : tab601=bytePrefixes bits601 0 1024 := by decide +kernel
def leaf601 : CountRange 4923392 4931584 343503 344032 := by
  apply makeRange (bytes:=1024) (mask:=bits601) (tab:=tab601) _ tabs601 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4923392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw601
def bits602 : ℕ := eval% primeBits 8192 4931584 sieveRows flagsBase
def tab602 : ℕ := eval% bytePrefixes bits602 0 1024
theorem raw602 : primeBits 8192 4931584 sieveRows flagsBase=bits602 := by decide +kernel
theorem tabs602 : tab602=bytePrefixes bits602 0 1024 := by decide +kernel
def leaf602 : CountRange 4931584 4939776 344032 344569 := by
  apply makeRange (bytes:=1024) (mask:=bits602) (tab:=tab602) _ tabs602 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4931584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw602
def bits603 : ℕ := eval% primeBits 8192 4939776 sieveRows flagsBase
def tab603 : ℕ := eval% bytePrefixes bits603 0 1024
theorem raw603 : primeBits 8192 4939776 sieveRows flagsBase=bits603 := by decide +kernel
theorem tabs603 : tab603=bytePrefixes bits603 0 1024 := by decide +kernel
def leaf603 : CountRange 4939776 4947968 344569 345106 := by
  apply makeRange (bytes:=1024) (mask:=bits603) (tab:=tab603) _ tabs603 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4939776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw603
def bits604 : ℕ := eval% primeBits 8192 4947968 sieveRows flagsBase
def tab604 : ℕ := eval% bytePrefixes bits604 0 1024
theorem raw604 : primeBits 8192 4947968 sieveRows flagsBase=bits604 := by decide +kernel
theorem tabs604 : tab604=bytePrefixes bits604 0 1024 := by decide +kernel
def leaf604 : CountRange 4947968 4956160 345106 345640 := by
  apply makeRange (bytes:=1024) (mask:=bits604) (tab:=tab604) _ tabs604 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4947968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw604
def bits605 : ℕ := eval% primeBits 8192 4956160 sieveRows flagsBase
def tab605 : ℕ := eval% bytePrefixes bits605 0 1024
theorem raw605 : primeBits 8192 4956160 sieveRows flagsBase=bits605 := by decide +kernel
theorem tabs605 : tab605=bytePrefixes bits605 0 1024 := by decide +kernel
def leaf605 : CountRange 4956160 4964352 345640 346174 := by
  apply makeRange (bytes:=1024) (mask:=bits605) (tab:=tab605) _ tabs605 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4956160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw605
def bits606 : ℕ := eval% primeBits 8192 4964352 sieveRows flagsBase
def tab606 : ℕ := eval% bytePrefixes bits606 0 1024
theorem raw606 : primeBits 8192 4964352 sieveRows flagsBase=bits606 := by decide +kernel
theorem tabs606 : tab606=bytePrefixes bits606 0 1024 := by decide +kernel
def leaf606 : CountRange 4964352 4972544 346174 346714 := by
  apply makeRange (bytes:=1024) (mask:=bits606) (tab:=tab606) _ tabs606 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4964352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw606
def bits607 : ℕ := eval% primeBits 8192 4972544 sieveRows flagsBase
def tab607 : ℕ := eval% bytePrefixes bits607 0 1024
theorem raw607 : primeBits 8192 4972544 sieveRows flagsBase=bits607 := by decide +kernel
theorem tabs607 : tab607=bytePrefixes bits607 0 1024 := by decide +kernel
def leaf607 : CountRange 4972544 4980736 346714 347259 := by
  apply makeRange (bytes:=1024) (mask:=bits607) (tab:=tab607) _ tabs607 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=4972544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw607
def group18 : CountRange 4718592 4980736 330177 347259 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf576 leaf577) (joinRange leaf578 leaf579)) (joinRange (joinRange leaf580 leaf581) (joinRange leaf582 leaf583))) (joinRange (joinRange (joinRange leaf584 leaf585) (joinRange leaf586 leaf587)) (joinRange (joinRange leaf588 leaf589) (joinRange leaf590 leaf591)))) (joinRange (joinRange (joinRange (joinRange leaf592 leaf593) (joinRange leaf594 leaf595)) (joinRange (joinRange leaf596 leaf597) (joinRange leaf598 leaf599))) (joinRange (joinRange (joinRange leaf600 leaf601) (joinRange leaf602 leaf603)) (joinRange (joinRange leaf604 leaf605) (joinRange leaf606 leaf607)))))
end FiroozCount.R11
