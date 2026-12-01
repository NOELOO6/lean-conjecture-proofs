import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits640 : ℕ := eval% primeBits 8192 5242880 sieveRows flagsBase
def tab640 : ℕ := eval% bytePrefixes bits640 0 1024
theorem raw640 : primeBits 8192 5242880 sieveRows flagsBase=bits640 := by decide +kernel
theorem tabs640 : tab640=bytePrefixes bits640 0 1024 := by decide +kernel
def leaf640 : CountRange 5242880 5251072 364195 364758 := by
  apply makeRange (bytes:=1024) (mask:=bits640) (tab:=tab640) _ tabs640 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5242880) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw640
def bits641 : ℕ := eval% primeBits 8192 5251072 sieveRows flagsBase
def tab641 : ℕ := eval% bytePrefixes bits641 0 1024
theorem raw641 : primeBits 8192 5251072 sieveRows flagsBase=bits641 := by decide +kernel
theorem tabs641 : tab641=bytePrefixes bits641 0 1024 := by decide +kernel
def leaf641 : CountRange 5251072 5259264 364758 365268 := by
  apply makeRange (bytes:=1024) (mask:=bits641) (tab:=tab641) _ tabs641 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5251072) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw641
def bits642 : ℕ := eval% primeBits 8192 5259264 sieveRows flagsBase
def tab642 : ℕ := eval% bytePrefixes bits642 0 1024
theorem raw642 : primeBits 8192 5259264 sieveRows flagsBase=bits642 := by decide +kernel
theorem tabs642 : tab642=bytePrefixes bits642 0 1024 := by decide +kernel
def leaf642 : CountRange 5259264 5267456 365268 365805 := by
  apply makeRange (bytes:=1024) (mask:=bits642) (tab:=tab642) _ tabs642 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5259264) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw642
def bits643 : ℕ := eval% primeBits 8192 5267456 sieveRows flagsBase
def tab643 : ℕ := eval% bytePrefixes bits643 0 1024
theorem raw643 : primeBits 8192 5267456 sieveRows flagsBase=bits643 := by decide +kernel
theorem tabs643 : tab643=bytePrefixes bits643 0 1024 := by decide +kernel
def leaf643 : CountRange 5267456 5275648 365805 366338 := by
  apply makeRange (bytes:=1024) (mask:=bits643) (tab:=tab643) _ tabs643 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5267456) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw643
def bits644 : ℕ := eval% primeBits 8192 5275648 sieveRows flagsBase
def tab644 : ℕ := eval% bytePrefixes bits644 0 1024
theorem raw644 : primeBits 8192 5275648 sieveRows flagsBase=bits644 := by decide +kernel
theorem tabs644 : tab644=bytePrefixes bits644 0 1024 := by decide +kernel
def leaf644 : CountRange 5275648 5283840 366338 366850 := by
  apply makeRange (bytes:=1024) (mask:=bits644) (tab:=tab644) _ tabs644 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5275648) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw644
def bits645 : ℕ := eval% primeBits 8192 5283840 sieveRows flagsBase
def tab645 : ℕ := eval% bytePrefixes bits645 0 1024
theorem raw645 : primeBits 8192 5283840 sieveRows flagsBase=bits645 := by decide +kernel
theorem tabs645 : tab645=bytePrefixes bits645 0 1024 := by decide +kernel
def leaf645 : CountRange 5283840 5292032 366850 367390 := by
  apply makeRange (bytes:=1024) (mask:=bits645) (tab:=tab645) _ tabs645 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5283840) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw645
def bits646 : ℕ := eval% primeBits 8192 5292032 sieveRows flagsBase
def tab646 : ℕ := eval% bytePrefixes bits646 0 1024
theorem raw646 : primeBits 8192 5292032 sieveRows flagsBase=bits646 := by decide +kernel
theorem tabs646 : tab646=bytePrefixes bits646 0 1024 := by decide +kernel
def leaf646 : CountRange 5292032 5300224 367390 367916 := by
  apply makeRange (bytes:=1024) (mask:=bits646) (tab:=tab646) _ tabs646 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5292032) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw646
def bits647 : ℕ := eval% primeBits 8192 5300224 sieveRows flagsBase
def tab647 : ℕ := eval% bytePrefixes bits647 0 1024
theorem raw647 : primeBits 8192 5300224 sieveRows flagsBase=bits647 := by decide +kernel
theorem tabs647 : tab647=bytePrefixes bits647 0 1024 := by decide +kernel
def leaf647 : CountRange 5300224 5308416 367916 368456 := by
  apply makeRange (bytes:=1024) (mask:=bits647) (tab:=tab647) _ tabs647 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5300224) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw647
def bits648 : ℕ := eval% primeBits 8192 5308416 sieveRows flagsBase
def tab648 : ℕ := eval% bytePrefixes bits648 0 1024
theorem raw648 : primeBits 8192 5308416 sieveRows flagsBase=bits648 := by decide +kernel
theorem tabs648 : tab648=bytePrefixes bits648 0 1024 := by decide +kernel
def leaf648 : CountRange 5308416 5316608 368456 368972 := by
  apply makeRange (bytes:=1024) (mask:=bits648) (tab:=tab648) _ tabs648 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5308416) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw648
def bits649 : ℕ := eval% primeBits 8192 5316608 sieveRows flagsBase
def tab649 : ℕ := eval% bytePrefixes bits649 0 1024
theorem raw649 : primeBits 8192 5316608 sieveRows flagsBase=bits649 := by decide +kernel
theorem tabs649 : tab649=bytePrefixes bits649 0 1024 := by decide +kernel
def leaf649 : CountRange 5316608 5324800 368972 369492 := by
  apply makeRange (bytes:=1024) (mask:=bits649) (tab:=tab649) _ tabs649 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5316608) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw649
def bits650 : ℕ := eval% primeBits 8192 5324800 sieveRows flagsBase
def tab650 : ℕ := eval% bytePrefixes bits650 0 1024
theorem raw650 : primeBits 8192 5324800 sieveRows flagsBase=bits650 := by decide +kernel
theorem tabs650 : tab650=bytePrefixes bits650 0 1024 := by decide +kernel
def leaf650 : CountRange 5324800 5332992 369492 370030 := by
  apply makeRange (bytes:=1024) (mask:=bits650) (tab:=tab650) _ tabs650 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5324800) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw650
def bits651 : ℕ := eval% primeBits 8192 5332992 sieveRows flagsBase
def tab651 : ℕ := eval% bytePrefixes bits651 0 1024
theorem raw651 : primeBits 8192 5332992 sieveRows flagsBase=bits651 := by decide +kernel
theorem tabs651 : tab651=bytePrefixes bits651 0 1024 := by decide +kernel
def leaf651 : CountRange 5332992 5341184 370030 370564 := by
  apply makeRange (bytes:=1024) (mask:=bits651) (tab:=tab651) _ tabs651 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5332992) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw651
def bits652 : ℕ := eval% primeBits 8192 5341184 sieveRows flagsBase
def tab652 : ℕ := eval% bytePrefixes bits652 0 1024
theorem raw652 : primeBits 8192 5341184 sieveRows flagsBase=bits652 := by decide +kernel
theorem tabs652 : tab652=bytePrefixes bits652 0 1024 := by decide +kernel
def leaf652 : CountRange 5341184 5349376 370564 371091 := by
  apply makeRange (bytes:=1024) (mask:=bits652) (tab:=tab652) _ tabs652 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5341184) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw652
def bits653 : ℕ := eval% primeBits 8192 5349376 sieveRows flagsBase
def tab653 : ℕ := eval% bytePrefixes bits653 0 1024
theorem raw653 : primeBits 8192 5349376 sieveRows flagsBase=bits653 := by decide +kernel
theorem tabs653 : tab653=bytePrefixes bits653 0 1024 := by decide +kernel
def leaf653 : CountRange 5349376 5357568 371091 371617 := by
  apply makeRange (bytes:=1024) (mask:=bits653) (tab:=tab653) _ tabs653 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5349376) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw653
def bits654 : ℕ := eval% primeBits 8192 5357568 sieveRows flagsBase
def tab654 : ℕ := eval% bytePrefixes bits654 0 1024
theorem raw654 : primeBits 8192 5357568 sieveRows flagsBase=bits654 := by decide +kernel
theorem tabs654 : tab654=bytePrefixes bits654 0 1024 := by decide +kernel
def leaf654 : CountRange 5357568 5365760 371617 372140 := by
  apply makeRange (bytes:=1024) (mask:=bits654) (tab:=tab654) _ tabs654 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5357568) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw654
def bits655 : ℕ := eval% primeBits 8192 5365760 sieveRows flagsBase
def tab655 : ℕ := eval% bytePrefixes bits655 0 1024
theorem raw655 : primeBits 8192 5365760 sieveRows flagsBase=bits655 := by decide +kernel
theorem tabs655 : tab655=bytePrefixes bits655 0 1024 := by decide +kernel
def leaf655 : CountRange 5365760 5373952 372140 372663 := by
  apply makeRange (bytes:=1024) (mask:=bits655) (tab:=tab655) _ tabs655 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5365760) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw655
def bits656 : ℕ := eval% primeBits 8192 5373952 sieveRows flagsBase
def tab656 : ℕ := eval% bytePrefixes bits656 0 1024
theorem raw656 : primeBits 8192 5373952 sieveRows flagsBase=bits656 := by decide +kernel
theorem tabs656 : tab656=bytePrefixes bits656 0 1024 := by decide +kernel
def leaf656 : CountRange 5373952 5382144 372663 373210 := by
  apply makeRange (bytes:=1024) (mask:=bits656) (tab:=tab656) _ tabs656 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5373952) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw656
def bits657 : ℕ := eval% primeBits 8192 5382144 sieveRows flagsBase
def tab657 : ℕ := eval% bytePrefixes bits657 0 1024
theorem raw657 : primeBits 8192 5382144 sieveRows flagsBase=bits657 := by decide +kernel
theorem tabs657 : tab657=bytePrefixes bits657 0 1024 := by decide +kernel
def leaf657 : CountRange 5382144 5390336 373210 373745 := by
  apply makeRange (bytes:=1024) (mask:=bits657) (tab:=tab657) _ tabs657 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5382144) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw657
def bits658 : ℕ := eval% primeBits 8192 5390336 sieveRows flagsBase
def tab658 : ℕ := eval% bytePrefixes bits658 0 1024
theorem raw658 : primeBits 8192 5390336 sieveRows flagsBase=bits658 := by decide +kernel
theorem tabs658 : tab658=bytePrefixes bits658 0 1024 := by decide +kernel
def leaf658 : CountRange 5390336 5398528 373745 374267 := by
  apply makeRange (bytes:=1024) (mask:=bits658) (tab:=tab658) _ tabs658 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5390336) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw658
def bits659 : ℕ := eval% primeBits 8192 5398528 sieveRows flagsBase
def tab659 : ℕ := eval% bytePrefixes bits659 0 1024
theorem raw659 : primeBits 8192 5398528 sieveRows flagsBase=bits659 := by decide +kernel
theorem tabs659 : tab659=bytePrefixes bits659 0 1024 := by decide +kernel
def leaf659 : CountRange 5398528 5406720 374267 374778 := by
  apply makeRange (bytes:=1024) (mask:=bits659) (tab:=tab659) _ tabs659 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5398528) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw659
def bits660 : ℕ := eval% primeBits 8192 5406720 sieveRows flagsBase
def tab660 : ℕ := eval% bytePrefixes bits660 0 1024
theorem raw660 : primeBits 8192 5406720 sieveRows flagsBase=bits660 := by decide +kernel
theorem tabs660 : tab660=bytePrefixes bits660 0 1024 := by decide +kernel
def leaf660 : CountRange 5406720 5414912 374778 375314 := by
  apply makeRange (bytes:=1024) (mask:=bits660) (tab:=tab660) _ tabs660 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5406720) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw660
def bits661 : ℕ := eval% primeBits 8192 5414912 sieveRows flagsBase
def tab661 : ℕ := eval% bytePrefixes bits661 0 1024
theorem raw661 : primeBits 8192 5414912 sieveRows flagsBase=bits661 := by decide +kernel
theorem tabs661 : tab661=bytePrefixes bits661 0 1024 := by decide +kernel
def leaf661 : CountRange 5414912 5423104 375314 375840 := by
  apply makeRange (bytes:=1024) (mask:=bits661) (tab:=tab661) _ tabs661 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5414912) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw661
def bits662 : ℕ := eval% primeBits 8192 5423104 sieveRows flagsBase
def tab662 : ℕ := eval% bytePrefixes bits662 0 1024
theorem raw662 : primeBits 8192 5423104 sieveRows flagsBase=bits662 := by decide +kernel
theorem tabs662 : tab662=bytePrefixes bits662 0 1024 := by decide +kernel
def leaf662 : CountRange 5423104 5431296 375840 376378 := by
  apply makeRange (bytes:=1024) (mask:=bits662) (tab:=tab662) _ tabs662 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5423104) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw662
def bits663 : ℕ := eval% primeBits 8192 5431296 sieveRows flagsBase
def tab663 : ℕ := eval% bytePrefixes bits663 0 1024
theorem raw663 : primeBits 8192 5431296 sieveRows flagsBase=bits663 := by decide +kernel
theorem tabs663 : tab663=bytePrefixes bits663 0 1024 := by decide +kernel
def leaf663 : CountRange 5431296 5439488 376378 376903 := by
  apply makeRange (bytes:=1024) (mask:=bits663) (tab:=tab663) _ tabs663 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5431296) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw663
def bits664 : ℕ := eval% primeBits 8192 5439488 sieveRows flagsBase
def tab664 : ℕ := eval% bytePrefixes bits664 0 1024
theorem raw664 : primeBits 8192 5439488 sieveRows flagsBase=bits664 := by decide +kernel
theorem tabs664 : tab664=bytePrefixes bits664 0 1024 := by decide +kernel
def leaf664 : CountRange 5439488 5447680 376903 377423 := by
  apply makeRange (bytes:=1024) (mask:=bits664) (tab:=tab664) _ tabs664 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5439488) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw664
def bits665 : ℕ := eval% primeBits 8192 5447680 sieveRows flagsBase
def tab665 : ℕ := eval% bytePrefixes bits665 0 1024
theorem raw665 : primeBits 8192 5447680 sieveRows flagsBase=bits665 := by decide +kernel
theorem tabs665 : tab665=bytePrefixes bits665 0 1024 := by decide +kernel
def leaf665 : CountRange 5447680 5455872 377423 377957 := by
  apply makeRange (bytes:=1024) (mask:=bits665) (tab:=tab665) _ tabs665 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5447680) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw665
def bits666 : ℕ := eval% primeBits 8192 5455872 sieveRows flagsBase
def tab666 : ℕ := eval% bytePrefixes bits666 0 1024
theorem raw666 : primeBits 8192 5455872 sieveRows flagsBase=bits666 := by decide +kernel
theorem tabs666 : tab666=bytePrefixes bits666 0 1024 := by decide +kernel
def leaf666 : CountRange 5455872 5464064 377957 378501 := by
  apply makeRange (bytes:=1024) (mask:=bits666) (tab:=tab666) _ tabs666 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5455872) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw666
def bits667 : ℕ := eval% primeBits 8192 5464064 sieveRows flagsBase
def tab667 : ℕ := eval% bytePrefixes bits667 0 1024
theorem raw667 : primeBits 8192 5464064 sieveRows flagsBase=bits667 := by decide +kernel
theorem tabs667 : tab667=bytePrefixes bits667 0 1024 := by decide +kernel
def leaf667 : CountRange 5464064 5472256 378501 379014 := by
  apply makeRange (bytes:=1024) (mask:=bits667) (tab:=tab667) _ tabs667 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5464064) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw667
def bits668 : ℕ := eval% primeBits 8192 5472256 sieveRows flagsBase
def tab668 : ℕ := eval% bytePrefixes bits668 0 1024
theorem raw668 : primeBits 8192 5472256 sieveRows flagsBase=bits668 := by decide +kernel
theorem tabs668 : tab668=bytePrefixes bits668 0 1024 := by decide +kernel
def leaf668 : CountRange 5472256 5480448 379014 379531 := by
  apply makeRange (bytes:=1024) (mask:=bits668) (tab:=tab668) _ tabs668 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5472256) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw668
def bits669 : ℕ := eval% primeBits 8192 5480448 sieveRows flagsBase
def tab669 : ℕ := eval% bytePrefixes bits669 0 1024
theorem raw669 : primeBits 8192 5480448 sieveRows flagsBase=bits669 := by decide +kernel
theorem tabs669 : tab669=bytePrefixes bits669 0 1024 := by decide +kernel
def leaf669 : CountRange 5480448 5488640 379531 380061 := by
  apply makeRange (bytes:=1024) (mask:=bits669) (tab:=tab669) _ tabs669 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5480448) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw669
def bits670 : ℕ := eval% primeBits 8192 5488640 sieveRows flagsBase
def tab670 : ℕ := eval% bytePrefixes bits670 0 1024
theorem raw670 : primeBits 8192 5488640 sieveRows flagsBase=bits670 := by decide +kernel
theorem tabs670 : tab670=bytePrefixes bits670 0 1024 := by decide +kernel
def leaf670 : CountRange 5488640 5496832 380061 380585 := by
  apply makeRange (bytes:=1024) (mask:=bits670) (tab:=tab670) _ tabs670 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5488640) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw670
def bits671 : ℕ := eval% primeBits 8192 5496832 sieveRows flagsBase
def tab671 : ℕ := eval% bytePrefixes bits671 0 1024
theorem raw671 : primeBits 8192 5496832 sieveRows flagsBase=bits671 := by decide +kernel
theorem tabs671 : tab671=bytePrefixes bits671 0 1024 := by decide +kernel
def leaf671 : CountRange 5496832 5505024 380585 381113 := by
  apply makeRange (bytes:=1024) (mask:=bits671) (tab:=tab671) _ tabs671 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5496832) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw671
def group20 : CountRange 5242880 5505024 364195 381113 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf640 leaf641) (joinRange leaf642 leaf643)) (joinRange (joinRange leaf644 leaf645) (joinRange leaf646 leaf647))) (joinRange (joinRange (joinRange leaf648 leaf649) (joinRange leaf650 leaf651)) (joinRange (joinRange leaf652 leaf653) (joinRange leaf654 leaf655)))) (joinRange (joinRange (joinRange (joinRange leaf656 leaf657) (joinRange leaf658 leaf659)) (joinRange (joinRange leaf660 leaf661) (joinRange leaf662 leaf663))) (joinRange (joinRange (joinRange leaf664 leaf665) (joinRange leaf666 leaf667)) (joinRange (joinRange leaf668 leaf669) (joinRange leaf670 leaf671)))))
end FiroozCount.R11
