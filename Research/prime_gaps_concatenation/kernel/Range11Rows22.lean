import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits704 : ℕ := eval% primeBits 8192 5767168 sieveRows flagsBase
def tab704 : ℕ := eval% bytePrefixes bits704 0 1024
theorem raw704 : primeBits 8192 5767168 sieveRows flagsBase=bits704 := by decide +kernel
theorem tabs704 : tab704=bytePrefixes bits704 0 1024 := by decide +kernel
def leaf704 : CountRange 5767168 5775360 397906 398426 := by
  apply makeRange (bytes:=1024) (mask:=bits704) (tab:=tab704) _ tabs704 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5767168) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw704
def bits705 : ℕ := eval% primeBits 8192 5775360 sieveRows flagsBase
def tab705 : ℕ := eval% bytePrefixes bits705 0 1024
theorem raw705 : primeBits 8192 5775360 sieveRows flagsBase=bits705 := by decide +kernel
theorem tabs705 : tab705=bytePrefixes bits705 0 1024 := by decide +kernel
def leaf705 : CountRange 5775360 5783552 398426 398949 := by
  apply makeRange (bytes:=1024) (mask:=bits705) (tab:=tab705) _ tabs705 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5775360) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw705
def bits706 : ℕ := eval% primeBits 8192 5783552 sieveRows flagsBase
def tab706 : ℕ := eval% bytePrefixes bits706 0 1024
theorem raw706 : primeBits 8192 5783552 sieveRows flagsBase=bits706 := by decide +kernel
theorem tabs706 : tab706=bytePrefixes bits706 0 1024 := by decide +kernel
def leaf706 : CountRange 5783552 5791744 398949 399456 := by
  apply makeRange (bytes:=1024) (mask:=bits706) (tab:=tab706) _ tabs706 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5783552) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw706
def bits707 : ℕ := eval% primeBits 8192 5791744 sieveRows flagsBase
def tab707 : ℕ := eval% bytePrefixes bits707 0 1024
theorem raw707 : primeBits 8192 5791744 sieveRows flagsBase=bits707 := by decide +kernel
theorem tabs707 : tab707=bytePrefixes bits707 0 1024 := by decide +kernel
def leaf707 : CountRange 5791744 5799936 399456 399988 := by
  apply makeRange (bytes:=1024) (mask:=bits707) (tab:=tab707) _ tabs707 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5791744) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw707
def bits708 : ℕ := eval% primeBits 8192 5799936 sieveRows flagsBase
def tab708 : ℕ := eval% bytePrefixes bits708 0 1024
theorem raw708 : primeBits 8192 5799936 sieveRows flagsBase=bits708 := by decide +kernel
theorem tabs708 : tab708=bytePrefixes bits708 0 1024 := by decide +kernel
def leaf708 : CountRange 5799936 5808128 399988 400525 := by
  apply makeRange (bytes:=1024) (mask:=bits708) (tab:=tab708) _ tabs708 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5799936) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw708
def bits709 : ℕ := eval% primeBits 8192 5808128 sieveRows flagsBase
def tab709 : ℕ := eval% bytePrefixes bits709 0 1024
theorem raw709 : primeBits 8192 5808128 sieveRows flagsBase=bits709 := by decide +kernel
theorem tabs709 : tab709=bytePrefixes bits709 0 1024 := by decide +kernel
def leaf709 : CountRange 5808128 5816320 400525 401052 := by
  apply makeRange (bytes:=1024) (mask:=bits709) (tab:=tab709) _ tabs709 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5808128) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw709
def bits710 : ℕ := eval% primeBits 8192 5816320 sieveRows flagsBase
def tab710 : ℕ := eval% bytePrefixes bits710 0 1024
theorem raw710 : primeBits 8192 5816320 sieveRows flagsBase=bits710 := by decide +kernel
theorem tabs710 : tab710=bytePrefixes bits710 0 1024 := by decide +kernel
def leaf710 : CountRange 5816320 5824512 401052 401569 := by
  apply makeRange (bytes:=1024) (mask:=bits710) (tab:=tab710) _ tabs710 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5816320) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw710
def bits711 : ℕ := eval% primeBits 8192 5824512 sieveRows flagsBase
def tab711 : ℕ := eval% bytePrefixes bits711 0 1024
theorem raw711 : primeBits 8192 5824512 sieveRows flagsBase=bits711 := by decide +kernel
theorem tabs711 : tab711=bytePrefixes bits711 0 1024 := by decide +kernel
def leaf711 : CountRange 5824512 5832704 401569 402094 := by
  apply makeRange (bytes:=1024) (mask:=bits711) (tab:=tab711) _ tabs711 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5824512) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw711
def bits712 : ℕ := eval% primeBits 8192 5832704 sieveRows flagsBase
def tab712 : ℕ := eval% bytePrefixes bits712 0 1024
theorem raw712 : primeBits 8192 5832704 sieveRows flagsBase=bits712 := by decide +kernel
theorem tabs712 : tab712=bytePrefixes bits712 0 1024 := by decide +kernel
def leaf712 : CountRange 5832704 5840896 402094 402609 := by
  apply makeRange (bytes:=1024) (mask:=bits712) (tab:=tab712) _ tabs712 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5832704) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw712
def bits713 : ℕ := eval% primeBits 8192 5840896 sieveRows flagsBase
def tab713 : ℕ := eval% bytePrefixes bits713 0 1024
theorem raw713 : primeBits 8192 5840896 sieveRows flagsBase=bits713 := by decide +kernel
theorem tabs713 : tab713=bytePrefixes bits713 0 1024 := by decide +kernel
def leaf713 : CountRange 5840896 5849088 402609 403146 := by
  apply makeRange (bytes:=1024) (mask:=bits713) (tab:=tab713) _ tabs713 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5840896) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw713
def bits714 : ℕ := eval% primeBits 8192 5849088 sieveRows flagsBase
def tab714 : ℕ := eval% bytePrefixes bits714 0 1024
theorem raw714 : primeBits 8192 5849088 sieveRows flagsBase=bits714 := by decide +kernel
theorem tabs714 : tab714=bytePrefixes bits714 0 1024 := by decide +kernel
def leaf714 : CountRange 5849088 5857280 403146 403668 := by
  apply makeRange (bytes:=1024) (mask:=bits714) (tab:=tab714) _ tabs714 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5849088) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw714
def bits715 : ℕ := eval% primeBits 8192 5857280 sieveRows flagsBase
def tab715 : ℕ := eval% bytePrefixes bits715 0 1024
theorem raw715 : primeBits 8192 5857280 sieveRows flagsBase=bits715 := by decide +kernel
theorem tabs715 : tab715=bytePrefixes bits715 0 1024 := by decide +kernel
def leaf715 : CountRange 5857280 5865472 403668 404178 := by
  apply makeRange (bytes:=1024) (mask:=bits715) (tab:=tab715) _ tabs715 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5857280) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw715
def bits716 : ℕ := eval% primeBits 8192 5865472 sieveRows flagsBase
def tab716 : ℕ := eval% bytePrefixes bits716 0 1024
theorem raw716 : primeBits 8192 5865472 sieveRows flagsBase=bits716 := by decide +kernel
theorem tabs716 : tab716=bytePrefixes bits716 0 1024 := by decide +kernel
def leaf716 : CountRange 5865472 5873664 404178 404714 := by
  apply makeRange (bytes:=1024) (mask:=bits716) (tab:=tab716) _ tabs716 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5865472) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw716
def bits717 : ℕ := eval% primeBits 8192 5873664 sieveRows flagsBase
def tab717 : ℕ := eval% bytePrefixes bits717 0 1024
theorem raw717 : primeBits 8192 5873664 sieveRows flagsBase=bits717 := by decide +kernel
theorem tabs717 : tab717=bytePrefixes bits717 0 1024 := by decide +kernel
def leaf717 : CountRange 5873664 5881856 404714 405238 := by
  apply makeRange (bytes:=1024) (mask:=bits717) (tab:=tab717) _ tabs717 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5873664) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw717
def bits718 : ℕ := eval% primeBits 8192 5881856 sieveRows flagsBase
def tab718 : ℕ := eval% bytePrefixes bits718 0 1024
theorem raw718 : primeBits 8192 5881856 sieveRows flagsBase=bits718 := by decide +kernel
theorem tabs718 : tab718=bytePrefixes bits718 0 1024 := by decide +kernel
def leaf718 : CountRange 5881856 5890048 405238 405785 := by
  apply makeRange (bytes:=1024) (mask:=bits718) (tab:=tab718) _ tabs718 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5881856) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw718
def bits719 : ℕ := eval% primeBits 8192 5890048 sieveRows flagsBase
def tab719 : ℕ := eval% bytePrefixes bits719 0 1024
theorem raw719 : primeBits 8192 5890048 sieveRows flagsBase=bits719 := by decide +kernel
theorem tabs719 : tab719=bytePrefixes bits719 0 1024 := by decide +kernel
def leaf719 : CountRange 5890048 5898240 405785 406315 := by
  apply makeRange (bytes:=1024) (mask:=bits719) (tab:=tab719) _ tabs719 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5890048) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw719
def bits720 : ℕ := eval% primeBits 8192 5898240 sieveRows flagsBase
def tab720 : ℕ := eval% bytePrefixes bits720 0 1024
theorem raw720 : primeBits 8192 5898240 sieveRows flagsBase=bits720 := by decide +kernel
theorem tabs720 : tab720=bytePrefixes bits720 0 1024 := by decide +kernel
def leaf720 : CountRange 5898240 5906432 406315 406843 := by
  apply makeRange (bytes:=1024) (mask:=bits720) (tab:=tab720) _ tabs720 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5898240) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw720
def bits721 : ℕ := eval% primeBits 8192 5906432 sieveRows flagsBase
def tab721 : ℕ := eval% bytePrefixes bits721 0 1024
theorem raw721 : primeBits 8192 5906432 sieveRows flagsBase=bits721 := by decide +kernel
theorem tabs721 : tab721=bytePrefixes bits721 0 1024 := by decide +kernel
def leaf721 : CountRange 5906432 5914624 406843 407392 := by
  apply makeRange (bytes:=1024) (mask:=bits721) (tab:=tab721) _ tabs721 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5906432) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw721
def bits722 : ℕ := eval% primeBits 8192 5914624 sieveRows flagsBase
def tab722 : ℕ := eval% bytePrefixes bits722 0 1024
theorem raw722 : primeBits 8192 5914624 sieveRows flagsBase=bits722 := by decide +kernel
theorem tabs722 : tab722=bytePrefixes bits722 0 1024 := by decide +kernel
def leaf722 : CountRange 5914624 5922816 407392 407931 := by
  apply makeRange (bytes:=1024) (mask:=bits722) (tab:=tab722) _ tabs722 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5914624) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw722
def bits723 : ℕ := eval% primeBits 8192 5922816 sieveRows flagsBase
def tab723 : ℕ := eval% bytePrefixes bits723 0 1024
theorem raw723 : primeBits 8192 5922816 sieveRows flagsBase=bits723 := by decide +kernel
theorem tabs723 : tab723=bytePrefixes bits723 0 1024 := by decide +kernel
def leaf723 : CountRange 5922816 5931008 407931 408459 := by
  apply makeRange (bytes:=1024) (mask:=bits723) (tab:=tab723) _ tabs723 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5922816) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw723
def bits724 : ℕ := eval% primeBits 8192 5931008 sieveRows flagsBase
def tab724 : ℕ := eval% bytePrefixes bits724 0 1024
theorem raw724 : primeBits 8192 5931008 sieveRows flagsBase=bits724 := by decide +kernel
theorem tabs724 : tab724=bytePrefixes bits724 0 1024 := by decide +kernel
def leaf724 : CountRange 5931008 5939200 408459 408991 := by
  apply makeRange (bytes:=1024) (mask:=bits724) (tab:=tab724) _ tabs724 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5931008) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw724
def bits725 : ℕ := eval% primeBits 8192 5939200 sieveRows flagsBase
def tab725 : ℕ := eval% bytePrefixes bits725 0 1024
theorem raw725 : primeBits 8192 5939200 sieveRows flagsBase=bits725 := by decide +kernel
theorem tabs725 : tab725=bytePrefixes bits725 0 1024 := by decide +kernel
def leaf725 : CountRange 5939200 5947392 408991 409507 := by
  apply makeRange (bytes:=1024) (mask:=bits725) (tab:=tab725) _ tabs725 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5939200) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw725
def bits726 : ℕ := eval% primeBits 8192 5947392 sieveRows flagsBase
def tab726 : ℕ := eval% bytePrefixes bits726 0 1024
theorem raw726 : primeBits 8192 5947392 sieveRows flagsBase=bits726 := by decide +kernel
theorem tabs726 : tab726=bytePrefixes bits726 0 1024 := by decide +kernel
def leaf726 : CountRange 5947392 5955584 409507 410039 := by
  apply makeRange (bytes:=1024) (mask:=bits726) (tab:=tab726) _ tabs726 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5947392) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw726
def bits727 : ℕ := eval% primeBits 8192 5955584 sieveRows flagsBase
def tab727 : ℕ := eval% bytePrefixes bits727 0 1024
theorem raw727 : primeBits 8192 5955584 sieveRows flagsBase=bits727 := by decide +kernel
theorem tabs727 : tab727=bytePrefixes bits727 0 1024 := by decide +kernel
def leaf727 : CountRange 5955584 5963776 410039 410554 := by
  apply makeRange (bytes:=1024) (mask:=bits727) (tab:=tab727) _ tabs727 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5955584) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw727
def bits728 : ℕ := eval% primeBits 8192 5963776 sieveRows flagsBase
def tab728 : ℕ := eval% bytePrefixes bits728 0 1024
theorem raw728 : primeBits 8192 5963776 sieveRows flagsBase=bits728 := by decide +kernel
theorem tabs728 : tab728=bytePrefixes bits728 0 1024 := by decide +kernel
def leaf728 : CountRange 5963776 5971968 410554 411068 := by
  apply makeRange (bytes:=1024) (mask:=bits728) (tab:=tab728) _ tabs728 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5963776) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw728
def bits729 : ℕ := eval% primeBits 8192 5971968 sieveRows flagsBase
def tab729 : ℕ := eval% bytePrefixes bits729 0 1024
theorem raw729 : primeBits 8192 5971968 sieveRows flagsBase=bits729 := by decide +kernel
theorem tabs729 : tab729=bytePrefixes bits729 0 1024 := by decide +kernel
def leaf729 : CountRange 5971968 5980160 411068 411589 := by
  apply makeRange (bytes:=1024) (mask:=bits729) (tab:=tab729) _ tabs729 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5971968) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw729
def bits730 : ℕ := eval% primeBits 8192 5980160 sieveRows flagsBase
def tab730 : ℕ := eval% bytePrefixes bits730 0 1024
theorem raw730 : primeBits 8192 5980160 sieveRows flagsBase=bits730 := by decide +kernel
theorem tabs730 : tab730=bytePrefixes bits730 0 1024 := by decide +kernel
def leaf730 : CountRange 5980160 5988352 411589 412124 := by
  apply makeRange (bytes:=1024) (mask:=bits730) (tab:=tab730) _ tabs730 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5980160) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw730
def bits731 : ℕ := eval% primeBits 8192 5988352 sieveRows flagsBase
def tab731 : ℕ := eval% bytePrefixes bits731 0 1024
theorem raw731 : primeBits 8192 5988352 sieveRows flagsBase=bits731 := by decide +kernel
theorem tabs731 : tab731=bytePrefixes bits731 0 1024 := by decide +kernel
def leaf731 : CountRange 5988352 5996544 412124 412629 := by
  apply makeRange (bytes:=1024) (mask:=bits731) (tab:=tab731) _ tabs731 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5988352) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw731
def bits732 : ℕ := eval% primeBits 8192 5996544 sieveRows flagsBase
def tab732 : ℕ := eval% bytePrefixes bits732 0 1024
theorem raw732 : primeBits 8192 5996544 sieveRows flagsBase=bits732 := by decide +kernel
theorem tabs732 : tab732=bytePrefixes bits732 0 1024 := by decide +kernel
def leaf732 : CountRange 5996544 6004736 412629 413155 := by
  apply makeRange (bytes:=1024) (mask:=bits732) (tab:=tab732) _ tabs732 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5996544) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw732
def bits733 : ℕ := eval% primeBits 8192 6004736 sieveRows flagsBase
def tab733 : ℕ := eval% bytePrefixes bits733 0 1024
theorem raw733 : primeBits 8192 6004736 sieveRows flagsBase=bits733 := by decide +kernel
theorem tabs733 : tab733=bytePrefixes bits733 0 1024 := by decide +kernel
def leaf733 : CountRange 6004736 6012928 413155 413695 := by
  apply makeRange (bytes:=1024) (mask:=bits733) (tab:=tab733) _ tabs733 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6004736) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw733
def bits734 : ℕ := eval% primeBits 8192 6012928 sieveRows flagsBase
def tab734 : ℕ := eval% bytePrefixes bits734 0 1024
theorem raw734 : primeBits 8192 6012928 sieveRows flagsBase=bits734 := by decide +kernel
theorem tabs734 : tab734=bytePrefixes bits734 0 1024 := by decide +kernel
def leaf734 : CountRange 6012928 6021120 413695 414221 := by
  apply makeRange (bytes:=1024) (mask:=bits734) (tab:=tab734) _ tabs734 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6012928) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw734
def bits735 : ℕ := eval% primeBits 8192 6021120 sieveRows flagsBase
def tab735 : ℕ := eval% bytePrefixes bits735 0 1024
theorem raw735 : primeBits 8192 6021120 sieveRows flagsBase=bits735 := by decide +kernel
theorem tabs735 : tab735=bytePrefixes bits735 0 1024 := by decide +kernel
def leaf735 : CountRange 6021120 6029312 414221 414771 := by
  apply makeRange (bytes:=1024) (mask:=bits735) (tab:=tab735) _ tabs735 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=6021120) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw735
def group22 : CountRange 5767168 6029312 397906 414771 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf704 leaf705) (joinRange leaf706 leaf707)) (joinRange (joinRange leaf708 leaf709) (joinRange leaf710 leaf711))) (joinRange (joinRange (joinRange leaf712 leaf713) (joinRange leaf714 leaf715)) (joinRange (joinRange leaf716 leaf717) (joinRange leaf718 leaf719)))) (joinRange (joinRange (joinRange (joinRange leaf720 leaf721) (joinRange leaf722 leaf723)) (joinRange (joinRange leaf724 leaf725) (joinRange leaf726 leaf727))) (joinRange (joinRange (joinRange leaf728 leaf729) (joinRange leaf730 leaf731)) (joinRange (joinRange leaf732 leaf733) (joinRange leaf734 leaf735)))))
end FiroozCount.R11
