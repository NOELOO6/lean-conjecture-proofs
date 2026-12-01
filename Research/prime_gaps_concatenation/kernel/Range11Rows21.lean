import Range11Base
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace FiroozCount.R11
def bits672 : ℕ := eval% primeBits 8192 5505024 sieveRows flagsBase
def tab672 : ℕ := eval% bytePrefixes bits672 0 1024
theorem raw672 : primeBits 8192 5505024 sieveRows flagsBase=bits672 := by decide +kernel
theorem tabs672 : tab672=bytePrefixes bits672 0 1024 := by decide +kernel
def leaf672 : CountRange 5505024 5513216 381113 381634 := by
  apply makeRange (bytes:=1024) (mask:=bits672) (tab:=tab672) _ tabs672 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5505024) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw672
def bits673 : ℕ := eval% primeBits 8192 5513216 sieveRows flagsBase
def tab673 : ℕ := eval% bytePrefixes bits673 0 1024
theorem raw673 : primeBits 8192 5513216 sieveRows flagsBase=bits673 := by decide +kernel
theorem tabs673 : tab673=bytePrefixes bits673 0 1024 := by decide +kernel
def leaf673 : CountRange 5513216 5521408 381634 382158 := by
  apply makeRange (bytes:=1024) (mask:=bits673) (tab:=tab673) _ tabs673 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5513216) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw673
def bits674 : ℕ := eval% primeBits 8192 5521408 sieveRows flagsBase
def tab674 : ℕ := eval% bytePrefixes bits674 0 1024
theorem raw674 : primeBits 8192 5521408 sieveRows flagsBase=bits674 := by decide +kernel
theorem tabs674 : tab674=bytePrefixes bits674 0 1024 := by decide +kernel
def leaf674 : CountRange 5521408 5529600 382158 382666 := by
  apply makeRange (bytes:=1024) (mask:=bits674) (tab:=tab674) _ tabs674 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5521408) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw674
def bits675 : ℕ := eval% primeBits 8192 5529600 sieveRows flagsBase
def tab675 : ℕ := eval% bytePrefixes bits675 0 1024
theorem raw675 : primeBits 8192 5529600 sieveRows flagsBase=bits675 := by decide +kernel
theorem tabs675 : tab675=bytePrefixes bits675 0 1024 := by decide +kernel
def leaf675 : CountRange 5529600 5537792 382666 383218 := by
  apply makeRange (bytes:=1024) (mask:=bits675) (tab:=tab675) _ tabs675 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5529600) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw675
def bits676 : ℕ := eval% primeBits 8192 5537792 sieveRows flagsBase
def tab676 : ℕ := eval% bytePrefixes bits676 0 1024
theorem raw676 : primeBits 8192 5537792 sieveRows flagsBase=bits676 := by decide +kernel
theorem tabs676 : tab676=bytePrefixes bits676 0 1024 := by decide +kernel
def leaf676 : CountRange 5537792 5545984 383218 383724 := by
  apply makeRange (bytes:=1024) (mask:=bits676) (tab:=tab676) _ tabs676 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5537792) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw676
def bits677 : ℕ := eval% primeBits 8192 5545984 sieveRows flagsBase
def tab677 : ℕ := eval% bytePrefixes bits677 0 1024
theorem raw677 : primeBits 8192 5545984 sieveRows flagsBase=bits677 := by decide +kernel
theorem tabs677 : tab677=bytePrefixes bits677 0 1024 := by decide +kernel
def leaf677 : CountRange 5545984 5554176 383724 384250 := by
  apply makeRange (bytes:=1024) (mask:=bits677) (tab:=tab677) _ tabs677 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5545984) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw677
def bits678 : ℕ := eval% primeBits 8192 5554176 sieveRows flagsBase
def tab678 : ℕ := eval% bytePrefixes bits678 0 1024
theorem raw678 : primeBits 8192 5554176 sieveRows flagsBase=bits678 := by decide +kernel
theorem tabs678 : tab678=bytePrefixes bits678 0 1024 := by decide +kernel
def leaf678 : CountRange 5554176 5562368 384250 384776 := by
  apply makeRange (bytes:=1024) (mask:=bits678) (tab:=tab678) _ tabs678 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5554176) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw678
def bits679 : ℕ := eval% primeBits 8192 5562368 sieveRows flagsBase
def tab679 : ℕ := eval% bytePrefixes bits679 0 1024
theorem raw679 : primeBits 8192 5562368 sieveRows flagsBase=bits679 := by decide +kernel
theorem tabs679 : tab679=bytePrefixes bits679 0 1024 := by decide +kernel
def leaf679 : CountRange 5562368 5570560 384776 385311 := by
  apply makeRange (bytes:=1024) (mask:=bits679) (tab:=tab679) _ tabs679 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5562368) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw679
def bits680 : ℕ := eval% primeBits 8192 5570560 sieveRows flagsBase
def tab680 : ℕ := eval% bytePrefixes bits680 0 1024
theorem raw680 : primeBits 8192 5570560 sieveRows flagsBase=bits680 := by decide +kernel
theorem tabs680 : tab680=bytePrefixes bits680 0 1024 := by decide +kernel
def leaf680 : CountRange 5570560 5578752 385311 385817 := by
  apply makeRange (bytes:=1024) (mask:=bits680) (tab:=tab680) _ tabs680 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5570560) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw680
def bits681 : ℕ := eval% primeBits 8192 5578752 sieveRows flagsBase
def tab681 : ℕ := eval% bytePrefixes bits681 0 1024
theorem raw681 : primeBits 8192 5578752 sieveRows flagsBase=bits681 := by decide +kernel
theorem tabs681 : tab681=bytePrefixes bits681 0 1024 := by decide +kernel
def leaf681 : CountRange 5578752 5586944 385817 386360 := by
  apply makeRange (bytes:=1024) (mask:=bits681) (tab:=tab681) _ tabs681 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5578752) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw681
def bits682 : ℕ := eval% primeBits 8192 5586944 sieveRows flagsBase
def tab682 : ℕ := eval% bytePrefixes bits682 0 1024
theorem raw682 : primeBits 8192 5586944 sieveRows flagsBase=bits682 := by decide +kernel
theorem tabs682 : tab682=bytePrefixes bits682 0 1024 := by decide +kernel
def leaf682 : CountRange 5586944 5595136 386360 386882 := by
  apply makeRange (bytes:=1024) (mask:=bits682) (tab:=tab682) _ tabs682 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5586944) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw682
def bits683 : ℕ := eval% primeBits 8192 5595136 sieveRows flagsBase
def tab683 : ℕ := eval% bytePrefixes bits683 0 1024
theorem raw683 : primeBits 8192 5595136 sieveRows flagsBase=bits683 := by decide +kernel
theorem tabs683 : tab683=bytePrefixes bits683 0 1024 := by decide +kernel
def leaf683 : CountRange 5595136 5603328 386882 387408 := by
  apply makeRange (bytes:=1024) (mask:=bits683) (tab:=tab683) _ tabs683 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5595136) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw683
def bits684 : ℕ := eval% primeBits 8192 5603328 sieveRows flagsBase
def tab684 : ℕ := eval% bytePrefixes bits684 0 1024
theorem raw684 : primeBits 8192 5603328 sieveRows flagsBase=bits684 := by decide +kernel
theorem tabs684 : tab684=bytePrefixes bits684 0 1024 := by decide +kernel
def leaf684 : CountRange 5603328 5611520 387408 387940 := by
  apply makeRange (bytes:=1024) (mask:=bits684) (tab:=tab684) _ tabs684 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5603328) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw684
def bits685 : ℕ := eval% primeBits 8192 5611520 sieveRows flagsBase
def tab685 : ℕ := eval% bytePrefixes bits685 0 1024
theorem raw685 : primeBits 8192 5611520 sieveRows flagsBase=bits685 := by decide +kernel
theorem tabs685 : tab685=bytePrefixes bits685 0 1024 := by decide +kernel
def leaf685 : CountRange 5611520 5619712 387940 388460 := by
  apply makeRange (bytes:=1024) (mask:=bits685) (tab:=tab685) _ tabs685 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5611520) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw685
def bits686 : ℕ := eval% primeBits 8192 5619712 sieveRows flagsBase
def tab686 : ℕ := eval% bytePrefixes bits686 0 1024
theorem raw686 : primeBits 8192 5619712 sieveRows flagsBase=bits686 := by decide +kernel
theorem tabs686 : tab686=bytePrefixes bits686 0 1024 := by decide +kernel
def leaf686 : CountRange 5619712 5627904 388460 388980 := by
  apply makeRange (bytes:=1024) (mask:=bits686) (tab:=tab686) _ tabs686 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5619712) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw686
def bits687 : ℕ := eval% primeBits 8192 5627904 sieveRows flagsBase
def tab687 : ℕ := eval% bytePrefixes bits687 0 1024
theorem raw687 : primeBits 8192 5627904 sieveRows flagsBase=bits687 := by decide +kernel
theorem tabs687 : tab687=bytePrefixes bits687 0 1024 := by decide +kernel
def leaf687 : CountRange 5627904 5636096 388980 389513 := by
  apply makeRange (bytes:=1024) (mask:=bits687) (tab:=tab687) _ tabs687 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5627904) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw687
def bits688 : ℕ := eval% primeBits 8192 5636096 sieveRows flagsBase
def tab688 : ℕ := eval% bytePrefixes bits688 0 1024
theorem raw688 : primeBits 8192 5636096 sieveRows flagsBase=bits688 := by decide +kernel
theorem tabs688 : tab688=bytePrefixes bits688 0 1024 := by decide +kernel
def leaf688 : CountRange 5636096 5644288 389513 390018 := by
  apply makeRange (bytes:=1024) (mask:=bits688) (tab:=tab688) _ tabs688 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5636096) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw688
def bits689 : ℕ := eval% primeBits 8192 5644288 sieveRows flagsBase
def tab689 : ℕ := eval% bytePrefixes bits689 0 1024
theorem raw689 : primeBits 8192 5644288 sieveRows flagsBase=bits689 := by decide +kernel
theorem tabs689 : tab689=bytePrefixes bits689 0 1024 := by decide +kernel
def leaf689 : CountRange 5644288 5652480 390018 390544 := by
  apply makeRange (bytes:=1024) (mask:=bits689) (tab:=tab689) _ tabs689 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5644288) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw689
def bits690 : ℕ := eval% primeBits 8192 5652480 sieveRows flagsBase
def tab690 : ℕ := eval% bytePrefixes bits690 0 1024
theorem raw690 : primeBits 8192 5652480 sieveRows flagsBase=bits690 := by decide +kernel
theorem tabs690 : tab690=bytePrefixes bits690 0 1024 := by decide +kernel
def leaf690 : CountRange 5652480 5660672 390544 391060 := by
  apply makeRange (bytes:=1024) (mask:=bits690) (tab:=tab690) _ tabs690 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5652480) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw690
def bits691 : ℕ := eval% primeBits 8192 5660672 sieveRows flagsBase
def tab691 : ℕ := eval% bytePrefixes bits691 0 1024
theorem raw691 : primeBits 8192 5660672 sieveRows flagsBase=bits691 := by decide +kernel
theorem tabs691 : tab691=bytePrefixes bits691 0 1024 := by decide +kernel
def leaf691 : CountRange 5660672 5668864 391060 391581 := by
  apply makeRange (bytes:=1024) (mask:=bits691) (tab:=tab691) _ tabs691 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5660672) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw691
def bits692 : ℕ := eval% primeBits 8192 5668864 sieveRows flagsBase
def tab692 : ℕ := eval% bytePrefixes bits692 0 1024
theorem raw692 : primeBits 8192 5668864 sieveRows flagsBase=bits692 := by decide +kernel
theorem tabs692 : tab692=bytePrefixes bits692 0 1024 := by decide +kernel
def leaf692 : CountRange 5668864 5677056 391581 392109 := by
  apply makeRange (bytes:=1024) (mask:=bits692) (tab:=tab692) _ tabs692 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5668864) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw692
def bits693 : ℕ := eval% primeBits 8192 5677056 sieveRows flagsBase
def tab693 : ℕ := eval% bytePrefixes bits693 0 1024
theorem raw693 : primeBits 8192 5677056 sieveRows flagsBase=bits693 := by decide +kernel
theorem tabs693 : tab693=bytePrefixes bits693 0 1024 := by decide +kernel
def leaf693 : CountRange 5677056 5685248 392109 392626 := by
  apply makeRange (bytes:=1024) (mask:=bits693) (tab:=tab693) _ tabs693 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5677056) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw693
def bits694 : ℕ := eval% primeBits 8192 5685248 sieveRows flagsBase
def tab694 : ℕ := eval% bytePrefixes bits694 0 1024
theorem raw694 : primeBits 8192 5685248 sieveRows flagsBase=bits694 := by decide +kernel
theorem tabs694 : tab694=bytePrefixes bits694 0 1024 := by decide +kernel
def leaf694 : CountRange 5685248 5693440 392626 393166 := by
  apply makeRange (bytes:=1024) (mask:=bits694) (tab:=tab694) _ tabs694 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5685248) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw694
def bits695 : ℕ := eval% primeBits 8192 5693440 sieveRows flagsBase
def tab695 : ℕ := eval% bytePrefixes bits695 0 1024
theorem raw695 : primeBits 8192 5693440 sieveRows flagsBase=bits695 := by decide +kernel
theorem tabs695 : tab695=bytePrefixes bits695 0 1024 := by decide +kernel
def leaf695 : CountRange 5693440 5701632 393166 393710 := by
  apply makeRange (bytes:=1024) (mask:=bits695) (tab:=tab695) _ tabs695 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5693440) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw695
def bits696 : ℕ := eval% primeBits 8192 5701632 sieveRows flagsBase
def tab696 : ℕ := eval% bytePrefixes bits696 0 1024
theorem raw696 : primeBits 8192 5701632 sieveRows flagsBase=bits696 := by decide +kernel
theorem tabs696 : tab696=bytePrefixes bits696 0 1024 := by decide +kernel
def leaf696 : CountRange 5701632 5709824 393710 394233 := by
  apply makeRange (bytes:=1024) (mask:=bits696) (tab:=tab696) _ tabs696 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5701632) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw696
def bits697 : ℕ := eval% primeBits 8192 5709824 sieveRows flagsBase
def tab697 : ℕ := eval% bytePrefixes bits697 0 1024
theorem raw697 : primeBits 8192 5709824 sieveRows flagsBase=bits697 := by decide +kernel
theorem tabs697 : tab697=bytePrefixes bits697 0 1024 := by decide +kernel
def leaf697 : CountRange 5709824 5718016 394233 394772 := by
  apply makeRange (bytes:=1024) (mask:=bits697) (tab:=tab697) _ tabs697 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5709824) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw697
def bits698 : ℕ := eval% primeBits 8192 5718016 sieveRows flagsBase
def tab698 : ℕ := eval% bytePrefixes bits698 0 1024
theorem raw698 : primeBits 8192 5718016 sieveRows flagsBase=bits698 := by decide +kernel
theorem tabs698 : tab698=bytePrefixes bits698 0 1024 := by decide +kernel
def leaf698 : CountRange 5718016 5726208 394772 395297 := by
  apply makeRange (bytes:=1024) (mask:=bits698) (tab:=tab698) _ tabs698 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5718016) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw698
def bits699 : ℕ := eval% primeBits 8192 5726208 sieveRows flagsBase
def tab699 : ℕ := eval% bytePrefixes bits699 0 1024
theorem raw699 : primeBits 8192 5726208 sieveRows flagsBase=bits699 := by decide +kernel
theorem tabs699 : tab699=bytePrefixes bits699 0 1024 := by decide +kernel
def leaf699 : CountRange 5726208 5734400 395297 395817 := by
  apply makeRange (bytes:=1024) (mask:=bits699) (tab:=tab699) _ tabs699 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5726208) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw699
def bits700 : ℕ := eval% primeBits 8192 5734400 sieveRows flagsBase
def tab700 : ℕ := eval% bytePrefixes bits700 0 1024
theorem raw700 : primeBits 8192 5734400 sieveRows flagsBase=bits700 := by decide +kernel
theorem tabs700 : tab700=bytePrefixes bits700 0 1024 := by decide +kernel
def leaf700 : CountRange 5734400 5742592 395817 396342 := by
  apply makeRange (bytes:=1024) (mask:=bits700) (tab:=tab700) _ tabs700 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5734400) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw700
def bits701 : ℕ := eval% primeBits 8192 5742592 sieveRows flagsBase
def tab701 : ℕ := eval% bytePrefixes bits701 0 1024
theorem raw701 : primeBits 8192 5742592 sieveRows flagsBase=bits701 := by decide +kernel
theorem tabs701 : tab701=bytePrefixes bits701 0 1024 := by decide +kernel
def leaf701 : CountRange 5742592 5750784 396342 396868 := by
  apply makeRange (bytes:=1024) (mask:=bits701) (tab:=tab701) _ tabs701 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5742592) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw701
def bits702 : ℕ := eval% primeBits 8192 5750784 sieveRows flagsBase
def tab702 : ℕ := eval% bytePrefixes bits702 0 1024
theorem raw702 : primeBits 8192 5750784 sieveRows flagsBase=bits702 := by decide +kernel
theorem tabs702 : tab702=bytePrefixes bits702 0 1024 := by decide +kernel
def leaf702 : CountRange 5750784 5758976 396868 397395 := by
  apply makeRange (bytes:=1024) (mask:=bits702) (tab:=tab702) _ tabs702 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5750784) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw702
def bits703 : ℕ := eval% primeBits 8192 5758976 sieveRows flagsBase
def tab703 : ℕ := eval% bytePrefixes bits703 0 1024
theorem raw703 : primeBits 8192 5758976 sieveRows flagsBase=bits703 := by decide +kernel
theorem tabs703 : tab703=bytePrefixes bits703 0 1024 := by decide +kernel
def leaf703 : CountRange 5758976 5767168 397395 397906 := by
  apply makeRange (bytes:=1024) (mask:=bits703) (tab:=tab703) _ tabs703 (by decide) (by decide +kernel)
  intro i hi
  apply buffer_bits (base:=5758976) psBase_ok _ (by decide) hi (by omega)
  rw [sieveRows_ok,flags_ok];exact raw703
def group21 : CountRange 5505024 5767168 381113 397906 := (joinRange (joinRange (joinRange (joinRange (joinRange leaf672 leaf673) (joinRange leaf674 leaf675)) (joinRange (joinRange leaf676 leaf677) (joinRange leaf678 leaf679))) (joinRange (joinRange (joinRange leaf680 leaf681) (joinRange leaf682 leaf683)) (joinRange (joinRange leaf684 leaf685) (joinRange leaf686 leaf687)))) (joinRange (joinRange (joinRange (joinRange leaf688 leaf689) (joinRange leaf690 leaf691)) (joinRange (joinRange leaf692 leaf693) (joinRange leaf694 leaf695))) (joinRange (joinRange (joinRange leaf696 leaf697) (joinRange leaf698 leaf699)) (joinRange (joinRange leaf700 leaf701) (joinRange leaf702 leaf703)))))
end FiroozCount.R11
